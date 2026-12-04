import { ApiProperty } from '@nestjs/swagger';
import { IsInt } from 'class-validator';

export class UpdateStockDto {
    @ApiProperty({ description: 'Positive to increment, negative to decrement', example: -5 })
    @IsInt()
    delta: number;
}