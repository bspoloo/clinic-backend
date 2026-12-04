import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsEnum, IsInt, IsOptional, IsString, Max, MaxLength, Min } from 'class-validator';

export class CreateOdontogramDetailDto {
    @ApiProperty({ example: 11, minimum: 11, maximum: 48 })
    @IsInt()
    @Min(11)
    @Max(48)
    toothNumber: number;

    @ApiProperty({ example: 'OCCLUSAL', enum: ['OCCLUSAL', 'MESIAL', 'DISTAL', 'VESTIBULAR', 'LINGUAL'] })
    @IsEnum(['OCCLUSAL', 'MESIAL', 'DISTAL', 'VESTIBULAR', 'LINGUAL'])
    surface: 'OCCLUSAL' | 'MESIAL' | 'DISTAL' | 'VESTIBULAR' | 'LINGUAL';

    @ApiProperty({ example: 'Caries', maxLength: 120 })
    @IsString()
    @MaxLength(120)
    diagnosis: string;

    @ApiPropertyOptional({ example: 'Composite filling', nullable: true })
    @IsOptional()
    @IsString()
    @MaxLength(200)
    treatment?: string | null;
}