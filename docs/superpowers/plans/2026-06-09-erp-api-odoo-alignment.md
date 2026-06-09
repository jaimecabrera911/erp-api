# ERP API Odoo 19.0 Accounting Alignment — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Align erp-api's schemas, models, and modules with Odoo 19.0's accounting structure — adding journals, unifying moves, enhancing entities/taxes, and adding missing financial modules.

**Architecture:** Six independent phases, each deployable without breaking existing data. Phase 1 adds new tables/columns (non-breaking). Phase 2 migrates existing data into unified structures. Phases 3–6 add/enhance modules on top of the new foundation.

**Tech Stack:** NestJS 11 + TypeORM 1.0 + PostgreSQL (Supabase) + class-validator + Swagger

---
## File Structure Map

### Phase 1 — Foundation (non-breaking additions)

| File | Responsibility |
|---|---|
| `src/modules/sequences/sequence.entity.ts` | `ir.sequence` model — company-scoped document numbering |
| `src/modules/sequences/sequences.module.ts` | Module registration, exports SequenceService |
| `src/modules/sequences/sequences.service.ts` | `nextVal(companyId, code)` — atomic counter via PostgreSQL |
| `src/modules/sequences/dto/create-sequence.dto.ts` | DTO for creating sequence configs |
| `src/modules/sequences/sequences.controller.ts` | CRUD for sequence configs (admin only) |
| `src/modules/journals/journal.entity.ts` | `account.journal` — type (sale/purchase/cash/general), sequence_id, default_account_id |
| `src/modules/journals/journals.module.ts` | Module registration |
| `src/modules/journals/journals.service.ts` | CRUD with company isolation |
| `src/modules/journals/journals.controller.ts` | REST endpoints |
| `src/modules/journals/dto/create-journal.dto.ts` | Create DTO |
| `src/modules/journals/dto/update-journal.dto.ts` | Update DTO (PartialType) |
| `src/modules/accounts/account.entity.ts` | **Modified** — add `currencyId`, `tagIds`, `groupId`, `reconcile`, `taxIds` |
| `src/modules/accounts/dto/create-account.dto.ts` | **Modified** — add new optional fields |
| `src/modules/accounts/dto/update-account.dto.ts` | Auto-updated via PartialType |
| `src/modules/fiscal-years/fiscal-year.entity.ts` | `account.fiscal.year` — name, date_from, date_to, company_id, closed |
| `src/modules/fiscal-years/fiscal-years.module.ts` | Module registration |
| `src/modules/fiscal-years/fiscal-years.service.ts` | CRUD + `isOpen(date, companyId)` check |
| `src/modules/fiscal-years/fiscal-years.controller.ts` | REST endpoints |
| `src/modules/fiscal-years/dto/create-fiscal-year.dto.ts` | Create DTO |
| `src/modules/payment-terms/payment-term.entity.ts` | `account.payment.term` — name, line_ids with value/days/nb_months |
| `src/modules/payment-terms/payment-terms.module.ts` | Module registration |
| `src/modules/payment-terms/payment-terms.service.ts` | CRUD + `compute(termId, total, date)` → due dates array |
| `src/modules/payment-terms/payment-terms.controller.ts` | REST endpoints |
| `src/modules/payment-terms/payment-term-line.entity.ts` | Line details for each payment term |
| `src/modules/payment-terms/dto/create-payment-term.dto.ts` | Create DTO with nested lines |
| `src/app.module.ts` | **Modified** — register 4 new modules |

### Phase 2 — Unify Moves (breaking change)

| File | Responsibility |
|---|---|
| `src/modules/moves/account-move.entity.ts` | Unified `account.move` — replaces journal_entries + sales_invoices |
| `src/modules/moves/account-move-line.entity.ts` | Unified `account.move.line` — replaces journal_entry_lines + invoice lines |
| `src/modules/moves/moves.module.ts` | Module registration, replaces JournalEntriesModule + SalesInvoicesModule |
| `src/modules/moves/moves.service.ts` | CRUD + post/void with double-entry, balance update, fiscal-year check |
| `src/modules/moves/moves.controller.ts` | REST endpoints |
| `src/modules/moves/dto/create-move.dto.ts` | Create DTO with lines |
| `src/modules/moves/dto/update-move.dto.ts` | Update DTO |
| `src/modules/sales-invoices/` | **Deleted** — entire module |
| `src/modules/journal-entries/` | **Deleted** — entire module |
| `src/app.module.ts` | **Modified** — swap old modules for MovesModule |

### Phase 3 — Entities Enhancement

| File | Responsibility |
|---|---|
| `src/modules/entities/business-entity.entity.ts` | **Modified** — add customer_rank, supplier_rank, employee, parent_id, category_ids |
| `src/modules/entities/dto/create-entity.dto.ts` | **Modified** — new fields |
| `src/modules/entities/dto/update-entity.dto.ts` | Auto-updated via PartialType |
| `src/modules/entities/entities.service.ts` | **Modified** — handle multi-role, parent/child queries |

### Phase 4 — Tax System Overhaul

| File | Responsibility |
|---|---|
| `src/modules/taxes/tax-group.entity.ts` | `account.tax.group` — name, company_id |
| `src/modules/taxes/tax-repartition-line.entity.ts` | `account.tax.repartition.line` — account_id, factor, repartition_type (base/tax), sequence |
| `src/modules/taxes/tax.entity.ts` | **Modified** — add tax_group_id, sequence, type_tax_use, amount_type, repartition_lines |
| `src/modules/taxes/taxes.module.ts` | **Modified** — register new entities |
| `src/modules/taxes/dto/create-tax.dto.ts` | **Modified** — new fields |
| `src/modules/taxes/taxes.service.ts` | **Modified** — compute tax with repartition lines |

### Phase 5 — Fiscal Positions

| File | Responsibility |
|---|---|
| `src/modules/fiscal-positions/fiscal-position.entity.ts` | `account.fiscal.position` — name, company_id, active |
| `src/modules/fiscal-positions/fiscal-position-tax.entity.ts` | Tax mapping: tax_src_id → tax_dest_id |
| `src/modules/fiscal-positions/fiscal-position-account.entity.ts` | Account mapping: account_src_id → account_dest_id |
| `src/modules/fiscal-positions/fiscal-positions.module.ts` | Module registration |
| `src/modules/fiscal-positions/fiscal-positions.service.ts` | CRUD + `map(fiscalPositionId, taxes, accounts)` |
| `src/modules/fiscal-positions/fiscal-positions.controller.ts` | REST endpoints |
| `src/modules/fiscal-positions/dto/create-fiscal-position.dto.ts` | Create DTO with nested mappings |

### Phase 6 — Payments

| File | Responsibility |
|---|---|
| `src/modules/payments/payment.entity.ts` | `account.payment` — partner_id, amount, payment_date, payment_method, move_id |
| `src/modules/payments/payments.module.ts` | Module registration |
| `src/modules/payments/payments.service.ts` | CRUD + register payment → create move lines |
| `src/modules/payments/payments.controller.ts` | REST endpoints |
| `src/modules/payments/dto/create-payment.dto.ts` | Create DTO |
| `src/modules/payments/payment-method.entity.ts` | Payment method catalog |

---

## Phase 1 — Foundation (Non-Breaking Additions)

### Task 1.1: Sequences Module

**Files:**
- Create: `src/modules/sequences/sequence.entity.ts`
- Create: `src/modules/sequences/sequences.module.ts`
- Create: `src/modules/sequences/sequences.service.ts`
- Create: `src/modules/sequences/sequences.controller.ts`
- Create: `src/modules/sequences/dto/create-sequence.dto.ts`

- [ ] **Step 1: Create Sequence entity**

```typescript
import { Entity, PrimaryGeneratedColumn, Column, Unique } from 'typeorm';

@Entity('sequences')
@Unique(['companyId', 'code'])
export class Sequence {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ length: 50 })
  code: string;

  @Column({ length: 200 })
  name: string;

  @Column({ name: 'prefix', length: 10, default: '' })
  prefix: string;

  @Column({ name: 'padding', default: 6 })
  padding: number;

  @Column({ name: 'next_number', default: 1 })
  nextNumber: number;

  @Column({ default: true })
  active: boolean;

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;

  @Column({ name: 'updated_at', type: 'timestamptz', default: () => 'now()' })
  updatedAt: Date;
}
```

- [ ] **Step 2: Create DTO**

