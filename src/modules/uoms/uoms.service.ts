import {
  Injectable,
  NotFoundException,
  ConflictException,
} from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, FindOptionsWhere } from 'typeorm';
import { Uom } from './uom.entity';
import { CreateUomDto } from './dto/create-uom.dto';
import { UpdateUomDto } from './dto/update-uom.dto';

@Injectable()
export class UomsService {
  constructor(
    @InjectRepository(Uom)
    private repo: Repository<Uom>,
    private configService: ConfigService,
  ) {}

  getFirstCompanyId(): string {
    return this.configService.getOrThrow<string>('DEFAULT_COMPANY_ID');
  }

  async findAll(companyId: string, category?: string): Promise<Uom[]> {
    const where: FindOptionsWhere<Uom> = { companyId };
    if (category !== undefined) where.category = category;
    return this.repo.find({ where, order: { code: 'ASC' } });
  }

  async findOne(id: string, companyId: string): Promise<Uom> {
    const uom = await this.repo.findOneBy({ id, companyId });
    if (!uom) throw new NotFoundException('Unit of measure not found');
    return uom;
  }

  async create(dto: CreateUomDto, companyId: string): Promise<Uom> {
    const existing = await this.repo.findOneBy({ companyId, code: dto.code });
    if (existing)
      throw new ConflictException('UoM code already exists in this company');
    const uom = this.repo.create({ ...dto, companyId });
    return this.repo.save(uom);
  }

  async update(id: string, dto: UpdateUomDto, companyId: string): Promise<Uom> {
    const uom = await this.findOne(id, companyId);
    if (dto.code && dto.code !== uom.code) {
      const dup = await this.repo.findOneBy({ companyId, code: dto.code });
      if (dup) throw new ConflictException('UoM code already exists');
    }
    Object.assign(uom, dto);
    return this.repo.save(uom);
  }

  async remove(id: string, companyId: string): Promise<void> {
    const uom = await this.findOne(id, companyId);
    await this.repo.remove(uom);
  }
}
