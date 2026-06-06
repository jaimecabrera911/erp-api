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
}
