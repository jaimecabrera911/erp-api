# Módulo de Contabilidad — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Implement the complete accounting module (Core Financiero) for a modular ERP with NestJS + Supabase/PostgreSQL.

**Architecture:** Monolito modular híbrido — PostgreSQL triggers enforce accounting invariants (double-entry, immutability), NestJS handles workflow (draft→approved→voided), tax calculation, and reports. Single-tenant with `empresa_id` for future multi-company.

**Tech Stack:** NestJS 11, TypeORM, PostgreSQL (Supabase), JWT auth, class-validator

---

## File Structure

```
src/
  modules/
    empresas/
      empresas.module.ts
      empresas.controller.ts
      empresas.service.ts
      dto/create-empresa.dto.ts
    auth/
      auth.module.ts
      auth.controller.ts
      auth.service.ts
      guards/auth.guard.ts
      guards/roles.guard.ts
      decorators/current-user.decorator.ts
      decorators/roles.decorator.ts
      strategies/jwt.strategy.ts
      dto/login.dto.ts
    entidades/
      entidades.module.ts
      entidades.controller.ts
      entidades.service.ts
      dto/create-entidad.dto.ts
      dto/update-entidad.dto.ts
    cuentas/
      cuentas.module.ts
      cuentas.controller.ts
      cuentas.service.ts
      dto/create-cuenta.dto.ts
      dto/update-cuenta.dto.ts
    centros-costos/
      centros-costos.module.ts
      centros-costos.controller.ts
      centros-costos.service.ts
      dto/create-centro-costo.dto.ts
      dto/update-centro-costo.dto.ts
    impuestos/
      impuestos.module.ts
      impuestos.controller.ts
      impuestos.service.ts
      dto/create-impuesto.dto.ts
    periodos/
      periodos.module.ts
      periodos.controller.ts
      periodos.service.ts
      dto/create-periodo.dto.ts
    secuencias/
      secuencias.module.ts
      secuencias.controller.ts
      secuencias.service.ts
      dto/create-secuencia.dto.ts
    documentos/
      documentos.module.ts
      documentos.controller.ts
      documentos.service.ts
      dto/create-documento.dto.ts
      dto/aprobar-documento.dto.ts
    saldos/
      saldos.module.ts
      saldos.controller.ts
      saldos.service.ts
    reportes/
      reportes.module.ts
      reportes.controller.ts
      reportes.service.ts
    auditoria/
      auditoria.module.ts
      auditoria.controller.ts
      auditoria.service.ts
  common/
    database/
      database.module.ts
    dto/
      pagination.dto.ts
    filters/
      http-exception.filter.ts
  database/
    migrations/
      001_empresas.sql
      002_entidades.sql
      003_cuentas.sql
      004_centros_costos.sql
      005_periodos_contables.sql
      006_secuencias_numeracion.sql
      007_impuestos.sql
      008_documentos.sql
      009_detalle_asientos.sql
      010_saldos.sql
      011_auditoria_log.sql
      012_triggers.sql
      013_indices.sql
```

---

## Task Breakdown by Phase

### Phase 0: Project Setup & Dependencies

**Files:**
- Modify: `package.json`
- Create: `.env`, `.env.example`

- [ ] **Step 1: Install dependencies**

Run:
```bash
pnpm add @nestjs/config @nestjs/jwt @nestjs/passport passport passport-jwt @nestjs/typeorm typeorm reflect-metadata pg bcrypt
pnpm add -D @types/passport-jwt @types/bcrypt
```

- [ ] **Step 2: Create .env file**

Create `erp-api/.env`:
```env
NODE_ENV=development
PORT=3000
JWT_SECRET=super-secret-change-in-production
JWT_EXPIRATION=8h
DATABASE_HOST=localhost
DATABASE_PORT=5432
DATABASE_USER=postgres
DATABASE_PASSWORD=postgres
DATABASE_NAME=erp_contabilidad
```

- [ ] **Step 3: Create .env.example (without secrets)**

Create `erp-api/.env.example`:
```env
NODE_ENV=development
PORT=3000
JWT_SECRET=your-secret-here
JWT_EXPIRATION=8h
DATABASE_HOST=localhost
DATABASE_PORT=5432
DATABASE_USER=postgres
DATABASE_PASSWORD=your-password
DATABASE_NAME=erp_contabilidad
```

