import { PartialType } from '@nestjs/mapped-types';
import { ApiPropertyOptional } from '@nestjs/swagger';
import { CreateAccountDto } from './create-account.dto';

export class UpdateAccountDto extends PartialType(CreateAccountDto) {
  @ApiPropertyOptional()
  declare code?: string;

  @ApiPropertyOptional()
  declare name?: string;

  @ApiPropertyOptional()
  declare level?: number;

  @ApiPropertyOptional()
  declare parentAccountId?: string;

  @ApiPropertyOptional()
  declare nature?: 'debit' | 'credit';

  @ApiPropertyOptional()
  declare acceptsEntry?: boolean;

  @ApiPropertyOptional()
  declare active?: boolean;

  @ApiPropertyOptional()
  declare accountTypeId?: string | null;

  @ApiPropertyOptional()
  declare reconcile?: boolean;

  @ApiPropertyOptional({ type: String, nullable: true })
  declare description?: string | null;

  @ApiPropertyOptional()
  declare currency?: string | null;

  @ApiPropertyOptional({ type: [String] })
  declare tagIds?: string[];
}