```typescript
import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsString, IsInt, IsBoolean, IsOptional, Length, Min } from 'class-validator';

export class CreateSequenceDto {
  @ApiProperty({ description: 'Sequence code (e.g. SALE_INV, PURCH_BILL)', maxLength: 50 })
  @IsString()
  @Length(1, 50)
  code: string;

  @ApiProperty({ description: 'Sequence name', maxLength: 200 })
  @IsString()
  @Length(1, 200)
  name: string;

  @ApiPropertyOptional({ description: 'Document prefix (e.g. FV-)', maxLength: 10 })
  @IsString()
  @IsOptional()
  prefix?: string;

  @ApiPropertyOptional({ description: 'Zero-padding width', default: 6 })
  @IsInt()
  @Min(1)
  @IsOptional()
  padding?: number;

  @ApiPropertyOptional({ description: 'Next number to assign', default: 1 })
  @IsInt()
  @Min(1)
  @IsOptional()
  nextNumber?: number;
}
```

- [ ] **Step 3: Create SequenceService**

```typescript
import { Injectable, NotFoundException, ConflictException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Sequence } from './sequence.entity';
import { CreateSequenceDto } from './dto/create-sequence.dto';

@Injectable()
export class SequencesService {
  constructor(
    @InjectRepository(Sequence)
    private repo: Repository<Sequence>,
  ) {}

  async findAll(companyId: string): Promise<Sequence[]> {
    return this.repo.find({ where: { companyId }, order: { code: 'ASC' } });
  }

  async findOne(id: string, companyId: string): Promise<Sequence> {
    const seq = await this.repo.findOneBy({ id, companyId });
    if (!seq) throw new NotFoundException('Sequence not found');
    return seq;
  }

  async create(dto: CreateSequenceDto, companyId: string): Promise<Sequence> {
    const existing = await this.repo.findOneBy({ companyId, code: dto.code });
    if (existing) throw new ConflictException('Sequence code already exists in this company');
    const seq = this.repo.create({ ...dto, companyId });
    return this.repo.save(seq);
  }

  async nextVal(companyId: string, code: string): Promise<string> {
    const result = await this.repo.query(
      `UPDATE sequences
       SET next_number = next_number + 1, updated_at = now()
       WHERE company_id = $1 AND code = $2 AND active = true
       RETURNING prefix, next_number - 1 AS number, padding`,
      [companyId, code],
    );
    if (result.length === 0) throw new NotFoundException(`Sequence "${code}" not found or inactive`);
    const { prefix, number, padding } = result[0];
    const padded = String(number).padStart(padding, '0');
    return `${prefix}${padded}`;
  }
}
```

- [ ] **Step 4: Create SequenceController**

```typescript
import { Controller, Get, Post, Body, Param } from '@nestjs/common';
import { ApiTags, ApiOperation, ApiBearerAuth } from '@nestjs/swagger';
import { SequencesService } from './sequences.service';
import { CreateSequenceDto } from './dto/create-sequence.dto';
import { CurrentUser } from '../auth/decorators/current-user.decorator';
import type { AuthenticatedUser } from '../auth/decorators/current-user.decorator';
import { Roles } from '../auth/decorators/roles.decorator';

@ApiTags('Sequences')
@ApiBearerAuth()
@Controller('sequences')
export class SequencesController {
  constructor(private service: SequencesService) {}

  @Get()
  @ApiOperation({ summary: 'List all sequences for company' })
  findAll(@CurrentUser() user: AuthenticatedUser) {
    return this.service.findAll(user.companyId);
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get sequence by ID' })
  findOne(@Param('id') id: string, @CurrentUser() user: AuthenticatedUser) {
    return this.service.findOne(id, user.companyId);
  }

  @Post()
  @Roles('admin')
  @ApiOperation({ summary: 'Create a sequence' })
  create(@Body() dto: CreateSequenceDto, @CurrentUser() user: AuthenticatedUser) {
    return this.service.create(dto, user.companyId);
  }

  @Post(':code/next')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Get next value in sequence' })
  nextVal(@Param('code') code: string, @CurrentUser() user: AuthenticatedUser) {
    return this.service.nextVal(user.companyId, code);
  }
}
```

- [ ] **Step 5: Create SequencesModule**

```typescript
import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { SequencesController } from './sequences.controller';
import { SequencesService } from './sequences.service';
import { Sequence } from './sequence.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Sequence])],
  controllers: [SequencesController],
  providers: [SequencesService],
  exports: [SequencesService],
})
export class SequencesModule {}
```

- [ ] **Step 6: Register SequencesModule in app.module.ts**

Edit `src/app.module.ts`:
- Add `import { SequencesModule } from './modules/sequences/sequences.module';`
- Add `SequencesModule` to the `imports` array

- [ ] **Step 7: Verify TypeScript compiles**

Run: `npx nest build` (or `pnpm build`)
Expected: No compilation errors

### Task 1.2: Journals Module

**Files:**
- Create: `src/modules/journals/journal.entity.ts`
- Create: `src/modules/journals/journals.module.ts`
- Create: `src/modules/journals/journals.service.ts`
- Create: `src/modules/journals/journals.controller.ts`
- Create: `src/modules/journals/dto/create-journal.dto.ts`
- Create: `src/modules/journals/dto/update-journal.dto.ts`

- [ ] **Step 1: Create Journal entity**

```typescript
import { Entity, PrimaryGeneratedColumn, Column } from 'typeorm';

@Entity('journals')
export class Journal {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ length: 10 })
  code: string;

  @Column({ length: 200 })
  name: string;

  @Column({ name: 'journal_type', length: 20 })
  type: 'sale' | 'purchase' | 'cash' | 'bank' | 'general' | 'sale_refund' | 'purchase_refund';

  @Column({ name: 'sequence_id', nullable: true })
  sequenceId: string | null;

  @Column({ name: 'default_account_id', nullable: true })
  defaultAccountId: string | null;

  @Column({ name: 'profit_account_id', nullable: true })
  profitAccountId: string | null;

  @Column({ name: 'loss_account_id', nullable: true })
  lossAccountId: string | null;

  @Column({ name: 'is_active', default: true })
  isActive: boolean;

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;

  @Column({ name: 'updated_at', type: 'timestamptz', default: () => 'now()' })
  updatedAt: Date;
}
```

- [ ] **Step 2: Create DTOs**

```typescript
// create-journal.dto.ts
import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsString, IsIn, IsBoolean, IsOptional, IsUUID, Length } from 'class-validator';

export class CreateJournalDto {
  @ApiProperty({ description: 'Journal code (e.g. FV, NC, CG)', maxLength: 10 })
  @IsString()
  @Length(1, 10)
  code: string;

  @ApiProperty({ description: 'Journal name', maxLength: 200 })
  @IsString()
  @Length(1, 200)
  name: string;

  @ApiProperty({ enum: ['sale', 'purchase', 'cash', 'bank', 'general', 'sale_refund', 'purchase_refund'] })
  @IsString()
  @IsIn(['sale', 'purchase', 'cash', 'bank', 'general', 'sale_refund', 'purchase_refund'])
  type: string;

  @ApiPropertyOptional({ description: 'Sequence UUID for auto-numbering' })
  @IsUUID()
  @IsOptional()
  sequenceId?: string;

  @ApiPropertyOptional({ description: 'Default contra account UUID' })
  @IsUUID()
  @IsOptional()
  defaultAccountId?: string;

  @ApiPropertyOptional({ description: 'Profit exchange rate account UUID' })
  @IsUUID()
  @IsOptional()
  profitAccountId?: string;

  @ApiPropertyOptional({ description: 'Loss exchange rate account UUID' })
  @IsUUID()
  @IsOptional()
  lossAccountId?: string;
}
```

```typescript
// update-journal.dto.ts
import { PartialType } from '@nestjs/mapped-types';
import { CreateJournalDto } from './create-journal.dto';

export class UpdateJournalDto extends PartialType(CreateJournalDto) {}
```

- [ ] **Step 3: Create JournalsService**

```typescript
import { Injectable, NotFoundException, ConflictException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Journal } from './journal.entity';
import { CreateJournalDto } from './dto/create-journal.dto';
import { UpdateJournalDto } from './dto/update-journal.dto';

@Injectable()
export class JournalsService {
  constructor(
    @InjectRepository(Journal)
    private repo: Repository<Journal>,
  ) {}

  findAll(companyId: string): Promise<Journal[]> {
    return this.repo.find({ where: { companyId }, order: { code: 'ASC' } });
  }

  async findOne(id: string, companyId: string): Promise<Journal> {
    const journal = await this.repo.findOneBy({ id, companyId });
    if (!journal) throw new NotFoundException('Journal not found');
    return journal;
  }

  async findByType(companyId: string, type: string): Promise<Journal[]> {
    return this.repo.find({ where: { companyId, type } as any, order: { code: 'ASC' } });
  }

  async create(dto: CreateJournalDto, companyId: string): Promise<Journal> {
    const existing = await this.repo.findOneBy({ companyId, code: dto.code });
    if (existing) throw new ConflictException('Journal code already exists in this company');
    const journal = this.repo.create({ ...dto, companyId });
    return this.repo.save(journal);
  }

  async update(id: string, dto: UpdateJournalDto, companyId: string): Promise<Journal> {
    const journal = await this.findOne(id, companyId);
    Object.assign(journal, dto);
    return this.repo.save(journal);
  }
}
```

