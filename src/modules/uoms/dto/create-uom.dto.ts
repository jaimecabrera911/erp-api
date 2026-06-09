import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import {
  IsString,
  IsNumber,
  IsBoolean,
  IsOptional,
  IsIn,
  Length,
  Min,
} from 'class-validator';

export class CreateUomDto {
  @ApiProperty({ description: 'UoM code', example: 'KG' })
  @IsString()
  @Length(1, 20)
  code: string;

  @ApiProperty({ description: 'UoM name', example: 'Kilogram' })
  @IsString()
  @Length(1, 100)
  name: string;

  @ApiPropertyOptional({ description: 'UoM category', default: 'unit' })
  @IsString()
  @IsIn(['unit', 'weight', 'volume', 'length', 'time'])
  @IsOptional()
  category?: string;

  @ApiPropertyOptional({ description: 'Conversion factor', default: 1 })
  @IsNumber()
  @Min(0)
  @IsOptional()
  factor?: number;

  @ApiPropertyOptional({ description: 'UoM type', default: 'reference' })
  @IsString()
  @IsIn(['reference', 'bigger', 'smaller'])
  @IsOptional()
  uomType?: string;

  @ApiPropertyOptional({ description: 'Rounding precision', default: 0.01 })
  @IsNumber()
  @Min(0)
  @IsOptional()
  rounding?: number;

  @ApiPropertyOptional({ description: 'Active', default: true })
  @IsBoolean()
  @IsOptional()
  active?: boolean;
}
