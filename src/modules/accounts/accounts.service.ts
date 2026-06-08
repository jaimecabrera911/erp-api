import {
  Injectable,
  NotFoundException,
  BadRequestException,
  ConflictException,
} from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, FindOptionsWhere } from 'typeorm';
import { Account } from './account.entity';
import { CreateAccountDto } from './dto/create-account.dto';
import { UpdateAccountDto } from './dto/update-account.dto';

interface AccountTreeNode extends Account {
  children: AccountTreeNode[];
}

@Injectable()
export class AccountsService {
  constructor(
    @InjectRepository(Account)
    private repo: Repository<Account>,
    private configService: ConfigService,
  ) {}

  getFirstCompanyId(): string {
    return this.configService.getOrThrow<string>('DEFAULT_COMPANY_ID');
  }

  async findAll(
    companyId: string,
    parentAccountId?: string,
  ): Promise<Account[]> {
    const where: FindOptionsWhere<Account> = { companyId };
    if (parentAccountId !== undefined) {
      where.parentAccountId = parentAccountId;
    }
    return this.repo.find({ where, order: { code: 'ASC' } });
  }

  async findTree(companyId: string): Promise<AccountTreeNode[]> {
    const all = await this.repo.find({
      where: { companyId },
      order: { code: 'ASC' },
    });
    return this.buildTree(all, null);
  }

  private buildTree(
    flat: Account[],
    parentId: string | null,
  ): AccountTreeNode[] {
    return flat
      .filter((a) => (a.parentAccountId ?? null) === parentId)
      .map((a) => ({
        ...a,
        children: this.buildTree(flat, a.id),
      }));
  }

  async findOne(id: string, companyId: string): Promise<Account> {
    const account = await this.repo.findOneBy({ id, companyId });
    if (!account) throw new NotFoundException('Account not found');
    return account;
  }

  async findByCode(code: string, companyId: string): Promise<Account> {
    const account = await this.repo.findOneBy({ code, companyId });
    if (!account)
      throw new NotFoundException(`Account with code "${code}" not found`);
    return account;
  }

  async create(dto: CreateAccountDto, companyId: string): Promise<Account> {
    const existing = await this.repo.findOneBy({ companyId, code: dto.code });
    if (existing) {
      throw new ConflictException('Code already exists in this company');
    }

    if (dto.parentAccountId) {
      const parent = await this.repo.findOneBy({
        id: dto.parentAccountId,
        companyId,
      });
      if (!parent) throw new NotFoundException('Parent account not found');
      if (parent.level >= dto.level) {
        throw new BadRequestException(
          'Child account level must be greater than parent account level',
        );
      }
    }

    const account = this.repo.create({ ...dto, companyId });
    return this.repo.save(account);
  }

  async update(
    id: string,
    dto: UpdateAccountDto,
    companyId: string,
  ): Promise<Account> {
    const account = await this.findOne(id, companyId);

    if (dto.parentAccountId === id) {
      throw new BadRequestException('Account cannot be its own parent');
    }

    if (dto.code && dto.code !== account.code) {
      const duplicate = await this.repo.findOneBy({
        companyId,
        code: dto.code,
      });
      if (duplicate) {
        throw new ConflictException('Code already exists in this company');
      }
    }

    Object.assign(account, dto);
    return this.repo.save(account);
  }

  async getBalance(id: string, companyId: string): Promise<number> {
    const account = await this.findOne(id, companyId);
    const result = await this.repo.query<{ balance: string }[]>(
      `SELECT COALESCE(SUM(debit_balance), 0) - COALESCE(SUM(credit_balance), 0) AS balance
       FROM balances
       WHERE account_id = $1 AND company_id = $2`,
      [id, companyId],
    );
    const balance = parseFloat(result[0]?.balance ?? '0');
    return account.nature === 'debit' ? balance : -balance;
  }
}
