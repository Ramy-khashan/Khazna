import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { BaseCrudService } from '../../common/crud/base-crud.service.js';
import { Category } from './category.entity.js';

@Injectable()
export class CategoryService extends BaseCrudService<Category> {
  protected override searchFields = ["name"];

  constructor(@InjectRepository(Category) repo: Repository<Category>) {
    super(repo);
  }
}
