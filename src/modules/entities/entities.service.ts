import {
  Injectable,
  NotFoundException,
  ConflictException,
} from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, FindOptionsWhere } from 'typeorm';
import { BusinessEntity } from './business-entity.entity';
import { CreateEntityDto } from './dto/create-entity.dto';
import { UpdateEntityDto } from './dto/update-entity.dto';

@Injectable()
export class EntitiesService {
  constructor(
    @InjectRepository(BusinessEntity)
    private repo: Repository<BusinessEntity>,
    private configService: ConfigService,
  ) {}

  getFirstCompanyId(): string {
    return this.configService.getOrThrow<string>('DEFAULT_COMPANY_ID');
  }

  async findAll(
    companyId: string,
    entityType?: string,
    search?: string,
  ): Promise<BusinessEntity[]> {
    const where: FindOptionsWhere<BusinessEntity> = { companyId };
    if (entityType) where.entityType = entityType as any;

    const qb = this.repo
      .createQueryBuilder('e')
      .leftJoinAndSelect('e.receivablesAccount', 'receivablesAccount')
      .leftJoinAndSelect('e.payablesAccount', 'payablesAccount')
      .where('e.companyId = :companyId', { companyId })
      .orderBy('e.businessName', 'ASC');

    if (entityType) {
      qb.andWhere('e.entityType = :entityType', { entityType });
    }
    if (search) {
      qb.andWhere(
        '(e.businessName ILIKE :search OR e.documentNumber ILIKE :search OR e.email ILIKE :search)',
        { search: `%${search}%` },
      );
    }

    return qb.getMany();
  }

  async findOne(id: string, companyId: string): Promise<BusinessEntity> {
    const entity = await this.repo.findOne({
      where: { id, companyId },
      relations: {
        receivablesAccount: true,
        payablesAccount: true,
      },
    });
    if (!entity) throw new NotFoundException('Entity not found');
    return entity;
  }

  async findByDocument(
    documentType: string,
    documentNumber: string,
    companyId: string,
  ): Promise<BusinessEntity> {
    const entity = await this.repo.findOne({
      where: {
        companyId,
        documentType,
        documentNumber,
      },
      relations: {
        receivablesAccount: true,
        payablesAccount: true,
      },
    });
    if (!entity) throw new NotFoundException('Entity not found');
    return entity;
  }

  async create(
    dto: CreateEntityDto,
    companyId: string,
  ): Promise<BusinessEntity> {
    const existing = await this.repo.findOneBy({
      companyId,
      documentType: dto.documentType ?? 'NIT',
      documentNumber: dto.documentNumber,
    });
    if (existing) {
      throw new ConflictException('Entity with this document already exists');
    }

    const entity = this.repo.create({
      ...dto,
      documentType: dto.documentType ?? 'NIT',
      companyId,
    });
    const saved = await this.repo.save(entity);
    return this.findOne(saved.id, companyId);
  }

  async update(
    id: string,
    dto: UpdateEntityDto,
    companyId: string,
  ): Promise<BusinessEntity> {
    const entity = await this.findOne(id, companyId);

    if (dto.documentNumber || dto.documentType) {
      const dup = await this.repo.findOneBy({
        companyId,
        documentType: dto.documentType ?? entity.documentType,
        documentNumber: dto.documentNumber ?? entity.documentNumber,
      });
      if (dup && dup.id !== id) {
        throw new ConflictException('Entity with this document already exists');
      }
    }

    Object.assign(entity, dto);
    const saved = await this.repo.save(entity);
    return this.findOne(saved.id, companyId);
  }

  async remove(id: string, companyId: string): Promise<void> {
    const entity = await this.findOne(id, companyId);
    await this.repo.remove(entity);
  }
}
