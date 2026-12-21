import { ApiProperty, ApiPropertyOptional, PartialType } from '@nestjs/swagger';
import { IsEnum, IsOptional, IsString, IsUUID } from 'class-validator';
import { CategoryKind } from './category.entity.js';

export class CreateCategoryDto {
  @ApiPropertyOptional({ format: 'uuid', description: 'Admins only. Defaults to the current user.' })
  @IsOptional()
  @IsUUID()
  ownerId?: string;

  @ApiProperty({ example: "Groceries" })
  @IsString()
  name: string;

  @ApiPropertyOptional({ enum: CategoryKind })
  @IsOptional()
  @IsEnum(CategoryKind)
  kind?: CategoryKind;

  @ApiPropertyOptional()
  @IsOptional()
  @IsString()
  icon?: string;

  @ApiPropertyOptional({ example: "#1d9a5b" })
  @IsOptional()
  @IsString()
  color?: string;
}

export class UpdateCategoryDto extends PartialType(CreateCategoryDto) {}
