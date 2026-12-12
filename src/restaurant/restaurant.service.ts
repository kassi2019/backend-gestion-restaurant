import { BadRequestException, Injectable } from '@nestjs/common';
import { PrismaService } from '../prisma/prisma.service';

@Injectable()
export class RestaurantService {
  constructor(private prisma: PrismaService) {}

  async create(data: { nom: string; adresse: string; telephone?: string; devise?: string; logo?: string }) {
    return this.prisma.restaurant.create({ data });
  }

  async findAll() {
    return this.prisma.restaurant.findMany();
  }

  async findOne(id: number) {
    return this.prisma.restaurant.findUnique({ where: { id } });
  }

  async getPublicInfo(id: number) {
    const resto = await this.prisma.restaurant.findUnique({
      where: { id },
      select: { id: true, nom: true, devise: true, statut: true, dateReouverture: true, modeGestion: true },
    });
    // Vérifier réouverture automatique
    if (resto?.statut === 'FERME' && resto.dateReouverture && new Date() >= resto.dateReouverture) {
      await this.prisma.restaurant.update({
        where: { id },
        data: { statut: 'OUVERT', dateReouverture: null },
      });
      return { ...resto, statut: 'OUVERT', dateReouverture: null };
    }
    return resto;
  }

  async update(id: number, data: { nom?: string; adresse?: string; devise?: string; telephone?: string; statut?: string; dateReouverture?: string; logo?: string; modeGestion?: string; zonesTarifaires?: string; ticketImpressionAuto?: boolean; ticketCommandeAuto?: boolean; ticketExemplaires?: number; ticketMessage?: string | null }) {
    const updateData: any = {};
    // Ticket de caisse (Paramètres > Caisse et périphériques)
    if (data.ticketImpressionAuto !== undefined) updateData.ticketImpressionAuto = data.ticketImpressionAuto === true || String(data.ticketImpressionAuto) === 'true';
    if (data.ticketCommandeAuto !== undefined) updateData.ticketCommandeAuto = data.ticketCommandeAuto === true || String(data.ticketCommandeAuto) === 'true';
    if (data.ticketExemplaires !== undefined) {
      const n = Number(data.ticketExemplaires);
      if (!Number.isInteger(n) || n < 1 || n > 5) throw new BadRequestException('Nombre d’exemplaires du ticket : de 1 à 5.');
      updateData.ticketExemplaires = n;
    }
    if (data.ticketMessage !== undefined) {
      const m = String(data.ticketMessage ?? '').trim();
      if (m.length > 300) throw new BadRequestException('Message du ticket : 300 caractères au maximum.');
      updateData.ticketMessage = m;
    }
    if (data.nom !== undefined) updateData.nom = data.nom;
    if (data.adresse !== undefined) updateData.adresse = data.adresse;
    if (data.devise !== undefined) updateData.devise = data.devise;
    if (data.telephone !== undefined) updateData.telephone = data.telephone;
    if (data.logo !== undefined) updateData.logo = data.logo;
    if (data.modeGestion !== undefined) updateData.modeGestion = data.modeGestion;
    if (data.zonesTarifaires !== undefined) updateData.zonesTarifaires = data.zonesTarifaires;
    if (data.statut !== undefined) updateData.statut = data.statut as any;
    if (data.dateReouverture !== undefined) updateData.dateReouverture = new Date(data.dateReouverture);
    return this.prisma.restaurant.update({
      where: { id },
      data: updateData,
    });
  }
}
