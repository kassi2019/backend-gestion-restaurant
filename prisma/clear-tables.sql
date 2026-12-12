-- Vider toutes les tables sauf Restaurant, utilisateurs et tables_restaurant (SQL Server)
-- Ordre : tables filles d'abord (les clés étrangères restent actives).
-- La suppression des menus supprime aussi leurs variantes et accompagnements (ON DELETE CASCADE).

DELETE FROM [commande_details];
DELETE FROM [factures];
DELETE FROM [commandes];
DELETE FROM [sessions_clients];
DELETE FROM [notifications];
DELETE FROM [plannings];
DELETE FROM [serveur_tables];
DELETE FROM [menus];
DELETE FROM [categories_menu];

-- Remettre les compteurs d'identifiants à zéro (comme TRUNCATE)
DBCC CHECKIDENT ('[commande_details]', RESEED, 0);
DBCC CHECKIDENT ('[factures]', RESEED, 0);
DBCC CHECKIDENT ('[commandes]', RESEED, 0);
DBCC CHECKIDENT ('[sessions_clients]', RESEED, 0);
DBCC CHECKIDENT ('[notifications]', RESEED, 0);
DBCC CHECKIDENT ('[plannings]', RESEED, 0);
DBCC CHECKIDENT ('[serveur_tables]', RESEED, 0);
DBCC CHECKIDENT ('[menus]', RESEED, 0);
DBCC CHECKIDENT ('[categories_menu]', RESEED, 0);
