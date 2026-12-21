import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { BaseCrudService } from '../../common/crud/base-crud.service.js';
import { Account } from './account.entity.js';

@Injectable()
export class AccountService extends BaseCrudService<Account> {
  protected override searchFields = ["name"];

  constructor(@InjectRepository(Account) repo: Repository<Account>) {
    super(repo);
  }
}
