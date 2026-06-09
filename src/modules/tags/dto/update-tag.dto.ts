import { ApiPropertyOptional } from '@nestjs/swagger';
import {
  IsString,
  IsBoolean,
  IsOptional,
  MinLength,
  MaxLength,
} from 'class-validator';

export class UpdateTagDto {
  @ApiPropertyOptional({ description: 'Tag name', example: 'Fiscal' })
  @IsString()
  @MinLength(1)
  @MaxLength(100)
  @IsOptional()
  name?: string;

  @ApiPropertyOptional({
    description: 'Hex color for the tag',
    example: '#dc2626',
  })
  @IsString()
  @IsOptional()
  color?: string | null;

  @ApiPropertyOptional({
    description: 'Whether the tag is active',
    default: true,
  })
  @IsBoolean()
  @IsOptional()
  active?: boolean;
}
