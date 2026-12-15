-- use vcube;


-- create database resturant;
-- use resturant;

create table if not exists customers(
	customer_id int,
    customer_name varchar(50) not null,
    customer_mail varchar(50) not null unique,
    cutomer_mobile varchar(10) not null unique check(cutomer_mobile regexp '^[0-9]{10}$'),
    primary key (customer_id)

);

INSERT INTO customers
(customer_id, customer_name, customer_mail, cutomer_mobile)
VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', '9876543210'),
(2, 'Arun Kumar', 'arun@gmail.com', '9876543211'),
(3, 'Priya Reddy', 'priya@gmail.com', '9876543212'),
(4, 'Kiran Kumar', 'kiran@gmail.com', '9876543213'),
(5, 'Sneha Rao', 'sneha@gmail.com', '9876543214'),
(6, 'Vikram Singh', 'vikram@gmail.com', '9876543215'),
(7, 'Anjali Gupta', 'anjali@gmail.com', '9876543216'),
(8, 'Rohit Verma', 'rohit@gmail.com', '9876543217'),
(9, 'Divya Nair', 'divya@gmail.com', '9876543218'),
(10, 'Manoj Reddy', 'manoj@gmail.com', '9876543219');

INSERT INTO customers
(customer_id, customer_name, customer_mail, cutomer_mobile)
VALUES
(11, 'Aditya Mehta', 'aditya@gmail.com', '9123456780'),
(12, 'Pooja Sharma', 'pooja@gmail.com', '9123456781'),
(13, 'Suresh Babu', 'suresh@gmail.com', '9123456782'),
(14, 'Neha Kapoor', 'neha@gmail.com', '9123456783'),
(15, 'Ajay Patel', 'ajay@gmail.com', '9123456784'),
(16, 'Meera Krishnan', 'meera@gmail.com', '9123456785'),
(17, 'Ravi Teja', 'raviteja@gmail.com', '9123456786'),
(18, 'Swathi Reddy', 'swathi@gmail.com', '9123456787'),
(19, 'Varun Das', 'varun@gmail.com', '9123456788'),
(20, 'Lakshmi Devi', 'lakshmi@gmail.com', '9123456789'),
(21, 'Naveen Kumar', 'naveen@gmail.com', '9234567890'),
(22, 'Aishwarya Rao', 'aishwarya@gmail.com', '9234567891'),
(23, 'Harish Chandra', 'harish@gmail.com', '9234567892'),
(24, 'Keerthi Nair', 'keerthi@gmail.com', '9234567893'),
(25, 'Sanjay Gupta', 'sanjay@gmail.com', '9234567894'),
(26, 'Deepika Singh', 'deepika@gmail.com', '9234567895'),
(27, 'Abhishek Jain', 'abhishek@gmail.com', '9234567896'),
(28, 'Mounika Reddy', 'mounika@gmail.com', '9234567897'),
(29, 'Gopal Rao', 'gopal@gmail.com', '9234567898'),
(30, 'Shalini Verma', 'shalini@gmail.com', '9234567899');


select customer_id, customer_name, customer_mail, cutomer_mobile from customers;
create table if not exists nf_student(
student_id int,
student_name varchar(50),
primary key(student_id) 
);

create table if not exists student_course(
student_id int,
course varchar(50),
foreign key(student_id) references nf_student(student_id) on update cascade
);

insert into nf_student (student_id,student_name) values (101,'shankar'),(102,'vardhan');

select student_id,student_name from nf_student;

insert into student_course(student_id,course) values (101,'java'),(102,'mern'),(101,'AIML'),(101,'DSA');

select student_id,course from student_course;


-- use vcube; 

create table if not exists student(
	student_id int,
    student_name varchar(50) not null ,
    primary key(student_id)

);
create table if not exists books(
	book_id int,
    book_name varchar(50) not null ,
    primary key(book_id)

);

insert into student(student_id,student_name) values(100,'ram'),(101,'king');
insert into books(book_id,book_name) values (1,'java'),(2,'python'),(3,'mern');


select student_id,student_name from student;
select book_id,book_name from books;


create table if not exists student_book_issued(
	student_id int,
    book_id int)




create table if not exists items(
	item_id int,
    item_name varchar(40) not null unique,
    item_description varchar(50) not null,
     primary key(item_id)
);


INSERT INTO items
(item_id, item_name, item_description)
VALUES
-- Starters
(1, 'Paneer Tikka', 'Grilled marinated paneer cubes'),
(2, 'Chicken Tikka', 'Spicy grilled chicken pieces'),
(3, 'Veg Manchurian', 'Vegetable balls in spicy sauce'),
(4, 'Gobi 65', 'Crispy deep fried cauliflower'),
(5, 'Chilli Chicken', 'Chicken tossed in chilli sauce'),
(6, 'Hara Bhara Kebab', 'Spinach and vegetable patties'),
(7, 'Chicken Lollipop', 'Fried spicy chicken wings'),
(8, 'Crispy Corn', 'Crunchy fried masala corn'),
(9, 'Paneer 65', 'Spicy fried paneer cubes'),
(10, 'Onion Pakoda', 'Crispy onion fritters'),

