import { PartialType, OmitType } from '@nestjs/swagger';
import { CreateEntityDto } from './create-entity.dto';

export class UpdateEntityDto extends PartialType(
  OmitType(CreateEntityDto, ['entityType'] as const),
) {}
