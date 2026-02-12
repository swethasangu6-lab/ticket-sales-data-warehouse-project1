  create table dim_customer(
  customer_id int primary key,
  age int,
  gender varchar(20)
  );
  
  create table dim_movie(
  movie_id int primary key,
  movie_name varchar (30),
  language varchar(20),
  duration int
  );
  
  create table dim_screen(
  screen_id varchar(20) primary key,
  cinema_name varchar(20),
  city varchar(20),
  screen_type varchar(30)
  );
 
  create table dim_date(
  date_id int primary key,
  date date,
  day varchar(20),
  month int,
  year int);
  select * from dim_customer;
  
  
  create table fact_ticket_sales(
  booking_id varchar(20) primary key,
  customer_id int,
  movie_id int,
  screen_id varchar(20),
  date_id int,
  tickets_sold int,
  total_revenue decimal(10,2),
  convenience_fees decimal(10,2),
  
  foreign key (customer_id) references dim_customer(customer_id),
  foreign key (movie_id) references dim_movie(movie_id),
  foreign key (screen_id) references dim_screen(screen_id),
  foreign key (date_id) references dim_date(date_id)
  );

  insert into dim_customer value (234,20,"female");
  insert into dim_movie value(1234,"Arundhati","Tamil",174);
  insert into dim_screen value(12345,"AUDI-1","TVM","IMAX");
  insert into dim_date value(15,"2026-06-18","Monday",06,2026);

  insert into fact_ticket_sales value ("WJ5KKM",234,1234,12345,15,750,(10.4),28.22);