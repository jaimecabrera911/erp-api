import { Injectable, UnauthorizedException } from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import { ConfigService } from '@nestjs/config';
import { LoginDto } from './dto/login.dto';

@Injectable()
export class AuthService {
  constructor(
    private jwtService: JwtService,
    private configService: ConfigService,
  ) {}

  async login(dto: LoginDto) {
    const adminEmail =
      this.configService.get<string>('ADMIN_EMAIL') ?? 'admin@erp.com';
    const adminPassword =
      this.configService.get<string>('ADMIN_PASSWORD') ?? 'admin123';
    const companyId = this.configService.get<string>('DEFAULT_COMPANY_ID');

    if (dto.email !== adminEmail || dto.password !== adminPassword) {
      throw new UnauthorizedException('Invalid credentials');
    }

    const payload = {
      sub: '00000000-0000-0000-0000-000000000001',
      empresaId: companyId,
      roles: ['admin', 'accountant'],
      email: dto.email,
    };

    const accessToken = this.jwtService.sign(payload);

    return {
      accessToken,
      user: {
        id: payload.sub,
        email: payload.email,
        roles: payload.roles,
        companyId: payload.empresaId,
      },
    };
  }
}
