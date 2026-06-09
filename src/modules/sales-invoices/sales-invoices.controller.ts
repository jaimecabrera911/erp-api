import {
  Controller,
  Get,
  Post,
  Patch,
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
import { SalesInvoicesService } from './sales-invoices.service';
import { CreateInvoiceDto } from './dto/create-invoice.dto';
import { UpdateInvoiceDto } from './dto/update-invoice.dto';
import { CurrentUser } from '../auth/decorators/current-user.decorator';
import type { AuthenticatedUser } from '../auth/decorators/current-user.decorator';
import { Roles } from '../auth/decorators/roles.decorator';

@ApiTags('Sales Invoices')
@ApiBearerAuth()
@Controller('sales-invoices')
export class SalesInvoicesController {
  constructor(private service: SalesInvoicesService) {}

  @Get()
  @ApiOperation({ summary: 'List all sales invoices and credit notes' })
  findAll(@CurrentUser() user: AuthenticatedUser | undefined) {
    const cid = user?.companyId ?? this.service.getCompanyId();
    return this.service.findAll(cid);
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get invoice by ID' })
  findOne(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getCompanyId();
    return this.service.findOne(id, cid);
  }

  @Post()
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Create a sales invoice or credit note (draft)' })
  create(
    @Body() dto: CreateInvoiceDto,
    @CurrentUser() user: AuthenticatedUser,
  ) {
    return this.service.create(dto, user.userId, user.companyId);
  }

  @Patch(':id')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Update a draft invoice' })
  update(
    @Param('id') id: string,
    @Body() dto: UpdateInvoiceDto,
    @CurrentUser() user: AuthenticatedUser,
  ) {
    return this.service.update(id, dto, user.companyId);
  }

  @Post(':id/post')
  @Roles('accountant', 'admin')
  @ApiOperation({
    summary: 'Post (contabilizar) a draft invoice, creates journal entry',
  })
  post(@Param('id') id: string, @CurrentUser() user: AuthenticatedUser) {
    return this.service.post(id, user.companyId);
  }

  @Post(':id/void')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Void a posted invoice' })
  @ApiQuery({ name: 'reason', required: true })
  void(
    @Param('id') id: string,
    @Query('reason') reason: string,
    @CurrentUser() user: AuthenticatedUser,
  ) {
    return this.service.void(id, reason, user.companyId);
  }
}
