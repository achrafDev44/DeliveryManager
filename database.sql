USE delivery_service;

-- Creation table couriers 

CREATE TABLE couriers (
    id  INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    vehicle_type ENUM('motorcycle' , 'car') NOT NULL,
    description TEXT NULL
);

-- Creation table deliveries

CREATE TABLE deliveries(
    id INT PRIMARY KEY AUTO_INCREMENT ,
    order_reference VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    amount DECIMAL(8,2) CHECK(amount>0) NOT NULL,
    status ENUM('pending' , 'delivered') NOT NULL,
    delivery_date DATE NOT NULL,
    courier_id INT NOT NULL,
    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);




