CREATE TABLE Customers (
                           customer_id SERIAL PRIMARY KEY,
                           name VARCHAR(255) NOT NULL,
                           email VARCHAR(255) UNIQUE NOT NULL
);
INSERT INTO Customers (name, email)
VALUES
    ('Nguyen Van A', 'vana@example.com'),
    ('Tran Thi B', 'thib@example.com'),
    ('Le Hoang Minh', 'minhhoang@example.com'),
    ('Pham Thu Ha', 'thuha@example.com'),
    ('Do Quang Huy', 'quanghuy@example.com');
CREATE TABLE Orders (
                        order_id SERIAL PRIMARY KEY,
                        customer_id INT,
                        order_date DATE DEFAULT CURRENT_DATE,
                        total_amount NUMERIC(10,2)
);
INSERT INTO Orders (customer_id, total_amount)
VALUES
    (1, 250.00),
    (2, 150.50),
    (1, 300.00),
    (4, 120.75),
    (5, 200.00);

create or replace procedure add_order(
    p_customer_id INT,
    p_amount NUMERIC
)language plpgsql
AS $$
    BEGIN
        IF NOT EXISTS(
            SELECT customer_id FROM Customers where customer_id = p_customer_id
        ) THEN
            RAISE EXCEPTION 'Customer with ID: % does not exit!', p_customer_id;
        END IF;

        INSERT INTO Orders (customer_id, total_amount) VALUES (p_customer_id,p_amount);
    END;
$$;

CALL add_order(5,300.00);

select * from Orders;

CALL add_order(8,300.00);