- [ ] **Step 4: Commit**

```bash
git add package.json .env .env.example
git commit -m "chore: add project dependencies and env config"
```

---

### Task 1: Database Module & First Migration

**Files:**
- Create: `src/common/database/database.module.ts`
- Create: `src/database/migrations/001_empresas.sql`

- [ ] **Step 1: Create DatabaseModule**

Create `src/common/database/database.module.ts`:
```typescript
import { Module } from '@nestjs/common';
import { ConfigModule, ConfigService } from '@nestjs/config';
import { TypeOrmModule } from '@nestjs/typeorm';

@Module({
  imports: [
    TypeOrmModule.forRootAsync({
      imports: [ConfigModule],
      inject: [ConfigService],
      useFactory: (config: ConfigService) => ({
        type: 'postgres',
        host: config.get<string>('DATABASE_HOST'),
        port: config.get<number>('DATABASE_PORT'),
        username: config.get<string>('DATABASE_USER'),
        password: config.get<string>('DATABASE_PASSWORD'),
        database: config.get<string>('DATABASE_NAME'),
        autoLoadEntities: true,
        synchronize: false, // migrations only
      }),
    }),
  ],
  exports: [TypeOrmModule],
})
export class DatabaseModule {}
```

- [ ] **Step 2: Create empresas migration**

Create `src/database/migrations/001_empresas.sql`:
```sql
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

CREATE TABLE IF NOT EXISTS empresas (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  codigo VARCHAR(10) NOT NULL UNIQUE,
  nombre VARCHAR(200) NOT NULL,
  regimen_fiscal VARCHAR(50),
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);
```

- [ ] **Step 3: Create migration runner script**

Create `src/database/run-migrations.ts`:
```typescript
import { readdirSync, readFileSync } from 'fs';
import { join } from 'path';
import { Pool } from 'pg';
import * as dotenv from 'dotenv';

dotenv.config();

async function runMigrations() {
  const pool = new Pool({
    host: process.env.DATABASE_HOST,
    port: Number(process.env.DATABASE_PORT),
    user: process.env.DATABASE_USER,
    password: process.env.DATABASE_PASSWORD,
    database: process.env.DATABASE_NAME,
  });

  const migrationsDir = join(__dirname, 'migrations');
  const files = readdirSync(migrationsDir).sort();

  for (const file of files) {
    if (!file.endsWith('.sql')) continue;
    const sql = readFileSync(join(migrationsDir, file), 'utf-8');
    console.log(`Running migration: ${file}`);
    await pool.query(sql);
    console.log(`Completed: ${file}`);
  }

  await pool.end();
  console.log('All migrations applied.');
}

runMigrations().catch(console.error);
```

Add script to `package.json`:
```json
"migrations:run": "ts-node src/database/run-migrations.ts"
```

- [ ] **Step 4: Test migration**

Run: `pnpm migrations:run`
Expected: "Running migration: 001_empresas.sql" → "Completed: 001_empresas.sql" → "All migrations applied."

- [ ] **Step 5: Commit**

```bash
git add src/common/database/ src/database/ package.json
git commit -m "feat: add database module and empresas migration"
```

---

### Task 2: Auth Module

**Files:**
- Create: `src/modules/auth/auth.module.ts`
- Create: `src/modules/auth/auth.controller.ts`
- Create: `src/modules/auth/auth.service.ts`
- Create: `src/modules/auth/strategies/jwt.strategy.ts`
- Create: `src/modules/auth/guards/auth.guard.ts`
- Create: `src/modules/auth/guards/roles.guard.ts`
- Create: `src/modules/auth/decorators/current-user.decorator.ts`
- Create: `src/modules/auth/decorators/roles.decorator.ts`
- Create: `src/modules/auth/dto/login.dto.ts`

- [ ] **Step 1: Create JWT strategy**

