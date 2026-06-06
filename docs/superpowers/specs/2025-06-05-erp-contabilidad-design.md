# Módulo de Contabilidad — Core Financiero ERP

**Fecha:** 2025-06-05
**Proyecto:** erp-api (NestJS + Supabase/PostgreSQL)
**Arquitectura:** Monolito modular, single-tenant con preparación multi-compañía, enfoque híbrido (DB + App)

---

## A) REGLAS DE NEGOCIO Y VALIDACIONES

### Partida Doble
- Todo asiento en estado `aprobado` debe cumplir `SUM(débitos) = SUM(créditos)`.
- Validación principal: trigger `BEFORE UPDATE` en PostgreSQL que rechaza la transacción si la diferencia supera 0.0001.
- Validación redundante: en NestJS al llamar al servicio de aprobación.
- Adicional: el asiento debe tener al menos 2 líneas (mínimo un débito y un crédito).

### Inmutabilidad
- Un asiento `aprobado` no puede modificarse directamente (UPDATE bloqueado por trigger).
- No existe DELETE físico. Toda la trazabilidad se conserva.
- La anulación crea un asiento de reversión y marca el original como `anulado`.

### Periodos Contables
- Cada mes+año es un periodo con estado `abierto` o `cerrado`.
- Solo se pueden aprobar asientos cuya fecha caiga dentro de un periodo `abierto`.
- Reabrir un periodo dispara recálculo de saldos cache desde el libro mayor.

### Precisión Decimal
- Todos los montos usan `NUMERIC(18,4)` para evitar pérdida por redondeo.
- Reportes pueden presentar con 2 decimales, pero almacenamiento interno conserva 4.

### Terceros Unificados con Tributación
- Clientes, proveedores y empleados comparten la tabla `entidades` con discriminador `tipo_entidad`.
- Incluye naturaleza tributaria colombiana: régimen fiscal, responsable IVA, agente retención, gran contribuyente, autoretenedor.
- Una misma entidad puede tener múltiples roles.

### Centros de Costo
- Estructura jerárquica de centros de costo (sucursal, proyecto, departamento).
- Cada línea de asiento puede asignarse a un centro de costo.

### Plan de Cuentas con Estructura Validada
- Códigos jerárquicos con validación de longitud según nivel.
- Ejemplo para Colombia: nivel 1 = 1 dígito, nivel 2 = 2 dígitos, nivel 3 = 4 dígitos, nivel 4 = 6 dígitos, nivel 5 = 8 dígitos.

### Numeración Transaccional Segura
- Secuencias PostgreSQL para evitar colisiones en concurrencia.
- Cada combinación `(empresa_id, tipo_documento, prefijo)` tiene su propia secuencia.
- Bloqueo transaccional garantiza unicidad.

### Saldos como Cache
- `Libro Mayor` (detalle_asientos) es la fuente de verdad.
- Tabla `saldos` es cache que se recalcula desde el detalle.
- Trigger actualiza cache al aprobar.
- Función `recalcular_saldos(empresa_id, año, mes)` disponible para reabrir periodos o reversiones masivas.

### Auditoría
- Tabla `auditoria_log` con registro automático vía triggers SQL.
- Captura: tabla, operación, registro_id, datos anteriores/nuevos (JSONB), usuario, IP, timestamp.

### Multi-compañía desde el inicio
- `empresa_id UUID` en todas las tablas transaccionales y maestras.
- Preparación para crecer sin migraciones dolorosas.

---

## B) ESQUEMA DE BASE DE DATOS (DDL)

### 1. Empresas

```sql
CREATE TABLE empresas (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  codigo VARCHAR(10) NOT NULL UNIQUE,
  nombre VARCHAR(200) NOT NULL,
  regimen_fiscal VARCHAR(50),
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);
```

### 2. Entidades (Terceros con tributación)

```sql
CREATE TABLE entidades (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  empresa_id UUID NOT NULL REFERENCES empresas(id) ON DELETE RESTRICT,
  tipo_entidad VARCHAR(20) NOT NULL CHECK (tipo_entidad IN ('cliente', 'proveedor', 'empleado', 'otro')),
  tipo_documento VARCHAR(10) NOT NULL,
  numero_documento VARCHAR(20) NOT NULL,
  razon_social VARCHAR(300) NOT NULL,
  direccion VARCHAR(200),
  email VARCHAR(100),
  telefono VARCHAR(30),
  regimen_fiscal VARCHAR(30) CHECK (regimen_fiscal IN ('comun', 'simplificado', 'gran_contribuyente')),
  responsable_iva BOOLEAN DEFAULT false,
  agente_retencion BOOLEAN DEFAULT false,
  autoretenedor BOOLEAN DEFAULT false,
  gran_contribuyente BOOLEAN DEFAULT false,
  activo BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (empresa_id, tipo_documento, numero_documento)
);
```

