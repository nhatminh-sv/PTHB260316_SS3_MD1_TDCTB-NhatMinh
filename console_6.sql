create database LibraryDB;
create schema library;
create table library.book (
    book_id serial primary key ,
    title varchar(100) not null ,
    author varchar(50) not null ,
    published_year  int ,
    available   boolean default  true

);
create table library.members (
    member_id serial primary key ,
    name varchar(50) not null ,
    email varchar(100) unique ,
    joim_date date default current_date
);
ALTER TABLE library.book
    ADD COLUMN genre VARCHAR(100);

ALTER TABLE library.book
    RENAME COLUMN available TO is_available;

ALTER TABLE library.members
    DROP COLUMN email;