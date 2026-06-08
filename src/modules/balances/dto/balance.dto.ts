import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';

export class BalanceDto {
  @ApiProperty({ description: 'Balance UUID' })
  id: string;

  @ApiProperty({ description: 'Company UUID' })
  companyId: string;

  @ApiProperty({ description: 'Account UUID' })
  accountId: string;

  @ApiProperty({ description: 'Year' })
  year: number;

  @ApiProperty({ description: 'Month (1-12)' })
  month: number;

  @ApiProperty({ description: 'Total debit balance for the period' })
  debitBalance: number;

  @ApiProperty({ description: 'Total credit balance for the period' })
  creditBalance: number;

  @ApiProperty({ description: 'Number of transactions in the period' })
  totalTransactions: number;

  @ApiProperty({
    description: 'Net balance (debit - credit), signed by account nature',
  })
  netBalance: number;

  @ApiProperty({ description: 'Last updated timestamp' })
  lastUpdated: Date;
}