### 3. Plan de Cuentas con validación de estructura

```sql
CREATE TABLE cuentas (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  empresa_id UUID NOT NULL REFERENCES empresas(id) ON DELETE RESTRICT,
  codigo VARCHAR(20) NOT NULL,
  nombre VARCHAR(200) NOT NULL,
  nivel INTEGER NOT NULL CHECK (nivel BETWEEN 1 AND 8),
  cuenta_padre_id UUID REFERENCES cuentas(id) ON DELETE RESTRICT,
  naturaleza VARCHAR(10) NOT NULL CHECK (naturaleza IN ('deudora', 'acreedora')),
  acepta_movimiento BOOLEAN DEFAULT false,
  activa BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (empresa_id, codigo),
  CHECK (
    CASE nivel
      WHEN 1 THEN LENGTH(codigo) = 1
      WHEN 2 THEN LENGTH(codigo) = 2
      WHEN 3 THEN LENGTH(codigo) = 4
      WHEN 4 THEN LENGTH(codigo) = 6
      WHEN 5 THEN LENGTH(codigo) = 8
      ELSE LENGTH(codigo) BETWEEN 1 AND 20
    END
  )
);
```

### 4. Centros de Costo

```sql
CREATE TABLE centros_costos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  empresa_id UUID NOT NULL REFERENCES empresas(id) ON DELETE RESTRICT,
  codigo VARCHAR(20) NOT NULL,
  nombre VARCHAR(200) NOT NULL,
  nivel INTEGER NOT NULL DEFAULT 1,
  centro_padre_id UUID REFERENCES centros_costos(id) ON DELETE RESTRICT,
  tipo VARCHAR(30) CHECK (tipo IN ('sucursal', 'proyecto', 'departamento', 'otro')),
  activo BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (empresa_id, codigo)
);
```

### 5. Periodos Contables

```sql
CREATE TABLE periodos_contables (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  empresa_id UUID NOT NULL REFERENCES empresas(id) ON DELETE RESTRICT,
  año INTEGER NOT NULL,
  mes INTEGER NOT NULL CHECK (mes BETWEEN 1 AND 12),
  fecha_inicio DATE NOT NULL,
  fecha_fin DATE NOT NULL,
  estado VARCHAR(10) DEFAULT 'abierto' CHECK (estado IN ('abierto', 'cerrado')),
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (empresa_id, año, mes)
);
```

### 6. Secuencias de Numeración

```sql
CREATE TABLE secuencias_numeracion (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  empresa_id UUID NOT NULL REFERENCES empresas(id) ON DELETE RESTRICT,
  tipo_documento VARCHAR(20) NOT NULL,
  prefijo VARCHAR(10) NOT NULL DEFAULT '',
  consecutivo_actual INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (empresa_id, tipo_documento, prefijo)
);
```

### 7. Impuestos y Retenciones

```sql
CREATE TABLE impuestos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  empresa_id UUID NOT NULL REFERENCES empresas(id) ON DELETE RESTRICT,
  codigo VARCHAR(10) NOT NULL,
  nombre VARCHAR(100) NOT NULL,
  porcentaje NUMERIC(5,2) NOT NULL CHECK (porcentaje >= 0),
  tipo VARCHAR(20) NOT NULL CHECK (tipo IN ('iva', 'retefuente', 'reteica', 'retiva')),
  aplica_sobre VARCHAR(10) NOT NULL CHECK (aplica_sobre IN ('base', 'total')),
  activo BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (empresa_id, codigo)
);
```

### 8. Documentos (Cabecera de Asientos)

```sql
CREATE TABLE documentos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  empresa_id UUID NOT NULL REFERENCES empresas(id) ON DELETE RESTRICT,
  tipo_documento VARCHAR(20) NOT NULL,
  prefijo VARCHAR(10) DEFAULT '',
  numero_consecutivo INTEGER NOT NULL,
  fecha_documento DATE NOT NULL,
  descripcion TEXT,
  estado VARCHAR(20) DEFAULT 'borrador' CHECK (estado IN ('borrador', 'aprobado', 'anulado')),
  periodo_contable_id UUID NOT NULL REFERENCES periodos_contables(id) ON DELETE RESTRICT,
  created_by UUID,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (empresa_id, tipo_documento, prefijo, numero_consecutivo)
);

CREATE RULE no_delete_documentos AS ON DELETE TO documentos DO INSTEAD NOTHING;
```

