import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { SavingsGoalController } from './savings-goal.controller.js';
import { SavingsGoal } from './savings-goal.entity.js';
import { SavingsGoalService } from './savings-goal.service.js';

@Module({
  imports: [TypeOrmModule.forFeature([SavingsGoal])],
  controllers: [SavingsGoalController],
  providers: [SavingsGoalService],
  exports: [SavingsGoalService],
})
export class SavingsGoalModule {}
