import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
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

export class CreateTaxDto {
  @ApiProperty({ description: 'Tax name', example: 'IVA 19%' })
  @IsString()
  name: string;

  @ApiProperty({ description: 'Tax code', example: 'IVA19' })
  @IsString()
  code: string;

  @ApiProperty({
    description: 'Tax type',
    enum: ['iva', 'retefuente', 'ica', 'reteiva', 'reteica'],
  })
  @IsString()
  @IsIn(['iva', 'retefuente', 'ica', 'reteiva', 'reteica'])
  taxType: string;

  @ApiProperty({ description: 'Tax rate percentage', example: 19.0 })
  @IsNumber()
  @Min(0)
  @Max(100)
  rate: number;

  @ApiProperty({ description: 'Tax account UUID (e.g., 2408 for IVA payable)' })
  @IsUUID()
  accountId: string;

  @ApiPropertyOptional({
    description: 'Advance/withholding account UUID (e.g., 1355 for anticipos)',
  })
  @IsUUID()
  @IsOptional()
  advanceAccountId?: string;

  @ApiPropertyOptional({
    description: 'Purchase tax account UUID (e.g., 1355 for IVA descontable)',
  })
  @IsUUID()
  @IsOptional()
  purchaseAccountId?: string;

  @ApiPropertyOptional({ description: 'Is a withholding tax', default: false })
  @IsBoolean()
  @IsOptional()
  isWithholding?: boolean;

  @ApiPropertyOptional({ description: 'Active', default: true })
  @IsBoolean()
  @IsOptional()
  active?: boolean;
}
