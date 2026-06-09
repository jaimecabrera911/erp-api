import {
  Injectable,
  NotFoundException,
  ConflictException,
} from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, FindOptionsWhere } from 'typeorm';
import { ProductCategory } from './product-category.entity';
import { CreateProductCategoryDto } from './dto/create-product-category.dto';
import { UpdateProductCategoryDto } from './dto/update-product-category.dto';
import { AccountsService } from '../accounts/accounts.service';

interface CategoryTreeNode extends ProductCategory {
  children: CategoryTreeNode[];
}

@Injectable()
export class ProductCategoriesService {
  constructor(
    @InjectRepository(ProductCategory)
    private repo: Repository<ProductCategory>,
    private configService: ConfigService,
    private accountsService: AccountsService,
  ) {}

  getFirstCompanyId(): string {
    return this.configService.getOrThrow<string>('DEFAULT_COMPANY_ID');
  }

  async findAll(
    companyId: string,
    parentId?: string,
  ): Promise<ProductCategory[]> {
    const where: FindOptionsWhere<ProductCategory> = { companyId };
    if (parentId !== undefined) where.parentId = parentId;
    return this.repo.find({
      where,
      relations: { incomeAccount: true, expenseAccount: true },
      order: { code: 'ASC' },
    });
  }

  async findTree(companyId: string): Promise<CategoryTreeNode[]> {
    const all = await this.repo.find({
      where: { companyId },
      relations: { incomeAccount: true, expenseAccount: true },
      order: { code: 'ASC' },
    });
    return this.buildTree(all, null);
  }

  private buildTree(
    flat: ProductCategory[],
    parentId: string | null,
  ): CategoryTreeNode[] {
    const map = new Map<string | null, ProductCategory[]>();
    for (const c of flat) {
      const pid = c.parentId ?? null;
      if (!map.has(pid)) map.set(pid, []);
      map.get(pid)!.push(c);
    }
    function attach(pid: string | null): CategoryTreeNode[] {
      return (map.get(pid) ?? []).map((c) => ({
        ...c,
        children: attach(c.id),
      }));
    }
    return attach(parentId);
  }

  async findOne(id: string, companyId: string): Promise<ProductCategory> {
    const category = await this.repo.findOne({
      where: { id, companyId },
      relations: { incomeAccount: true, expenseAccount: true },
    });
    if (!category) throw new NotFoundException('Product category not found');
    return category;
  }

  private async computeParentPath(
    id: string | null,
    companyId: string,
  ): Promise<string> {
    if (!id) return '';
    const parent = await this.findOne(id, companyId);
    const ancestors = await this.computeParentPath(
      parent.parentId ?? null,
      companyId,
    );
    return ancestors ? `${ancestors}/${id}` : id;
  }

  async create(
    dto: CreateProductCategoryDto,
    companyId: string,
  ): Promise<ProductCategory> {
    const existing = await this.repo.findOneBy({ companyId, code: dto.code });
    if (existing)
      throw new ConflictException(
        'Category code already exists in this company',
      );

    if (dto.parentId) {
      await this.findOne(dto.parentId, companyId);
    }

    if (dto.incomeAccountId) {
      await this.accountsService.findOne(dto.incomeAccountId, companyId);
    }

    if (dto.expenseAccountId) {
      await this.accountsService.findOne(dto.expenseAccountId, companyId);
    }

    const category = this.repo.create({ ...dto, companyId });
    const saved = await this.repo.save(category);

    saved.parentPath = await this.computeParentPath(saved.id, companyId);
    return this.repo.save(saved);
  }

  async update(
    id: string,
    dto: UpdateProductCategoryDto,
    companyId: string,
  ): Promise<ProductCategory> {
    const category = await this.findOne(id, companyId);
    if (dto.parentId === id)
      throw new ConflictException('Category cannot be its own parent');
    if (dto.code && dto.code !== category.code) {
      const dup = await this.repo.findOneBy({ companyId, code: dto.code });
      if (dup)
        throw new ConflictException(
          'Category code already exists in this company',
        );
    }
    if (dto.parentId) {
      await this.findOne(dto.parentId, companyId);
    }
    if (dto.incomeAccountId) {
      await this.accountsService.findOne(dto.incomeAccountId, companyId);
    }
    if (dto.expenseAccountId) {
      await this.accountsService.findOne(dto.expenseAccountId, companyId);
    }
    Object.assign(category, dto);

    category.parentPath = await this.computeParentPath(category.id, companyId);
    return this.repo.save(category);
  }

  async remove(id: string, companyId: string): Promise<void> {
    const category = await this.findOne(id, companyId);
    const children = await this.repo.findBy({ parentId: id, companyId });
    if (children.length > 0) {
      throw new ConflictException('Cannot delete category with subcategories');
    }
    await this.repo.remove(category);
  }
}
