import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { UomsController } from './uoms.controller';
import { UomsService } from './uoms.service';
import { Uom } from './uom.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Uom])],
  controllers: [UomsController],
  providers: [UomsService],
  exports: [UomsService],
})
export class UomsModule {}
