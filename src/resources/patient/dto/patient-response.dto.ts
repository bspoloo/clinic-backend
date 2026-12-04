import { ApiProperty } from '@nestjs/swagger';
import { BaseResponseDto } from '../../../config/base-response.dto.js';

export class PatientResponseDto extends BaseResponseDto {
    @ApiProperty({ example: '12345678' })
    documentId: string;

    @ApiProperty({ example: 'Juan' })
    firstName: string;

    @ApiProperty({ example: 'Perez' })
    lastNamePaternal: string;

    @ApiProperty({ example: 'Gomez', nullable: true })
    lastNameMaternal: string | null;

    @ApiProperty({ example: '1990-05-20T00:00:00.000Z' })
    birthDate: Date;

    @ApiProperty({ example: 36 })
    age: number;
}