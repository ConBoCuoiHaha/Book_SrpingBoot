USE bookstore;
GO

-- 1. Category
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Category]') AND type in (N'U'))
BEGIN
    CREATE TABLE Category(
        id int IDENTITY(1,1) PRIMARY KEY,
        title nvarchar(50)
    );
END
GO

-- 2. Subcategory
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Subcategory]') AND type in (N'U'))
BEGIN
    CREATE TABLE Subcategory(
        id int IDENTITY(1,1) PRIMARY KEY,
        category_id int, 
        title nvarchar(255), 
        FOREIGN KEY(category_id) REFERENCES Category(id) ON UPDATE CASCADE ON DELETE CASCADE
    );
END
GO

-- 3. Book
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Book]') AND type in (N'U'))
BEGIN
    CREATE TABLE Book(  
        id int IDENTITY(1,1) PRIMARY KEY, 
        subcategory_id int DEFAULT 1, 
        author_name nvarchar(255),
        publish_year int,
        title nvarchar(255),
        isbn varchar(20),
        image_url varchar(2048),
        publisher_name nvarchar(255),
        added_date DATETIME DEFAULT GETDATE(),
        subjects nvarchar(600),
        count int,
        price float,
        price_with_campaign float,
        FOREIGN KEY(subcategory_id) REFERENCES Subcategory(id) ON UPDATE CASCADE ON DELETE SET NULL
    );
END
GO

-- 4. Campaign
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Campaign]') AND type in (N'U'))
BEGIN
    CREATE TABLE Campaign( 
        id int IDENTITY(1,1) PRIMARY KEY,
        book_id int NOT NULL,
        discount_percentage float,
        note nvarchar(600),
        image_url varchar(2048),
        FOREIGN KEY (book_id) REFERENCES Book(id) ON DELETE CASCADE ON UPDATE CASCADE
    );
END
GO

-- 5. Customer
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Customer]') AND type in (N'U'))
BEGIN
    CREATE TABLE Customer(
        id int IDENTITY(1,1) PRIMARY KEY,
        customer_name nvarchar(255),
        phone varchar(255),
        email varchar(255),
        customer_password varchar(300),
        address nvarchar(255)
    );
END
GO

-- 6. Page_Admin
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Page_Admin]') AND type in (N'U'))
BEGIN
    CREATE TABLE Page_Admin(
        id int IDENTITY(1,1) PRIMARY KEY,
        admin_password varchar(300),
        email varchar(255)
    );
END
GO

-- 7. Mail
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Mail]') AND type in (N'U'))
BEGIN
    CREATE TABLE Mail(
        id int IDENTITY(1,1) PRIMARY KEY,
        page_admin_id int,
        customer_id int,
        title nvarchar(255),
        content nvarchar(MAX),
        send_date DATETIME DEFAULT GETDATE(),
        FOREIGN KEY (page_admin_id) REFERENCES Page_Admin(id) ON DELETE CASCADE ON UPDATE CASCADE,
        FOREIGN KEY (customer_id) REFERENCES Customer(id) ON DELETE CASCADE ON UPDATE CASCADE
    );
END
GO

-- 8. Book_Comment
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Book_Comment]') AND type in (N'U'))
BEGIN
    CREATE TABLE Book_Comment(
        id int IDENTITY(1,1) PRIMARY KEY,
        book_id int,
        customer_id int,
        rate float,
        user_comment nvarchar(600),
        added_date DATETIME DEFAULT GETDATE(),
        -- Note: References usually point to their own tables, user script pointed both to Book? 
        -- "foreign key (customer_id) references Book(id)" seems wrong in original script, usually references Customer(id).
        -- I will correct it to Customer based on name.
        FOREIGN KEY (book_id) REFERENCES Book(id) ON DELETE NO ACTION ON UPDATE NO ACTION, 
        FOREIGN KEY (customer_id) REFERENCES Customer(id) ON DELETE CASCADE ON UPDATE CASCADE
    );
