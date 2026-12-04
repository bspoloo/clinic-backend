import { ApiProperty } from '@nestjs/swagger';
import { IsNotEmpty, IsString, IsUUID, MaxLength } from 'class-validator';

export class CreatePrescriptionDetailDto {
    @ApiProperty({ example: 'Ibuprofen 400mg' })
    @IsString()
    @IsNotEmpty()
    @MaxLength(100)
    dosage: string;

    @ApiProperty({ example: 'Every 8 hours' })
    @IsString()
    @IsNotEmpty()
    @MaxLength(100)
    frequency: string;

    @ApiProperty({ example: '5 days' })
    @IsString()
    @IsNotEmpty()
    @MaxLength(100)
    duration: string;

    @ApiProperty({ example: '7c9e6f5d-4b3a-2918-8f7e-6d5c4b3a2918', format: 'uuid' })
    @IsUUID()
    productId: string;
}