import {
  Controller,
  Get,
  Post,
  Patch,
  Param,
  Body,
  Query,
} from '@nestjs/common';
import {
  ApiTags,
  ApiOperation,
  ApiBearerAuth,
  ApiQuery,
  ApiParam,
} from '@nestjs/swagger';
import { AccountsService } from './accounts.service';
import { CreateAccountDto } from './dto/create-account.dto';
import { UpdateAccountDto } from './dto/update-account.dto';
import {
  CurrentUser,
  type AuthenticatedUser,
} from '../auth/decorators/current-user.decorator';
import { Roles } from '../auth/decorators/roles.decorator';

@ApiTags('Accounts')
@ApiBearerAuth()
@Controller('accounts')
export class AccountsController {
  constructor(private service: AccountsService) {}

  @Get()
  @ApiOperation({
    summary: 'List accounts',
    description: 'Returns the account tree or filtered by parent',
  })
  @ApiQuery({
    name: 'parent_id',
    required: false,
    description: 'Filter by parent account UUID',
  })
  findAll(
    @CurrentUser() user: AuthenticatedUser | undefined,
    @Query('parent_id') parentAccountId?: string,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    if (parentAccountId) {
      return this.service.findAll(cid, parentAccountId);
    }
    return this.service.findTree(cid);
  }

  @Get('types')
  @ApiOperation({ summary: 'List standard account types' })
  findAllTypes() {
    return this.service.findAllTypes();
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get account by ID' })
  @ApiParam({ name: 'id', description: 'Account UUID' })
  findOne(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.findOne(id, cid);
  }

  @Get(':id/balance')
  @ApiOperation({ summary: 'Get account balance' })
  @ApiParam({ name: 'id', description: 'Account UUID' })
  getBalance(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.getBalance(id, cid);
  }

  @Post()
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Create a new account' })
  create(
    @Body() dto: CreateAccountDto,
    @CurrentUser() user: AuthenticatedUser,
  ) {
    return this.service.create(dto, user.companyId);
  }

  @Patch(':id')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Update an existing account' })
  @ApiParam({ name: 'id', description: 'Account UUID' })
  update(
    @Param('id') id: string,
    @Body() dto: UpdateAccountDto,
    @CurrentUser() user: AuthenticatedUser,
  ) {
    return this.service.update(id, dto, user.companyId);
  }
}
