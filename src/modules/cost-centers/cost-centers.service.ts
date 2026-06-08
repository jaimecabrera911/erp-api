import {
  Injectable,
  NotFoundException,
  ConflictException,
} from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, FindOptionsWhere } from 'typeorm';
import { CostCenter } from './cost-center.entity';
import { CreateCostCenterDto } from './dto/create-cost-center.dto';
import { UpdateCostCenterDto } from './dto/update-cost-center.dto';

@Injectable()
export class CostCentersService {
  constructor(
    @InjectRepository(CostCenter)
    private repo: Repository<CostCenter>,
    private configService: ConfigService,
  ) {}

  getFirstCompanyId(): string {
    return this.configService.getOrThrow<string>('DEFAULT_COMPANY_ID');
  }

  async findAll(
    companyId: string,
    activeOnly?: boolean,
  ): Promise<CostCenter[]> {
    const where: FindOptionsWhere<CostCenter> = { companyId };
    if (activeOnly !== undefined) {
      where.active = activeOnly;
    }
    return this.repo.find({ where, order: { code: 'ASC' } });
  }

  async findOne(id: string, companyId: string): Promise<CostCenter> {
    const cc = await this.repo.findOneBy({ id, companyId });
    if (!cc) throw new NotFoundException('Cost center not found');
    return cc;
  }

  async create(
    dto: CreateCostCenterDto,
    companyId: string,
  ): Promise<CostCenter> {
    const existing = await this.repo.findOneBy({ companyId, code: dto.code });
    if (existing) {
      throw new ConflictException('Cost center code already exists');
    }

    const cc = this.repo.create({ ...dto, companyId });
    return this.repo.save(cc);
  }

  async update(
    id: string,
    dto: UpdateCostCenterDto,
    companyId: string,
  ): Promise<CostCenter> {
    const cc = await this.findOne(id, companyId);

    if (dto.code && dto.code !== cc.code) {
      const dup = await this.repo.findOneBy({ companyId, code: dto.code });
      if (dup && dup.id !== id) {
        throw new ConflictException('Cost center code already exists');
      }
    }

    Object.assign(cc, dto);
    return this.repo.save(cc);
  }

  async remove(id: string, companyId: string): Promise<void> {
    const cc = await this.findOne(id, companyId);
    await this.repo.remove(cc);
  }
}