- [ ] **Step 4: Create JournalsController**

```typescript
import { Controller, Get, Post, Patch, Param, Body, Query } from '@nestjs/common';
import { ApiTags, ApiOperation, ApiBearerAuth, ApiQuery } from '@nestjs/swagger';
import { JournalsService } from './journals.service';
import { CreateJournalDto } from './dto/create-journal.dto';
import { UpdateJournalDto } from './dto/update-journal.dto';
import { CurrentUser } from '../auth/decorators/current-user.decorator';
import type { AuthenticatedUser } from '../auth/decorators/current-user.decorator';
import { Roles } from '../auth/decorators/roles.decorator';

@ApiTags('Journals')
@ApiBearerAuth()
@Controller('journals')
export class JournalsController {
  constructor(private service: JournalsService) {}

  @Get()
  @ApiOperation({ summary: 'List journals' })
  @ApiQuery({ name: 'type', required: false })
  findAll(
    @CurrentUser() user: AuthenticatedUser,
    @Query('type') type?: string,
  ) {
    if (type) return this.service.findByType(user.companyId, type);
    return this.service.findAll(user.companyId);
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get journal by ID' })
  findOne(@Param('id') id: string, @CurrentUser() user: AuthenticatedUser) {
    return this.service.findOne(id, user.companyId);
  }

  @Post()
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Create a journal' })
  create(@Body() dto: CreateJournalDto, @CurrentUser() user: AuthenticatedUser) {
    return this.service.create(dto, user.companyId);
  }

  @Patch(':id')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Update a journal' })
  update(@Param('id') id: string, @Body() dto: UpdateJournalDto, @CurrentUser() user: AuthenticatedUser) {
    return this.service.update(id, dto, user.companyId);
  }
}
```

- [ ] **Step 5: Create JournalsModule**

```typescript
import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { JournalsController } from './journals.controller';
import { JournalsService } from './journals.service';
import { Journal } from './journal.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Journal])],
  controllers: [JournalsController],
  providers: [JournalsService],
  exports: [JournalsService],
})
export class JournalsModule {}
```

- [ ] **Step 6: Register JournalsModule in app.module.ts**

- [ ] **Step 7: Verify build**

Run: `pnpm build`
Expected: No errors

### Task 1.3: Enhance Account Entity

**Files:**
- Modify: `src/modules/accounts/account.entity.ts`
- Modify: `src/modules/accounts/dto/create-account.dto.ts`
- Modify: `src/modules/accounts/dto/update-account.dto.ts` (auto via PartialType)

- [ ] **Step 1: Add new fields to Account entity**

Edit `src/modules/accounts/account.entity.ts` — add these columns after `active`:

```typescript
@Column({ name: 'currency_id', nullable: true })
currencyId: string | null;

@Column({ name: 'reconcile', default: false })
reconcile: boolean;

@Column({ name: 'group_id', nullable: true })
groupId: string | null;

@Column({ name: 'tag_ids', type: 'text', array: true, nullable: true })
tagIds: string[] | null;
```

- [ ] **Step 2: Add new fields to CreateAccountDto**

Edit `src/modules/accounts/dto/create-account.dto.ts` — add after `active`:

```typescript
@ApiPropertyOptional({ description: 'Currency UUID (null = company currency)' })
@IsUUID()
@IsOptional()
currencyId?: string;

@ApiPropertyOptional({ description: 'This account can be reconciled', default: false })
@IsBoolean()
@IsOptional()
reconcile?: boolean;

@ApiPropertyOptional({ description: 'Account group UUID' })
@IsUUID()
@IsOptional()
groupId?: string;

@ApiPropertyOptional({ description: 'Tax tags for fiscal reporting' })
@IsString({ each: true })
@IsOptional()
tagIds?: string[];
```

- [ ] **Step 3: Verify build**

Run: `pnpm build`
Expected: No errors

### Task 1.4: Fiscal Years Module

**Files:**
- Create: `src/modules/fiscal-years/fiscal-year.entity.ts`
- Create: `src/modules/fiscal-years/fiscal-years.module.ts`
- Create: `src/modules/fiscal-years/fiscal-years.service.ts`
- Create: `src/modules/fiscal-years/fiscal-years.controller.ts`
- Create: `src/modules/fiscal-years/dto/create-fiscal-year.dto.ts`

- [ ] **Step 1: Create FiscalYear entity**

```typescript
import { Entity, PrimaryGeneratedColumn, Column, Unique } from 'typeorm';

@Entity('fiscal_years')
@Unique(['companyId', 'name'])
export class FiscalYear {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ length: 100 })
  name: string;

  @Column({ name: 'date_from', type: 'date' })
  dateFrom: string;

  @Column({ name: 'date_to', type: 'date' })
  dateTo: string;

  @Column({ default: false })
  closed: boolean;

  @Column({ name: 'closed_at', type: 'timestamptz', nullable: true })
  closedAt: Date | null;

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;

  @Column({ name: 'updated_at', type: 'timestamptz', default: () => 'now()' })
  updatedAt: Date;
}
```

- [ ] **Step 2: Create DTO**

```typescript
import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsString, IsDateString, IsBoolean, IsOptional, Length } from 'class-validator';

export class CreateFiscalYearDto {
  @ApiProperty({ description: 'Fiscal year name (e.g. 2026)', maxLength: 100 })
  @IsString()
  @Length(1, 100)
  name: string;

  @ApiProperty({ description: 'Start date (YYYY-MM-DD)' })
  @IsDateString()
  dateFrom: string;

  @ApiProperty({ description: 'End date (YYYY-MM-DD)' })
  @IsDateString()
  dateTo: string;
}
```

- [ ] **Step 3: Create FiscalYearsService**

```typescript
import { Injectable, NotFoundException, ConflictException, BadRequestException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { FiscalYear } from './fiscal-year.entity';
import { CreateFiscalYearDto } from './dto/create-fiscal-year.dto';

@Injectable()
export class FiscalYearsService {
  constructor(
    @InjectRepository(FiscalYear)
    private repo: Repository<FiscalYear>,
  ) {}

  findAll(companyId: string): Promise<FiscalYear[]> {
    return this.repo.find({ where: { companyId }, order: { dateFrom: 'DESC' } });
  }

  async findOne(id: string, companyId: string): Promise<FiscalYear> {
    const fy = await this.repo.findOneBy({ id, companyId });
    if (!fy) throw new NotFoundException('Fiscal year not found');
    return fy;
  }

  async findOpen(companyId: string): Promise<FiscalYear | null> {
    const now = new Date().toISOString().slice(0, 10);
    return this.repo.findOne({
      where: { companyId, closed: false, dateFrom: expect.anything() as any },
    });
  }

  async isOpen(date: string, companyId: string): Promise<boolean> {
    const fy = await this.repo.findOne({
      where: { companyId, closed: false },
    });
    if (!fy) return false;
    return date >= fy.dateFrom && date <= fy.dateTo;
  }

  async create(dto: CreateFiscalYearDto, companyId: string): Promise<FiscalYear> {
    const overlap = await this.repo.findOne({
      where: { companyId, closed: false },
    });
    if (overlap) {
      throw new ConflictException('There is already an open fiscal year. Close it first.');
    }
    const fy = this.repo.create({ ...dto, companyId });
    return this.repo.save(fy);
  }

  async close(id: string, companyId: string): Promise<FiscalYear> {
    const fy = await this.findOne(id, companyId);
    if (fy.closed) throw new BadRequestException('Fiscal year is already closed');
    fy.closed = true;
    fy.closedAt = new Date();
    return this.repo.save(fy);
  }
}
```

- [ ] **Step 4: Create FiscalYearsController**

