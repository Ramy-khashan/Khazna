import { Column, Entity, JoinColumn, ManyToOne } from 'typeorm';
import { BaseEntity } from '../../common/entities/base.entity.js';
import { decimalTransformer } from '../../common/entities/decimal.transformer.js';
import type { Relation } from 'typeorm';
import { User } from '../../users/user.entity.js';

export enum AccountType {
  CASH = 'cash',
  BANK = 'bank',
  WALLET = 'wallet',
  CARD = 'card',
}

@Entity('accounts')
export class Account extends BaseEntity {
  @ManyToOne(() => User, { nullable: false, onDelete: 'CASCADE' })
  @JoinColumn({ name: 'ownerId' })
  owner: Relation<User>;

  @Column({ type: 'uuid', nullable: false })
  ownerId: string;

  @Column()
  name: string;

  @Column({ type: 'enum', enum: AccountType, default: AccountType.CASH })
  type?: AccountType;

  @Column({ default: "EGP" })
  currency?: string;

  @Column({ type: 'numeric', precision: 12, scale: 2, transformer: decimalTransformer, default: 0 })
  balance?: number;

  @Column({ default: false })
  isArchived?: boolean;
}
