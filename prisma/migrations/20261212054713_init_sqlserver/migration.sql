BEGIN TRY

BEGIN TRAN;

-- CreateTable
CREATE TABLE [dbo].[Restaurant] (
    [id] INT NOT NULL IDENTITY(1,1),
    [nom] NVARCHAR(255) NOT NULL,
    [logo] NVARCHAR(500),
    [adresse] NVARCHAR(max) NOT NULL,
    [devise] NVARCHAR(10) NOT NULL CONSTRAINT [Restaurant_devise_df] DEFAULT '€',
    [telephone] NVARCHAR(30),
    [statut] NVARCHAR(30) NOT NULL CONSTRAINT [Restaurant_statut_df] DEFAULT 'OUVERT',
    [date_reouverture] DATETIME2,
    [type_abonnement] NVARCHAR(30) NOT NULL CONSTRAINT [Restaurant_type_abonnement_df] DEFAULT 'TRIAL',
    [date_fin_abonnement] DATETIME2,
    [derniere_notif_abonnement] DATETIME2,
    [mode_gestion] NVARCHAR(30) NOT NULL CONSTRAINT [Restaurant_mode_gestion_df] DEFAULT 'RECEPTION',
    [zones_tarifaires] NVARCHAR(max),
    CONSTRAINT [Restaurant_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[utilisateurs] (
    [id] INT NOT NULL IDENTITY(1,1),
    [nom] NVARCHAR(255) NOT NULL,
    [telephone] NVARCHAR(50) NOT NULL,
    [mot_de_passe] NVARCHAR(255) NOT NULL,
    [role] NVARCHAR(30) NOT NULL CONSTRAINT [utilisateurs_role_df] DEFAULT 'SERVEUR',
    [statut] NVARCHAR(30) NOT NULL CONSTRAINT [utilisateurs_statut_df] DEFAULT 'ACTIF',
    [photo] NVARCHAR(max),
    [jours_repos] NVARCHAR(30) CONSTRAINT [utilisateurs_jours_repos_df] DEFAULT '',
    [restaurant_id] INT NOT NULL,
    [date_creation] DATETIME2 NOT NULL CONSTRAINT [utilisateurs_date_creation_df] DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT [utilisateurs_pkey] PRIMARY KEY CLUSTERED ([id]),
    CONSTRAINT [utilisateurs_telephone_key] UNIQUE NONCLUSTERED ([telephone])
);

-- CreateTable
CREATE TABLE [dbo].[zones_tarifaires] (
    [id] INT NOT NULL IDENTITY(1,1),
    [nom] NVARCHAR(100) NOT NULL,
    [coefficient] DECIMAL(4,2) NOT NULL CONSTRAINT [zones_tarifaires_coefficient_df] DEFAULT 1.0,
    [restaurant_id] INT NOT NULL,
    CONSTRAINT [zones_tarifaires_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[tables_restaurant] (
    [id] INT NOT NULL IDENTITY(1,1),
    [numero] NVARCHAR(50) NOT NULL,
    [zone] NVARCHAR(100) NOT NULL,
    [zone_id] INT,
    [statut] NVARCHAR(30) NOT NULL CONSTRAINT [tables_restaurant_statut_df] DEFAULT 'LIBRE',
    [serveur_id] INT,
    [qr_code] NVARCHAR(max),
    [restaurant_id] INT NOT NULL,
    CONSTRAINT [tables_restaurant_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[categories_menu] (
    [id] INT NOT NULL IDENTITY(1,1),
    [nom] NVARCHAR(255) NOT NULL,
    [ordre_service] INT NOT NULL,
    [destination] NVARCHAR(30) NOT NULL CONSTRAINT [categories_menu_destination_df] DEFAULT 'CUISINE',
    [restaurant_id] INT NOT NULL,
    CONSTRAINT [categories_menu_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[menus] (
    [id] INT NOT NULL IDENTITY(1,1),
    [nom] NVARCHAR(255) NOT NULL,
    [prix] DECIMAL(10,2) NOT NULL,
    [image] NVARCHAR(max),
    [categorie_id] INT NOT NULL,
    [temps_preparation] INT NOT NULL CONSTRAINT [menus_temps_preparation_df] DEFAULT 15,
    [disponibilite] BIT NOT NULL CONSTRAINT [menus_disponibilite_df] DEFAULT 1,
    [disponible_demain] INT NOT NULL CONSTRAINT [menus_disponible_demain_df] DEFAULT 0,
    [stock] INT NOT NULL CONSTRAINT [menus_stock_df] DEFAULT -1,
    [cout_matiere] DECIMAL(10,2) CONSTRAINT [menus_cout_matiere_df] DEFAULT 0,
    [restaurant_id] INT NOT NULL,
    CONSTRAINT [menus_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[menu_variants] (
    [id] INT NOT NULL IDENTITY(1,1),
    [menu_id] INT NOT NULL,
    [nom] NVARCHAR(100) NOT NULL,
    [prix] DECIMAL(10,2) NOT NULL,
    [image] NVARCHAR(max),
    CONSTRAINT [menu_variants_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[accompagnements_gratuits] (
    [id] INT NOT NULL IDENTITY(1,1),
    [nom] NVARCHAR(255) NOT NULL,
    [menu_id] INT NOT NULL,
    [restaurant_id] INT NOT NULL,
    CONSTRAINT [accompagnements_gratuits_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[sessions_clients] (
    [id] INT NOT NULL IDENTITY(1,1),
    [session_key] NVARCHAR(100) NOT NULL,
    [table_id] INT NOT NULL,
    [date_arrivee] DATETIME2 NOT NULL CONSTRAINT [sessions_clients_date_arrivee_df] DEFAULT CURRENT_TIMESTAMP,
    [statut] NVARCHAR(30) NOT NULL CONSTRAINT [sessions_clients_statut_df] DEFAULT 'ACTIVE',
    [utilisateur_id] INT,
    CONSTRAINT [sessions_clients_pkey] PRIMARY KEY CLUSTERED ([id]),
    CONSTRAINT [sessions_clients_session_key_key] UNIQUE NONCLUSTERED ([session_key])
);

-- CreateTable
CREATE TABLE [dbo].[commandes] (
    [id] INT NOT NULL IDENTITY(1,1),
    [table_id] INT NOT NULL,
    [serveur_id] INT,
    [session_id] INT NOT NULL,
    [statut] NVARCHAR(30) NOT NULL CONSTRAINT [commandes_statut_df] DEFAULT 'EN_ATTENTE',
    [montant_total] DECIMAL(10,2) NOT NULL CONSTRAINT [commandes_montant_total_df] DEFAULT 0,
    [remise_type] NVARCHAR(30),
    [remise_valeur] DECIMAL(10,2),
    [remise_motif] NVARCHAR(255),
    [date_commande] DATETIME2 NOT NULL CONSTRAINT [commandes_date_commande_df] DEFAULT CURRENT_TIMESTAMP,
    [mode_paiement] NVARCHAR(30),
    [statut_paiement] NVARCHAR(30) NOT NULL CONSTRAINT [commandes_statut_paiement_df] DEFAULT 'NON_PAYEE',
    [date_paiement] DATETIME2,
    [caissier_id] INT,
    [client_ref] NVARCHAR(20),
    [device_id] NVARCHAR(64),
    [type_commande] NVARCHAR(30) NOT NULL CONSTRAINT [commandes_type_commande_df] DEFAULT 'SUR_PLACE',
    [adresse_livraison] NVARCHAR(max),
    [frais_livraison] DECIMAL(10,2),
    [statut_livraison] NVARCHAR(30),
    [livreur_id] INT,
    CONSTRAINT [commandes_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[factures] (
    [id] INT NOT NULL IDENTITY(1,1),
    [numero] NVARCHAR(50) NOT NULL,
    [commande_id] INT NOT NULL,
    [montant_total] DECIMAL(10,2) NOT NULL,
    [remise_type] NVARCHAR(30),
    [remise_valeur] DECIMAL(10,2),
    [remise_motif] NVARCHAR(255),
    [mode_paiement] NVARCHAR(30) NOT NULL,
    [date_facture] DATETIME2 NOT NULL CONSTRAINT [factures_date_facture_df] DEFAULT CURRENT_TIMESTAMP,
    [caissier_id] INT NOT NULL,
    CONSTRAINT [factures_pkey] PRIMARY KEY CLUSTERED ([id]),
    CONSTRAINT [factures_numero_key] UNIQUE NONCLUSTERED ([numero])
);

-- CreateTable
CREATE TABLE [dbo].[commande_details] (
    [id] INT NOT NULL IDENTITY(1,1),
    [commande_id] INT NOT NULL,
    [menu_id] INT NOT NULL,
    [variant_id] INT,
    [quantite] INT NOT NULL CONSTRAINT [commande_details_quantite_df] DEFAULT 1,
    [prix] DECIMAL(10,2) NOT NULL,
    [statut_preparation] NVARCHAR(30) NOT NULL CONSTRAINT [commande_details_statut_preparation_df] DEFAULT 'EN_PREPARATION',
    CONSTRAINT [commande_details_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[notifications] (
    [id] INT NOT NULL IDENTITY(1,1),
    [utilisateur_id] INT NOT NULL,
    [message] NVARCHAR(max) NOT NULL,
    [lu] BIT NOT NULL CONSTRAINT [notifications_lu_df] DEFAULT 0,
    [date_notification] DATETIME2 NOT NULL CONSTRAINT [notifications_date_notification_df] DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT [notifications_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[plannings] (
    [id] INT NOT NULL IDENTITY(1,1),
    [utilisateur_id] INT NOT NULL,
    [jour] DATE NOT NULL,
    [heure_debut] TIME NOT NULL,
    [heure_fin] TIME NOT NULL,
    [statut] NVARCHAR(30) NOT NULL CONSTRAINT [plannings_statut_df] DEFAULT 'ACTIF',
    CONSTRAINT [plannings_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[serveur_tables] (
    [id] INT NOT NULL IDENTITY(1,1),
    [utilisateur_id] INT NOT NULL,
    [table_id] INT NOT NULL,
    [date_affectation] DATETIME2 NOT NULL CONSTRAINT [serveur_tables_date_affectation_df] DEFAULT CURRENT_TIMESTAMP,
    [statut] NVARCHAR(30) NOT NULL CONSTRAINT [serveur_tables_statut_df] DEFAULT 'ACTIF',
    CONSTRAINT [serveur_tables_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[clotures_caisse] (
    [id] INT NOT NULL IDENTITY(1,1),
    [caissier_id] INT NOT NULL,
    [date_cloture] DATETIME2 NOT NULL CONSTRAINT [clotures_caisse_date_cloture_df] DEFAULT CURRENT_TIMESTAMP,
    [total_especes] DECIMAL(10,2) NOT NULL CONSTRAINT [clotures_caisse_total_especes_df] DEFAULT 0,
    [total_mobile] DECIMAL(10,2) NOT NULL CONSTRAINT [clotures_caisse_total_mobile_df] DEFAULT 0,
    [total_carte] DECIMAL(10,2) NOT NULL CONSTRAINT [clotures_caisse_total_carte_df] DEFAULT 0,
    [total_general] DECIMAL(10,2) NOT NULL CONSTRAINT [clotures_caisse_total_general_df] DEFAULT 0,
    [nb_factures] INT NOT NULL CONSTRAINT [clotures_caisse_nb_factures_df] DEFAULT 0,
    [type] NVARCHAR(30) NOT NULL CONSTRAINT [clotures_caisse_type_df] DEFAULT 'CAISSIER',
    [restaurant_id] INT NOT NULL,
    CONSTRAINT [clotures_caisse_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[evaluations] (
    [id] INT NOT NULL IDENTITY(1,1),
    [telephone] NVARCHAR(30) NOT NULL,
    [noteService] INT NOT NULL CONSTRAINT [evaluations_noteService_df] DEFAULT 5,
    [noteCuisine] INT NOT NULL CONSTRAINT [evaluations_noteCuisine_df] DEFAULT 5,
    [noteAmbiance] INT NOT NULL CONSTRAINT [evaluations_noteAmbiance_df] DEFAULT 5,
    [commentaire] NVARCHAR(max),
    [restaurant_id] INT NOT NULL,
    [date_creation] DATETIME2 NOT NULL CONSTRAINT [evaluations_date_creation_df] DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT [evaluations_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[reservations] (
    [id] INT NOT NULL IDENTITY(1,1),
    [nom_client] NVARCHAR(100) NOT NULL,
    [telephone] NVARCHAR(30) NOT NULL,
    [nb_personnes] INT NOT NULL CONSTRAINT [reservations_nb_personnes_df] DEFAULT 1,
    [date_reservation] DATETIME2 NOT NULL,
    [tableId] INT,
    [statut] NVARCHAR(30) NOT NULL CONSTRAINT [reservations_statut_df] DEFAULT 'EN_ATTENTE',
    [notes] NVARCHAR(max),
    [restaurant_id] INT NOT NULL,
    [date_creation] DATETIME2 NOT NULL CONSTRAINT [reservations_date_creation_df] DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT [reservations_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[modules] (
    [id] INT NOT NULL IDENTITY(1,1),
    [nom] NVARCHAR(100) NOT NULL,
    [icon] NVARCHAR(10) NOT NULL CONSTRAINT [modules_icon_df] DEFAULT '📌',
    [route] NVARCHAR(100) NOT NULL,
    [ordre] INT NOT NULL CONSTRAINT [modules_ordre_df] DEFAULT 0,
    CONSTRAINT [modules_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[user_modules] (
    [id] INT NOT NULL IDENTITY(1,1),
    [utilisateur_id] INT NOT NULL,
    [module_id] INT NOT NULL,
    CONSTRAINT [user_modules_pkey] PRIMARY KEY CLUSTERED ([id]),
    CONSTRAINT [user_modules_utilisateur_id_module_id_key] UNIQUE NONCLUSTERED ([utilisateur_id],[module_id])
);

-- CreateTable
CREATE TABLE [dbo].[restaurant_modules] (
    [id] INT NOT NULL IDENTITY(1,1),
    [restaurant_id] INT NOT NULL,
    [module_id] INT NOT NULL,
    CONSTRAINT [restaurant_modules_pkey] PRIMARY KEY CLUSTERED ([id]),
    CONSTRAINT [restaurant_modules_restaurant_id_module_id_key] UNIQUE NONCLUSTERED ([restaurant_id],[module_id])
);

-- CreateTable
CREATE TABLE [dbo].[codes_activation] (
    [id] INT NOT NULL IDENTITY(1,1),
    [code_encrypted] NVARCHAR(255) NOT NULL,
    [duree_jours] INT NOT NULL,
    [est_utilise] BIT NOT NULL CONSTRAINT [codes_activation_est_utilise_df] DEFAULT 0,
    [date_utilisation] DATETIME2,
    [restaurant_id] INT,
    [date_creation] DATETIME2 NOT NULL CONSTRAINT [codes_activation_date_creation_df] DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT [codes_activation_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[historique_abonnement] (
    [id] INT NOT NULL IDENTITY(1,1),
    [restaurant_id] INT NOT NULL,
    [type_abonnement] NVARCHAR(30) NOT NULL CONSTRAINT [historique_abonnement_type_abonnement_df] DEFAULT 'TRIAL',
    [duree_jours] INT NOT NULL,
    [date_debut] DATETIME2 NOT NULL,
    [date_fin] DATETIME2 NOT NULL,
    [code_utilise] NVARCHAR(255),
    [date_creation] DATETIME2 NOT NULL CONSTRAINT [historique_abonnement_date_creation_df] DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT [historique_abonnement_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[plans_abonnement] (
    [id] INT NOT NULL IDENTITY(1,1),
    [nom] NVARCHAR(100) NOT NULL,
    [duree_jours] INT NOT NULL,
    [prix] DECIMAL(10,2) NOT NULL,
    [actif] BIT NOT NULL CONSTRAINT [plans_abonnement_actif_df] DEFAULT 1,
    [date_creation] DATETIME2 NOT NULL CONSTRAINT [plans_abonnement_date_creation_df] DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT [plans_abonnement_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[paiements_abonnement] (
    [id] INT NOT NULL IDENTITY(1,1),
    [restaurant_id] INT NOT NULL,
    [plan_id] INT NOT NULL,
    [montant] DECIMAL(10,2) NOT NULL,
    [duree_jours] INT NOT NULL,
    [reference] NVARCHAR(50) NOT NULL,
    [infos_paiement] NVARCHAR(max),
    [statut] NVARCHAR(30) NOT NULL CONSTRAINT [paiements_abonnement_statut_df] DEFAULT 'EN_ATTENTE',
    [verified_par] INT,
    [date_verification] DATETIME2,
    [date_creation] DATETIME2 NOT NULL CONSTRAINT [paiements_abonnement_date_creation_df] DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT [paiements_abonnement_pkey] PRIMARY KEY CLUSTERED ([id]),
    CONSTRAINT [paiements_abonnement_reference_key] UNIQUE NONCLUSTERED ([reference])
);

-- AddForeignKey
ALTER TABLE [dbo].[utilisateurs] ADD CONSTRAINT [utilisateurs_restaurant_id_fkey] FOREIGN KEY ([restaurant_id]) REFERENCES [dbo].[Restaurant]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[zones_tarifaires] ADD CONSTRAINT [zones_tarifaires_restaurant_id_fkey] FOREIGN KEY ([restaurant_id]) REFERENCES [dbo].[Restaurant]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[tables_restaurant] ADD CONSTRAINT [tables_restaurant_zone_id_fkey] FOREIGN KEY ([zone_id]) REFERENCES [dbo].[zones_tarifaires]([id]) ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[tables_restaurant] ADD CONSTRAINT [tables_restaurant_serveur_id_fkey] FOREIGN KEY ([serveur_id]) REFERENCES [dbo].[utilisateurs]([id]) ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[tables_restaurant] ADD CONSTRAINT [tables_restaurant_restaurant_id_fkey] FOREIGN KEY ([restaurant_id]) REFERENCES [dbo].[Restaurant]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[categories_menu] ADD CONSTRAINT [categories_menu_restaurant_id_fkey] FOREIGN KEY ([restaurant_id]) REFERENCES [dbo].[Restaurant]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[menus] ADD CONSTRAINT [menus_categorie_id_fkey] FOREIGN KEY ([categorie_id]) REFERENCES [dbo].[categories_menu]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[menus] ADD CONSTRAINT [menus_restaurant_id_fkey] FOREIGN KEY ([restaurant_id]) REFERENCES [dbo].[Restaurant]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[menu_variants] ADD CONSTRAINT [menu_variants_menu_id_fkey] FOREIGN KEY ([menu_id]) REFERENCES [dbo].[menus]([id]) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[accompagnements_gratuits] ADD CONSTRAINT [accompagnements_gratuits_menu_id_fkey] FOREIGN KEY ([menu_id]) REFERENCES [dbo].[menus]([id]) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[accompagnements_gratuits] ADD CONSTRAINT [accompagnements_gratuits_restaurant_id_fkey] FOREIGN KEY ([restaurant_id]) REFERENCES [dbo].[Restaurant]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[sessions_clients] ADD CONSTRAINT [sessions_clients_table_id_fkey] FOREIGN KEY ([table_id]) REFERENCES [dbo].[tables_restaurant]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[sessions_clients] ADD CONSTRAINT [sessions_clients_utilisateur_id_fkey] FOREIGN KEY ([utilisateur_id]) REFERENCES [dbo].[utilisateurs]([id]) ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[commandes] ADD CONSTRAINT [commandes_table_id_fkey] FOREIGN KEY ([table_id]) REFERENCES [dbo].[tables_restaurant]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[commandes] ADD CONSTRAINT [commandes_serveur_id_fkey] FOREIGN KEY ([serveur_id]) REFERENCES [dbo].[utilisateurs]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[commandes] ADD CONSTRAINT [commandes_session_id_fkey] FOREIGN KEY ([session_id]) REFERENCES [dbo].[sessions_clients]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[commandes] ADD CONSTRAINT [commandes_caissier_id_fkey] FOREIGN KEY ([caissier_id]) REFERENCES [dbo].[utilisateurs]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[commandes] ADD CONSTRAINT [commandes_livreur_id_fkey] FOREIGN KEY ([livreur_id]) REFERENCES [dbo].[utilisateurs]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[factures] ADD CONSTRAINT [factures_commande_id_fkey] FOREIGN KEY ([commande_id]) REFERENCES [dbo].[commandes]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[factures] ADD CONSTRAINT [factures_caissier_id_fkey] FOREIGN KEY ([caissier_id]) REFERENCES [dbo].[utilisateurs]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[commande_details] ADD CONSTRAINT [commande_details_commande_id_fkey] FOREIGN KEY ([commande_id]) REFERENCES [dbo].[commandes]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[commande_details] ADD CONSTRAINT [commande_details_menu_id_fkey] FOREIGN KEY ([menu_id]) REFERENCES [dbo].[menus]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[commande_details] ADD CONSTRAINT [commande_details_variant_id_fkey] FOREIGN KEY ([variant_id]) REFERENCES [dbo].[menu_variants]([id]) ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[notifications] ADD CONSTRAINT [notifications_utilisateur_id_fkey] FOREIGN KEY ([utilisateur_id]) REFERENCES [dbo].[utilisateurs]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[plannings] ADD CONSTRAINT [plannings_utilisateur_id_fkey] FOREIGN KEY ([utilisateur_id]) REFERENCES [dbo].[utilisateurs]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[serveur_tables] ADD CONSTRAINT [serveur_tables_utilisateur_id_fkey] FOREIGN KEY ([utilisateur_id]) REFERENCES [dbo].[utilisateurs]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[serveur_tables] ADD CONSTRAINT [serveur_tables_table_id_fkey] FOREIGN KEY ([table_id]) REFERENCES [dbo].[tables_restaurant]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[clotures_caisse] ADD CONSTRAINT [clotures_caisse_caissier_id_fkey] FOREIGN KEY ([caissier_id]) REFERENCES [dbo].[utilisateurs]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[clotures_caisse] ADD CONSTRAINT [clotures_caisse_restaurant_id_fkey] FOREIGN KEY ([restaurant_id]) REFERENCES [dbo].[Restaurant]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[evaluations] ADD CONSTRAINT [evaluations_restaurant_id_fkey] FOREIGN KEY ([restaurant_id]) REFERENCES [dbo].[Restaurant]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[reservations] ADD CONSTRAINT [reservations_tableId_fkey] FOREIGN KEY ([tableId]) REFERENCES [dbo].[tables_restaurant]([id]) ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[reservations] ADD CONSTRAINT [reservations_restaurant_id_fkey] FOREIGN KEY ([restaurant_id]) REFERENCES [dbo].[Restaurant]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[user_modules] ADD CONSTRAINT [user_modules_utilisateur_id_fkey] FOREIGN KEY ([utilisateur_id]) REFERENCES [dbo].[utilisateurs]([id]) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[user_modules] ADD CONSTRAINT [user_modules_module_id_fkey] FOREIGN KEY ([module_id]) REFERENCES [dbo].[modules]([id]) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[restaurant_modules] ADD CONSTRAINT [restaurant_modules_restaurant_id_fkey] FOREIGN KEY ([restaurant_id]) REFERENCES [dbo].[Restaurant]([id]) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[restaurant_modules] ADD CONSTRAINT [restaurant_modules_module_id_fkey] FOREIGN KEY ([module_id]) REFERENCES [dbo].[modules]([id]) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[codes_activation] ADD CONSTRAINT [codes_activation_restaurant_id_fkey] FOREIGN KEY ([restaurant_id]) REFERENCES [dbo].[Restaurant]([id]) ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[historique_abonnement] ADD CONSTRAINT [historique_abonnement_restaurant_id_fkey] FOREIGN KEY ([restaurant_id]) REFERENCES [dbo].[Restaurant]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[paiements_abonnement] ADD CONSTRAINT [paiements_abonnement_restaurant_id_fkey] FOREIGN KEY ([restaurant_id]) REFERENCES [dbo].[Restaurant]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[paiements_abonnement] ADD CONSTRAINT [paiements_abonnement_plan_id_fkey] FOREIGN KEY ([plan_id]) REFERENCES [dbo].[plans_abonnement]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[paiements_abonnement] ADD CONSTRAINT [paiements_abonnement_verified_par_fkey] FOREIGN KEY ([verified_par]) REFERENCES [dbo].[utilisateurs]([id]) ON DELETE SET NULL ON UPDATE NO ACTION;

COMMIT TRAN;

END TRY
BEGIN CATCH

IF @@TRANCOUNT > 0
BEGIN
    ROLLBACK TRAN;
END;
THROW

END CATCH
