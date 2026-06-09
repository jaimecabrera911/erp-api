import {
  Injectable,
  NotFoundException,
  ConflictException,
} from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, FindOptionsWhere } from 'typeorm';
import { Product } from './product.entity';
import { CreateProductDto } from './dto/create-product.dto';
import { UpdateProductDto } from './dto/update-product.dto';
import { ProductCategoriesService } from '../product-categories/product-categories.service';
import { AccountsService } from '../accounts/accounts.service';
import { TaxesService } from '../taxes/taxes.service';
import { UomsService } from '../uoms/uoms.service';

@Injectable()
export class ProductsService {
  constructor(
    @InjectRepository(Product)
    private repo: Repository<Product>,
    private configService: ConfigService,
    private categoriesService: ProductCategoriesService,
    private accountsService: AccountsService,
    private taxesService: TaxesService,
    private uomsService: UomsService,
  ) {}

  getFirstCompanyId(): string {
    return this.configService.getOrThrow<string>('DEFAULT_COMPANY_ID');
  }

  async findAll(
    companyId: string,
    categoryId?: string,
    productType?: string,
  ): Promise<Product[]> {
    const where: FindOptionsWhere<Product> = { companyId };
    if (categoryId !== undefined) where.categoryId = categoryId;
    if (productType !== undefined) where.productType = productType;
    return this.repo.find({
      where,
      relations: {
        category: {
          incomeAccount: true,
          expenseAccount: true,
        },
        incomeAccount: true,
        expenseAccount: true,
        uom: true,
        uomPo: true,
        customerTax: true,
        supplierTax: true,
      },
      order: { code: 'ASC' },
    });
  }

  async findOne(id: string, companyId: string): Promise<Product> {
    const product = await this.repo.findOne({
      where: { id, companyId },
      relations: {
        category: {
          incomeAccount: true,
          expenseAccount: true,
        },
        incomeAccount: true,
        expenseAccount: true,
        uom: true,
        uomPo: true,
        customerTax: true,
        supplierTax: true,
      },
    });
    if (!product) throw new NotFoundException('Product not found');
    return product;
  }

  async create(dto: CreateProductDto, companyId: string): Promise<Product> {
    const existing = await this.repo.findOneBy({ companyId, code: dto.code });
    if (existing)
      throw new ConflictException(
        'Product code already exists in this company',
      );

    if (dto.categoryId) {
      await this.categoriesService.findOne(dto.categoryId, companyId);
    }
    if (dto.incomeAccountId) {
      await this.accountsService.findOne(dto.incomeAccountId, companyId);
    }
    if (dto.expenseAccountId) {
      await this.accountsService.findOne(dto.expenseAccountId, companyId);
    }
    if (dto.customerTaxId) {
      await this.taxesService.findOne(dto.customerTaxId, companyId);
    }
    if (dto.supplierTaxId) {
      await this.taxesService.findOne(dto.supplierTaxId, companyId);
    }
    if (dto.uomId) {
      await this.uomsService.findOne(dto.uomId, companyId);
    }
    if (dto.uomPoId) {
      await this.uomsService.findOne(dto.uomPoId, companyId);
    }

    const product = this.repo.create({ ...dto, companyId });
    const saved = await this.repo.save(product);
    return this.findOne(saved.id, companyId);
  }

  async update(
    id: string,
    dto: UpdateProductDto,
    companyId: string,
  ): Promise<Product> {
    const product = await this.findOne(id, companyId);
    if (dto.code && dto.code !== product.code) {
      const dup = await this.repo.findOneBy({ companyId, code: dto.code });
      if (dup)
        throw new ConflictException(
          'Product code already exists in this company',
        );
    }
    if (dto.categoryId) {
      await this.categoriesService.findOne(dto.categoryId, companyId);
    }
    if (dto.incomeAccountId) {
      await this.accountsService.findOne(dto.incomeAccountId, companyId);
    }
    if (dto.expenseAccountId) {
      await this.accountsService.findOne(dto.expenseAccountId, companyId);
    }
    if (dto.customerTaxId) {
      await this.taxesService.findOne(dto.customerTaxId, companyId);
    }
    if (dto.supplierTaxId) {
      await this.taxesService.findOne(dto.supplierTaxId, companyId);
    }
    if (dto.uomId) {
      await this.uomsService.findOne(dto.uomId, companyId);
    }
    if (dto.uomPoId) {
      await this.uomsService.findOne(dto.uomPoId, companyId);
    }
    Object.assign(product, dto);
    return this.repo.save(product);
  }

  async remove(id: string, companyId: string): Promise<void> {
    const product = await this.findOne(id, companyId);
    await this.repo.remove(product);
  }
}
