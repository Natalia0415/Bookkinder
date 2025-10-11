-- Crear usuario BOOKKINDER
CREATE USER BOOKKINDER IDENTIFIED BY bookkinder123;
GRANT CONNECT, RESOURCE TO BOOKKINDER;
ALTER USER BOOKKINDER DEFAULT TABLESPACE USERS;
GRANT UNLIMITED TABLESPACE TO BOOKKINDER;

CREATE TABLE BOOKKINDER.BOOKS_BOOKKINDER (
                                             id VARCHAR(255) PRIMARY KEY,
                                             isbn VARCHAR(255),
                                             name VARCHAR(255),
                                             author VARCHAR(255),
                                             category VARCHAR(255),
                                             sellerUser VARCHAR(255),
                                             quality VARCHAR(255),
                                             price VARCHAR(255),
                                             quantity VARCHAR(255),
                                             description VARCHAR(255),
                                             observations VARCHAR(255),
                                             onSale VARCHAR(255),
                                             urlImage VARCHAR(255),
                                             items VARCHAR(255)
);

CREATE TABLE BOOKKINDER.BD_APIBOOKKINDER (
                                             userName VARCHAR(255) PRIMARY KEY,
                                             password VARCHAR(255),
                                             appName VARCHAR(255)
);

CREATE TABLE BOOKKINDER.USERS_BOOKKINDER (
                                             email VARCHAR(255) PRIMARY KEY,
                                             password VARCHAR(255),
                                             name VARCHAR(255),
                                             lastName VARCHAR(255),
                                             phone VARCHAR(255),
                                             role VARCHAR(255),
                                             rating VARCHAR(255)
);