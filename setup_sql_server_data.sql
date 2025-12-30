USE bookstore;
GO

-- 15. INSERT DATA (Categories)
SET IDENTITY_INSERT Category ON;
MERGE INTO Category AS target
USING (VALUES 
    (1, 'Education'),
    (2, 'Novel'),
    (3, 'Literature'),
    (4, 'Science'),
    (5, 'History')
) AS source (id, title)
ON target.id = source.id
WHEN MATCHED THEN
    UPDATE SET title = source.title
WHEN NOT MATCHED THEN
    INSERT (id, title) VALUES (source.id, source.title);
SET IDENTITY_INSERT Category OFF;
GO

-- 16. INSERT DATA (Subcategories)
INSERT INTO Subcategory(category_id, title) VALUES 
(1, 'High School'), (1, 'Self Development'),
(2, 'Horror'), (2, 'Adventure'),
(3, 'English Literary'), (3, 'Russian Literary'),
(4, 'Engineering'), (4, 'Astronomy'), (4, 'Biology'),
(5, 'World History'), (5, 'Ottoman history');

-- 17. INSERT DATA (Books)
INSERT INTO Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) VALUES 
('H.P. Lovecraft',3, 1928, 'The Call of Cthulhu', '1291239123', 'https://i.dr.com.tr/cache/136x136-0/originals/0001796506001-1.jpg','Atlas', 'Fascinating story !!', 2,23),
('Dan Brown',4, 2001, 'Lost Symbol', '1291264743', 'https://i.dr.com.tr/cache/154x170-0/originals/0000000317832-1.jpg','Gold', 'Amazing story !!', 5,29.99),
('Dan Brown',4, 2003, 'Angels and Deamons', '1671264743', 'https://i.dr.com.tr/cache/154x170-0/originals/0000000151552-1.jpg','Gold', 'Interesting story !!', 10,24.50),
('Stephan King',3, 1998, 'It', '9871264743', 'https://i.dr.com.tr/cache/154x170-0/originals/0000000706011-1.jpg','Gold', 'Horrible story !!', 3,19),
('Alein Kentigerna',3, 2015, 'Hallucinations', '1671264743', 'https://i.dr.com.tr/cache/154x170-0/originals/0000000434749-1.jpg','Panama', 'Good story !!', 7,24),
('Kolektif',2, 2019, 'Geometri 0', '1291999123', 'https://i.dr.com.tr/cache/154x170-0/originals/0001779881001-1.jpg','Karekok', 'Learn quickly !!', 11,23),
('Orhan Kutay',2, 2019, 'TYT Fizik Deneme', '1273294123', 'https://i.dr.com.tr/cache/154x170-0/originals/0001863577001-1.jpg','Delta', 'To Win !!', 6,26.87),
('Eckhart Tolle',2, 2018, 'The Power of Now', '8888294123', 'https://i.dr.com.tr/cache/136x136-0/originals/0001818159001-1.jpg','Hodder', 'Improve yourself !!', 9,35),
('George Orwell',6, 1990, '1984', '1291966773', 'https://i.dr.com.tr/cache/136x136-0/originals/0000000064038-1.jpg','Can', ' Distopik', 1,23),
('Tolstoy',6, 2006, 'What Men Live By', '124545456773', 'https://i.dr.com.tr/cache/136x136-0/originals/0001870178001-1.jpg','Platanus', ' masterpiece', 3,23),
('Eric Simon',9, 2000, 'Biology The Core', '66666656773', 'https://i.dr.com.tr/cache/136x136-0/originals/0000000639975-1.jpg','Night', 'information about cell', 2,250),
('Ilber Ortayli',11, 1950, 'Ottoman Studies', '9988776655', 'https://i.dr.com.tr/cache/136x136-0/originals/0001807565001-1.jpg','Kronik Kitap', 'ottomon story', 4,23);

-- 18. INSERT DATA (Customers)
INSERT INTO Customer(customer_name,phone,email,customer_password,address) VALUES 
('Aybar Tas', '0544 537 36 34', 'aybar@xyz.com', '3ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', 'Cok Evler Sitesi Eryaman/Ankara'),
('Oktay Ugurlu', '05445373634', 'oktayugurlu@xyz.com', '3ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', 'Yok Evler Sitesi Eryaman/Ankara');

-- 19. INSERT DATA (Admin)
INSERT INTO Page_Admin(admin_password,email) VALUES 
('3ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', 'admin@admin');

-- 20. INSERT DATA (Campaigns)
INSERT INTO Campaign(book_id,discount_percentage,note,image_url) VALUES 
(1, 50,'Horror Books 50% OFF !!','https://i.pinimg.com/originals/5c/10/30/5c103001e28430a2f7f18bc3f4d2dde5.jpg'),
(2, 30,'Literature Books %30 OFF for weekend!','https://i.pinimg.com/originals/56/72/08/5672085fef1d265902089910705d5cae.jpg');

-- 21. INSERT DATA (Courier & Payment)
INSERT INTO Courier_Company(url,phone,company_name,price) VALUES 
('https://www.ups.com.tr/','03122835298','UPS',9.99),
('https://www.dhl.com.tr/tr/express.html','08502734563','DHL Express',8.75);

INSERT INTO Payment_Service(payment_name,account_number) VALUES 
('Garanti Bank', '01234–12345678'), 
('Fiba Bank',  '01234–98352728');
