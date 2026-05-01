create database Cine_Magic;
use Cine_Magic;

create table movies(
	id int primary key auto_increment,
    title varchar(255) not null,
    duration_minutes int not null,
    age_restriction int check(age_restriction >= 0 and age_restriction <= 18)
);

create table rooms(
	id int primary key auto_increment,
    name_room varchar(255) not null,
    max_seats int default 250,
    status_room int default 0 -- 0 là hoạt động, 1 là bảo trì
);
create table showtimes (
	id int primary key auto_increment,
    movie_id int,
    room_id int,
    show_time datetime not null,
    ticket_price decimal(15, 2) check(ticket_price >= 0),
    constraint fk_moive_showtime foreign key (movie_id)references movies(id),
    constraint fk_room_showtime foreign key (room_id) references rooms(id)
);

create table bookings(
	id int primary key auto_increment,
    showtime_id int,
    customer_name varchar(255) not null,
    phone varchar(11) not null,
    booking_date datetime default current_timestamp,
    constraint fk_showtime_booking foreign key (showtime_id) references showtimes(id)
);
