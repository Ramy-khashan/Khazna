import { ApiProperty, ApiPropertyOptional, PartialType } from '@nestjs/swagger';
import { Type } from 'class-transformer';
import { IsDateString, IsEnum, IsNumber, IsOptional, IsUUID, Min } from 'class-validator';
import { BudgetPeriod } from './budget.entity.js';

export class CreateBudgetDto {
  @ApiPropertyOptional({ format: 'uuid', description: 'Admins only. Defaults to the current user.' })
  @IsOptional()
  @IsUUID()
  ownerId?: string;

  @ApiProperty({ format: 'uuid' })
  @IsUUID()
  categoryId: string;

  @ApiProperty()
  @Type(() => Number)
  @IsNumber()
  @Min(0)
  amount: number;

  @ApiPropertyOptional({ enum: BudgetPeriod })
  @IsOptional()
  @IsEnum(BudgetPeriod)
  period?: BudgetPeriod;

  @ApiProperty()
  @IsDateString()
  startsAt: string;
}

export class UpdateBudgetDto extends PartialType(CreateBudgetDto) {}