### 9. Detalle de Asientos (Líneas Contables) — Libro Mayor

```sql
CREATE TABLE detalle_asientos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  empresa_id UUID NOT NULL REFERENCES empresas(id) ON DELETE RESTRICT,
  documento_id UUID NOT NULL REFERENCES documentos(id) ON DELETE CASCADE,
  cuenta_id UUID NOT NULL REFERENCES cuentas(id) ON DELETE RESTRICT,
  centro_costo_id UUID REFERENCES centros_costos(id) ON DELETE RESTRICT,
  tercero_id UUID REFERENCES entidades(id) ON DELETE RESTRICT,
  debito NUMERIC(18,4) DEFAULT 0 CHECK (debito >= 0),
  credito NUMERIC(18,4) DEFAULT 0 CHECK (credito >= 0),
  base_gravable NUMERIC(18,4),
  impuesto_id UUID REFERENCES impuestos(id) ON DELETE RESTRICT,
  descripcion TEXT,
  created_at TIMESTAMPTZ DEFAULT now(),
  CHECK (
    (debito > 0 AND credito = 0) OR
    (credito > 0 AND debito = 0)
  )
);
```

### 10. Saldos Acumulados (Cache)

```sql
CREATE TABLE saldos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  empresa_id UUID NOT NULL REFERENCES empresas(id) ON DELETE RESTRICT,
  cuenta_id UUID NOT NULL REFERENCES cuentas(id) ON DELETE RESTRICT,
  año INTEGER NOT NULL,
  mes INTEGER NOT NULL CHECK (mes BETWEEN 1 AND 12),
  saldo_debito NUMERIC(18,4) DEFAULT 0,
  saldo_credito NUMERIC(18,4) DEFAULT 0,
  total_movimientos INTEGER DEFAULT 0,
  ultima_actualizacion TIMESTAMPTZ DEFAULT now(),
  UNIQUE (empresa_id, cuenta_id, año, mes)
);
```

### 11. Auditoría

```sql
CREATE TABLE auditoria_log (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  empresa_id UUID NOT NULL REFERENCES empresas(id) ON DELETE RESTRICT,
  tabla_nombre VARCHAR(50) NOT NULL,
  operacion VARCHAR(10) NOT NULL CHECK (operacion IN ('INSERT', 'UPDATE', 'DELETE')),
  registro_id UUID NOT NULL,
  datos_anteriores JSONB,
  datos_nuevos JSONB,
  usuario_id UUID,
  ip_address VARCHAR(45),
  created_at TIMESTAMPTZ DEFAULT now()
);
```

### 12. Índices

```sql
CREATE INDEX idx_documentos_fecha ON documentos(fecha_documento);
CREATE INDEX idx_documentos_estado ON documentos(estado);
CREATE INDEX idx_documentos_empresa_periodo ON documentos(empresa_id, periodo_contable_id);
CREATE INDEX idx_detalle_documento ON detalle_asientos(documento_id);
CREATE INDEX idx_detalle_cuenta ON detalle_asientos(cuenta_id);
CREATE INDEX idx_detalle_centro_costo ON detalle_asientos(centro_costo_id);
CREATE INDEX idx_detalle_tercero ON detalle_asientos(tercero_id);
CREATE INDEX idx_detalle_empresa_cuenta ON detalle_asientos(empresa_id, cuenta_id);
CREATE INDEX idx_saldos_periodo ON saldos(año, mes);
CREATE INDEX idx_saldos_consulta ON saldos(empresa_id, cuenta_id, año, mes);
CREATE INDEX idx_auditoria_tabla ON auditoria_log(tabla_nombre, registro_id);
CREATE INDEX idx_cuentas_padre ON cuentas(cuenta_padre_id);
```

---

## C) TRIGGERS DE POSTGRESQL

### Trigger 1: Validar Partida Doble al Aprobar

