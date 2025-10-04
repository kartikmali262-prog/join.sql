create table restorent (
    id int PRIMARY KEY,
    name VARCHAR,
    cuisine VARCHAR,
    location VARCHAR,
    rating float
);

SELECT * FROM restorent;

INSERT INTO restorent (id, name, cuisine, location, rating)
 VALUES
(1, 'Pasta Palace', 'Italian', 'Nagpur', 4.5),
(2, 'Curry Corner', 'Indian', 'Pune', 4.2),
(3, 'Sushi Central', 'Japanese', 'Mumbai', 4.8),
(4, 'Taco Town', 'Mexican', 'Bangalore', 4.0),
(5, 'Burger Barn', 'American', 'Chennai', 3.9),
(6, 'Dragon Delight', 'Chinese', 'Kolkata', 4.3),
(7, 'Mediterraneo', 'Mediterranean', 'Hyderabad', 4.6),
(8, 'Vegan Vibes', 'Vegan', 'Delhi', 4.1),
(9, 'BBQ Bliss', 'Barbecue', 'Jaipur', 4.4),
(10, 'Seafood Shack', 'Seafood', 'Goa', 4.7);



SELECT * FROM restorent;


create table order_details (
    order_id int PRIMARY KEY,
    restorent_id int,
    customer_name VARCHAR,
    order_date DATE,
    total_amount float,
    FOREIGN KEY (restorent_id) REFERENCES restorent(id)
);


SELECT * FROM order_details;


INSERT INTO order_details (order_id, restorent_id, customer_name, order_date, total_amount)
 VALUES
(101, 1, 'Alice', '2023-10-01', 45.50),
(102, 2, 'Bob', '2023-10-02', 30.00),
(103, 3, 'Charlie', '2023-10-03', 60.75),
(104, 4, 'David', '2023-10-04', 25.00),
(105, 5, 'Eva', '2023-10-05', 15.20),
(106, 6, 'Frank', '2023-10-06', 40.00),
(107, 7, 'Grace', '2023-10-07', 55.10),
(108, 8, 'Hannah', '2023-10-08', 20.00),
(109, 9, 'Ian', '2023-10-09', 35.60),
(110, 10, 'Jack', '2023-10-10', 50.00);



SELECT * FROM order_details;


select * from restorent as r 
inner join order_details as o
on r.id = o.restorent_id;