Create `src/modules/auth/strategies/jwt.strategy.ts`:
```typescript
import { Injectable, UnauthorizedException } from '@nestjs/common';
import { PassportStrategy } from '@nestjs/passport';
import { ExtractJwt, Strategy } from 'passport-jwt';
import { ConfigService } from '@nestjs/config';

export interface JwtPayload {
  sub: string;
  empresaId: string;
  roles: string[];
  email: string;
}

@Injectable()
export class JwtStrategy extends PassportStrategy(Strategy) {
  constructor(config: ConfigService) {
    super({
      jwtFromRequest: ExtractJwt.fromAuthHeaderAsBearerToken(),
      secretOrKey: config.get<string>('JWT_SECRET'),
    });
  }

  async validate(payload: JwtPayload) {
    return {
      userId: payload.sub,
      empresaId: payload.empresaId,
      roles: payload.roles,
      email: payload.email,
    };
  }
}
```

- [ ] **Step 2: Create AuthGuard**

Create `src/modules/auth/guards/auth.guard.ts`:
```typescript
import { Injectable } from '@nestjs/common';
import { AuthGuard as NestAuthGuard } from '@nestjs/passport';

@Injectable()
export class AuthGuard extends NestAuthGuard('jwt') {}
```

- [ ] **Step 3: Create RolesGuard**

Create `src/modules/auth/guards/roles.guard.ts`:
```typescript
import { Injectable, CanActivate, ExecutionContext } from '@nestjs/common';
import { Reflector } from '@nestjs/core';

@Injectable()
export class RolesGuard implements CanActivate {
  constructor(private reflector: Reflector) {}

  canActivate(context: ExecutionContext): boolean {
    const requiredRoles = this.reflector.getAllAndOverride<string[]>('roles', [
      context.getHandler(),
      context.getClass(),
    ]);
    if (!requiredRoles) return true;
    const { user } = context.switchToHttp().getRequest();
    return requiredRoles.some((role) => user.roles?.includes(role));
  }
}
```

- [ ] **Step 4: Create decorators**

Create `src/modules/auth/decorators/current-user.decorator.ts`:
```typescript
import { createParamDecorator, ExecutionContext } from '@nestjs/common';

export const CurrentUser = createParamDecorator(
  (data: unknown, ctx: ExecutionContext) => {
    const request = ctx.switchToHttp().getRequest();
    return request.user;
  },
);
```

Create `src/modules/auth/decorators/roles.decorator.ts`:
```typescript
import { SetMetadata } from '@nestjs/common';

export const Roles = (...roles: string[]) => SetMetadata('roles', roles);
```

- [ ] **Step 5: Create AuthService**

Create `src/modules/auth/auth.service.ts`:
```typescript
import { Injectable, UnauthorizedException } from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import * as bcrypt from 'bcrypt';

// Import a User entity once created (for now inline)
export interface LoginUser {
  id: string;
  email: string;
  password: string;
  roles: string[];
  empresaId: string;
}

@Injectable()
export class AuthService {
  constructor(
    private jwtService: JwtService,
    @InjectRepository(Usuario) private usuarioRepo: Repository<Usuario>,
  ) {}

  async login(email: string, password: string) {
    const user = await this.usuarioRepo.findOne({
      where: { email },
      relations: ['empresa'],
    });
    if (!user || !(await bcrypt.compare(password, user.password))) {
      throw new UnauthorizedException('Credenciales inválidas');
    }
    const payload: JwtPayload = {
      sub: user.id,
      empresaId: user.empresaId,
      roles: user.roles,
      email: user.email,
    };
    return { accessToken: this.jwtService.sign(payload) };
  }
}
```

- [ ] **Step 6: Create AuthController**

Create `src/modules/auth/auth.controller.ts`:
```typescript
import { Controller, Post, Body } from '@nestjs/common';
import { AuthService } from './auth.service';
import { LoginDto } from './dto/login.dto';

@Controller('api/v1/auth')
export class AuthController {
  constructor(private authService: AuthService) {}

  @Post('login')
  async login(@Body() dto: LoginDto) {
    return this.authService.login(dto.email, dto.password);
  }
}
```

- [ ] **Step 7: Create LoginDto**

