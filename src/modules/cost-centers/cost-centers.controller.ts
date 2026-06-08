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
  ApiParam,
} from '@nestjs/swagger';
import { CostCentersService } from './cost-centers.service';
import { CreateCostCenterDto } from './dto/create-cost-center.dto';
import { UpdateCostCenterDto } from './dto/update-cost-center.dto';
import {
  CurrentUser,
  type AuthenticatedUser,
} from '../auth/decorators/current-user.decorator';
import { Roles } from '../auth/decorators/roles.decorator';

@ApiTags('Cost Centers')
@ApiBearerAuth()
@Controller('cost-centers')
export class CostCentersController {
  constructor(private service: CostCentersService) {}

  @Get()
  @ApiOperation({ summary: 'List cost centers' })
  @ApiQuery({
    name: 'active',
    required: false,
    description: 'Filter by active status',
  })
  findAll(
    @CurrentUser() user: AuthenticatedUser | undefined,
    @Query('active') active?: string,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    const activeOnly = active !== undefined ? active === 'true' : undefined;
    return this.service.findAll(cid, activeOnly);
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get cost center by ID' })
  @ApiParam({ name: 'id', description: 'Cost center UUID' })
  findOne(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.findOne(id, cid);
  }

  @Post()
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Create a new cost center' })
  create(
    @Body() dto: CreateCostCenterDto,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.create(dto, cid);
  }

  @Patch(':id')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Update a cost center' })
  @ApiParam({ name: 'id', description: 'Cost center UUID' })
  update(
    @Param('id') id: string,
    @Body() dto: UpdateCostCenterDto,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.update(id, dto, cid);
  }

  @Delete(':id')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Delete a cost center' })
  @ApiParam({ name: 'id', description: 'Cost center UUID' })
  remove(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.remove(id, cid);
  }
}
