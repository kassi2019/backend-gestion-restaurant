// Valeurs autorisées des colonnes de statut / type.
// SQL Server ne gère pas les enums Prisma : les colonnes sont des NVARCHAR,
// et ces constantes remplacent les enums générés autrefois par @prisma/client.

export const TypeAbonnement = {
  TRIAL: 'TRIAL',
  MENSUEL: 'MENSUEL',
  TRIMESTRIEL: 'TRIMESTRIEL',
  ANNUEL: 'ANNUEL',
} as const;
export type TypeAbonnement = (typeof TypeAbonnement)[keyof typeof TypeAbonnement];

export const StatutRestaurant = {
  OUVERT: 'OUVERT',
  FERME: 'FERME',
} as const;
export type StatutRestaurant = (typeof StatutRestaurant)[keyof typeof StatutRestaurant];

export const ModeGestion = {
  SERVEUR: 'SERVEUR',
  RECEPTION: 'RECEPTION',
  CAISSE: 'CAISSE',
} as const;
export type ModeGestion = (typeof ModeGestion)[keyof typeof ModeGestion];

export const Role = {
  SUPER_ADMIN: 'SUPER_ADMIN',
  ADMIN: 'ADMIN',
  MANAGER: 'MANAGER',
  RECEPTIONNISTE: 'RECEPTIONNISTE',
  SERVEUR: 'SERVEUR',
  CUISINE: 'CUISINE',
  BAR: 'BAR',
  CAISSIER: 'CAISSIER',
  LIVREUR: 'LIVREUR',
} as const;
export type Role = (typeof Role)[keyof typeof Role];

export const StatutUtilisateur = {
  ACTIF: 'ACTIF',
  INACTIF: 'INACTIF',
  CONGE: 'CONGE',
  SUSPENDU: 'SUSPENDU',
} as const;
export type StatutUtilisateur = (typeof StatutUtilisateur)[keyof typeof StatutUtilisateur];

export const StatutTable = {
  LIBRE: 'LIBRE',
  OCCUPEE: 'OCCUPEE',
  RESERVEE: 'RESERVEE',
} as const;
export type StatutTable = (typeof StatutTable)[keyof typeof StatutTable];

export const Destination = {
  BAR: 'BAR',
  CUISINE: 'CUISINE',
  DESSERT: 'DESSERT',
} as const;
export type Destination = (typeof Destination)[keyof typeof Destination];

export const StatutSession = {
  ACTIVE: 'ACTIVE',
  TERMINEE: 'TERMINEE',
} as const;
export type StatutSession = (typeof StatutSession)[keyof typeof StatutSession];

export const TypeCommande = {
  SUR_PLACE: 'SUR_PLACE',
  A_EMPORTER: 'A_EMPORTER',
} as const;
export type TypeCommande = (typeof TypeCommande)[keyof typeof TypeCommande];

export const StatutCommande = {
  EN_ATTENTE: 'EN_ATTENTE',
  VALIDEE: 'VALIDEE',
  SERVEUR_VALIDE: 'SERVEUR_VALIDE',
  RECEPTION_VALIDE: 'RECEPTION_VALIDE',
  EN_PREPARATION: 'EN_PREPARATION',
  PRETE: 'PRETE',
  SERVIE: 'SERVIE',
  PAYEE: 'PAYEE',
  ANNULEE: 'ANNULEE',
} as const;
export type StatutCommande = (typeof StatutCommande)[keyof typeof StatutCommande];

export const RemiseType = {
  POURCENTAGE: 'POURCENTAGE',
  MONTANT: 'MONTANT',
} as const;
export type RemiseType = (typeof RemiseType)[keyof typeof RemiseType];

export const ModePaiement = {
  ESPECES: 'ESPECES',
  MOBILE_MONEY: 'MOBILE_MONEY',
  CARTE_BANCAIRE: 'CARTE_BANCAIRE',
} as const;
export type ModePaiement = (typeof ModePaiement)[keyof typeof ModePaiement];

export const StatutPaiement = {
  NON_PAYEE: 'NON_PAYEE',
  PAYEE: 'PAYEE',
  REMBOURSEE: 'REMBOURSEE',
} as const;
export type StatutPaiement = (typeof StatutPaiement)[keyof typeof StatutPaiement];

export const StatutLivraison = {
  A_LIVRER: 'A_LIVRER',
  EN_COURS: 'EN_COURS',
  LIVREE: 'LIVREE',
  ECHEC: 'ECHEC',
} as const;
export type StatutLivraison = (typeof StatutLivraison)[keyof typeof StatutLivraison];

export const StatutPreparation = {
  EN_PREPARATION: 'EN_PREPARATION',
  PRET: 'PRET',
} as const;
export type StatutPreparation = (typeof StatutPreparation)[keyof typeof StatutPreparation];

export const StatutPlanning = {
  ACTIF: 'ACTIF',
  ABSENT: 'ABSENT',
  CONGE: 'CONGE',
} as const;
export type StatutPlanning = (typeof StatutPlanning)[keyof typeof StatutPlanning];

export const StatutAffectation = {
  ACTIF: 'ACTIF',
  INACTIF: 'INACTIF',
} as const;
export type StatutAffectation = (typeof StatutAffectation)[keyof typeof StatutAffectation];

export const TypeCloture = {
  CAISSIER: 'CAISSIER',
  GLOBAL: 'GLOBAL',
} as const;
export type TypeCloture = (typeof TypeCloture)[keyof typeof TypeCloture];

export const StatutReservation = {
  EN_ATTENTE: 'EN_ATTENTE',
  CONFIRMEE: 'CONFIRMEE',
  ANNULEE: 'ANNULEE',
  HONOREE: 'HONOREE',
} as const;
export type StatutReservation = (typeof StatutReservation)[keyof typeof StatutReservation];

export const StatutPaiementAbo = {
  EN_ATTENTE: 'EN_ATTENTE',
  CONFIRME: 'CONFIRME',
  REJETE: 'REJETE',
} as const;
export type StatutPaiementAbo = (typeof StatutPaiementAbo)[keyof typeof StatutPaiementAbo];
