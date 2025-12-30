DROP DATABASE IF EXISTS bookstore;
CREATE DATABASE bookstore;
USE bookstore;

-- 1. TABLES --

CREATE TABLE Category(
	id int AUTO_INCREMENT PRIMARY KEY,
    title varchar(50)
) ENGINE=InnoDB;
    
CREATE TABLE Subcategory(
	id int AUTO_INCREMENT PRIMARY KEY,
    category_id int default null, 
    title varchar(255) , 
    FOREIGN KEY(category_id) REFERENCES Category(id) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE Book(  
	id int AUTO_INCREMENT PRIMARY KEY, 
    subcategory_id integer default 1, 
	author_name varchar(255),
	publish_year int,
    title varchar(255),
    isbn varchar(20),
    image_url varchar(2048),
    publisher_name varchar(255),
    added_date DateTime DEFAULT CURRENT_TIMESTAMP,
    subjects varchar(600),
    count int,
    price float(10,2),
    price_with_campaign float(10,2),
    FOREIGN KEY(subcategory_id) REFERENCES Subcategory(id) ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;
    
CREATE TABLE Campaign( 
	id int AUTO_INCREMENT PRIMARY KEY,
	book_id int not null,
    discount_percentage float,
    note varchar(600),
    image_url varchar(2048),
    FOREIGN KEY (book_id) REFERENCES Book(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE Customer(
	id int AUTO_INCREMENT PRIMARY KEY,
    customer_name varchar(255),
    phone varchar(255),
    email varchar(255),
    customer_password varchar(300),
    address varchar(255)
) ENGINE=InnoDB;

CREATE TABLE Page_Admin(
	id int AUTO_INCREMENT PRIMARY KEY,
    admin_password varchar(300),
    email varchar(255)
) ENGINE=InnoDB;
 
CREATE TABLE Mail(
	id int AUTO_INCREMENT PRIMARY KEY,
	page_admin_id int,
    customer_id int,
    title varchar(255),
    content varchar(10000),
    send_date DateTime DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (page_admin_id) REFERENCES Page_Admin(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (customer_id) REFERENCES Customer(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;
 
CREATE TABLE Book_Comment(
	id int AUTO_INCREMENT PRIMARY KEY,
	book_id int,
    customer_id int,
    rate float,
    user_comment varchar(600),
    added_date DateTime DEFAULT CURRENT_TIMESTAMP,
	FOREIGN KEY (book_id) REFERENCES Book(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (customer_id) REFERENCES Customer(id) ON DELETE CASCADE ON UPDATE CASCADE -- Fixed from Book(id)
) ENGINE=InnoDB;

CREATE TABLE Payment_Service(
	id int AUTO_INCREMENT PRIMARY KEY,
    payment_name varchar(255),
    account_number varchar(40)
) ENGINE=InnoDB;

CREATE TABLE Courier_Company(
	id int AUTO_INCREMENT PRIMARY KEY,
    url varchar(2048),
    phone varchar(15),
    company_name varchar(255),
    price float
) ENGINE=InnoDB;

CREATE TABLE billing_information(
	id int AUTO_INCREMENT PRIMARY KEY,
	customer_id int ,
    customer_name varchar(255),
    phone varchar(255),
    email varchar(255), 
    address varchar(255),
    FOREIGN KEY (customer_id) REFERENCES Customer(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE Purchase_Request(
	id int AUTO_INCREMENT PRIMARY KEY,
    payment_service_id int,
    courier_company_id int, 
    billing_information_id int,
    purchase_date datetime DEFAULT CURRENT_TIMESTAMP,
    is_confirmed int,
    FOREIGN KEY (payment_service_id) REFERENCES Payment_Service(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (courier_company_id) REFERENCES Courier_Company(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (billing_information_id) REFERENCES billing_information(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE Cart(
	id int AUTO_INCREMENT PRIMARY KEY,
    book_id int,
    customer_id int,
    count int,
    purchase_request_id int,
    FOREIGN KEY (book_id) REFERENCES Book(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (customer_id) REFERENCES Customer(id) ON DELETE CASCADE ON UPDATE CASCADE, -- Fixed from Book(id)
    FOREIGN KEY (purchase_request_id) REFERENCES Purchase_Request(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE In_Cargo(
	id int AUTO_INCREMENT PRIMARY KEY,
    purchase_request_id int,
    export_date datetime,
    arrival_date datetime,
    FOREIGN KEY (purchase_request_id) REFERENCES Purchase_Request(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 2. DATA --

insert into Category(title) values ("Education");
insert into Category(title) values ("Novel");
insert into Category(title) values ("Literature");
insert into Category(title) values ("Science");
insert into Category(title) values ("History");
 
insert into Subcategory(category_id, title) values (1, "High School");
insert into Subcategory(category_id, title) values (1, "Self Development");
insert into Subcategory(category_id, title) values (2, "Horror");
insert into Subcategory(category_id, title) values (2, "Adventure");
insert into Subcategory(category_id, title) values (3, "English Literary");
insert into Subcategory(category_id, title) values (3, "Russian Literary");
insert into Subcategory(category_id, title) values (4, "Engineering");
insert into Subcategory(category_id, title) values (4, "Astronomy");
insert into Subcategory(category_id, title) values (4, "Biology");
insert into Subcategory(category_id, title) values (5, "World History");
insert into Subcategory(category_id, title) values (5, "Ottoman history");

insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('H.P. Lovecraft',5, 1928, 'The Call of Cthulhu', 1291239123, 'https://i.dr.com.tr/cache/136x136-0/originals/0001796506001-1.jpg','Atlas', 'Fascinating story !!', 20,23);
insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Dan Brown',5, 2001, 'Lost Symbol', 1291264743, 'https://i.dr.com.tr/cache/154x170-0/originals/0000000317832-1.jpg','Gold', 'Amazing story !!', 5,29.99);
insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Dan Brown',5, 2003, 'Angels and Deamons', 1671264743, 'https://i.dr.com.tr/cache/154x170-0/originals/0000000151552-1.jpg','Gold', 'Interesting story !!', 10,24.50);

insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Stephan King',4, 1998, 'It', 9871264743, 'https://i.dr.com.tr/cache/154x170-0/originals/0000000706011-1.jpg','Gold', 'Horrible story !!', 3,19);
insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Alein Kentigerna',4, 2015, 'Hallucinations', 1671264743, 'https://i.dr.com.tr/cache/154x170-0/originals/0000000434749-1.jpg','Panama', 'Good story !!', 7,24);

insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Kolektif',2, 2019, 'Geometri 0', 1291999123, 'https://i.dr.com.tr/cache/154x170-0/originals/0001779881001-1.jpg','Karekok', 'Learn quickly !!', 11,23);
insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Orhan Kutay',2, 2019, 'TYT Fizik Deneme', 1273294123, 'https://i.dr.com.tr/cache/154x170-0/originals/0001863577001-1.jpg','Delta', 'To Win !!', 6,26.87);

insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Eckhart Tolle',3, 2018, 'The Power of Now', 8888294123, 'https://i.dr.com.tr/cache/136x136-0/originals/0001818159001-1.jpg','Hodder', 'Improve yourself !!', 9,35);
insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Sarah Harvey',3, 2019, 'Kaizen', 7777294123, 'https://i.dr.com.tr/cache/600x600-0/originals/0001844661001-1.jpg','Bluebird', 'For japons !!', 8,10);

insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('George Orwell',6, 1990, '1984', 1291966773, 'https://i.dr.com.tr/cache/136x136-0/originals/0000000064038-1.jpg','Can', ' Distopik', 1,23);
insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('George Orwell',6, 1985, 'Animal Farm', 12732900775, 'https://i.dr.com.tr/cache/136x136-0/originals/0000000105409-1.jpg','Can', 'Utopik', 17,26.87);

insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Tolstoy',7, 2006, 'What Men Live By', 124545456773, 'https://i.dr.com.tr/cache/136x136-0/originals/0001870178001-1.jpg','Platanus', ' masterpiece', 3,23);
insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Dostoyevski',7, 2007, 'Crime and Punishment', 1289898900775, 'https://i.dr.com.tr/cache/136x136-0/originals/0001869884001-1.jpg','Platanus', 'masterpiece', 5,26.87);

insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Kolektif',8, 2009, 'Studies In Engineering', 124919256773, 'https://i.dr.com.tr/cache/136x136-0/originals/0001791602001-1.jpg','Night', 'information for studies', 25,238);
insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Kolektif',8, 2010, 'Computer Engineering', 12898810063, 'https://i.dr.com.tr/cache/136x136-0/originals/0001694291001-1.jpg','DaisyScience', 'easy to learn', 71,265.87);

insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Eric Simon',10, 2000, 'Biology The Core', 66666656773, 'https://i.dr.com.tr/cache/136x136-0/originals/0000000639975-1.jpg','Night', 'information about cell', 2,250);

insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Abidin Temizer',11, 1999, 'Glimpses Of Balkans', 12495555444, 'https://i.dr.com.tr/cache/136x136-0/originals/0001700399001-1.jpg','Night', 'balkans culturucal history', 6,23);
insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Dorling Kinder',11, 1987, 'Who Chanched History ', 2255337788, 'https://i.dr.com.tr/cache/136x136-0/originals/0001837504001-1.jpg','DK Publish', 'amazing scientists', 19,26);

insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Ilber Ortayli',11, 1950, 'Ottoman Studies', 9988776655, 'https://i.dr.com.tr/cache/136x136-0/originals/0001807565001-1.jpg','Kronik Kitap', 'ottomon story', 4,23);
insert into Book(author_name,subcategory_id,publish_year,title,isbn,image_url,publisher_name,subjects,count,price) values ('Halil Inancik',11, 1955, 'The Ottoman Empire', 7744990033, 'https://i.dr.com.tr/cache/136x136-0/originals/0001741995001-1.jpg','Kronik Kitap', 'ottoman story', 3,26);


insert into Customer(customer_name,phone,email,customer_password,address) values ('Aybar Tas', '0544 537 36 34', 'aybar@xyz.com', '3ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', 'Cok Evler Sitesi Eryaman/Ankara');
insert into Customer(customer_name,phone,email,customer_password,address) values ('Oktay Ugurlu', '0544 537 36 34', 'oktayugurlu@xyz.com', '3ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', 'Yok Evler Sitesi Eryaman/Ankara');
insert into Customer(customer_name,phone,email,customer_password,address) values ('Yusuf Tas', '0544 537 36 34', 'yusuf@xyz.com', '3ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', 'Cok Evler Sitesi Eryaman/Ankara');
insert into Customer(customer_name,phone,email,customer_password,address) values ('Koray Tas', '0544 537 36 34', 'koray@xyz.com', '3ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', 'Hep Evler Sitesi Eryaman/Ankara');
insert into Customer(customer_name,phone,email,customer_password,address) values ('Deniz Tas', '0544 537 36 34', 'deniz@xyz.com', '3ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', 'Guzel Evler Sitesi Eryaman/Ankara');

insert into Page_Admin(admin_password,email) values ('3ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', 'admin@admin');

insert into Mail(page_admin_id,customer_id,title,content) values (1, 1,'hello','hello dear');

insert into Book_Comment(book_id,customer_id,rate,user_comment) values (1, 1,3,'this book is sucks but i like it'); 
insert into Book_Comment(book_id,customer_id,rate,user_comment) values (1, 2,2,'Dont buy this book :( Why Dan Brown wrote this book! If I were Dan Brown, I had wrote better !!!');
insert into Book_Comment(book_id,customer_id,rate,user_comment) values (3, 1,3,'Average book');
insert into Book_Comment(book_id,customer_id,rate,user_comment) values (4, 1,3,'Average book');
insert into Book_Comment(book_id,customer_id,rate,user_comment) values (5, 1,3,'Average book');
insert into Book_Comment(book_id,customer_id,rate,user_comment) values (6, 1,3,'Average book');
 
insert into Campaign(book_id,discount_percentage,note,image_url) values (1, 50,"Horror Books 50% OFF !!","https://i.pinimg.com/originals/5c/10/30/5c103001e28430a2f7f18bc3f4d2dde5.jpg");
insert into Campaign(book_id,discount_percentage,note,image_url) values (2, 30,"Literature Books %30 OFF for weekend!","https://i.pinimg.com/originals/56/72/08/5672085fef1d265902089910705d5cae.jpg"); 
insert into Campaign(book_id,discount_percentage,note,image_url) values (3, 20,"Read this books with %20 OFF!!","https://yazname.com/wp-content/uploads/2016/11/Wonderful-Book-Wallpaper.jpg"); 
insert into Campaign(book_id,discount_percentage,note,image_url) values (4, 20,"Extreme campaign on this books!","https://wallpaperaccess.com/full/124378.jpg"); 

insert into Courier_Company(url,phone,company_name,price) values ("https://www.ups.com.tr/","03122835298","UPS",9.99);
insert into Courier_Company(url,phone,company_name,price) values ("https://www.dhl.com.tr/tr/express.html","08502734563","DHL Express",8.75);

insert into Purchase_Request(is_confirmed,courier_company_id) values (0,1); 
insert into Purchase_Request(is_confirmed,courier_company_id) values (0,1); 

insert into Cart(purchase_request_id,book_id,customer_id,count) values (1,1, 1,3); 
insert into Cart(purchase_request_id,book_id,customer_id,count) value (2,1, 2,3);
insert into Cart(purchase_request_id,book_id,customer_id,count) value (2,2, 2,2);
insert into Cart(purchase_request_id,book_id,customer_id,count) value (2,3, 2,3);

insert into In_Cargo(purchase_request_id,export_date,arrival_date) value (1, '2020-8-11 13:23:44','2020-11-11 13:23:44'); 
insert into In_Cargo(purchase_request_id,export_date,arrival_date) value (2, '2020-3-11 13:23:44','2020-4-11 13:23:44'); 


insert into Payment_Service(payment_name,account_number) value ('Garanti Bank', '01234–12345678'); 
insert into Payment_Service(payment_name,account_number) value ('Fiba Bank',  '01234–98352728'); 
insert into Payment_Service(payment_name,account_number) value ('Deniz Bank',   '23465–98352728'); 
insert into Payment_Service(payment_name,account_number) value ('Oktay Bank',   '23465–93423728'); 
insert into Payment_Service(payment_name,account_number) value ('TEB Bank',   '23465–93423728'); 


-- 3. TRIGGERS --

DELIMITER $$ 
       
	create trigger deleteSubcategoryTrigger after delete on subcategory
		for each row
	   begin
		   update book set subcategory_id=1 where subcategory_id is null ;
	   end$$ 
       
	create trigger deleteCategoryTrigger after delete on category
		for each row
	   begin
		   update Book set subcategory_id=1 where subcategory_id is null ;
	   end$$ 
	
    CREATE TRIGGER setpricewithcampaign BEFORE INSERT ON Book 
    FOR EACH ROW
		begin
			IF NEW.price_with_campaign IS NULL THEN
				SET NEW.price_with_campaign = NEW.price;
			END IF;
		end$$
        
	CREATE TRIGGER updatepricewithcampaign BEFORE update ON Book 
    FOR EACH ROW
		begin
			IF NEW.price_with_campaign <> NEW.price THEN
				SET NEW.price_with_campaign = NEW.price - NEW.price * (SELECT distinct discount_percentage FROM book,campaign WHERE NEW.id = book_id)/100;
			END IF;
        end$$
        
	CREATE TRIGGER setpricewithcampaignaftercampaign after INSERT ON Campaign 
    FOR EACH ROW
		begin
			update Book as b set b.price_with_campaign = b.price - b.price * new.discount_percentage/100 where b.id =  new.book_id;
		end$$ 
	
	CREATE TRIGGER setpricewithcampaignafterupdatecampaign after UPDATE ON Campaign 
    FOR EACH ROW
		begin
			update Book set price_with_campaign = price - price * new.discount_percentage/100 where book.id =  new.book_id;
		end$$ 
        
	CREATE TRIGGER deletepricewithcampaignafterupdatecampaign after Delete ON Campaign 
    FOR EACH ROW
		begin
			update Book set price_with_campaign = price where book.id =  old.book_id;
		end$$ 
DELIMITER ;
