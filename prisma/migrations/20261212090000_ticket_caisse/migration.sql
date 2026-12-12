BEGIN TRY

BEGIN TRAN;

-- AlterTable : réglages du ticket de caisse (Paramètres > Caisse et périphériques)
ALTER TABLE [dbo].[Restaurant] ADD [ticket_impression_auto] BIT NOT NULL CONSTRAINT [Restaurant_ticket_impression_auto_df] DEFAULT 1,
[ticket_commande_auto] BIT NOT NULL CONSTRAINT [Restaurant_ticket_commande_auto_df] DEFAULT 1,
[ticket_exemplaires] INT NOT NULL CONSTRAINT [Restaurant_ticket_exemplaires_df] DEFAULT 1,
[ticket_message] NVARCHAR(300) CONSTRAINT [Restaurant_ticket_message_df] DEFAULT 'Merci de votre visite';

COMMIT TRAN;

END TRY
BEGIN CATCH

IF @@TRANCOUNT > 0
BEGIN
    ROLLBACK TRAN;
END;
THROW

END CATCH