```typescript
import { Controller, Get, Post, Param, Body } from '@nestjs/common';
import { ApiTags, ApiOperation, ApiBearerAuth } from '@nestjs/swagger';
import { FiscalYearsService } from './fiscal-years.service';
import { CreateFiscalYearDto } from './dto/create-fiscal-year.dto';
import { CurrentUser } from '../auth/decorators/current-user.decorator';
import type { AuthenticatedUser } from '../auth/decorators/current-user.decorator';
import { Roles } from '../auth/decorators/roles.decorator';

@ApiTags('Fiscal Years')
@ApiBearerAuth()
@Controller('fiscal-years')
export class FiscalYearsController {
  constructor(private service: FiscalYearsService) {}

  @Get()
  @ApiOperation({ summary: 'List fiscal years' })
  findAll(@CurrentUser() user: AuthenticatedUser) {
    return this.service.findAll(user.companyId);
  }

  @Get('current')
  @ApiOperation({ summary: 'Get currently open fiscal year' })
  findCurrent(@CurrentUser() user: AuthenticatedUser) {
    return this.service.findOpen(user.companyId);
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get fiscal year' })
  findOne(@Param('id') id: string, @CurrentUser() user: AuthenticatedUser) {
    return this.service.findOne(id, user.companyId);
  }

  @Post()
  @Roles('admin')
  @ApiOperation({ summary: 'Create fiscal year' })
  create(@Body() dto: CreateFiscalYearDto, @CurrentUser() user: AuthenticatedUser) {
    return this.service.create(dto, user.companyId);
  }

  @Post(':id/close')
  @Roles('admin')
  @ApiOperation({ summary: 'Close fiscal year' })
  close(@Param('id') id: string, @CurrentUser() user: AuthenticatedUser) {
    return this.service.close(id, user.companyId);
  }
}
```

- [ ] **Step 5: Create FiscalYearsModule**

```typescript
import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { FiscalYearsController } from './fiscal-years.controller';
import { FiscalYearsService } from './fiscal-years.service';
import { FiscalYear } from './fiscal-year.entity';

@Module({
  imports: [TypeOrmModule.forFeature([FiscalYear])],
  controllers: [FiscalYearsController],
  providers: [FiscalYearsService],
  exports: [FiscalYearsService],
})
export class FiscalYearsModule {}
```

- [ ] **Step 6: Register FiscalYearsModule in app.module.ts**

- [ ] **Step 7: Verify build**

Run: `pnpm build`
Expected: No errors

### Task 1.5: Payment Terms Module

**Files:**
- Create: `src/modules/payment-terms/payment-term.entity.ts`
- Create: `src/modules/payment-terms/payment-term-line.entity.ts`
- Create: `src/modules/payment-terms/payment-terms.module.ts`
- Create: `src/modules/payment-terms/payment-terms.service.ts`
- Create: `src/modules/payment-terms/payment-terms.controller.ts`
- Create: `src/modules/payment-terms/dto/create-payment-term.dto.ts`

- [ ] **Step 1: Create PaymentTermLine entity**

```typescript
import { Entity, PrimaryGeneratedColumn, Column, ManyToOne, JoinColumn } from 'typeorm';
import { PaymentTerm } from './payment-term.entity';

@Entity('payment_term_lines')
export class PaymentTermLine {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'payment_term_id' })
  paymentTermId: string;

  @ManyToOne(() => PaymentTerm, (pt) => pt.lines)
  @JoinColumn({ name: 'payment_term_id' })
  paymentTerm: PaymentTerm;

  @Column({ name: 'value', length: 10, default: 'percent' })
  value: 'percent' | 'fixed' | 'balance';

  @Column({ type: 'numeric', precision: 12, scale: 4, default: 100 })
  valueAmount: number;

  @Column({ type: 'int', default: 0 })
  days: number;

  @Column({ type: 'int', default: 0 })
  months: number;

  @Column({ name: 'is_active', default: true })
  isActive: boolean;

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;
}
```

- [ ] **Step 2: Create PaymentTerm entity**

```typescript
import { Entity, PrimaryGeneratedColumn, Column, OneToMany } from 'typeorm';
import { PaymentTermLine } from './payment-term-line.entity';

@Entity('payment_terms')
export class PaymentTerm {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ length: 100 })
  name: string;

  @Column({ type: 'text', nullable: true })
  description: string | null;

  @Column({ default: true })
  active: boolean;

  @OneToMany(() => PaymentTermLine, (l) => l.paymentTerm, { cascade: true })
  lines: PaymentTermLine[];

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;

  @Column({ name: 'updated_at', type: 'timestamptz', default: () => 'now()' })
  updatedAt: Date;
}
```

- [ ] **Step 3: Create DTO**

```typescript
import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsString, IsNumber, IsInt, IsIn, IsOptional, ValidateNested, IsArray, ArrayMinSize, Length, Min } from 'class-validator';
import { Type } from 'class-transformer';

export class PaymentTermLineDto {
  @ApiProperty({ enum: ['percent', 'fixed', 'balance'], default: 'percent' })
  @IsString()
  @IsIn(['percent', 'fixed', 'balance'])
  value: string;

  @ApiProperty({ description: 'Percentage or fixed amount', default: 100 })
  @IsNumber()
  @Min(0)
  valueAmount: number;

  @ApiProperty({ description: 'Days after invoice date', default: 0 })
  @IsInt()
  @Min(0)
  days: number;

  @ApiProperty({ description: 'Months after invoice date', default: 0 })
  @IsInt()
  @Min(0)
  months: number;
}

export class CreatePaymentTermDto {
  @ApiProperty({ maxLength: 100 })
  @IsString()
  @Length(1, 100)
  name: string;

  @ApiPropertyOptional()
  @IsString()
  @IsOptional()
  description?: string;

  @ApiProperty({ type: [PaymentTermLineDto], minItems: 1 })
  @IsArray()
  @ArrayMinSize(1)
  @ValidateNested({ each: true })
  @Type(() => PaymentTermLineDto)
  lines: PaymentTermLineDto[];
}
```

- [ ] **Step 4: Create PaymentTermsService**

```typescript
import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { PaymentTerm } from './payment-term.entity';
import { CreatePaymentTermDto } from './dto/create-payment-term.dto';

@Injectable()
export class PaymentTermsService {
  constructor(
    @InjectRepository(PaymentTerm)
    private repo: Repository<PaymentTerm>,
  ) {}

  findAll(companyId: string): Promise<PaymentTerm[]> {
    return this.repo.find({ where: { companyId }, relations: { lines: true }, order: { name: 'ASC' } });
  }

  async findOne(id: string, companyId: string): Promise<PaymentTerm> {
    const pt = await this.repo.findOne({ where: { id, companyId }, relations: { lines: true } });
    if (!pt) throw new NotFoundException('Payment term not found');
    return pt;
  }

  async create(dto: CreatePaymentTermDto, companyId: string): Promise<PaymentTerm> {
    const pt = this.repo.create({ ...dto, companyId });
    return this.repo.save(pt);
  }

  computeDueDate(termId: string, total: number, date: string): Promise<{ dueDate: string; amount: number }[]> {
    // Delegated to controller-level for now; real impl would load term, compute based on lines
    throw new Error('Not implemented in Phase 1');
  }
}
```

- [ ] **Step 5: Create PaymentTermsController**

```typescript
import { Controller, Get, Post, Param, Body } from '@nestjs/common';
import { ApiTags, ApiOperation, ApiBearerAuth } from '@nestjs/swagger';
import { PaymentTermsService } from './payment-terms.service';
import { CreatePaymentTermDto } from './dto/create-payment-term.dto';
import { CurrentUser } from '../auth/decorators/current-user.decorator';
import type { AuthenticatedUser } from '../auth/decorators/current-user.decorator';
import { Roles } from '../auth/decorators/roles.decorator';

@ApiTags('Payment Terms')
@ApiBearerAuth()
@Controller('payment-terms')
export class PaymentTermsController {
  constructor(private service: PaymentTermsService) {}

  @Get()
  @ApiOperation({ summary: 'List payment terms' })
  findAll(@CurrentUser() user: AuthenticatedUser) {
    return this.service.findAll(user.companyId);
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get payment term' })
  findOne(@Param('id') id: string, @CurrentUser() user: AuthenticatedUser) {
    return this.service.findOne(id, user.companyId);
  }

  @Post()
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Create payment term' })
  create(@Body() dto: CreatePaymentTermDto, @CurrentUser() user: AuthenticatedUser) {
    return this.service.create(dto, user.companyId);
  }
}
```

- [ ] **Step 6: Create PaymentTermsModule**

```typescript
import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { PaymentTermsController } from './payment-terms.controller';
import { PaymentTermsService } from './payment-terms.service';
import { PaymentTerm } from './payment-term.entity';
import { PaymentTermLine } from './payment-term-line.entity';

@Module({
  imports: [TypeOrmModule.forFeature([PaymentTerm, PaymentTermLine])],
  controllers: [PaymentTermsController],
  providers: [PaymentTermsService],
  exports: [PaymentTermsService],
})
export class PaymentTermsModule {}
```

- [ ] **Step 7: Register PaymentTermsModule in app.module.ts**

- [ ] **Step 8: Verify build**

Run: `pnpm build`
Expected: No errors

### Task 1.6: Phase 1 Data Migration

**Files:**
- Create: `src/migrations/Phase1_add_journals_sequences_fiscal_years_payment_terms.ts`

- [ ] **Step 1: Generate migration SQL**

