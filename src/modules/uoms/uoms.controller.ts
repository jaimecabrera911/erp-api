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
  ApiBearerAuth,
  ApiQuery,
} from '@nestjs/swagger';
import { UomsService } from './uoms.service';
import { CreateUomDto } from './dto/create-uom.dto';
import { UpdateUomDto } from './dto/update-uom.dto';
import {
  CurrentUser,
  type AuthenticatedUser,
} from '../auth/decorators/current-user.decorator';
import { Roles } from '../auth/decorators/roles.decorator';

@ApiTags('Units of Measure')
@ApiBearerAuth()
@Controller('uoms')
export class UomsController {
  constructor(private service: UomsService) {}

  @Get()
  @ApiOperation({ summary: 'List units of measure' })
  @ApiQuery({
    name: 'category',
    required: false,
    description: 'Filter by category (unit, weight, volume, length, time)',
  })
  findAll(
    @CurrentUser() user: AuthenticatedUser | undefined,
    @Query('category') category?: string,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.findAll(cid, category);
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get UoM by ID' })
  findOne(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.findOne(id, cid);
  }

  @Post()
  @Roles('admin')
  @ApiOperation({ summary: 'Create a new unit of measure' })
  create(@Body() dto: CreateUomDto, @CurrentUser() user: AuthenticatedUser) {
    return this.service.create(dto, user.companyId);
  }

  @Patch(':id')
  @Roles('admin')
  @ApiOperation({ summary: 'Update a unit of measure' })
  update(
    @Param('id') id: string,
    @Body() dto: UpdateUomDto,
    @CurrentUser() user: AuthenticatedUser,
  ) {
    return this.service.update(id, dto, user.companyId);
  }

  @Delete(':id')
  @Roles('admin')
  @ApiOperation({ summary: 'Delete a unit of measure' })
  remove(@Param('id') id: string, @CurrentUser() user: AuthenticatedUser) {
    return this.service.remove(id, user.companyId);
  }
}
