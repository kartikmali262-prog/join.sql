CREATE Table distibutor (
    id int PRIMARY KEY,
    name VARCHAR,
    address VARCHAR,
    phone VARCHAR
);

INSERT INTO distibutor (id, name, address, phone)
VALUES (1, 'ajmobile', 'bahadura fata', '9999999999'),
(2, 'sbmobile', 'kharbi road', '8888888888'),
(3, 'kavya interprises', 'city light', '7777777777'),
(4, 'sai mobile', 'panchavati', '6666666666'),
(5, 'ram mobile', 'old bus stand', '5555555555'),
(6, 'shree mobile', 'new bus stand', '4444444444'),
(7, 'sachin electro', 'station road', '3333333333'),
(8, 'om mobile', 'main road', '2222222222'),
(9, 'swastik mobile', 'college road', '1111111111'),
(10, 'mahesh mobile', 'market yard', '0000000000');

select * from distibutor;


CREATE TABLE product (
    id int PRIMARY KEY,
    name VARCHAR,
    category VARCHAR,
    price FLOAT NOT NULL,
    stock INT DEFAULT 0);


INSERT INTO product (id, name, category, price, stock)
VALUES (1, 'iPhone 12', 'Electronics', 799.99,
100),
(2, 'Samsung Galaxy S21', 'Electronics', 699.99, 150),
(3, 'Sony WH-1000XM4', 'Electronics', 349.99, 200),
(4, 'Dell XPS 13', 'Computers', 999.99, 50),
(5, 'MacBook Pro', 'Computers', 1299.99, 75),
(6, 'HP Spectre x360', 'Computers', 1099.99, 60),
(7, 'Apple Watch Series 6', 'Wearables', 399.99, 120),
(8, 'Fitbit Charge 4', 'Wearables', 149.99, 180),
(9, 'Nintendo Switch', 'Gaming', 299.99, 80),
(10, 'PlayStation 5', 'Gaming', 499.99, 40);

select * from product;


select * from distibutor as d
inner join product as p
on d.id = p.id;