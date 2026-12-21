import { Body, Controller, Delete, Get, Param, ParseUUIDPipe, Patch, Post, Query } from '@nestjs/common';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';
import type { JwtPayload } from '../../auth/jwt-payload.js';
import { CurrentUser } from '../../common/decorators/current-user.decorator.js';
import { Roles } from '../../common/decorators/roles.decorator.js';
import { PaginationDto } from '../../common/dto/pagination.dto.js';
import { Role } from '../../users/role.enum.js';
import { CreateTransactionDto, UpdateTransactionDto } from './transaction.dto.js';
import { TransactionService } from './transaction.service.js';

@ApiTags('transactions')
@ApiBearerAuth()
@Controller('transactions')
export class TransactionController {
  constructor(private readonly transactionService: TransactionService) {}

  /** Admins see everything; everyone else only sees their own records. */
  private scope(user: JwtPayload) {
    return user.role === Role.ADMIN ? {} : { ownerId: user.sub };
  }

  @Get()
  findAll(@Query() query: PaginationDto, @CurrentUser() user: JwtPayload) {
    return this.transactionService.findAll(query, this.scope(user));
  }

  @Get(':id')
  findOne(@Param('id', ParseUUIDPipe) id: string, @CurrentUser() user: JwtPayload) {
    return this.transactionService.findOne(id, this.scope(user));
  }

  @Post()
  create(@Body() dto: CreateTransactionDto, @CurrentUser() user: JwtPayload) {
    if (user.role !== Role.ADMIN || !dto.ownerId) dto.ownerId = user.sub;
    return this.transactionService.create(dto);
  }

  @Roles(Role.ADMIN, Role.USER)
  @Patch(':id')
  update(@Param('id', ParseUUIDPipe) id: string, @Body() dto: UpdateTransactionDto, @CurrentUser() user: JwtPayload) {
    return this.transactionService.update(id, dto, this.scope(user));
  }

  @Roles(Role.ADMIN, Role.USER)
  @Delete(':id')
  remove(@Param('id', ParseUUIDPipe) id: string, @CurrentUser() user: JwtPayload) {
    return this.transactionService.remove(id, this.scope(user));
  }
}
