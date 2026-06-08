import { Controller, Get, Post, Param, Query } from '@nestjs/common';
import {
  ApiTags,
  ApiOperation,
  ApiBearerAuth,
  ApiQuery,
} from '@nestjs/swagger';
import { BalancesService } from './balances.service';
import {
  CurrentUser,
  type AuthenticatedUser,
} from '../auth/decorators/current-user.decorator';

@ApiTags('Balances')
@ApiBearerAuth()
@Controller('balances')
export class BalancesController {
  constructor(private service: BalancesService) {}

  @Get()
  @ApiOperation({
    summary: 'List balances',
    description: 'Filtered by year, month, or account',
  })
  @ApiQuery({ name: 'year', required: false, description: 'Filter by year' })
  @ApiQuery({
    name: 'month',
    required: false,
    description: 'Filter by month (1-12)',
  })
  @ApiQuery({
    name: 'account_id',
    required: false,
    description: 'Filter by account UUID',
  })
  findAll(
    @CurrentUser() user: AuthenticatedUser | undefined,
    @Query('year') year?: string,
    @Query('month') month?: string,
    @Query('account_id') accountId?: string,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.findAll(cid, {
      year: year ? parseInt(year, 10) : undefined,
      month: month ? parseInt(month, 10) : undefined,
      accountId,
    });
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get balance record by ID' })
  findOne(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.findOne(id, cid);
  }

  @Post('recalculate')
  @ApiOperation({ summary: 'Recalculate balances from posted journal entries' })
  @ApiQuery({
    name: 'year',
    required: false,
    description: 'Year (default: current)',
  })
  @ApiQuery({
    name: 'month',
    required: false,
    description: 'Month 1-12 (default: current)',
  })
  recalculate(
    @CurrentUser() user: AuthenticatedUser | undefined,
    @Query('year') year?: string,
    @Query('month') month?: string,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.recalculate(
      cid,
      year ? parseInt(year, 10) : undefined,
      month ? parseInt(month, 10) : undefined,
    );
  }
}