```sql
CREATE OR REPLACE FUNCTION fn_validar_partida_doble()
RETURNS TRIGGER AS $$
DECLARE
  total_debito NUMERIC(18,4);
  total_credito NUMERIC(18,4);
  num_lineas INTEGER;
BEGIN
  IF NEW.estado = 'aprobado' AND (OLD.estado IS NULL OR OLD.estado = 'borrador') THEN
    SELECT COUNT(*), COALESCE(SUM(debito), 0), COALESCE(SUM(credito), 0)
    INTO num_lineas, total_debito, total_credito
    FROM detalle_asientos
    WHERE documento_id = NEW.id;

    IF num_lineas < 2 THEN
      RAISE EXCEPTION 'El asiento debe tener al menos 2 líneas (débito y crédito)';
    END IF;

    IF ABS(total_debito - total_credito) > 0.0001 THEN
      RAISE EXCEPTION 'El asiento no está cuadrado: débitos=%, créditos=%', total_debito, total_credito;
    END IF;
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_validar_partida_doble
  BEFORE UPDATE ON documentos
  FOR EACH ROW
  EXECUTE FUNCTION fn_validar_partida_doble();
```

### Trigger 2: Actualizar Saldos Cache al Aprobar

```sql
CREATE OR REPLACE FUNCTION fn_actualizar_saldos()
RETURNS TRIGGER AS $$
DECLARE
  detalle RECORD;
  año_int INTEGER;
  mes_int INTEGER;
BEGIN
  IF NEW.estado = 'aprobado' AND OLD.estado = 'borrador' THEN
    año_int := EXTRACT(YEAR FROM NEW.fecha_documento);
    mes_int := EXTRACT(MONTH FROM NEW.fecha_documento);

    FOR detalle IN
      SELECT cuenta_id, debito, credito
      FROM detalle_asientos
      WHERE documento_id = NEW.id
    LOOP
      INSERT INTO saldos (empresa_id, cuenta_id, año, mes, saldo_debito, saldo_credito, total_movimientos, ultima_actualizacion)
      VALUES (NEW.empresa_id, detalle.cuenta_id, año_int, mes_int, detalle.debito, detalle.credito, 1, now())
      ON CONFLICT (empresa_id, cuenta_id, año, mes)
      DO UPDATE SET
        saldo_debito = saldos.saldo_debito + detalle.debito,
        saldo_credito = saldos.saldo_credito + detalle.credito,
        total_movimientos = saldos.total_movimientos + 1,
        ultima_actualizacion = now();
    END LOOP;
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_actualizar_saldos
  AFTER UPDATE ON documentos
  FOR EACH ROW
  EXECUTE FUNCTION fn_actualizar_saldos();
```

### Trigger 3: Recalcular Saldos al Revertir Anulación

```sql
CREATE OR REPLACE FUNCTION fn_revertir_saldos_anulacion()
RETURNS TRIGGER AS $$
DECLARE
  detalle RECORD;
  año_int INTEGER;
  mes_int INTEGER;
BEGIN
  IF NEW.estado = 'anulado' AND OLD.estado = 'aprobado' THEN
    año_int := EXTRACT(YEAR FROM NEW.fecha_documento);
    mes_int := EXTRACT(MONTH FROM NEW.fecha_documento);

    FOR detalle IN
      SELECT cuenta_id, debito, credito
      FROM detalle_asientos
      WHERE documento_id = NEW.id
    LOOP
      INSERT INTO saldos (empresa_id, cuenta_id, año, mes, saldo_debito, saldo_credito, total_movimientos, ultima_actualizacion)
      VALUES (NEW.empresa_id, detalle.cuenta_id, año_int, mes_int, 0, 0, 0, now())
      ON CONFLICT (empresa_id, cuenta_id, año, mes)
      DO UPDATE SET
        saldo_debito = saldos.saldo_debito - detalle.debito,
        saldo_credito = saldos.saldo_credito - detalle.credito,
        total_movimientos = saldos.total_movimientos - 1,
        ultima_actualizacion = now();
    END LOOP;
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_revertir_saldos_anulacion
  AFTER UPDATE ON documentos
  FOR EACH ROW
  EXECUTE FUNCTION fn_revertir_saldos_anulacion();
```

### Trigger 4: Bloquear Modificación de Asientos Aprobados

