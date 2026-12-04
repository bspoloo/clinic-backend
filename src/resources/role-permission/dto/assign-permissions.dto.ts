import { ApiProperty } from '@nestjs/swagger';
import { ArrayNotEmpty, IsArray, IsUUID } from 'class-validator';

export class AssignPermissionsDto {
    @ApiProperty({
        description: 'List of permission IDs to assign to the role',
        example: ['7c9e6f5d-4b3a-2918-8f7e-6d5c4b3a2918'],
        type: [String],
    })
    @IsArray()
    @ArrayNotEmpty()
    @IsUUID('all', { each: true })
    permissionIds: string[];
}