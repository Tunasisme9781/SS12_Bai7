CREATE SCHEMA ss12_bai7;

CREATE TABLE ss12_bai7.products (
                                    product_id SERIAL PRIMARY KEY,
                                    name VARCHAR(50) NOT NULL,
                                    price NUMERIC(10,2) NOT NULL,
                                    stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE ss12_bai7.orders (
                                  order_id SERIAL PRIMARY KEY,
                                  product_id INT REFERENCES ss12_bai7.products(product_id),
                                  quantity INT NOT NULL CHECK (quantity > 0),
                                  total_amount NUMERIC(10,2)
);

CREATE TABLE ss12_bai7.order_log (
                                     log_id SERIAL PRIMARY KEY,
                                     order_id INT,
                                     action_time TIMESTAMP NOT NULL
);

INSERT INTO ss12_bai7.products(name, price, stock)
VALUES
    ('Laptop', 15000000, 10),
    ('Mouse', 300000, 20),
    ('Keyboard', 800000, 5);

SELECT * FROM ss12_bai7.products;

BEGIN;

DO $$
    BEGIN
        IF (
               SELECT stock
               FROM ss12_bai7.products
               WHERE product_id = 1
           ) < 2 THEN
            RAISE EXCEPTION 'Khong du ton kho';
        END IF;
    END $$;

INSERT INTO ss12_bai7.orders(product_id, quantity, total_amount)
SELECT
    1,
    2,
    2 * price
FROM ss12_bai7.products
WHERE product_id = 1;

UPDATE ss12_bai7.products
SET stock = stock - 2
WHERE product_id = 1;

INSERT INTO ss12_bai7.order_log(order_id, action_time)
VALUES (
           currval(pg_get_serial_sequence('ss12_bai7.orders','order_id')),
           NOW()
       );

COMMIT;

SELECT * FROM ss12_bai7.products;
SELECT * FROM ss12_bai7.orders;
SELECT * FROM ss12_bai7.order_log;

BEGIN;

DO $$
    BEGIN
        IF (
               SELECT stock
               FROM ss12_bai7.products
               WHERE product_id = 3
           ) < 10 THEN
            RAISE EXCEPTION 'Khong du ton kho';
        END IF;
    END $$;

INSERT INTO ss12_bai7.orders(product_id, quantity, total_amount)
SELECT
    3,
    10,
    10 * price
FROM ss12_bai7.products
WHERE product_id = 3;

UPDATE ss12_bai7.products
SET stock = stock - 10
WHERE product_id = 3;

INSERT INTO ss12_bai7.order_log(order_id, action_time)
VALUES (
           currval(pg_get_serial_sequence('ss12_bai7.orders','order_id')),
           NOW()
       );

ROLLBACK;

SELECT * FROM ss12_bai7.products;
SELECT * FROM ss12_bai7.orders;
SELECT * FROM ss12_bai7.order_log;