Create `src/modules/auth/dto/login.dto.ts`:
```typescript
import { IsEmail, IsString } from 'class-validator';

export class LoginDto {
  @IsEmail()
  email: string;

  @IsString()
  password: string;
}
```

- [ ] **Step 8: Create AuthModule**

Create `src/modules/auth/auth.module.ts`:
```typescript
import { Module } from '@nestjs/common';
import { JwtModule } from '@nestjs/jwt';
import { PassportModule } from '@nestjs/passport';
import { ConfigModule, ConfigService } from '@nestjs/config';
import { AuthController } from './auth.controller';
import { AuthService } from './auth.service';
import { JwtStrategy } from './strategies/jwt.strategy';

@Module({
  imports: [
    PassportModule.register({ defaultStrategy: 'jwt' }),
    JwtModule.registerAsync({
      imports: [ConfigModule],
      inject: [ConfigService],
      useFactory: (config: ConfigService) => ({
        secret: config.get<string>('JWT_SECRET'),
        signOptions: { expiresIn: config.get<string>('JWT_EXPIRATION') },
      }),
    }),
  ],
  controllers: [AuthController],
  providers: [AuthService, JwtStrategy],
  exports: [JwtModule, PassportModule],
})
export class AuthModule {}
```

- [ ] **Step 9: Create usuarios migration and entity**

Create `src/database/migrations/001b_usuarios.sql`:
```sql
CREATE TABLE usuarios (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  empresa_id UUID NOT NULL REFERENCES empresas(id) ON DELETE RESTRICT,
  email VARCHAR(150) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  nombre VARCHAR(200) NOT NULL,
  roles TEXT[] NOT NULL DEFAULT '{auxiliar}',
  activo BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);
```

Create entity `src/modules/auth/usuario.entity.ts` matching this schema.

- [ ] **Step 10: Commit**

```bash
git add src/modules/auth/ src/database/migrations/001b_usuarios.sql
git commit -m "feat: add auth module with JWT and usuarios table"
```

---

### Task 3: main.ts setup (Global Pipes, Helmet, Validation)

- [ ] **Step 1: Configure main.ts with global pipes and security**

Update `src/main.ts`:
```typescript
import { NestFactory } from '@nestjs/core';
import { ValidationPipe } from '@nestjs/common';
import { AppModule } from './app.module';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);

  app.setGlobalPrefix('api/v1');

  app.useGlobalPipes(
    new ValidationPipe({
      whitelist: true,
      forbidNonWhitelisted: true,
      transform: true,
    }),
  );

  app.enableCors();
  app.use(helmet());

  await app.listen(process.env.PORT ?? 3000);
}
bootstrap();
```

Add helmet: `pnpm add helmet`

- [ ] **Step 2: Commit**

```bash
git add src/main.ts package.json
git commit -m "feat: configure global pipes, CORS, helmet"
```

---

### Task 4: Empresas Module

- [ ] **Step 1: Create Empresa entity**

Create `src/modules/empresas/empresa.entity.ts`:
```typescript
import { Entity, PrimaryGeneratedColumn, Column } from 'typeorm';

@Entity('empresas')
export class Empresa {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ unique: true, length: 10 })
  codigo: string;

  @Column({ length: 200 })
  nombre: string;

  @Column({ nullable: true })
  regimen_fiscal: string;
}
```

- [ ] **Step 2: Create EmpresaService**

Create `src/modules/empresas/empresas.service.ts`:
```typescript
import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Empresa } from './empresa.entity';
import { CreateEmpresaDto } from './dto/create-empresa.dto';

@Injectable()
export class EmpresasService {
  constructor(
    @InjectRepository(Empresa)
    private repo: Repository<Empresa>,
  ) {}

  findAll() {
    return this.repo.find();
  }

  findOne(id: string) {
    return this.repo.findOneBy({ id });
  }

  create(dto: CreateEmpresaDto) {
    const empresa = this.repo.create(dto);
    return this.repo.save(empresa);
  }
}
```

- [ ] **Step 3: Create EmpresaController**

