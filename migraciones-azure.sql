IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetRoles] (
        [Id] nvarchar(450) NOT NULL,
        [Name] nvarchar(256) NULL,
        [NormalizedName] nvarchar(256) NULL,
        [ConcurrencyStamp] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetRoles] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE TABLE [Comites] (
        [Id] int NOT NULL IDENTITY,
        [Nombre] nvarchar(150) NOT NULL,
        CONSTRAINT [PK_Comites] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE TABLE [Programas] (
        [Id] int NOT NULL IDENTITY,
        [Nombre] nvarchar(150) NOT NULL,
        CONSTRAINT [PK_Programas] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetRoleClaims] (
        [Id] int NOT NULL IDENTITY,
        [RoleId] nvarchar(450) NOT NULL,
        [ClaimType] nvarchar(max) NULL,
        [ClaimValue] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetRoleClaims] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AspNetRoleClaims_AspNetRoles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [AspNetRoles] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUsers] (
        [Id] nvarchar(450) NOT NULL,
        [ComiteId] int NULL,
        [UserName] nvarchar(256) NULL,
        [NormalizedUserName] nvarchar(256) NULL,
        [Email] nvarchar(256) NULL,
        [NormalizedEmail] nvarchar(256) NULL,
        [EmailConfirmed] bit NOT NULL,
        [PasswordHash] nvarchar(max) NULL,
        [SecurityStamp] nvarchar(max) NULL,
        [ConcurrencyStamp] nvarchar(max) NULL,
        [PhoneNumber] nvarchar(max) NULL,
        [PhoneNumberConfirmed] bit NOT NULL,
        [TwoFactorEnabled] bit NOT NULL,
        [LockoutEnd] datetimeoffset NULL,
        [LockoutEnabled] bit NOT NULL,
        [AccessFailedCount] int NOT NULL,
        CONSTRAINT [PK_AspNetUsers] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AspNetUsers_Comites_ComiteId] FOREIGN KEY ([ComiteId]) REFERENCES [Comites] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE TABLE [Beneficiarios] (
        [Id] int NOT NULL IDENTITY,
        [Dni] nvarchar(8) NOT NULL,
        [Nombres] nvarchar(150) NOT NULL,
        [Apellidos] nvarchar(150) NOT NULL,
        [Direccion] nvarchar(max) NULL,
        [Activo] bit NOT NULL,
        [ComiteId] int NOT NULL,
        CONSTRAINT [PK_Beneficiarios] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Beneficiarios_Comites_ComiteId] FOREIGN KEY ([ComiteId]) REFERENCES [Comites] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserClaims] (
        [Id] int NOT NULL IDENTITY,
        [UserId] nvarchar(450) NOT NULL,
        [ClaimType] nvarchar(max) NULL,
        [ClaimValue] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetUserClaims] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AspNetUserClaims_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserLogins] (
        [LoginProvider] nvarchar(450) NOT NULL,
        [ProviderKey] nvarchar(450) NOT NULL,
        [ProviderDisplayName] nvarchar(max) NULL,
        [UserId] nvarchar(450) NOT NULL,
        CONSTRAINT [PK_AspNetUserLogins] PRIMARY KEY ([LoginProvider], [ProviderKey]),
        CONSTRAINT [FK_AspNetUserLogins_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserRoles] (
        [UserId] nvarchar(450) NOT NULL,
        [RoleId] nvarchar(450) NOT NULL,
        CONSTRAINT [PK_AspNetUserRoles] PRIMARY KEY ([UserId], [RoleId]),
        CONSTRAINT [FK_AspNetUserRoles_AspNetRoles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [AspNetRoles] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_AspNetUserRoles_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserTokens] (
        [UserId] nvarchar(450) NOT NULL,
        [LoginProvider] nvarchar(450) NOT NULL,
        [Name] nvarchar(450) NOT NULL,
        [Value] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetUserTokens] PRIMARY KEY ([UserId], [LoginProvider], [Name]),
        CONSTRAINT [FK_AspNetUserTokens_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE TABLE [BeneficiarioPrograma] (
        [BeneficiariosId] int NOT NULL,
        [ProgramasId] int NOT NULL,
        CONSTRAINT [PK_BeneficiarioPrograma] PRIMARY KEY ([BeneficiariosId], [ProgramasId]),
        CONSTRAINT [FK_BeneficiarioPrograma_Beneficiarios_BeneficiariosId] FOREIGN KEY ([BeneficiariosId]) REFERENCES [Beneficiarios] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_BeneficiarioPrograma_Programas_ProgramasId] FOREIGN KEY ([ProgramasId]) REFERENCES [Programas] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE TABLE [HistorialCambios] (
        [Id] int NOT NULL IDENTITY,
        [BeneficiarioId] int NOT NULL,
        [UsuarioId] nvarchar(max) NULL,
        [FechaUtc] datetimeoffset NOT NULL,
        [Operacion] nvarchar(50) NOT NULL,
        [Motivo] nvarchar(500) NOT NULL,
        CONSTRAINT [PK_HistorialCambios] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_HistorialCambios_Beneficiarios_BeneficiarioId] FOREIGN KEY ([BeneficiarioId]) REFERENCES [Beneficiarios] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE TABLE [Revalidaciones] (
        [Id] int NOT NULL IDENTITY,
        [BeneficiarioId] int NOT NULL,
        [FechaProgramadaUtc] datetime2 NOT NULL,
        [FechaResultadoUtc] datetime2 NULL,
        [Estado] int NOT NULL,
        CONSTRAINT [PK_Revalidaciones] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Revalidaciones_Beneficiarios_BeneficiarioId] FOREIGN KEY ([BeneficiarioId]) REFERENCES [Beneficiarios] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetRoleClaims_RoleId] ON [AspNetRoleClaims] ([RoleId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [RoleNameIndex] ON [AspNetRoles] ([NormalizedName]) WHERE [NormalizedName] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetUserClaims_UserId] ON [AspNetUserClaims] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetUserLogins_UserId] ON [AspNetUserLogins] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetUserRoles_RoleId] ON [AspNetUserRoles] ([RoleId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE INDEX [EmailIndex] ON [AspNetUsers] ([NormalizedEmail]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetUsers_ComiteId] ON [AspNetUsers] ([ComiteId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UserNameIndex] ON [AspNetUsers] ([NormalizedUserName]) WHERE [NormalizedUserName] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_BeneficiarioPrograma_ProgramasId] ON [BeneficiarioPrograma] ([ProgramasId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Beneficiarios_ComiteId] ON [Beneficiarios] ([ComiteId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_Beneficiarios_Dni] ON [Beneficiarios] ([Dni]) WHERE [Activo] = 1');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_HistorialCambios_BeneficiarioId] ON [HistorialCambios] ([BeneficiarioId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Revalidaciones_BeneficiarioId] ON [Revalidaciones] ([BeneficiarioId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261127123241_InitialCreate'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261127123241_InitialCreate', N'10.0.0');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261128203249_GestionComitesYDirigentes'
)
BEGIN
    ALTER TABLE [Comites] ADD [Activo] bit NOT NULL DEFAULT CAST(1 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261128203249_GestionComitesYDirigentes'
)
BEGIN
    ALTER TABLE [Comites] ADD [ActualizadoPorUsuarioId] nvarchar(450) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261128203249_GestionComitesYDirigentes'
)
BEGIN
    ALTER TABLE [Comites] ADD [ActualizadoUtc] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261128203249_GestionComitesYDirigentes'
)
BEGIN
    ALTER TABLE [Comites] ADD [CreadoPorUsuarioId] nvarchar(450) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261128203249_GestionComitesYDirigentes'
)
BEGIN
    ALTER TABLE [Comites] ADD [CreadoUtc] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261128203249_GestionComitesYDirigentes'
)
BEGIN
    ALTER TABLE [AspNetUsers] ADD [Activo] bit NOT NULL DEFAULT CAST(1 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261128203249_GestionComitesYDirigentes'
)
BEGIN
    ALTER TABLE [AspNetUsers] ADD [ActualizadoPorUsuarioId] nvarchar(450) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261128203249_GestionComitesYDirigentes'
)
BEGIN
    ALTER TABLE [AspNetUsers] ADD [ActualizadoUtc] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261128203249_GestionComitesYDirigentes'
)
BEGIN
    ALTER TABLE [AspNetUsers] ADD [CreadoPorUsuarioId] nvarchar(450) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261128203249_GestionComitesYDirigentes'
)
BEGIN
    ALTER TABLE [AspNetUsers] ADD [CreadoUtc] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261128203249_GestionComitesYDirigentes'
)
BEGIN
    ALTER TABLE [AspNetUsers] ADD [DebeCambiarContrasena] bit NOT NULL DEFAULT CAST(0 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261128203249_GestionComitesYDirigentes'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Comites_Nombre] ON [Comites] ([Nombre]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261128203249_GestionComitesYDirigentes'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261128203249_GestionComitesYDirigentes', N'10.0.0');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129041915_AlertasDuplicados'
)
BEGIN
    CREATE TABLE [AlertasDuplicados] (
        [Id] int NOT NULL IDENTITY,
        [BeneficiarioId] int NOT NULL,
        [ComiteSolicitadoId] int NOT NULL,
        [Dni] nvarchar(8) NOT NULL,
        [NombresSolicitados] nvarchar(150) NOT NULL,
        [ApellidosSolicitados] nvarchar(150) NOT NULL,
        [DireccionSolicitada] nvarchar(500) NULL,
        [UsuarioReportaId] nvarchar(450) NOT NULL,
        [CreadaUtc] datetimeoffset NOT NULL,
        [Estado] int NOT NULL,
        [ResueltaPorUsuarioId] nvarchar(450) NULL,
        [ResueltaUtc] datetimeoffset NULL,
        CONSTRAINT [PK_AlertasDuplicados] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AlertasDuplicados_Beneficiarios_BeneficiarioId] FOREIGN KEY ([BeneficiarioId]) REFERENCES [Beneficiarios] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_AlertasDuplicados_Comites_ComiteSolicitadoId] FOREIGN KEY ([ComiteSolicitadoId]) REFERENCES [Comites] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129041915_AlertasDuplicados'
)
BEGIN
    CREATE INDEX [IX_AlertasDuplicados_BeneficiarioId] ON [AlertasDuplicados] ([BeneficiarioId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129041915_AlertasDuplicados'
)
BEGIN
    CREATE INDEX [IX_AlertasDuplicados_ComiteSolicitadoId] ON [AlertasDuplicados] ([ComiteSolicitadoId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129041915_AlertasDuplicados'
)
BEGIN
    CREATE INDEX [IX_AlertasDuplicados_Estado_CreadaUtc] ON [AlertasDuplicados] ([Estado], [CreadaUtc]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129041915_AlertasDuplicados'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261129041915_AlertasDuplicados', N'10.0.0');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129105025_RevalidacionYNotificaciones'
)
BEGIN
    DROP INDEX [IX_Revalidaciones_BeneficiarioId] ON [Revalidaciones];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129105025_RevalidacionYNotificaciones'
)
BEGIN
    ALTER TABLE [Revalidaciones] ADD [UsuarioId] nvarchar(450) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129105025_RevalidacionYNotificaciones'
)
BEGIN
    ALTER TABLE [Beneficiarios] ADD [FechaAltaUtc] datetimeoffset NOT NULL DEFAULT (SYSUTCDATETIME());
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129105025_RevalidacionYNotificaciones'
)
BEGIN
    CREATE TABLE [Notificaciones] (
        [Id] int NOT NULL IDENTITY,
        [BeneficiarioId] int NOT NULL,
        [RevalidacionId] int NOT NULL,
        [Mensaje] nvarchar(500) NOT NULL,
        [CreadaUtc] datetimeoffset NOT NULL,
        [FechaEnvioUtc] datetimeoffset NULL,
        [UltimoIntentoUtc] datetimeoffset NULL,
        [Intentos] int NOT NULL,
        [Estado] int NOT NULL,
        [BeneficiarioActivoId] int NULL,
        CONSTRAINT [PK_Notificaciones] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Notificaciones_Beneficiarios_BeneficiarioId] FOREIGN KEY ([BeneficiarioId]) REFERENCES [Beneficiarios] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_Notificaciones_Revalidaciones_RevalidacionId] FOREIGN KEY ([RevalidacionId]) REFERENCES [Revalidaciones] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129105025_RevalidacionYNotificaciones'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_Revalidaciones_BeneficiarioId] ON [Revalidaciones] ([BeneficiarioId]) WHERE [Estado] = 0');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129105025_RevalidacionYNotificaciones'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_Notificaciones_BeneficiarioActivoId] ON [Notificaciones] ([BeneficiarioActivoId]) WHERE [BeneficiarioActivoId] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129105025_RevalidacionYNotificaciones'
)
BEGIN
    CREATE INDEX [IX_Notificaciones_BeneficiarioId] ON [Notificaciones] ([BeneficiarioId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129105025_RevalidacionYNotificaciones'
)
BEGIN
    CREATE INDEX [IX_Notificaciones_Estado_CreadaUtc] ON [Notificaciones] ([Estado], [CreadaUtc]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129105025_RevalidacionYNotificaciones'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Notificaciones_RevalidacionId] ON [Notificaciones] ([RevalidacionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129105025_RevalidacionYNotificaciones'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261129105025_RevalidacionYNotificaciones', N'10.0.0');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129113142_PwaRegistroOfflineIdempotente'
)
BEGIN
    CREATE TABLE [RegistrosOfflineBeneficiarios] (
        [Id] int NOT NULL IDENTITY,
        [UsuarioId] nvarchar(450) NOT NULL,
        [IdLocal] uniqueidentifier NOT NULL,
        [BeneficiarioId] int NOT NULL,
        [HuellaContenido] nvarchar(64) NOT NULL,
        [CreadoUtc] datetimeoffset NOT NULL,
        CONSTRAINT [PK_RegistrosOfflineBeneficiarios] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_RegistrosOfflineBeneficiarios_Beneficiarios_BeneficiarioId] FOREIGN KEY ([BeneficiarioId]) REFERENCES [Beneficiarios] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129113142_PwaRegistroOfflineIdempotente'
)
BEGIN
    CREATE INDEX [IX_RegistrosOfflineBeneficiarios_BeneficiarioId] ON [RegistrosOfflineBeneficiarios] ([BeneficiarioId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129113142_PwaRegistroOfflineIdempotente'
)
BEGIN
    CREATE UNIQUE INDEX [IX_RegistrosOfflineBeneficiarios_UsuarioId_IdLocal] ON [RegistrosOfflineBeneficiarios] ([UsuarioId], [IdLocal]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129113142_PwaRegistroOfflineIdempotente'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261129113142_PwaRegistroOfflineIdempotente', N'10.0.0');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129134824_ImportacionStaging'
)
BEGIN
    CREATE TABLE [LotesImportacion] (
        [Id] int NOT NULL IDENTITY,
        [UsuarioCargaId] nvarchar(450) NOT NULL,
        [FechaCargaUtc] datetimeoffset NOT NULL,
        [Estado] int NOT NULL,
        [UsuarioAprobacionId] nvarchar(450) NULL,
        [FechaAprobacionUtc] datetimeoffset NULL,
        [UsuarioDescarteId] nvarchar(450) NULL,
        [FechaDescarteUtc] datetimeoffset NULL,
        [TotalFilas] int NOT NULL,
        [FilasValidas] int NOT NULL,
        [FilasConError] int NOT NULL,
        CONSTRAINT [PK_LotesImportacion] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129134824_ImportacionStaging'
)
BEGIN
    CREATE TABLE [FilasImportacionStaging] (
        [Id] int NOT NULL IDENTITY,
        [LoteImportacionId] int NOT NULL,
        [NumeroFila] int NOT NULL,
        [Dni] nvarchar(max) NOT NULL,
        [Nombres] nvarchar(max) NOT NULL,
        [Apellidos] nvarchar(max) NOT NULL,
        [Direccion] nvarchar(max) NOT NULL,
        [Comite] nvarchar(max) NOT NULL,
        [ComiteId] int NULL,
        [Estado] int NOT NULL,
        [MotivoError] nvarchar(2000) NULL,
        CONSTRAINT [PK_FilasImportacionStaging] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_FilasImportacionStaging_Comites_ComiteId] FOREIGN KEY ([ComiteId]) REFERENCES [Comites] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_FilasImportacionStaging_LotesImportacion_LoteImportacionId] FOREIGN KEY ([LoteImportacionId]) REFERENCES [LotesImportacion] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129134824_ImportacionStaging'
)
BEGIN
    CREATE INDEX [IX_FilasImportacionStaging_ComiteId] ON [FilasImportacionStaging] ([ComiteId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129134824_ImportacionStaging'
)
BEGIN
    CREATE UNIQUE INDEX [IX_FilasImportacionStaging_LoteImportacionId_NumeroFila] ON [FilasImportacionStaging] ([LoteImportacionId], [NumeroFila]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129134824_ImportacionStaging'
)
BEGIN
    CREATE INDEX [IX_LotesImportacion_Estado_FechaCargaUtc] ON [LotesImportacion] ([Estado], [FechaCargaUtc]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261129134824_ImportacionStaging'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261129134824_ImportacionStaging', N'10.0.0');
END;

COMMIT;
GO