-- Biryani and Rice
(11, 'Chicken Biryani', 'Traditional spicy chicken biryani'),
(12, 'Mutton Biryani', 'Aromatic biryani with mutton'),
(13, 'Veg Biryani', 'Mixed vegetable flavored rice'),
(14, 'Paneer Biryani', 'Basmati rice with paneer'),
(15, 'Egg Biryani', 'Spiced rice with boiled eggs'),
(16, 'Chicken Fried Rice', 'Fried rice with chicken'),
(17, 'Veg Fried Rice', 'Chinese style vegetable fried rice'),
(18, 'Egg Fried Rice', 'Fried rice with scrambled eggs'),
(19, 'Jeera Rice', 'Basmati rice with cumin seeds'),
(20, 'Curd Rice', 'Rice mixed with seasoned yogurt'),

-- Indian Main Course
(21, 'Butter Chicken', 'Chicken cooked in creamy tomato gravy'),
(22, 'Paneer Butter Masala', 'Paneer in creamy tomato gravy'),
(23, 'Dal Tadka', 'Yellow lentils with spices'),
(24, 'Palak Paneer', 'Paneer cooked in spinach gravy'),
(25, 'Chicken Curry', 'Traditional Indian chicken curry'),
(26, 'Mutton Curry', 'Spicy traditional mutton gravy'),
(27, 'Kadai Paneer', 'Paneer cooked with capsicum'),
(28, 'Chana Masala', 'Chickpeas cooked in spicy gravy'),
(29, 'Egg Curry', 'Boiled eggs in spicy gravy'),
(30, 'Mix Veg Curry', 'Mixed vegetables in Indian gravy'),

-- Indian Breads
(31, 'Butter Naan', 'Soft naan topped with butter'),
(32, 'Plain Naan', 'Traditional Indian flatbread'),
(33, 'Garlic Naan', 'Naan topped with garlic'),
(34, 'Tandoori Roti', 'Whole wheat bread from tandoor'),
(35, 'Butter Roti', 'Whole wheat roti with butter'),
(36, 'Lachha Paratha', 'Layered crispy Indian flatbread'),
(37, 'Aloo Paratha', 'Flatbread stuffed with potato'),

-- Chinese and Fast Food
(38, 'Veg Hakka Noodles', 'Stir fried vegetable noodles'),
(39, 'Chicken Hakka Noodles', 'Stir fried chicken noodles'),
(40, 'Schezwan Fried Rice', 'Spicy Schezwan flavored rice'),
(41, 'Veg Spring Roll', 'Crispy vegetable stuffed rolls'),
(42, 'Chicken Burger', 'Burger with crispy chicken patty'),
(43, 'Veg Pizza', 'Pizza topped with fresh vegetables'),
(44, 'Chicken Pizza', 'Pizza topped with chicken'),

-- Desserts
(45, 'Gulab Jamun', 'Sweet milk dumplings in sugar syrup'),
(46, 'Rasgulla', 'Soft cottage cheese balls in syrup'),
(47, 'Chocolate Brownie', 'Rich chocolate baked dessert'),
(48, 'Vanilla Ice Cream', 'Classic vanilla flavored ice cream'),

-- Beverages
(49, 'Mango Milkshake', 'Fresh mango blended with milk'),
(50, 'Sweet Lime Juice', 'Fresh sweet lime juice');

select item_id, item_name, item_description from items;

create table if not exists ordered_items (
	ordered_items_id int,
    order_id int,
    item_id int,
    quantity int not null,
    
    primary key(ordered_items_id),
    foreign key (order_id) references orders(order_id) on update cascade,
    foreign key (item_id) references items(item_id) on update cascade
);
create table if not exists orders(
	order_id int auto_increment,
    order_date date default (current_date),
    customer_id int ,
    primary key(order_id),
    foreign key (customer_id) references customers(customer_id) on update cascade
);

INSERT INTO orders (customer_id)
VALUES
(1),
(2),
(3),
(4),
(5),
(6),
(7),
(8),
(9),
(10),
(11),
(12),
(13),
(14),
(15),
(16),
(17),
(18),
(19),
(20),
(1),
(2),
(3),
(4),
(5),
(6),
(7),
(8),
(9),
(10),
(11),
(12),
(13),
(14),
(15),
(16),
(17),
(18),
(19),
(20);

select order_id ,order_date, customer_id from orders;
truncate table orders;