Create `src/modules/empresas/empresas.controller.ts`:
```typescript
import { Controller, Get, Post, Body } from '@nestjs/common';
import { EmpresasService } from './empresas.service';
import { CreateEmpresaDto } from './dto/create-empresa.dto';

@Controller('api/v1/empresas')
export class EmpresasController {
  constructor(private service: EmpresasService) {}

  @Get()
  findAll() {
    return this.service.findAll();
  }

  @Post()
  create(@Body() dto: CreateEmpresaDto) {
    return this.service.create(dto);
  }
}
```

- [ ] **Step 4: Create DTOs**

Create `src/modules/empresas/dto/create-empresa.dto.ts`:
```typescript
import { IsString, MaxLength, IsOptional } from 'class-validator';

export class CreateEmpresaDto {
  @IsString()
  @MaxLength(10)
  codigo: string;

  @IsString()
  @MaxLength(200)
  nombre: string;

  @IsString()
  @IsOptional()
  regimen_fiscal?: string;
}
```

- [ ] **Step 5: Create EmpresaModule**

Create `src/modules/empresas/empresas.module.ts`:
```typescript
import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { EmpresasController } from './empresas.controller';
import { EmpresasService } from './empresas.service';
import { Empresa } from './empresa.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Empresa])],
  controllers: [EmpresasController],
  providers: [EmpresasService],
  exports: [EmpresasService],
})
export class EmpresasModule {}
```

- [ ] **Step 6: Register modules in AppModule**

Update `src/app.module.ts`:
```typescript
import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { DatabaseModule } from './common/database/database.module';
import { AuthModule } from './modules/auth/auth.module';
import { EmpresasModule } from './modules/empresas/empresas.module';

@Module({
  imports: [
    ConfigModule.forRoot({ isGlobal: true }),
    DatabaseModule,
    AuthModule,
    EmpresasModule,
  ],
})
export class AppModule {}
```

- [ ] **Step 7: Commit**

```bash
git add src/modules/empresas/ src/app.module.ts
git commit -m "feat: add empresas module"
```

---

### Tasks 5-13: Remaining Modules

Each module follows the same pattern as Empresas. Summary below (full code in each implementation):

| Task | Module | Migration SQL | Key Entities |
|---|---|---|---|
| 5 | Entidades | `002_entidades.sql` | Add `tipo_entidad`, `regimen_fiscal`, `responsable_iva`, etc. |
| 6 | Cuentas | `003_cuentas.sql` | Add CHECK constraint on `codigo` length by `nivel` |
| 7 | Centros Costo | `004_centros_costos.sql` | Hierarchical FK to self |
| 8 | Periodos | `005_periodos_contables.sql` | UNIQUE(empresa_id, año, mes) |
| 9 | Secuencias | `006_secuencias_numeracion.sql` | UNIQUE(empresa_id, tipo_documento, prefijo) |
| 10 | Impuestos | `007_impuestos.sql` | Types: iva, retefuente, reteica, retiva |
| 11 | Documentos | `008_documentos.sql`, `009_detalle_asientos.sql` | Cabecera + detalle with double-entry CHECK |
| 12 | Saldos | `010_saldos.sql` | Cache table, recalculation function |
| 13 | Triggers + Índices | `011_auditoria_log.sql`, `012_triggers.sql`, `013_indices.sql` | All PG triggers and indexes |

- [ ] **Step for each module:**
  1. Create migration SQL
  2. Run migration
  3. Create TypeORM entity
  4. Create DTO with class-validator decorators
  5. Create service with CRUD + business logic
  6. Create controller with endpoints + role guards
  7. Create module
  8. Register in AppModule
  9. Write failing test → implement → test passes → commit

---

### Key Implementation Details

#### Documentos Module — Service Core Logic

The `DocumentosService` is the most complex piece:

