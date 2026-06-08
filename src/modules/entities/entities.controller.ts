import {
  Controller,
  Get,
  Post,
  Patch,
  Delete,
  Param,
  Body,
  Query,
} from '@nestjs/common';
import {
  ApiTags,
  ApiOperation,
  ApiQuery,
  ApiParam,
  ApiBearerAuth,
} from '@nestjs/swagger';
import { EntitiesService } from './entities.service';
import { CreateEntityDto } from './dto/create-entity.dto';
import { UpdateEntityDto } from './dto/update-entity.dto';
import { CurrentUser } from '../auth/decorators/current-user.decorator';
import type { AuthenticatedUser } from '../auth/decorators/current-user.decorator';
import { Roles } from '../auth/decorators/roles.decorator';

@ApiTags('Entities')
@ApiBearerAuth()
@Controller('entities')
export class EntitiesController {
  constructor(private service: EntitiesService) {}

  @Get()
  @ApiOperation({ summary: 'List entities' })
  @ApiQuery({
    name: 'type',
    required: false,
    description: 'Filter by entity type',
  })
  @ApiQuery({
    name: 'search',
    required: false,
    description: 'Search by name, document, or email',
  })
  findAll(
    @CurrentUser() user: AuthenticatedUser | undefined,
    @Query('type') entityType?: string,
    @Query('search') search?: string,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.findAll(cid, entityType, search);
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get entity by ID' })
  @ApiParam({ name: 'id' })
  findOne(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.findOne(id, cid);
  }

  @Get('document/:type/:number')
  @ApiOperation({ summary: 'Find entity by document type and number' })
  findByDocument(
    @Param('type') documentType: string,
    @Param('number') documentNumber: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.findByDocument(documentType, documentNumber, cid);
  }

  @Post()
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Create a new entity' })
  create(
    @Body() dto: CreateEntityDto,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.create(dto, cid);
  }

  @Patch(':id')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Update an entity' })
  @ApiParam({ name: 'id' })
  update(
    @Param('id') id: string,
    @Body() dto: UpdateEntityDto,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.update(id, dto, cid);
  }

  @Delete(':id')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Delete an entity' })
  @ApiParam({ name: 'id' })
  remove(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.remove(id, cid);
  }
}
