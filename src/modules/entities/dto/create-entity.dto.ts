import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import {
  IsString,
  IsIn,
  IsBoolean,
  IsOptional,
  Length,
  IsUUID,
} from 'class-validator';

export class CreateEntityDto {
  @ApiProperty({ enum: ['customer', 'supplier', 'employee', 'bank', 'other'] })
  @IsString()
  @IsIn(['customer', 'supplier', 'employee', 'bank', 'other'])
  entityType: 'customer' | 'supplier' | 'employee' | 'bank' | 'other';

  @ApiProperty({ enum: ['NIT', 'CC', 'CE', 'PP', 'NIT_EXT'], default: 'NIT' })
  @IsString()
  @IsIn(['NIT', 'CC', 'CE', 'PP', 'NIT_EXT'])
  @IsOptional()
  documentType?: string;

  @ApiProperty({ description: 'Document number (NIT/CC/CE/PP)' })
  @IsString()
  @Length(1, 30)
  documentNumber: string;

  @ApiProperty({ description: 'Full business name or full name' })
  @IsString()
  @Length(1, 300)
  businessName: string;

  @ApiPropertyOptional()
  @IsString()
  @IsOptional()
  tradeName?: string;

  @ApiPropertyOptional()
  @IsString()
  @IsOptional()
  address?: string;

  @ApiPropertyOptional()
  @IsString()
  @IsOptional()
  phone?: string;

  @ApiPropertyOptional()
  @IsString()
  @IsOptional()
  email?: string;

  @ApiPropertyOptional()
  @IsString()
  @IsOptional()
  contactPerson?: string;

  @ApiPropertyOptional()
  @IsString()
  @IsOptional()
  city?: string;

  @ApiPropertyOptional({
    description: 'Tax regime (Común, Simplificado, etc.)',
  })
  @IsString()
  @IsOptional()
  taxRegime?: string;

  @ApiPropertyOptional({ default: false })
  @IsBoolean()
  @IsOptional()
  retentionAgent?: boolean;

  @ApiPropertyOptional({ default: false })
  @IsBoolean()
  @IsOptional()
  greatContributor?: boolean;

  @ApiPropertyOptional({ default: false })
  @IsBoolean()
  @IsOptional()
  selfRetaining?: boolean;

  @ApiPropertyOptional({ description: 'Default accounts receivable account' })
  @IsUUID()
  @IsOptional()
  receivablesAccountId?: string | null;

  @ApiPropertyOptional({ description: 'Default accounts payable account' })
  @IsUUID()
  @IsOptional()
  payablesAccountId?: string | null;
}
