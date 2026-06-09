import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { ProductsController } from './products.controller';
import { ProductsService } from './products.service';
import { Product } from './product.entity';
import { ProductCategoriesModule } from '../product-categories/product-categories.module';
import { AccountsModule } from '../accounts/accounts.module';
import { TaxesModule } from '../taxes/taxes.module';
import { UomsModule } from '../uoms/uoms.module';

@Module({
  imports: [
    TypeOrmModule.forFeature([Product]),
    ProductCategoriesModule,
    AccountsModule,
    TaxesModule,
    UomsModule,
  ],
  controllers: [ProductsController],
  providers: [ProductsService],
  exports: [ProductsService],
})
export class ProductsModule {}
