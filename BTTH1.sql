CREATE database BOOK_WORM;
USE BOOK_WORM;

-- DROP DATABASE BOOK_WORM;

CREATE Table authors (
	id Int Primary key auto_increment,
    full_name Varchar(255) Not Null,
    birth_year Year Not Null,
    nationality Varchar(100) Not Null
);

CREATE Table books (
	id Int primary key auto_increment,
    book_name Varchar(255) Not Null,
    category Varchar(255) Not Null,
    author_id Int Not Null,
    price Decimal(18, 2) Not Null Default 0 Check (price >= 0) ,
    publish_year Year,
    Foreign Key (author_id) References authors(id) On Delete Cascade
);

CREATE Table customers (
	id Int primary key auto_increment,
    full_name Varchar(255) Not Null,
    email Varchar(255) Not null Unique,
    phone Varchar(15) Not Null Unique,
    registration_date Timestamp default current_timestamp
);