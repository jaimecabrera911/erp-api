import { ApiPropertyOptional } from '@nestjs/swagger';
import {
  IsString,
  IsNumber,
  IsBoolean,
  IsUUID,
  IsOptional,
  IsIn,
  Min,
  Max,
} from 'class-validator';

export class UpdateTaxDto {
  @ApiPropertyOptional({ description: 'Tax name', example: 'IVA 19%' })
  @IsString()
  @IsOptional()
  name?: string;

  @ApiPropertyOptional({ description: 'Tax code', example: 'IVA19' })
  @IsString()
  @IsOptional()
  code?: string;

  @ApiPropertyOptional({
    description: 'Tax type',
    enum: ['iva', 'retefuente', 'ica', 'reteiva', 'reteica'],
  })
  @IsString()
  @IsIn(['iva', 'retefuente', 'ica', 'reteiva', 'reteica'])
  @IsOptional()
  taxType?: string;

  @ApiPropertyOptional({ description: 'Tax rate percentage', example: 19.0 })
  @IsNumber()
  @Min(0)
  @Max(100)
  @IsOptional()
  rate?: number;

  @ApiPropertyOptional({ description: 'Tax account UUID' })
  @IsUUID()
  @IsOptional()
  accountId?: string;

  @ApiPropertyOptional({ description: 'Advance/withholding account UUID' })
  @IsUUID()
  @IsOptional()
  advanceAccountId?: string;

  @ApiPropertyOptional({ description: 'Purchase tax account UUID' })
  @IsUUID()
  @IsOptional()
  purchaseAccountId?: string;

  @ApiPropertyOptional({ description: 'Is a withholding tax' })
  @IsBoolean()
  @IsOptional()
  isWithholding?: boolean;

  @ApiPropertyOptional({ description: 'Active' })
  @IsBoolean()
  @IsOptional()
  active?: boolean;
}
