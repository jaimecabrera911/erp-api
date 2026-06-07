import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import {
  IsString,
  IsNumber,
  IsDateString,
  IsOptional,
  IsUUID,
  Min,
  ValidateNested,
  ArrayMinSize,
  IsArray,
  IsIn,
} from 'class-validator';
import { Type } from 'class-transformer';

export class JournalEntryLineDto {
  @ApiProperty({ description: 'Account UUID' })
  @IsUUID()
  accountId: string;

  @ApiProperty({ description: 'Entity UUID (customer, supplier, etc.)' })
  @IsUUID()
  entityId: string;

  @ApiPropertyOptional({ description: 'Cost center UUID' })
  @IsUUID()
  @IsOptional()
  costCenterId?: string;

  @ApiProperty({ description: 'Debit amount', default: 0 })
  @IsNumber()
  @Min(0)
  debit: number;

  @ApiProperty({ description: 'Credit amount', default: 0 })
  @IsNumber()
  @Min(0)
  credit: number;

  @ApiPropertyOptional({ description: 'Line description' })
  @IsString()
  @IsOptional()
  description?: string;
}

export class CreateJournalEntryDto {
  @ApiProperty({ description: 'Entry date (YYYY-MM-DD)' })
  @IsDateString()
  entryDate: string;

  @ApiProperty({ description: 'Journal entry description' })
  @IsString()
  description: string;

  @ApiPropertyOptional({
    description: 'Document type prefix',
    default: 'JE',
  })
  @IsString()
  @IsOptional()
  documentType?: string;

  @ApiPropertyOptional({ description: 'Document prefix', default: '' })
  @IsString()
  @IsOptional()
  prefix?: string;

  @ApiProperty({
    description: 'Entry lines (at least 2, sum of debits = sum of credits)',
    type: [JournalEntryLineDto],
  })
  @IsArray()
  @ArrayMinSize(2)
  @ValidateNested({ each: true })
  @Type(() => JournalEntryLineDto)
  lines: JournalEntryLineDto[];
}

export class UpdateJournalEntryDto {
  @ApiPropertyOptional({ description: 'Entry date (YYYY-MM-DD)' })
  @IsDateString()
  @IsOptional()
  entryDate?: string;

  @ApiPropertyOptional({ description: 'Journal entry description' })
  @IsString()
  @IsOptional()
  description?: string;

  @ApiProperty({
    description: 'Updated entry lines',
    type: [JournalEntryLineDto],
  })
  @IsArray()
  @ArrayMinSize(2)
  @ValidateNested({ each: true })
  @Type(() => JournalEntryLineDto)
  @IsOptional()
  lines?: JournalEntryLineDto[];
}