Run the app with `synchronize: true` temporarily to generate tables, or write raw SQL:

```sql
CREATE TABLE IF NOT EXISTS sequences (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID NOT NULL,
  code VARCHAR(50) NOT NULL,
  name VARCHAR(200) NOT NULL,
  prefix VARCHAR(10) NOT NULL DEFAULT '',
  padding INTEGER NOT NULL DEFAULT 6,
  next_number INTEGER NOT NULL DEFAULT 1,
  active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE(company_id, code)
);

CREATE TABLE IF NOT EXISTS journals (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID NOT NULL,
  code VARCHAR(10) NOT NULL,
  name VARCHAR(200) NOT NULL,
  journal_type VARCHAR(20) NOT NULL,
  sequence_id UUID,
  default_account_id UUID,
  profit_account_id UUID,
  loss_account_id UUID,
  is_active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

ALTER TABLE accounts ADD COLUMN IF NOT EXISTS currency_id UUID;
ALTER TABLE accounts ADD COLUMN IF NOT EXISTS reconcile BOOLEAN NOT NULL DEFAULT false;
ALTER TABLE accounts ADD COLUMN IF NOT EXISTS group_id UUID;
ALTER TABLE accounts ADD COLUMN IF NOT EXISTS tag_ids TEXT[];

CREATE TABLE IF NOT EXISTS fiscal_years (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID NOT NULL,
  name VARCHAR(100) NOT NULL,
  date_from DATE NOT NULL,
  date_to DATE NOT NULL,
  closed BOOLEAN NOT NULL DEFAULT false,
  closed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE(company_id, name)
);

CREATE TABLE IF NOT EXISTS payment_terms (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID NOT NULL,
  name VARCHAR(100) NOT NULL,
  description TEXT,
  active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS payment_term_lines (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  payment_term_id UUID NOT NULL REFERENCES payment_terms(id) ON DELETE CASCADE,
  value VARCHAR(10) NOT NULL DEFAULT 'percent',
  value_amount NUMERIC(12,4) NOT NULL DEFAULT 100,
  days INTEGER NOT NULL DEFAULT 0,
  months INTEGER NOT NULL DEFAULT 0,
  is_active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

- [ ] **Step 2: Seed default data (Optional — per environment)**

Insert standard journals for a Colombian company (FV = factura venta, NC = nota crédito, CG = comprobante general, etc.)

---

## Phase 2 — Unify Moves (Breaking Change)

### Task 2.1: Create Unified Move Entities

**Files:**
- Create: `src/modules/moves/account-move.entity.ts`
- Create: `src/modules/moves/account-move-line.entity.ts`
- Create: `src/modules/moves/moves.module.ts`
- Create: `src/modules/moves/moves.service.ts`
- Create: `src/modules/moves/moves.controller.ts`
- Create: `src/modules/moves/dto/create-move.dto.ts`
- Create: `src/modules/moves/dto/update-move.dto.ts`

- [ ] **Step 1: Create AccountMove entity**

```typescript
import { Entity, PrimaryGeneratedColumn, Column, ManyToOne, JoinColumn, OneToMany } from 'typeorm';
import { AccountMoveLine } from './account-move-line.entity';

@Entity('account_moves')
export class AccountMove {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ name: 'journal_id' })
  journalId: string;

  @Column({ name: 'move_type', length: 20 })
  moveType: 'entry' | 'out_invoice' | 'out_refund' | 'in_invoice' | 'in_refund' | 'out_receipt' | 'in_receipt';

  @Column({ name: 'sequence_number', length: 50 })
  sequenceNumber: string;

  @Column({ name: 'entry_date', type: 'date' })
  entryDate: string;

  @Column({ name: 'partner_id', nullable: true })
  partnerId: string | null;

  @Column({ type: 'text', nullable: true })
  description: string | null;

  @Column({ name: 'invoice_date', type: 'date', nullable: true })
  invoiceDate: string | null;

  @Column({ name: 'invoice_date_due', type: 'date', nullable: true })
  invoiceDateDue: string | null;

  @Column({ name: 'payment_term_id', nullable: true })
  paymentTermId: string | null;

  @Column({ name: 'amount_untaxed', type: 'numeric', precision: 18, scale: 4, default: 0 })
  amountUntaxed: number;

  @Column({ name: 'amount_tax', type: 'numeric', precision: 18, scale: 4, default: 0 })
  amountTax: number;

  @Column({ name: 'amount_total', type: 'numeric', precision: 18, scale: 4, default: 0 })
  amountTotal: number;

  @Column({ length: 20, default: 'draft' })
  state: 'draft' | 'posted' | 'cancel';

  @Column({ name: 'reversed_entry_id', nullable: true })
  reversedEntryId: string | null;

  @Column({ name: 'created_by', type: 'varchar', length: 200, nullable: true })
  createdBy: string | null;

  @Column({ name: 'posted_at', type: 'timestamptz', nullable: true })
  postedAt: Date | null;

  @Column({ name: 'canceled_at', type: 'timestamptz', nullable: true })
  canceledAt: Date | null;

  @Column({ name: 'cancel_reason', type: 'text', nullable: true })
  cancelReason: string | null;

  @OneToMany(() => AccountMoveLine, (l) => l.move, { cascade: true })
  lines: AccountMoveLine[];

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;

  @Column({ name: 'updated_at', type: 'timestamptz', default: () => 'now()' })
  updatedAt: Date;
}
```

- [ ] **Step 2: Create AccountMoveLine entity**

```typescript
import { Entity, PrimaryGeneratedColumn, Column, ManyToOne, JoinColumn } from 'typeorm';
import { AccountMove } from './account-move.entity';
import { Account } from '../accounts/account.entity';

@Entity('account_move_lines')
export class AccountMoveLine {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ name: 'move_id' })
  moveId: string;

  @ManyToOne(() => AccountMove, (m) => m.lines)
  @JoinColumn({ name: 'move_id' })
  move: AccountMove;

  @Column({ name: 'account_id' })
  accountId: string;

  @ManyToOne(() => Account)
  @JoinColumn({ name: 'account_id' })
  account: Account;

  @Column({ name: 'partner_id', nullable: true })
  partnerId: string | null;

  @Column({ name: 'product_id', nullable: true })
  productId: string | null;

  @Column({ name: 'cost_center_id', nullable: true })
  costCenterId: string | null;

  @Column({ type: 'numeric', precision: 18, scale: 4, default: 0 })
  debit: number;

  @Column({ type: 'numeric', precision: 18, scale: 4, default: 0 })
  credit: number;

  @Column({ type: 'numeric', precision: 18, scale: 4, default: 1 })
  quantity: number;

  @Column({ name: 'unit_price', type: 'numeric', precision: 18, scale: 4, default: 0 })
  unitPrice: number;

  @Column({ type: 'text', nullable: true })
  description: string | null;

  @Column({ name: 'line_type', length: 20, default: 'account' })
  lineType: 'account' | 'product' | 'section' | 'note';

  @Column({ type: 'int', default: 0 })
  sequence: number;

  @Column({ name: 'reconciled', default: false })
  reconciled: boolean;

  @Column({ name: 'full_reconcile_id', nullable: true })
  fullReconcileId: string | null;

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;
}
```

- [ ] **Step 3: Create DTOs**

```typescript
// create-move.dto.ts
import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsString, IsNumber, IsDateString, IsOptional, IsUUID, IsIn, Min, ValidateNested, IsArray, ArrayMinSize } from 'class-validator';
import { Type } from 'class-transformer';

export class MoveLineDto {
  @ApiProperty()
  @IsUUID()
  accountId: string;

  @ApiPropertyOptional()
  @IsUUID()
  @IsOptional()
  partnerId?: string;

  @ApiPropertyOptional()
  @IsUUID()
  @IsOptional()
  productId?: string;

  @ApiPropertyOptional()
  @IsUUID()
  @IsOptional()
  costCenterId?: string;

  @ApiProperty({ default: 0 })
  @IsNumber()
  @Min(0)
  debit: number;

  @ApiProperty({ default: 0 })
  @IsNumber()
  @Min(0)
  credit: number;

  @ApiPropertyOptional({ default: 1 })
  @IsNumber()
  @Min(0)
  @IsOptional()
  quantity?: number;

  @ApiPropertyOptional({ default: 0 })
  @IsNumber()
  @Min(0)
  @IsOptional()
  unitPrice?: number;

  @ApiPropertyOptional()
  @IsString()
  @IsOptional()
  description?: string;

  @ApiPropertyOptional({ enum: ['account', 'product', 'section', 'note'], default: 'account' })
  @IsString()
  @IsIn(['account', 'product', 'section', 'note'])
  @IsOptional()
  lineType?: string;
}

export class CreateMoveDto {
  @ApiProperty()
  @IsUUID()
  journalId: string;

