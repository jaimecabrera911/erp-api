import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import {
  IsString,
  IsBoolean,
  IsOptional,
  IsUUID,
  Length,
} from 'class-validator';

export class CreateProductCategoryDto {
  @ApiProperty({ description: 'Category code', example: 'CAT-001' })
  @IsString()
  @Length(1, 20)
  code: string;

  @ApiProperty({ description: 'Category name', example: 'Electronics' })
  @IsString()
  @Length(1, 200)
  name: string;

  @ApiPropertyOptional({ description: 'Category description' })
  @IsString()
  @IsOptional()
  description?: string;

  @ApiPropertyOptional({ description: 'Parent category UUID' })
  @IsUUID()
  @IsOptional()
  parentId?: string;

  @ApiPropertyOptional({ description: 'Active', default: true })
  @IsBoolean()
  @IsOptional()
  active?: boolean;

  @ApiPropertyOptional({ description: 'Income account UUID' })
  @IsUUID()
  @IsOptional()
  incomeAccountId?: string;

  @ApiPropertyOptional({ description: 'Expense/cost account UUID' })
  @IsUUID()
  @IsOptional()
  expenseAccountId?: string;
}