```sql
CREATE OR REPLACE FUNCTION fn_no_update_documento_approved()
RETURNS TRIGGER AS $$
BEGIN
  IF OLD.estado = 'aprobado' AND NEW.estado NOT IN ('aprobado', 'anulado') THEN
    RAISE EXCEPTION 'Un asiento aprobado solo puede cambiar a anulado';
  END IF;
  IF OLD.estado = 'aprobado' AND NEW.estado = 'aprobado' THEN
    IF NEW.descripcion IS DISTINCT FROM OLD.descripcion OR
       NEW.fecha_documento IS DISTINCT FROM OLD.fecha_documento OR
       NEW.periodo_contable_id IS DISTINCT FROM OLD.periodo_contable_id THEN
      RAISE EXCEPTION 'No se pueden modificar datos de un asiento aprobado';
    END IF;
  END IF;
  IF OLD.estado = 'anulado' THEN
    RAISE EXCEPTION 'No se puede modificar un asiento anulado';
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_no_update_documento_approved
  BEFORE UPDATE ON documentos
  FOR EACH ROW
  EXECUTE FUNCTION fn_no_update_documento_approved();
```

```sql
CREATE OR REPLACE FUNCTION fn_no_update_detalle_approved()
RETURNS TRIGGER AS $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM documentos
    WHERE id = NEW.documento_id AND estado != 'borrador'
  ) THEN
    RAISE EXCEPTION 'No se puede modificar un detalle de un asiento que no está en borrador';
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_no_update_detalle_approved
  BEFORE UPDATE ON detalle_asientos
  FOR EACH ROW
  EXECUTE FUNCTION fn_no_update_detalle_approved();
```

```sql
CREATE OR REPLACE FUNCTION fn_no_delete_detalle_approved()
RETURNS TRIGGER AS $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM documentos
    WHERE id = OLD.documento_id AND estado != 'borrador'
  ) THEN
    RAISE EXCEPTION 'No se puede eliminar un detalle de un asiento que no está en borrador';
  END IF;
  RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_no_delete_detalle_approved
  BEFORE DELETE ON detalle_asientos
  FOR EACH ROW
  EXECUTE FUNCTION fn_no_delete_detalle_approved();
```

### Función: Recalcular Saldos desde Libro Mayor

```sql
CREATE OR REPLACE FUNCTION fn_recalcular_saldos(
  p_empresa_id UUID,
  p_año INTEGER,
  p_mes INTEGER
) RETURNS VOID AS $$
BEGIN
  DELETE FROM saldos
  WHERE empresa_id = p_empresa_id AND año = p_año AND mes = p_mes;

  INSERT INTO saldos (empresa_id, cuenta_id, año, mes, saldo_debito, saldo_credito, total_movimientos)
  SELECT
    d.empresa_id,
    d.cuenta_id,
    p_año,
    p_mes,
    SUM(d.debito),
    SUM(d.credito),
    COUNT(*)
  FROM detalle_asientos d
  JOIN documentos doc ON doc.id = d.documento_id
  WHERE d.empresa_id = p_empresa_id
    AND doc.estado = 'aprobado'
    AND EXTRACT(YEAR FROM doc.fecha_documento) = p_año
    AND EXTRACT(MONTH FROM doc.fecha_documento) = p_mes
  GROUP BY d.empresa_id, d.cuenta_id;

  UPDATE saldos
  SET ultima_actualizacion = now()
  WHERE empresa_id = p_empresa_id AND año = p_año AND mes = p_mes;
END;
$$ LANGUAGE plpgsql;
```

---

## D) ARQUITECTURA DE LA API (Endpoints REST)

Prefijo base: `/api/v1/contabilidad`

