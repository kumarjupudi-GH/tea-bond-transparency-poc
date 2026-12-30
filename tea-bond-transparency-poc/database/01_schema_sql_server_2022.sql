-- TEA RFO 701-26-015: Bond Transparency Database Schema (SQL Server 2022)
CREATE SCHEMA bond;
GO

CREATE TABLE bond.LeaRegistry (
    Cdn               CHAR(6)       NOT NULL PRIMARY KEY,
    LeaName           NVARCHAR(200) NOT NULL,
    LeaType           VARCHAR(16)   NOT NULL CHECK (LeaType IN ('ISD', 'CHARTER')),
    EscRegion         TINYINT       NOT NULL CHECK (EscRegion BETWEEN 1 AND 20),
    GeoLocation       GEOGRAPHY     NULL,
    IsActive          BIT           NOT NULL DEFAULT 1,
    SysStartTime      DATETIME2 GENERATED ALWAYS AS ROW START HIDDEN NOT NULL,
    SysEndTime        DATETIME2 GENERATED ALWAYS AS ROW END HIDDEN NOT NULL,
    PERIOD FOR SYSTEM_TIME (SysStartTime, SysEndTime)
) WITH (SYSTEM_VERSIONING = ON (HISTORY_TABLE = bond.LeaRegistry_History));
GO

CREATE TABLE bond.BondSubmissions (
    SubmissionId      UNIQUEIDENTIFIER NOT NULL DEFAULT NEWID() PRIMARY KEY,
    Cdn               CHAR(6)          NOT NULL REFERENCES bond.LeaRegistry(Cdn),
    FiscalYear        SMALLINT         NOT NULL,
    TaxYear           SMALLINT         NOT NULL,
    AuthorizationAmt  DECIMAL(18,2)    NOT NULL,
    IssuedAmt         DECIMAL(18,2)    NOT NULL,
    UnissuedAmt       DECIMAL(18,2)    NOT NULL,
    IsTaxRate         DECIMAL(6,4)     NULL,
    MoTaxRate         DECIMAL(6,4)     NULL,
    FasrgCode         VARCHAR(20)      NULL,
    WorkflowStatus    VARCHAR(24)      NOT NULL DEFAULT 'DRAFT',
    SubmittedUtc      DATETIME2        NOT NULL DEFAULT SYSUTCDATETIME(),
    SysStartTime      DATETIME2 GENERATED ALWAYS AS ROW START HIDDEN NOT NULL,
    SysEndTime        DATETIME2 GENERATED ALWAYS AS ROW END HIDDEN NOT NULL,
    PERIOD FOR SYSTEM_TIME (SysStartTime, SysEndTime)
) WITH (SYSTEM_VERSIONING = ON (HISTORY_TABLE = bond.BondSubmissions_History));
GO

CREATE TABLE bond.CorrectionAuditLog (
    AuditId           BIGINT IDENTITY(1,1) PRIMARY KEY,
    SubmissionId      UNIQUEIDENTIFIER NOT NULL REFERENCES bond.BondSubmissions(SubmissionId),
    FieldName         NVARCHAR(100)    NOT NULL,
    OldValue          NVARCHAR(400)    NULL,
    NewValue          NVARCHAR(400)    NULL,
    RequestedBy       NVARCHAR(150)    NOT NULL,
    ApprovedBy        NVARCHAR(150)    NULL,
    DecisionStatus    VARCHAR(20)      NOT NULL CHECK (DecisionStatus IN ('PENDING', 'APPROVED', 'REJECTED')),
    CreatedUtc        DATETIME2        NOT NULL DEFAULT SYSUTCDATETIME()
);
GO
