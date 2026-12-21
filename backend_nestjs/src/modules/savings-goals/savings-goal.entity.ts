import { Column, Entity, JoinColumn, ManyToOne } from 'typeorm';
import { BaseEntity } from '../../common/entities/base.entity.js';
import { decimalTransformer } from '../../common/entities/decimal.transformer.js';
import type { Relation } from 'typeorm';
import { User } from '../../users/user.entity.js';

@Entity('savings_goals')
export class SavingsGoal extends BaseEntity {
  @ManyToOne(() => User, { nullable: false, onDelete: 'CASCADE' })
  @JoinColumn({ name: 'ownerId' })
  owner: Relation<User>;

  @Column({ type: 'uuid', nullable: false })
  ownerId: string;

  @Column()
  name: string;

  @Column({ type: 'numeric', precision: 12, scale: 2, transformer: decimalTransformer })
  targetAmount: number;

  @Column({ type: 'numeric', precision: 12, scale: 2, transformer: decimalTransformer, default: 0 })
  savedAmount?: number;

  @Column({ type: 'timestamptz', nullable: true })
  deadline?: Date;
}