| Recurso | Métodos | Descripción |
|---|---|---|
| `/entidades` | GET, POST, PATCH | CRUD terceros (filtro `?tipo_entidad=`) |
| `/cuentas` | GET, POST, PATCH | CRUD plan de cuentas (`?padre_id=` para árbol) |
| `/cuentas/:id/saldo` | GET | Saldo actual de una cuenta |
| `/centros-costos` | GET, POST, PATCH | CRUD centros de costo jerárquicos |
| `/impuestos` | GET, POST, PATCH | CRUD tasas impositivas |
| `/periodos` | GET, POST, PATCH | Apertura/cierre de periodos |
| `/periodos/:id/recalcular-saldos` | POST | Recalcula saldos cache desde libro mayor |
| `/secuencias` | GET, POST | Gestión de consecutivos por tipo documento |
| `/secuencias/siguiente` | GET | Obtiene siguiente consecutivo (`?tipo=&prefijo=`) |
| `/documentos` | GET, POST | Listar y crear documentos en borrador |
| `/documentos/:id` | GET | Obtener documento con detalles |
| `/documentos/:id/detalles` | GET, POST, DELETE | CRUD líneas de detalle (solo borrador) |
| `/documentos/:id/aprobar` | PATCH | Cambiar estado a aprobado |
| `/documentos/:id/anular` | PATCH | Reversión contable + marcar anulado |
| `/saldos` | GET | Consultar `?cuenta_id=&año=&mes=` |
| `/reportes/balance-comprobacion` | GET | Sumas y saldos por cuenta en un periodo |
| `/reportes/balance-general` | GET | Activo - Pasivo - Patrimonio en una fecha |
| `/reportes/estado-resultados` | GET | Ingresos - Gastos en un periodo |
| `/reportes/libro-diario` | GET | Todos los asientos en un rango de fechas |
| `/reportes/libro-mayor` | GET | Movimientos de una cuenta en un periodo |
| `/reportes/auxiliar-cuenta` | GET | Detalle de una cuenta con saldo inicial |
| `/reportes/auxiliar-tercero` | GET | Movimientos de un tercero en un periodo |
| `/reportes/flujo-efectivo` | GET | Estado de flujo de efectivo |
| `/reportes/cambios-patrimonio` | GET | Estado de cambios en el patrimonio |

---

## E) SEGURIDAD (NestJS Guards)

Supabase se usa solo como PostgreSQL hosting (Opción B). No hay RLS.

### Autenticación
- Módulo NestJS con JWT propio (access + refresh tokens).
- Guard global `AuthGuard` valida token en cada request.
- Payload JWT contiene: userId, empresaId, roles[], email.

### Roles

| Rol | Permisos |
|---|---|
| `contador` | CRUD completo en borradores, aprobar asientos, reportes |
| `auxiliar` | Crear borradores, consultar documentos y saldos |
| `auditor` | Solo lectura en todas las tablas (incluye `auditoria_log`) |
| `admin` | Gestión de periodos, usuarios, configuración, recálculo de saldos |

### Multi-compañía
- Cada usuario pertenece a una empresa.
- `empresa_id` se inyecta automáticamente desde el JWT en cada servicio.
- Todas las consultas filtran por `empresa_id` del usuario autenticado.
- Un usuario no puede ver datos de otra empresa.

### Medidas adicionales
- Helmet para headers de seguridad HTTP
- Rate-limiting global
- Validación de DTOs con `class-validator` y transformación de tipos
- Sanitización de entradas
- `created_by` y `empresa_id` poblados automáticamente desde JWT en cada inserción

---

## F) ESTRUCTURA DE MÓDULOS EN NESTJS

```
src/
  modules/
    empresas/          → Gestión de empresas (setup inicial)
    auth/              → JWT, guards, decoradores (@CurrentUser, @Roles, @Empresa)
    entidades/         → CRUD de terceros con datos tributarios
    cuentas/           → Plan de cuentas jerárquico con validación de estructura
    centros-costos/    → CRUD jerárquico de centros de costo
    impuestos/         → Configuración de tasas
    periodos/          → Gestión de periodos contables + recálculo de saldos
    secuencias/        → Gestión de numeración transaccional segura
    documentos/        → Cabecera + detalle, cambios de estado, triggers DB
    saldos/            → Consulta de saldos acumulados (cache)
    reportes/          → Balance comprobación, libro diario, libro mayor, auxiliares, EEFF
    auditoria/         → Consulta de logs de auditoría
  common/
    database/          → Módulo de conexión PostgreSQL (Supabase)
    dto/               → DTOs base, paginación
    filters/           → Exception filters globales
```

---

## G) PLAN DE IMPLEMENTACIÓN (Orden sugerido)

| Fase | Módulo | Depende de |
|---|---|---|
| 1 | `empresas` + `auth` — Setup inicial y JWT | — |
| 2 | `database` — conexión Supabase/PostgreSQL | — |
| 3 | `entidades` | auth, database, empresas |
| 4 | `cuentas` | auth, database, empresas |
| 5 | `centros-costos` | auth, database, empresas |
| 6 | `impuestos` | auth, database, empresas |
| 7 | `periodos` | auth, database, empresas |
| 8 | `secuencias` | auth, database, empresas |
| 9 | `documentos` + `detalle_asientos` + triggers SQL | entidades, cuentas, centros-costos, periodos, impuestos, secuencias |
| 10 | `saldos` (consulta) + función recálculo | documentos |
| 11 | `reportes` | saldos, cuentas, documentos |
| 12 | `auditoria` (consulta de logs) | — |
