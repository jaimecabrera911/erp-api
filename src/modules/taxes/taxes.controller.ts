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
import { TaxesService } from './taxes.service';
import { CreateTaxDto } from './dto/create-tax.dto';
import { UpdateTaxDto } from './dto/update-tax.dto';
import { ComputeTaxLinesDto } from './dto/compute-tax-lines.dto';
import {
  CurrentUser,
  type AuthenticatedUser,
} from '../auth/decorators/current-user.decorator';
import { Roles } from '../auth/decorators/roles.decorator';

@ApiTags('Taxes')
@ApiBearerAuth()
@Controller('taxes')
export class TaxesController {
  constructor(private service: TaxesService) {}

  @Get()
  @ApiOperation({ summary: 'List taxes' })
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
  @ApiOperation({ summary: 'Get tax by ID' })
  findOne(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.findOne(id, cid);
  }

  @Post()
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Create a new tax' })
  create(
    @Body() dto: CreateTaxDto,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.create(dto, cid);
  }

  @Patch(':id')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Update a tax' })
  update(
    @Param('id') id: string,
    @Body() dto: UpdateTaxDto,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.update(id, dto, cid);
  }

  @Delete(':id')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Delete a tax' })
  remove(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.remove(id, cid);
  }

  @Post('compute-lines')
  @ApiOperation({
    summary: 'Compute expanded journal lines with tax auto-generation',
  })
  computeLines(
    @Body() dto: ComputeTaxLinesDto,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.computeLines(dto, cid);
  }
}
