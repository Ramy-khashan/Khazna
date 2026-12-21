import { ApiProperty, ApiPropertyOptional, PartialType } from '@nestjs/swagger';
import { Type } from 'class-transformer';
import { IsDateString, IsNumber, IsOptional, IsString, IsUUID, Min } from 'class-validator';

export class CreateSavingsGoalDto {
  @ApiPropertyOptional({ format: 'uuid', description: 'Admins only. Defaults to the current user.' })
  @IsOptional()
  @IsUUID()
  ownerId?: string;

  @ApiProperty({ example: "New laptop" })
  @IsString()
  name: string;

  @ApiProperty()
  @Type(() => Number)
  @IsNumber()
  @Min(0)
  targetAmount: number;

  @ApiPropertyOptional()
  @IsOptional()
  @Type(() => Number)
  @IsNumber()
  @Min(0)
  savedAmount?: number;

  @ApiPropertyOptional()
  @IsOptional()
  @IsDateString()
  deadline?: string;
}

export class UpdateSavingsGoalDto extends PartialType(CreateSavingsGoalDto) {}
