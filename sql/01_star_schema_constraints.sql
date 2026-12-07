-- ============================================================================
-- sql/01_star_schema_constraints.sql
--
-- Builds the relational star schema for the UK Train Rides model in SQL Server.
-- Run against a SQL Server database named railway that already holds the Fact
-- and Dim_* tables with their data. The script drops any existing foreign keys
-- on Fact, casts the Fact key and date columns to their proper types (INT and
-- DATE), adds a primary key to each of the twelve dimension tables, and then
-- creates the twelve foreign keys from Fact to those dimensions. Written and
-- run by the team; the cleaning stays in Power Query and the analysis and
-- dashboard are built in Power BI on top of this model.
-- ============================================================================

USE railway;
GO

/* ========== 1) مسح أي Foreign Keys قديمة على Fact ========== */
DECLARE @sql NVARCHAR(MAX) = '';
SELECT @sql += 'ALTER TABLE Fact DROP CONSTRAINT [' + name + '];' + CHAR(10)
FROM sys.foreign_keys
WHERE parent_object_id = OBJECT_ID('Fact');
EXEC sp_executesql @sql;
GO

/* ========== 2) تحويل أعمدة Fact إلى الأنواع الصحيحة ========== */
ALTER TABLE Fact ALTER COLUMN [Purchase Type Key]     INT  NOT NULL;
ALTER TABLE Fact ALTER COLUMN [Payment Method Key]    INT  NOT NULL;
ALTER TABLE Fact ALTER COLUMN [Railcard Key]          INT  NOT NULL;
ALTER TABLE Fact ALTER COLUMN [Ticket Class Key]      INT  NOT NULL;
ALTER TABLE Fact ALTER COLUMN [Ticket Type Key]       INT  NOT NULL;
ALTER TABLE Fact ALTER COLUMN [Journey Status Key]    INT  NOT NULL;
ALTER TABLE Fact ALTER COLUMN [Delay Reason Key]      INT  NOT NULL;
ALTER TABLE Fact ALTER COLUMN [Refund Key]            INT  NOT NULL;
ALTER TABLE Fact ALTER COLUMN [Departure Station Key] INT  NOT NULL;
ALTER TABLE Fact ALTER COLUMN [Arrival Station Key]   INT  NOT NULL;
ALTER TABLE Fact ALTER COLUMN [Date of Purchase]      DATE NOT NULL;
ALTER TABLE Fact ALTER COLUMN [Date of Journey]       DATE NOT NULL;
GO

/* ========== 3) التأكد من Primary Keys (بيتخطى الموجود) ========== */
IF OBJECTPROPERTY(OBJECT_ID('Dim_PurchaseType'), 'TableHasPrimaryKey') = 0
BEGIN
    ALTER TABLE Dim_PurchaseType ALTER COLUMN [Purchase Type Key] INT NOT NULL;
