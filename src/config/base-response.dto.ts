import { ApiProperty } from '@nestjs/swagger';

export class BaseResponseDto {
    @ApiProperty({ description: 'Unique identifier', example: '1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d', format: 'uuid' })
    id: string;

    @ApiProperty({ description: 'Creation timestamp', example: '2026-12-03T10:15:30.000Z' })
    created_at: Date;

    @ApiProperty({ description: 'Last update timestamp', example: '2026-12-03T10:15:30.000Z' })
    updated_at: Date;

    @ApiProperty({ description: 'Soft-delete timestamp', example: null, nullable: true })
    deleted_at: Date | null;
}