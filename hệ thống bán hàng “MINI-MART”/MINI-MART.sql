CREATE DATABASE mini_mart;
USE mini_mart;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal','VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) CHECK(price >= 0),
    stock INT CHECK(stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status ENUM('completed','cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK(quantity > 0),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
	('Trần Tuấn Anh','0728937569','Ha Noi','VIP'),
	('Nguyễn Thị Thùy Linh','0836204628','Ha Noi','Normal'),
	('Lê Vân Duẩn','0937629649','Da Nang','VIP'),
	('Nguyễn Tấn Đô','0739264927','Hue','Normal'),
	('Minh Nguyệt','0947223588','HCM','Normal'),
	('Nguyên Thi Thoa','0738647999','Can Tho','Normal'),
	('DÒ Van Khang','0641382878','Quang Ninh','Normal');

INSERT INTO products (product_name, category, price, stock) VALUES
	('Bánh Cuốn','Food',30000,50),
	('Banh mi','Food',10000,100),
	('Nuoc ngot','Drink',10000,80),
	('Cafe','Drink',12000,60),
	('Tra sua','Drink',25000,70),
	('Mi goi','Food',5000,200),
	('Dau goi','Household',70000,40),
	('Sua tam','Household',90000,30),
	('Nuoc rua chen','Household',35000,0),
	('Kem danh rang','Household',25000,90);

INSERT INTO orders (customer_id, order_date, status) VALUES
	(1,'2026-04-01','completed'),
	(2,'2026-04-02','completed'),
	(3,'2026-04-03','cancelled'),
	(1,'2026-04-04','completed'),
	(4,'2026-04-05','completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
	(1,1,2,40000),
	(1,2,3,30000),
	(2,3,2,30000),
	(2,4,1,30000),
	(2,5,1,25000),
	(3,6,5,25000),
	(3,1,1,20000),
	(4,7,1,70000),
	(4,8,1,90000),
	(4,10,2,50000),
	(5,2,2,20000),
	(5,3,3,45000);

UPDATE products
	SET stock = stock - 5
	WHERE id = 1;