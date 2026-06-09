import {
  Injectable,
  NotFoundException,
  ConflictException,
} from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, FindOptionsWhere } from 'typeorm';
import { Tag } from './tag.entity';
import { CreateTagDto } from './dto/create-tag.dto';
import { UpdateTagDto } from './dto/update-tag.dto';

@Injectable()
export class TagsService {
  constructor(
    @InjectRepository(Tag)
    private repo: Repository<Tag>,
    private configService: ConfigService,
  ) {}

  getFirstCompanyId(): string {
    return this.configService.getOrThrow<string>('DEFAULT_COMPANY_ID');
  }

  async findAll(
    companyId: string,
    activeOnly?: boolean,
  ): Promise<Tag[]> {
    const where: FindOptionsWhere<Tag> = { companyId };
    if (activeOnly !== undefined) {
      where.active = activeOnly;
    }
    return this.repo.find({ where, order: { name: 'ASC' } });
  }

  async findOne(id: string, companyId: string): Promise<Tag> {
    const tag = await this.repo.findOneBy({ id, companyId });
    if (!tag) throw new NotFoundException('Tag not found');
    return tag;
  }

  async create(dto: CreateTagDto, companyId: string): Promise<Tag> {
    const existing = await this.repo.findOneBy({ companyId, name: dto.name });
    if (existing) {
      throw new ConflictException('Tag name already exists in this company');
    }

    const tag = this.repo.create({ ...dto, companyId });
    return this.repo.save(tag);
  }

  async update(
    id: string,
    dto: UpdateTagDto,
    companyId: string,
  ): Promise<Tag> {
    const tag = await this.findOne(id, companyId);

    if (dto.name && dto.name !== tag.name) {
      const dup = await this.repo.findOneBy({ companyId, name: dto.name });
      if (dup && dup.id !== id) {
        throw new ConflictException('Tag name already exists in this company');
      }
    }

    Object.assign(tag, dto);
    return this.repo.save(tag);
  }

  async remove(id: string, companyId: string): Promise<void> {
    const tag = await this.findOne(id, companyId);
    await this.repo.remove(tag);
  }
}
