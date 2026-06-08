import { Controller, Get, Query } from '@nestjs/common';
import {
  ApiTags,
  ApiOperation,
  ApiQuery,
  ApiBearerAuth,
} from '@nestjs/swagger';
import { ReportsService } from './reports.service';
import {
  CurrentUser,
  type AuthenticatedUser,
} from '../auth/decorators/current-user.decorator';

@ApiTags('Reports')
@ApiBearerAuth()
@Controller('reports')
export class ReportsController {
  constructor(private service: ReportsService) {}

  @Get('trial-balance')
  @ApiOperation({ summary: 'Trial balance (Balanza de comprobación)' })
  @ApiQuery({ name: 'year', required: true, description: 'Year' })
  @ApiQuery({ name: 'month', required: true, description: 'Month (1-12)' })
  @ApiQuery({
    name: 'level',
    required: false,
    description: 'Max account level (default 4)',
  })
  getTrialBalance(
    @CurrentUser() user: AuthenticatedUser | undefined,
    @Query('year') year: string,
    @Query('month') month: string,
    @Query('level') level?: string,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.getTrialBalance(
      cid,
      parseInt(year, 10),
      parseInt(month, 10),
      level ? parseInt(level, 10) : undefined,
    );
  }

  @Get('balance-sheet')
  @ApiOperation({ summary: 'Balance sheet (Balance General)' })
  @ApiQuery({ name: 'year', required: true, description: 'Year' })
  @ApiQuery({ name: 'month', required: true, description: 'Month (1-12)' })
  getBalanceSheet(
    @CurrentUser() user: AuthenticatedUser | undefined,
    @Query('year') year: string,
    @Query('month') month: string,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.getBalanceSheet(
      cid,
      parseInt(year, 10),
      parseInt(month, 10),
    );
  }

  @Get('income-statement')
  @ApiOperation({ summary: 'Income statement (Estado de Resultados PyG)' })
  @ApiQuery({ name: 'year', required: true, description: 'Year' })
  @ApiQuery({ name: 'month', required: true, description: 'Month (1-12)' })
  getIncomeStatement(
    @CurrentUser() user: AuthenticatedUser | undefined,
    @Query('year') year: string,
    @Query('month') month: string,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.getIncomeStatement(
      cid,
      parseInt(year, 10),
      parseInt(month, 10),
    );
  }

  @Get('general-ledger')
  @ApiOperation({ summary: 'General ledger (Libro Mayor)' })
  @ApiQuery({ name: 'account_id', required: true, description: 'Account UUID' })
  @ApiQuery({
    name: 'from',
    required: true,
    description: 'Start date YYYY-MM-DD',
  })
  @ApiQuery({ name: 'to', required: true, description: 'End date YYYY-MM-DD' })
  getGeneralLedger(
    @CurrentUser() user: AuthenticatedUser | undefined,
    @Query('account_id') accountId: string,
    @Query('from') from: string,
    @Query('to') to: string,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.getGeneralLedger(cid, accountId, from, to);
  }
}
