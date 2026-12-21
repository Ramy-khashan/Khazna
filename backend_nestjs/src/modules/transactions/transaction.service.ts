import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { BaseCrudService } from '../../common/crud/base-crud.service.js';
import { Transaction } from './transaction.entity.js';

@Injectable()
export class TransactionService extends BaseCrudService<Transaction> {
  protected override searchFields = ["note"];
  protected override relations = { account: true, category: true };

  constructor(@InjectRepository(Transaction) repo: Repository<Transaction>) {
    super(repo);
  }
}
