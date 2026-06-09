import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import {
  IsString,
  IsInt,
  IsIn,
  IsBoolean,
  IsOptional,
  IsUUID,
  Min,
  Max,
  Length,
  IsArray,
  ArrayMaxSize,
} from 'class-validator';

export class CreateAccountDto {
  @ApiProperty({ description: 'Account code (e.g. 1105)', maxLength: 20 })
  @IsString()
  @Length(1, 20)
  code: string;

  @ApiProperty({ description: 'Account name', maxLength: 200 })
  @IsString()
  @Length(1, 200)
  name: string;

  @ApiProperty({ description: 'Hierarchy level (1-8)', minimum: 1, maximum: 8 })
  @IsInt()
  @Min(1)
  @Max(8)
  level: number;

  @ApiPropertyOptional({ description: 'Parent account UUID' })
  @IsUUID()
  @IsOptional()
  parentAccountId?: string;

  @ApiProperty({ enum: ['debit', 'credit'], description: 'Account nature' })
  @IsString()
  @IsIn(['debit', 'credit'])
  nature: 'debit' | 'credit';

  @ApiPropertyOptional({
    description: 'Whether the account accepts journal entries',
    default: false,
  })
  @IsBoolean()
  @IsOptional()
  acceptsEntry?: boolean;

  @ApiPropertyOptional({
    description: 'Whether the account is active',
    default: true,
  })
  @IsBoolean()
  @IsOptional()
  active?: boolean;

  @ApiPropertyOptional({ description: 'Account type UUID' })
  @IsUUID()
  @IsOptional()
  accountTypeId?: string | null;

  @ApiPropertyOptional({ description: 'Whether the account can be reconciled' })
  @IsBoolean()
  @IsOptional()
  reconcile?: boolean;

  @ApiPropertyOptional({ description: 'Internal notes/description' })
  @IsString()
  @IsOptional()
  description?: string | null;

  @ApiPropertyOptional({ description: 'Specific currency for this account' })
  @IsString()
  @IsOptional()
  currency?: string | null;

  @ApiPropertyOptional({
    description: 'Tag UUIDs to associate with this account',
    type: [String],
  })
  @IsArray()
  @IsUUID('4', { each: true })
  @ArrayMaxSize(50)
  @IsOptional()
  tagIds?: string[];
}
