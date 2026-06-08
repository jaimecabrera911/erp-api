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
  ApiQuery,
  ApiParam,
  ApiBearerAuth,
} from '@nestjs/swagger';
import { JournalEntriesService } from './journal-entries.service';
import {
  CreateJournalEntryDto,
  UpdateJournalEntryDto,
} from './dto/journal-entry.dto';
import { CurrentUser } from '../auth/decorators/current-user.decorator';
import type { AuthenticatedUser } from '../auth/decorators/current-user.decorator';
import { Roles } from '../auth/decorators/roles.decorator';

@ApiTags('Journal Entries')
@ApiBearerAuth()
@Controller('journal-entries')
export class JournalEntriesController {
  constructor(private service: JournalEntriesService) {}

  @Get()
  @ApiOperation({ summary: 'List journal entries' })
  @ApiQuery({ name: 'status', required: false })
  @ApiQuery({
    name: 'from',
    required: false,
    description: 'Start date YYYY-MM-DD',
  })
  @ApiQuery({ name: 'to', required: false, description: 'End date YYYY-MM-DD' })
  findAll(
    @CurrentUser() user: AuthenticatedUser | undefined,
    @Query('status') status?: string,
    @Query('from') from?: string,
    @Query('to') to?: string,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.findAll(cid, { status, from, to });
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get journal entry with lines' })
  @ApiParam({ name: 'id' })
  findOne(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.findOne(id, cid);
  }

  @Post()
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Create a draft journal entry' })
  create(
    @Body() dto: CreateJournalEntryDto,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.create(dto, cid, user?.userId);
  }

  @Patch(':id')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Update a draft journal entry' })
  @ApiParam({ name: 'id' })
  update(
    @Param('id') id: string,
    @Body() dto: UpdateJournalEntryDto,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.update(id, dto, cid);
  }

  @Post(':id/post')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Post (approve) a draft journal entry' })
  @ApiParam({ name: 'id' })
  post(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.post(id, cid);
  }

  @Post(':id/void')
  @Roles('accountant', 'admin')
  @ApiOperation({ summary: 'Void a posted journal entry' })
  @ApiParam({ name: 'id' })
  @ApiQuery({ name: 'reason', required: false })
  void(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
    @Query('reason') reason?: string,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.void(id, cid, reason);
  }
}