END
GO
IF OBJECTPROPERTY(OBJECT_ID('Dim_PurchaseType'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_PurchaseType ADD PRIMARY KEY ([Purchase Type Key]);
GO

IF OBJECTPROPERTY(OBJECT_ID('Dim_Payment_Method'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Payment_Method ALTER COLUMN [Payment Method Key] INT NOT NULL;
GO
IF OBJECTPROPERTY(OBJECT_ID('Dim_Payment_Method'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Payment_Method ADD PRIMARY KEY ([Payment Method Key]);
GO

IF OBJECTPROPERTY(OBJECT_ID('Dim_Railcard'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Railcard ALTER COLUMN [Railcard Key] INT NOT NULL;
GO
IF OBJECTPROPERTY(OBJECT_ID('Dim_Railcard'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Railcard ADD PRIMARY KEY ([Railcard Key]);
GO

IF OBJECTPROPERTY(OBJECT_ID('Dim_Ticket_Class'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Ticket_Class ALTER COLUMN [Ticket Class Key] INT NOT NULL;
GO
IF OBJECTPROPERTY(OBJECT_ID('Dim_Ticket_Class'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Ticket_Class ADD PRIMARY KEY ([Ticket Class Key]);
GO

IF OBJECTPROPERTY(OBJECT_ID('Dim_Ticket_Type'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Ticket_Type ALTER COLUMN [Ticket Type Key] INT NOT NULL;
GO
IF OBJECTPROPERTY(OBJECT_ID('Dim_Ticket_Type'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Ticket_Type ADD PRIMARY KEY ([Ticket Type Key]);
GO

IF OBJECTPROPERTY(OBJECT_ID('Dim_Journey_Status'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Journey_Status ALTER COLUMN [Journey Status Key] INT NOT NULL;
GO
IF OBJECTPROPERTY(OBJECT_ID('Dim_Journey_Status'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Journey_Status ADD PRIMARY KEY ([Journey Status Key]);
GO

IF OBJECTPROPERTY(OBJECT_ID('Dim_Delay_Reason'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Delay_Reason ALTER COLUMN [Delay Reason Key] INT NOT NULL;
GO
IF OBJECTPROPERTY(OBJECT_ID('Dim_Delay_Reason'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Delay_Reason ADD PRIMARY KEY ([Delay Reason Key]);
GO

IF OBJECTPROPERTY(OBJECT_ID('Dim_Refund'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Refund ALTER COLUMN [Refund Key] INT NOT NULL;
GO
IF OBJECTPROPERTY(OBJECT_ID('Dim_Refund'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Refund ADD PRIMARY KEY ([Refund Key]);
GO

IF OBJECTPROPERTY(OBJECT_ID('Dim_Departure_Station'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Departure_Station ALTER COLUMN [Departure Station Key] INT NOT NULL;
GO
IF OBJECTPROPERTY(OBJECT_ID('Dim_Departure_Station'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Departure_Station ADD PRIMARY KEY ([Departure Station Key]);
GO

IF OBJECTPROPERTY(OBJECT_ID('Dim_Arrival_Station'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Arrival_Station ALTER COLUMN [Arrival Station Key] INT NOT NULL;
GO
IF OBJECTPROPERTY(OBJECT_ID('Dim_Arrival_Station'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Arrival_Station ADD PRIMARY KEY ([Arrival Station Key]);
GO

IF OBJECTPROPERTY(OBJECT_ID('Dim_Date_Purchase'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Date_Purchase ALTER COLUMN [Date] DATE NOT NULL;
GO
IF OBJECTPROPERTY(OBJECT_ID('Dim_Date_Purchase'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Date_Purchase ADD PRIMARY KEY ([Date]);
GO

IF OBJECTPROPERTY(OBJECT_ID('Dim_Date_Journey'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Date_Journey ALTER COLUMN [Date] DATE NOT NULL;
GO
IF OBJECTPROPERTY(OBJECT_ID('Dim_Date_Journey'), 'TableHasPrimaryKey') = 0
    ALTER TABLE Dim_Date_Journey ADD PRIMARY KEY ([Date]);
GO

/* ========== 4) Foreign Keys ========== */
ALTER TABLE Fact ADD FOREIGN KEY ([Purchase Type Key])     REFERENCES Dim_PurchaseType([Purchase Type Key]);
ALTER TABLE Fact ADD FOREIGN KEY ([Payment Method Key])    REFERENCES Dim_Payment_Method([Payment Method Key]);
ALTER TABLE Fact ADD FOREIGN KEY ([Railcard Key])          REFERENCES Dim_Railcard([Railcard Key]);
ALTER TABLE Fact ADD FOREIGN KEY ([Ticket Class Key])      REFERENCES Dim_Ticket_Class([Ticket Class Key]);
ALTER TABLE Fact ADD FOREIGN KEY ([Ticket Type Key])       REFERENCES Dim_Ticket_Type([Ticket Type Key]);
ALTER TABLE Fact ADD FOREIGN KEY ([Journey Status Key])    REFERENCES Dim_Journey_Status([Journey Status Key]);
ALTER TABLE Fact ADD FOREIGN KEY ([Delay Reason Key])      REFERENCES Dim_Delay_Reason([Delay Reason Key]);
ALTER TABLE Fact ADD FOREIGN KEY ([Refund Key])            REFERENCES Dim_Refund([Refund Key]);
ALTER TABLE Fact ADD FOREIGN KEY ([Departure Station Key]) REFERENCES Dim_Departure_Station([Departure Station Key]);
ALTER TABLE Fact ADD FOREIGN KEY ([Arrival Station Key])   REFERENCES Dim_Arrival_Station([Arrival Station Key]);
ALTER TABLE Fact ADD FOREIGN KEY ([Date of Purchase])      REFERENCES Dim_Date_Purchase([Date]);
ALTER TABLE Fact ADD FOREIGN KEY ([Date of Journey])       REFERENCES Dim_Date_Journey([Date]);
GO