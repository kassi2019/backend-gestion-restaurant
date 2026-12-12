import { IsString, IsNotEmpty, IsOptional, IsInt, IsArray, IsEnum, Min, ValidateNested } from 'class-validator';
import { TypeAbonnement } from '../../common/enums';
import { Type } from 'class-transformer';

class ZoneDto {
  @IsString() @IsNotEmpty()
  nom: string;

  @IsNotEmpty()
  coefficient: number;
}

export class CreerRestaurantDto {
  // ── Restaurant ──
  @IsString() @IsNotEmpty()
  nom: string;

  @IsString() @IsNotEmpty()
  adresse: string;

  @IsOptional() @IsString()
  telephone?: string;

  @IsOptional() @IsString()
  devise?: string;

  @IsOptional() @IsEnum(TypeAbonnement)
  typeAbonnement?: TypeAbonnement;

  @IsInt() @Min(1)
  dureeJours: number;

  // ── Admin ──
  @IsString() @IsNotEmpty()
  adminNom: string;

  @IsString() @IsNotEmpty()
  adminTelephone: string;

  @IsString() @IsNotEmpty()
  adminMotDePasse: string;

  // ── Modules ──
  @IsArray() @IsInt({ each: true })
  moduleIds: number[];

  // ── Zones ──
  @IsOptional() @IsArray() @ValidateNested({ each: true }) @Type(() => ZoneDto)
  zones?: ZoneDto[];
}
