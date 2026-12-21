import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { BaseCrudService } from '../../common/crud/base-crud.service.js';
import { Budget } from './budget.entity.js';

@Injectable()
export class BudgetService extends BaseCrudService<Budget> {
  protected override relations = { category: true };

  constructor(@InjectRepository(Budget) repo: Repository<Budget>) {
    super(repo);
  }
}