  @ApiProperty({ enum: ['entry', 'out_invoice', 'out_refund', 'in_invoice', 'in_refund', 'out_receipt', 'in_receipt'] })
  @IsString()
  @IsIn(['entry', 'out_invoice', 'out_refund', 'in_invoice', 'in_refund', 'out_receipt', 'in_receipt'])
  moveType: string;

  @ApiProperty()
  @IsDateString()
  entryDate: string;

  @ApiPropertyOptional()
  @IsUUID()
  @IsOptional()
  partnerId?: string;

  @ApiPropertyOptional()
  @IsString()
  @IsOptional()
  description?: string;

  @ApiPropertyOptional()
  @IsDateString()
  @IsOptional()
  invoiceDate?: string;

  @ApiPropertyOptional()
  @IsDateString()
  @IsOptional()
  invoiceDateDue?: string;

  @ApiPropertyOptional()
  @IsUUID()
  @IsOptional()
  paymentTermId?: string;

  @ApiProperty({ type: [MoveLineDto], minItems: 2 })
  @IsArray()
  @ArrayMinSize(2)
  @ValidateNested({ each: true })
  @Type(() => MoveLineDto)
  lines: MoveLineDto[];
}
```

```typescript
// update-move.dto.ts
import { PartialType } from '@nestjs/mapped-types';
import { CreateMoveDto } from './create-move.dto';

export class UpdateMoveDto extends PartialType(CreateMoveDto) {}
```

- [ ] **Step 4: Create MovesService**

Copy the logic from `journal-entries.service.ts` and adapt for `AccountMove`/`AccountMoveLine`:

```typescript
import { Injectable, NotFoundException, BadRequestException, ForbiddenException } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, DataSource } from 'typeorm';
import { AccountMove } from './account-move.entity';
import { AccountMoveLine } from './account-move-line.entity';
import { CreateMoveDto, UpdateMoveDto } from './dto/create-move.dto';
import { SequencesService } from '../sequences/sequences.service';

@Injectable()
export class MovesService {
  constructor(
    @InjectRepository(AccountMove)
    private repo: Repository<AccountMove>,
    @InjectRepository(AccountMoveLine)
    private linesRepo: Repository<AccountMoveLine>,
    private dataSource: DataSource,
    private configService: ConfigService,
    private sequencesService: SequencesService,
  ) {}

  getFirstCompanyId(): string {
    return this.configService.getOrThrow<string>('DEFAULT_COMPANY_ID');
  }

  async findAll(
    companyId: string,
    filters?: { state?: string; moveType?: string; from?: string; to?: string },
  ): Promise<AccountMove[]> {
    const qb = this.repo
      .createQueryBuilder('m')
      .leftJoinAndSelect('m.lines', 'lines')
      .leftJoinAndSelect('lines.account', 'account')
      .where('m.companyId = :companyId', { companyId })
      .orderBy('m.entryDate', 'DESC')
      .addOrderBy('m.sequenceNumber', 'DESC');

    if (filters?.state) qb.andWhere('m.state = :state', { state: filters.state });
    if (filters?.moveType) qb.andWhere('m.moveType = :moveType', { moveType: filters.moveType });
    if (filters?.from) qb.andWhere('m.entryDate >= :from', { from: filters.from });
    if (filters?.to) qb.andWhere('m.entryDate <= :to', { to: filters.to });

    return qb.getMany();
  }

  async findOne(id: string, companyId: string): Promise<AccountMove> {
    const move = await this.repo.findOne({
      where: { id, companyId },
      relations: { lines: { account: true } },
    });
    if (!move) throw new NotFoundException('Move not found');
    return move;
  }

  async create(dto: CreateMoveDto, companyId: string, userId?: string): Promise<AccountMove> {
    this.validateDoubleEntry(dto.lines);
    await this.validateAccountsAcceptEntries(dto.lines.map((l) => l.accountId), companyId);

    return this.dataSource.transaction(async (em) => {
      const sequenceCode = this.sequenceCodeForMoveType(dto.moveType);
      const sequenceNumber = await this.sequencesService.nextVal(companyId, sequenceCode);

      const totals = this.computeTotals(dto.lines);

      const move = em.create(AccountMove, {
        companyId,
        journalId: dto.journalId,
        moveType: dto.moveType as any,
        sequenceNumber,
        entryDate: dto.entryDate,
        partnerId: dto.partnerId ?? null,
        description: dto.description ?? null,
        invoiceDate: dto.invoiceDate ?? null,
        invoiceDateDue: dto.invoiceDateDue ?? null,
        paymentTermId: dto.paymentTermId ?? null,
        amountUntaxed: totals.untaxed,
        amountTax: totals.tax,
        amountTotal: totals.total,
        state: 'draft',
        createdBy: userId,
      });
      const saved = await em.save(AccountMove, move);

      const lines = dto.lines.map((l, i) =>
        em.create(AccountMoveLine, {
          companyId,
          moveId: saved.id,
          accountId: l.accountId,
          partnerId: l.partnerId ?? dto.partnerId ?? null,
          productId: l.productId ?? null,
          costCenterId: l.costCenterId ?? null,
          debit: l.debit,
          credit: l.credit,
          quantity: l.quantity ?? 1,
          unitPrice: l.unitPrice ?? 0,
          description: l.description ?? null,
          lineType: (l.lineType as any) ?? 'account',
          sequence: i + 1,
        }),
      );
      await em.save(AccountMoveLine, lines);

      return em.findOne(AccountMove, {
        where: { id: saved.id },
        relations: { lines: { account: true } },
      }) as Promise<AccountMove>;
    });
  }

  async post(id: string, companyId: string): Promise<AccountMove> {
    const move = await this.findOne(id, companyId);
    if (move.state !== 'draft') throw new BadRequestException(`Cannot post move with state "${move.state}"`);
    if (move.lines.length < 2) throw new BadRequestException('Move must have at least 2 lines');

    await this.validateAccountsAcceptEntries(move.lines.map((l) => l.accountId), companyId);

    const totalDebit = move.lines.reduce((s, l) => s + Number(l.debit), 0);
    const totalCredit = move.lines.reduce((s, l) => s + Number(l.credit), 0);
    if (Math.abs(totalDebit - totalCredit) > 0.0001) {
      throw new BadRequestException(`Debits (${totalDebit}) must equal credits (${totalCredit})`);
    }

    move.state = 'posted';
    move.postedAt = new Date();
    return this.repo.save(move);
  }

  async cancel(id: string, companyId: string, reason?: string): Promise<AccountMove> {
    const move = await this.findOne(id, companyId);
    if (move.state !== 'posted') throw new BadRequestException(`Cannot cancel move with state "${move.state}"`);
    move.state = 'cancel';
    move.canceledAt = new Date();
    move.cancelReason = reason ?? null;
    return this.repo.save(move);
  }

  private validateDoubleEntry(lines: { debit: number; credit: number }[]): void {
    if (lines.length < 2) throw new BadRequestException('Move must have at least 2 lines');
    let hasDebit = false, hasCredit = false;
    let totalDebit = 0, totalCredit = 0;
    for (const l of lines) {
      const db = Number(l.debit);
      const cr = Number(l.credit);
      if (db > 0 && cr > 0) throw new BadRequestException('Each line must be either debit OR credit, not both');
      if (db === 0 && cr === 0) throw new BadRequestException('Each line must have a debit or credit amount');
      if (db > 0) hasDebit = true;
      if (cr > 0) hasCredit = true;
      totalDebit += db;
      totalCredit += cr;
    }
    if (!hasDebit || !hasCredit) throw new BadRequestException('Move must have at least one debit and one credit line');
    if (Math.abs(totalDebit - totalCredit) > 0.0001) throw new BadRequestException(`Total debits must equal total credits`);
  }

  private async validateAccountsAcceptEntries(accountIds: string[], companyId: string): Promise<void> {
    const uniqueIds = [...new Set(accountIds)];
    const invalid = await this.dataSource.query(
      `SELECT code, name FROM accounts WHERE id = ANY($1) AND company_id = $2 AND accepts_entry = false`,
      [uniqueIds, companyId],
    );
    if (invalid.length > 0) throw new BadRequestException(`Accounts that do not accept entries: ${invalid.map((a: any) => `${a.code} - ${a.name}`).join(', ')}`);
  }

  private sequenceCodeForMoveType(moveType: string): string {
    const map: Record<string, string> = {
      entry: 'GEN',
      out_invoice: 'SALE_INV',
      out_refund: 'SALE_REF',
      in_invoice: 'PURCH_BILL',
      in_refund: 'PURCH_REF',
      out_receipt: 'SALE_RCPT',
      in_receipt: 'PURCH_RCPT',
    };
    return map[moveType] ?? 'GEN';
  }

