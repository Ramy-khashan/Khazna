import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { BaseCrudService } from '../../common/crud/base-crud.service.js';
import { SavingsGoal } from './savings-goal.entity.js';

@Injectable()
export class SavingsGoalService extends BaseCrudService<SavingsGoal> {
  protected override searchFields = ["name"];

  constructor(@InjectRepository(SavingsGoal) repo: Repository<SavingsGoal>) {
    super(repo);
  }
}