```typescript
@Injectable()
export class DocumentosService {
  constructor(
    @InjectRepository(Documento)
    private docRepo: Repository<Documento>,
    @InjectRepository(DetalleAsiento)
    private detalleRepo: Repository<DetalleAsiento>,
    private secuenciasService: SecuenciasService,
  ) {}

  async create(dto: CreateDocumentoDto, userId: string, empresaId: string) {
    const periodo = await this.periodoRepo.findOneBy({ id: dto.periodoContableId });
    if (!periodo || periodo.estado !== 'abierto') {
      throw new BadRequestException('Periodo contable no está abierto');
    }
    const consecutivo = await this.secuenciasService.siguiente(
      empresaId, dto.tipoDocumento, dto.prefijo ?? '',
    );
    const doc = this.docRepo.create({
      ...dto,
      empresaId,
      numeroConsecutivo: consecutivo,
      estado: 'borrador',
      createdBy: userId,
    });
    return this.docRepo.save(doc);
  }

  async aprobar(id: string, empresaId: string) {
    const doc = await this.docRepo.findOneBy({ id, empresaId });
    if (!doc) throw new NotFoundException();
    if (doc.estado !== 'borrador') {
      throw new BadRequestException('Solo asientos en borrador pueden aprobarse');
    }
    const detalles = await this.detalleRepo.findBy({ documentoId: id });
    if (detalles.length < 2) {
      throw new BadRequestException('El asiento debe tener al menos 2 líneas');
    }
    const totalDebito = detalles.reduce((s, d) => s + Number(d.debito), 0);
    const totalCredito = detalles.reduce((s, d) => s + Number(d.credito), 0);
    if (Math.abs(totalDebito - totalCredito) > 0.0001) {
      throw new BadRequestException('El asiento no está cuadrado');
    }
    doc.estado = 'aprobado';
    return this.docRepo.save(doc);
    // PostgreSQL trigger trg_validar_partida_doble + trg_actualizar_saldos se disparan
  }

  async anular(id: string, empresaId: string, userId: string) {
    const original = await this.docRepo.findOneBy({ id, empresaId });
    if (!original) throw new NotFoundException();
    if (original.estado !== 'aprobado') {
      throw new BadRequestException('Solo asientos aprobados pueden anularse');
    }
    const detalles = await this.detalleRepo.findBy({ documentoId: id });
    const consecutivo = await this.secuenciasService.siguiente(
      empresaId, 'NC', '', // NC = Nota de Crédito / reversión
    );
    const reversal = this.docRepo.create({
      empresaId,
      tipoDocumento: 'NC',
      prefijo: '',
      numeroConsecutivo: consecutivo,
      fechaDocumento: new Date(),
      descripcion: `Reversión de asiento ${original.tipoDocumento}-${original.numeroConsecutivo}`,
      periodoContableId: original.periodoContableId,
      estado: 'aprobado',
      createdBy: userId,
    });
    await this.docRepo.save(reversal);

    const revDetalles = detalles.map((d) => ({
      empresaId,
      documentoId: reversal.id,
      cuentaId: d.cuentaId,
      debito: d.credito,
      credito: d.debito,
      descripcion: `Reversión: ${d.descripcion ?? ''}`,
    }));
    await this.detalleRepo.save(this.detalleRepo.create(revDetalles));

    original.estado = 'anulado';
    await this.docRepo.save(original);

    return { original, reversal };
  }
}
```

#### Global Guard Registration

In `src/app.module.ts`, add global guards:
```typescript
providers: [
  {
    provide: APP_GUARD,
    useClass: AuthGuard,
  },
  {
    provide: APP_GUARD,
    useClass: RolesGuard,
  },
],
```

#### Injecting empresa_id from JWT

Each service receives `empresaId` from the controller (extracted via `@CurrentUser()` decorator) and filters all queries:

```typescript
async findAll(empresaId: string) {
  return this.docRepo.find({ where: { empresaId } });
}
```

---

### Testing Strategy

Each module gets:
1. **Unit tests** for services (mocked repository)
2. **Integration tests** for controllers (supertest + real DB or in-memory)
3. **E2E tests** for critical flows: create→aprobar→anular

Run all tests:
```bash
pnpm test
```

---

### Self-Review Checklist

- [ ] Every migration SQL matches spec exactly
- [ ] All triggers from Section C of spec are present in `012_triggers.sql`
- [ ] All 12 indexes from spec are present in `013_indices.sql`
- [ ] Every endpoint in Section D has a corresponding controller method
- [ ] Roles guard applied to all mutation endpoints
- [ ] empresa_id filtering on all queries
- [ ] class-validator DTOs for every POST/PATCH body
- [ ] No hardcoded secrets