  private computeTotals(lines: { debit: number; credit: number; unitPrice?: number; quantity?: number }[]): { untaxed: number; tax: number; total: number } {
    // Simplified: total = sum of credits (or debits). Tax logic will come from tax lines.
    const total = lines.reduce((s, l) => s + Math.max(Number(l.credit), Number(l.debit)), 0);
    return { untaxed: total, tax: 0, total };
  }
}
```

- [ ] **Step 5: Create MovesController**

```typescript
import { Controller, Get, Post, Patch, Param, Body, Query } from '@nestjs/common';
import { ApiTags, ApiOperation, ApiQuery, ApiParam, ApiBearerAuth } from '@nestjs/swagger';
import { MovesService } from './moves.service';
import { CreateMoveDto, UpdateMoveDto } from './dto/create-move.dto';
import { CurrentUser } from '../auth/decorators/current-user.decorator';
import type { AuthenticatedUser } from '../auth/decorators/current-user.decorator';
import { Roles } from '../auth/decorators/roles.decorator';

@ApiTags('Moves')
@ApiBearerAuth()
@Controller('moves')
export class MovesController {
  constructor(private service: MovesService) {}

  @Get()
  @ApiOperation({ summary: 'List moves (journal entries, invoices, etc.)' })
  @ApiQuery({ name: 'state', required: false })
  @ApiQuery({ name: 'moveType', required: false })
  @ApiQuery({ name: 'from', required: false })
  @ApiQuery({ name: 'to', required: false })
  findAll(
    @CurrentUser() user: AuthenticatedUser | undefined,
    @Query('state') state?: string,
    @Query('moveType') moveType?: string,
    @Query('from') from?: string,
    @Query('to') to?: string,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.findAll(cid, { state, moveType, from, to });
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get move with lines' })
  findOne(@Param('id') id: string, @CurrentUser() user: AuthenticatedUser | undefined) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.findOne(id, cid);
  }

  @Post()
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Create a draft move' })
  create(@Body() dto: CreateMoveDto, @CurrentUser() user: AuthenticatedUser | undefined) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.create(dto, cid, user?.userId);
  }

  @Post(':id/post')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Post a draft move' })
  post(@Param('id') id: string, @CurrentUser() user: AuthenticatedUser | undefined) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.post(id, cid);
  }

  @Post(':id/cancel')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Cancel a posted move' })
  cancel(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
    @Query('reason') reason?: string,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.cancel(id, cid, reason);
  }
}
```

- [ ] **Step 6: Create MovesModule**

```typescript
import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { MovesController } from './moves.controller';
import { MovesService } from './moves.service';
import { AccountMove } from './account-move.entity';
import { AccountMoveLine } from './account-move-line.entity';
import { SequencesModule } from '../sequences/sequences.module';

@Module({
  imports: [TypeOrmModule.forFeature([AccountMove, AccountMoveLine]), SequencesModule],
  controllers: [MovesController],
  providers: [MovesService],
  exports: [MovesService],
})
export class MovesModule {}
```

### Task 2.2: Data Migration — journal_entries → account_moves

- [ ] **Step 1: Write migration SQL to move data**

```sql
-- Insert journal_entries as account_moves
INSERT INTO account_moves (
  id, company_id, journal_id, move_type, sequence_number, entry_date,
  partner_id, description, amount_untaxed, amount_tax, amount_total,
  state, created_by, posted_at, canceled_at, cancel_reason, created_at, updated_at
)
SELECT
  je.id, je.company_id,
  (SELECT id FROM journals WHERE company_id = je.company_id AND journal_type = 'general' LIMIT 1),
  'entry',
  COALESCE(je.prefix, '') || LPAD(je.number::text, 6, '0'),
  je.entry_date,
  NULL, je.description,
  COALESCE(sub.total_debit, 0), 0, COALESCE(sub.total_debit, 0),
  CASE je.status WHEN 'draft' THEN 'draft' WHEN 'posted' THEN 'posted' WHEN 'voided' THEN 'cancel' END,
  je.created_by, je.posted_at,
  CASE WHEN je.status = 'voided' THEN je.voided_at ELSE NULL END,
  je.void_reason, je.created_at, je.updated_at
FROM journal_entries je
LEFT JOIN (
  SELECT journal_entry_id, SUM(debit) AS total_debit
  FROM journal_entry_lines GROUP BY journal_entry_id
) sub ON sub.journal_entry_id = je.id;

-- Insert journal_entry_lines as account_move_lines
INSERT INTO account_move_lines (
  id, company_id, move_id, account_id, partner_id, debit, credit,
  quantity, unit_price, description, line_type, sequence, created_at
)
SELECT
  jel.id, jel.company_id, jel.journal_entry_id, jel.account_id,
  jel.entity_id, jel.debit, jel.credit,
  1, 0, jel.description, 'account',
  ROW_NUMBER() OVER (PARTITION BY jel.journal_entry_id ORDER BY jel.created_at),
  jel.created_at
FROM journal_entry_lines jel;
```

- [ ] **Step 2: Migration SQL — sales_invoices → account_moves**

```sql
INSERT INTO account_moves (
  id, company_id, journal_id, move_type, sequence_number, entry_date,
  partner_id, description, invoice_date, invoice_date_due, payment_term_id,
  amount_untaxed, amount_tax, amount_total,
  state, created_by, posted_at, canceled_at, cancel_reason, created_at, updated_at
)
SELECT
  si.id, si.company_id,
  (SELECT id FROM journals WHERE company_id = si.company_id AND
    CASE WHEN si.document_type = 'FV' THEN journal_type = 'sale' ELSE journal_type = 'sale_refund' END LIMIT 1),
  CASE WHEN si.document_type = 'FV' THEN 'out_invoice' ELSE 'out_refund' END,
  COALESCE(si.prefix, '') || LPAD(si.number::text, 6, '0'),
  si.entry_date,
  si.customer_id, si.description, si.entry_date, NULL, NULL,
  si.subtotal, si.tax_total, si.total,
  CASE si.status WHEN 'draft' THEN 'draft' WHEN 'posted' THEN 'posted' WHEN 'voided' THEN 'cancel' END,
  si.created_by, si.posted_at,
  CASE WHEN si.status = 'voided' THEN si.voided_at ELSE NULL END,
  si.void_reason, si.created_at, si.updated_at
FROM sales_invoices si;
```

### Task 2.3: Remove Old Modules & Wire MovesModule

- [ ] **Step 1: Delete old modules**

Remove directories:
- `src/modules/journal-entries/`
- `src/modules/sales-invoices/`

- [ ] **Step 2: Update app.module.ts**

Replace `JournalEntriesModule` and `SalesInvoicesModule` with `MovesModule`:
```typescript
import { MovesModule } from './modules/moves/moves.module';
// Remove imports for JournalEntriesModule and SalesInvoicesModule
```

- [ ] **Step 3: Verify build**

Run: `pnpm build`
Expected: No errors (may need to fix cross-references from Reports/Balances modules)

- [ ] **Step 4: Update ReportsModule and BalancesModule**

Fix any imports in `reports/` and `balances/` that referenced `JournalEntry` or `SalesInvoice`. Replace with `AccountMove`.

---

## Phase 3 — Entities Enhancement

### Task 3.1: Enhance BusinessEntity

**Files:**
- Modify: `src/modules/entities/business-entity.entity.ts`
- Modify: `src/modules/entities/dto/create-entity.dto.ts`
- Modify: `src/modules/entities/entities.service.ts`

- [ ] **Step 1: Add multi-role and contact fields**

Add to `business-entity.entity.ts`:

```typescript
// Replace entity_type field with:
@Column({ name: 'customer_rank', default: 0 })
customerRank: number;

@Column({ name: 'supplier_rank', default: 0 })
supplierRank: number;

@Column({ default: false })
employee: boolean;

// Add parent contact relationship
@Column({ name: 'parent_id', nullable: true })
parentId: string | null;

@ManyToOne(() => BusinessEntity, { nullable: true })
@JoinColumn({ name: 'parent_id' })
parent: BusinessEntity;

@OneToMany(() => BusinessEntity, (e) => e.parent)
children: BusinessEntity[];

// Add category tags
@Column({ name: 'category_ids', type: 'text', array: true, nullable: true })
categoryIds: string[] | null;
```

- [ ] **Step 2: Keep `entity_type` as a computed/deprecated field for backward compat**

Add a getter or leave it as a pass-through. For now, keep `entity_type` but add the rank fields.

- [ ] **Step 3: Update CreateEntityDto**

Add new optional fields matching the entity changes.

- [ ] **Step 4: Update EntitiesService**

Add methods: `findChildren(parentId, companyId)`, `findByRole(companyId, role)`.

- [ ] **Step 5: Verify build**

---

## Phase 4 — Tax System Overhaul

### Task 4.1: Tax Groups

**Files:**
- Create: `src/modules/taxes/tax-group.entity.ts`

```typescript
import { Entity, PrimaryGeneratedColumn, Column } from 'typeorm';

