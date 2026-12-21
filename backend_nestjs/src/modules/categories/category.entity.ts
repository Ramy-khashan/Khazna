import { Column, Entity, JoinColumn, ManyToOne } from 'typeorm';
import { BaseEntity } from '../../common/entities/base.entity.js';
import type { Relation } from 'typeorm';
import { User } from '../../users/user.entity.js';

export enum CategoryKind {
  INCOME = 'income',
  EXPENSE = 'expense',
}

@Entity('categories')
export class Category extends BaseEntity {
  @ManyToOne(() => User, { nullable: false, onDelete: 'CASCADE' })
  @JoinColumn({ name: 'ownerId' })
  owner: Relation<User>;

  @Column({ type: 'uuid', nullable: false })
  ownerId: string;

  @Column()
  name: string;

  @Column({ type: 'enum', enum: CategoryKind, default: CategoryKind.EXPENSE })
  kind?: CategoryKind;

  @Column({ nullable: true })
  icon?: string;

  @Column({ nullable: true })
  color?: string;
}
