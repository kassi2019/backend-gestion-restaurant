import { Module } from '@nestjs/common';
import { PrinterController } from './printer.controller';
import { PrinterService } from './printer.service';
import { PaiementModule } from '../paiement/paiement.module';
import { PrismaModule } from '../prisma/prisma.module';

@Module({
  imports: [PaiementModule, PrismaModule],
  controllers: [PrinterController],
  providers: [PrinterService],
  exports: [PrinterService],
})
export class PrinterModule {}