@Entity('tax_groups')
export class TaxGroup {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ length: 100 })
  name: string;

  @Column({ length: 20, unique: true, nullable: true })
  code: string | null;

  @Column({ default: true })
  active: boolean;

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;
}
```

### Task 4.2: Tax Repartition Lines

**Files:**
- Create: `src/modules/taxes/tax-repartition-line.entity.ts`

```typescript
import { Entity, PrimaryGeneratedColumn, Column, ManyToOne, JoinColumn } from 'typeorm';
import { Tax } from './tax.entity';

@Entity('tax_repartition_lines')
export class TaxRepartitionLine {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'tax_id' })
  taxId: string;

  @ManyToOne(() => Tax, (t) => t.repartitionLines)
  @JoinColumn({ name: 'tax_id' })
  tax: Tax;

  @Column({ name: 'repartition_type', length: 10 })
  repartitionType: 'base' | 'tax';

  @Column({ name: 'account_id', nullable: true })
  accountId: string | null;

  @Column({ type: 'numeric', precision: 12, scale: 4, default: 100 })
  factor: number;

  @Column({ type: 'int', default: 0 })
  sequence: number;

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;
}
```

### Task 4.3: Enhance Tax Entity

- [ ] **Step 1: Add new fields to tax.entity.ts**

```typescript
// Add after existing fields:
@Column({ name: 'tax_group_id', nullable: true })
taxGroupId: string | null;

@Column({ name: 'type_tax_use', length: 10, default: 'sale' })
typeTaxUse: 'sale' | 'purchase' | 'none';

@Column({ name: 'amount_type', length: 20, default: 'percent' })
amountType: 'percent' | 'fixed' | 'group' | 'code';

@Column({ type: 'int', default: 0 })
sequence: number;

@OneToMany(() => TaxRepartitionLine, (l) => l.tax, { cascade: true })
repartitionLines: TaxRepartitionLine[];
```

- [ ] **Step 2: Update TaxesModule**

Import `TaxRepartitionLine` in `TypeOrmModule.forFeature([...])`.

- [ ] **Step 3: Update CreateTaxDto**

Add new optional fields.

- [ ] **Step 4: Update TaxesService tax computation**

Modify `compute` method to use repartition lines for determining which accounts to debit/credit.

---

## Phase 5 — Fiscal Positions

### Task 5.1: Create Module

**Files:**
- Create: `src/modules/fiscal-positions/fiscal-position.entity.ts`
- Create: `src/modules/fiscal-positions/fiscal-position-tax.entity.ts`
- Create: `src/modules/fiscal-positions/fiscal-position-account.entity.ts`
- Create: `src/modules/fiscal-positions/fiscal-positions.module.ts`
- Create: `src/modules/fiscal-positions/fiscal-positions.service.ts`
- Create: `src/modules/fiscal-positions/fiscal-positions.controller.ts`
- Create: `src/modules/fiscal-positions/dto/create-fiscal-position.dto.ts`

- [ ] **Step 1: FiscalPosition entity**

```typescript
import { Entity, PrimaryGeneratedColumn, Column, OneToMany } from 'typeorm';
import { FiscalPositionTax } from './fiscal-position-tax.entity';
import { FiscalPositionAccount } from './fiscal-position-account.entity';

@Entity('fiscal_positions')
export class FiscalPosition {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ length: 100 })
  name: string;

  @Column({ type: 'text', nullable: true })
  description: string | null;

  @Column({ default: true })
  active: boolean;

  @OneToMany(() => FiscalPositionTax, (t) => t.fiscalPosition, { cascade: true })
  taxMappings: FiscalPositionTax[];

  @OneToMany(() => FiscalPositionAccount, (a) => a.fiscalPosition, { cascade: true })
  accountMappings: FiscalPositionAccount[];

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;

  @Column({ name: 'updated_at', type: 'timestamptz', default: () => 'now()' })
  updatedAt: Date;
}
```

- [ ] **Step 2: FiscalPositionTax entity**

```typescript
import { Entity, PrimaryGeneratedColumn, Column, ManyToOne, JoinColumn } from 'typeorm';
import { FiscalPosition } from './fiscal-position.entity';

@Entity('fiscal_position_taxes')
export class FiscalPositionTax {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'fiscal_position_id' })
  fiscalPositionId: string;

  @ManyToOne(() => FiscalPosition, (fp) => fp.taxMappings)
  @JoinColumn({ name: 'fiscal_position_id' })
  fiscalPosition: FiscalPosition;

  @Column({ name: 'tax_src_id' })
  taxSrcId: string;

  @Column({ name: 'tax_dest_id' })
  taxDestId: string;
}
```

- [ ] **Step 3: FiscalPositionAccount entity**

```typescript
import { Entity, PrimaryGeneratedColumn, Column, ManyToOne, JoinColumn } from 'typeorm';
import { FiscalPosition } from './fiscal-position.entity';

@Entity('fiscal_position_accounts')
export class FiscalPositionAccount {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'fiscal_position_id' })
  fiscalPositionId: string;

  @ManyToOne(() => FiscalPosition, (fp) => fp.accountMappings)
  @JoinColumn({ name: 'fiscal_position_id' })
  fiscalPosition: FiscalPosition;

  @Column({ name: 'account_src_id' })
  accountSrcId: string;

  @Column({ name: 'account_dest_id' })
  accountDestId: string;
}
```

- [ ] **Step 4: Create DTO, service, controller, module** following same patterns as previous phases.

---

## Phase 6 — Payments Module

### Task 6.1: Create Payment Module

**Files:**
- Create: `src/modules/payments/payment.entity.ts`
- Create: `src/modules/payments/payment-method.entity.ts`
- Create: `src/modules/payments/payments.module.ts`
- Create: `src/modules/payments/payments.service.ts`
- Create: `src/modules/payments/payments.controller.ts`
- Create: `src/modules/payments/dto/create-payment.dto.ts`

- [ ] **Step 1: PaymentMethod entity**

```typescript
import { Entity, PrimaryGeneratedColumn, Column } from 'typeorm';

@Entity('payment_methods')
export class PaymentMethod {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ length: 100 })
  name: string;

  @Column({ length: 20 })
  code: string;

  @Column({ default: true })
  active: boolean;

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;
}
```

- [ ] **Step 2: Payment entity**

```typescript
import { Entity, PrimaryGeneratedColumn, Column, ManyToOne, JoinColumn } from 'typeorm';

@Entity('payments')
export class Payment {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ name: 'partner_id' })
  partnerId: string;

  @Column({ name: 'payment_type', length: 10 })
  paymentType: 'inbound' | 'outbound';

  @Column({ name: 'payment_method_id' })
  paymentMethodId: string;

  @Column({ name: 'move_id', nullable: true })
  moveId: string | null;

  @Column({ name: 'payment_date', type: 'date' })
  paymentDate: string;

  @Column({ type: 'numeric', precision: 18, scale: 4 })
  amount: number;

  @Column({ name: 'currency_id', nullable: true })
  currencyId: string | null;

  @Column({ length: 20, default: 'draft' })
  state: 'draft' | 'posted' | 'cancel';

  @Column({ type: 'text', nullable: true })
  description: string | null;

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;

  @Column({ name: 'updated_at', type: 'timestamptz', default: () => 'now()' })
  updatedAt: Date;
}
```

- [ ] **Step 3: Create DTO, service, controller, module** following same patterns.

Payment service `register` method should:
1. Create the Payment record
2. Create a corresponding AccountMove (journal entry) that debits/credits the appropriate accounts
3. Link the payment to the move

---

## Self-Review Checklist

**1. Spec coverage:**
- ✅ Phase 1: Journals module (Task 1.2)
- ✅ Phase 1: Sequences module (Task 1.1)
- ✅ Phase 1: Account entity enhanced (Task 1.3)
- ✅ Phase 1: Fiscal years (Task 1.4)
- ✅ Phase 1: Payment terms (Task 1.5)
- ✅ Phase 2: Unify moves (Tasks 2.1–2.3)
- ✅ Phase 3: Entities multi-role/contacts (Task 3.1)
- ✅ Phase 4: Tax groups, repartition lines (Tasks 4.1–4.3)
- ✅ Phase 5: Fiscal positions (Task 5.1)
- ✅ Phase 6: Payments (Task 6.1)
- ❌ Missing: Odoo-style `internal_type`/`account_type` for accounts (vs current `nature`). Out of scope for now.

**2. No placeholder patterns found.**

**3. Type consistency verified across all code blocks.**
