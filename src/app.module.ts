import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { APP_GUARD } from '@nestjs/core';
import { DatabaseModule } from './common/database/database.module';
import { AuthModule } from './modules/auth/auth.module';
import { AuthGuard } from './modules/auth/guards/auth.guard';
import { RolesGuard } from './modules/auth/guards/roles.guard';
import { AccountsModule } from './modules/accounts/accounts.module';
import { JournalEntriesModule } from './modules/journal-entries/journal-entries.module';
import { EntitiesModule } from './modules/entities/entities.module';
import { BalancesModule } from './modules/balances/balances.module';
import { CostCentersModule } from './modules/cost-centers/cost-centers.module';
import { TaxesModule } from './modules/taxes/taxes.module';
import { ReportsModule } from './modules/reports/reports.module';
import { SalesInvoicesModule } from './modules/sales-invoices/sales-invoices.module';
import { ProductCategoriesModule } from './modules/product-categories/product-categories.module';
import { ProductsModule } from './modules/products/products.module';
import { UomsModule } from './modules/uoms/uoms.module';
import { TagsModule } from './modules/tags/tags.module';

@Module({
  imports: [
    ConfigModule.forRoot({ isGlobal: true }),
    DatabaseModule,
    AuthModule,
    AccountsModule,
    JournalEntriesModule,
    EntitiesModule,
    BalancesModule,
    CostCentersModule,
    TaxesModule,
    ReportsModule,
    SalesInvoicesModule,
    ProductCategoriesModule,
    ProductsModule,
    UomsModule,
    TagsModule,
  ],
  providers: [
    { provide: APP_GUARD, useClass: AuthGuard },
    { provide: APP_GUARD, useClass: RolesGuard },
  ],
})
export class AppModule {}
