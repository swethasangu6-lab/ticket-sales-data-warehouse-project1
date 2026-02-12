use dummy;

create table customer(
 customer_id int primary key,
 customer_name varchar(10),
 mobile_no varchar(20),
 age int,
 gender varchar(10));
 
 create table movie(
 movie_id int primary key,
 movie_name varchar(20),
 duration int,
 language varchar(20));
 
 create table cinema_screen(
 screen_id int primary key ,
 screen_name varchar(10),
 cinema_name varchar(10),
 location varchar(10),
 city varchar(10),
 screen_type varchar(10),
 seat_count int );

 create table booking(
 booking_id varchar(10) primary key,
 screen_id int,
 movie_id int,
 customer_id int,
 show_date date,
 show_time time,
 payment_method varchar(30),
 booking_date_time datetime,
 
 foreign key (screen_id) references cinema_screen(screen_id),
 foreign key (movie_id) references movie(movie_id),
 foreign key (customer_id) references customer(customer_id)
  );
  
 create table ticket_seat_details(
 ticket_id int primary key,
 booking_id varchar(20),
 seat_number varchar(20),
 ticket_price int,
 convenience_fees int,
 bookasmile_charge int,
 
 foreign key (booking_id) references booking(booking_id)
 );
 
  insert into customer value(234,"swetha",0987654321,20,"female");
  insert into movie value(1234,"Arundhati",174,"Tamil");
  insert into cinema_screen value(12345,"AUDI-01","Arundhati","TVM","Tamilnadu","IMAX",145);
  insert into booking value("WJ5KKM",12345,1234,234,"2026-06-18","22:20","UPI","2026-06-18 22:20");
  
  insert into ticket_seat_details value(1200120,"WJ5KKM","F12",191.22,28.02,1);
  insert into ticket_seat_details value(1200121,"WJ5KKM","F13",191.22,28.02,1);
  insert into ticket_seat_details value(1200123,"WJ5KKM","F14",191.22,28.02,1);