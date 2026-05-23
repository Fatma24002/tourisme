-- Tourisme database initialization
-- Executed on the 'tourisme' database after creation.

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'places')
BEGIN
    CREATE TABLE places (
        id           BIGINT IDENTITY(1,1) PRIMARY KEY,
        name         NVARCHAR(200)  NOT NULL,
        description  NVARCHAR(MAX)  NULL,
        city         NVARCHAR(100)  NULL,
        country      NVARCHAR(100)  NULL,
        latitude     DECIMAL(10, 7) NULL,
        longitude    DECIMAL(10, 7) NULL,
        image_url    NVARCHAR(500)  NULL,
        created_at   DATETIME2      NOT NULL CONSTRAINT DF_places_created_at DEFAULT SYSUTCDATETIME(),
        updated_at   DATETIME2      NOT NULL CONSTRAINT DF_places_updated_at DEFAULT SYSUTCDATETIME()
    );
END;
GO

IF NOT EXISTS (SELECT 1 FROM places)
BEGIN
    INSERT INTO places (name, description, city, country, latitude, longitude)
    VALUES
        (N'Marrakech Medina',  N'Vieille ville classée UNESCO.',     N'Marrakech', N'Maroc', 31.6295000, -7.9811000),
        (N'Tour Hassan',       N'Minaret historique de Rabat.',      N'Rabat',     N'Maroc', 34.0244000, -6.8228000),
        (N'Chefchaouen',       N'La perle bleue du Rif.',            N'Chefchaouen', N'Maroc', 35.1689000, -5.2636000);
END;
GO
