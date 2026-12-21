import { Body, Controller, Delete, Get, Param, ParseUUIDPipe, Patch, Post, Query } from '@nestjs/common';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';
import type { JwtPayload } from '../../auth/jwt-payload.js';
import { CurrentUser } from '../../common/decorators/current-user.decorator.js';
import { Roles } from '../../common/decorators/roles.decorator.js';
import { PaginationDto } from '../../common/dto/pagination.dto.js';
import { Role } from '../../users/role.enum.js';
import { CreateBudgetDto, UpdateBudgetDto } from './budget.dto.js';
import { BudgetService } from './budget.service.js';

@ApiTags('budgets')
@ApiBearerAuth()
@Controller('budgets')
export class BudgetController {
  constructor(private readonly budgetService: BudgetService) {}

  /** Admins see everything; everyone else only sees their own records. */
  private scope(user: JwtPayload) {
    return user.role === Role.ADMIN ? {} : { ownerId: user.sub };
  }

  @Get()
  findAll(@Query() query: PaginationDto, @CurrentUser() user: JwtPayload) {
    return this.budgetService.findAll(query, this.scope(user));
  }

  @Get(':id')
  findOne(@Param('id', ParseUUIDPipe) id: string, @CurrentUser() user: JwtPayload) {
    return this.budgetService.findOne(id, this.scope(user));
  }

  @Post()
  create(@Body() dto: CreateBudgetDto, @CurrentUser() user: JwtPayload) {
    if (user.role !== Role.ADMIN || !dto.ownerId) dto.ownerId = user.sub;
    return this.budgetService.create(dto);
  }

  @Roles(Role.ADMIN, Role.USER)
  @Patch(':id')
  update(@Param('id', ParseUUIDPipe) id: string, @Body() dto: UpdateBudgetDto, @CurrentUser() user: JwtPayload) {
    return this.budgetService.update(id, dto, this.scope(user));
  }

  @Roles(Role.ADMIN, Role.USER)
  @Delete(':id')
  remove(@Param('id', ParseUUIDPipe) id: string, @CurrentUser() user: JwtPayload) {
    return this.budgetService.remove(id, this.scope(user));
  }
}
