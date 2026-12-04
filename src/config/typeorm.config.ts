
import { TypeOrmModuleOptions } from '@nestjs/typeorm';
import * as dotenv from 'dotenv';

dotenv.config();

export const typeormConnectionConfig: TypeOrmModuleOptions = {
    type: 'oracle',
    host: process.env.ORACLE_HOST,
    port: Number(process.env.ORACLE_PORT) || 1521,
    username: process.env.ORACLE_USER,
    password: process.env.ORACLE_PASSWORD,
    serviceName: process.env.ORACLE_SERVICE,

    autoLoadEntities: true,
    synchronize: true,
    logging: process.env.NODE_ENV !== 'production',
};