END
GO

-- 9. Payment_Service
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Payment_Service]') AND type in (N'U'))
BEGIN
    CREATE TABLE Payment_Service(
        id int IDENTITY(1,1) PRIMARY KEY,
        payment_name nvarchar(255),
        account_number varchar(40)
    );
END
GO

-- 10. Courier_Company
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Courier_Company]') AND type in (N'U'))
BEGIN
    CREATE TABLE Courier_Company(
        id int IDENTITY(1,1) PRIMARY KEY,
        url varchar(2048),
        phone varchar(15),
        company_name nvarchar(255),
        price float
    );
END
GO

-- 11. billing_information
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[billing_information]') AND type in (N'U'))
BEGIN
    CREATE TABLE billing_information(
        id int IDENTITY(1,1) PRIMARY KEY,
        customer_id int ,
        customer_name nvarchar(255),
        phone varchar(255),
        email varchar(255), 
        address nvarchar(255),
        FOREIGN KEY (customer_id) REFERENCES Customer(id) ON DELETE CASCADE ON UPDATE CASCADE
    );
END
GO

-- 12. Purchase_Request
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Purchase_Request]') AND type in (N'U'))
BEGIN
    CREATE TABLE Purchase_Request(
        id int IDENTITY(1,1) PRIMARY KEY,
        payment_service_id int,
        courier_company_id int, 
        billing_information_id int,
        purchase_date datetime DEFAULT GETDATE(),
        is_confirmed int,
        FOREIGN KEY (payment_service_id) REFERENCES Payment_Service(id) ON DELETE CASCADE ON UPDATE CASCADE,
        FOREIGN KEY (courier_company_id) REFERENCES Courier_Company(id) ON DELETE CASCADE ON UPDATE CASCADE,
        FOREIGN KEY (billing_information_id) REFERENCES billing_information(id) ON DELETE NO ACTION ON UPDATE NO ACTION
    );
END
GO

-- 13. Cart
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Cart]') AND type in (N'U'))
BEGIN
    CREATE TABLE Cart(
        id int IDENTITY(1,1) PRIMARY KEY,
        book_id int,
        customer_id int,
        count int,
        purchase_request_id int,
        FOREIGN KEY (book_id) REFERENCES Book(id) ON DELETE CASCADE ON UPDATE CASCADE,
        -- Corrected reference to Customer
        FOREIGN KEY (customer_id) REFERENCES Customer(id) ON DELETE NO ACTION ON UPDATE NO ACTION,
        FOREIGN KEY (purchase_request_id) REFERENCES Purchase_Request(id) ON DELETE CASCADE ON UPDATE CASCADE
    );
END
GO

-- 14. In_Cargo
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[In_Cargo]') AND type in (N'U'))
BEGIN
    CREATE TABLE In_Cargo(
        id int IDENTITY(1,1) PRIMARY KEY,
        purchase_request_id int,
        export_date datetime,
        arrival_date datetime,
        FOREIGN KEY (purchase_request_id) REFERENCES Purchase_Request(id) ON DELETE CASCADE ON UPDATE CASCADE
    );
END
GO

-- DATA --
SET IDENTITY_INSERT Category ON;
INSERT INTO Category(id, title) SELECT -1, 'General' WHERE NOT EXISTS (SELECT 1 FROM Category WHERE id = -1);
SET IDENTITY_INSERT Category OFF;

INSERT INTO Subcategory(title, category_id) SELECT 'General', -1 WHERE NOT EXISTS (SELECT 1 FROM Subcategory WHERE category_id = -1);

-- TRIGGERS (Simplified for SQL Server) --
GO

CREATE TRIGGER trg_Book_Insert_Price
ON Book
AFTER INSERT
AS
BEGIN
    UPDATE Book
    SET price_with_campaign = price
    FROM Book b
    INNER JOIN inserted i ON b.id = i.id
    WHERE i.price_with_campaign IS NULL;
END
GO
