import { ApiPropertyOptional } from '@nestjs/swagger';
import {
  IsString,
  IsBoolean,
  IsOptional,
  MinLength,
  MaxLength,
} from 'class-validator';

export class UpdateCostCenterDto {
  @ApiPropertyOptional({ description: 'Cost center code', example: 'CC-ADMIN' })
  @IsString()
  @MinLength(1)
  @MaxLength(20)
  @IsOptional()
  code?: string;

  @ApiPropertyOptional({
    description: 'Cost center name',
    example: 'Administración',
  })
  @IsString()
  @MinLength(1)
  @MaxLength(200)
  @IsOptional()
  name?: string;

  @ApiPropertyOptional({ description: 'Description' })
  @IsString()
  @IsOptional()
  description?: string;

  @ApiPropertyOptional({
    description: 'Whether the cost center is active',
    default: true,
  })
  @IsBoolean()
  @IsOptional()
  active?: boolean;
}
