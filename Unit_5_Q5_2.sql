DROP TABLE IF EXISTS Product_Audit CASCADE;
DROP TABLE IF EXISTS Product CASCADE;

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    stock INT NOT NULL CHECK (stock >= 0),
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE Product_Audit (
    audit_id SERIAL PRIMARY KEY,
    product_id INT,
    old_stock INT,
    new_stock INT,
    old_price NUMERIC(10,2),
    new_price NUMERIC(10,2),
    operation_type VARCHAR(10) NOT NULL,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    changed_by TEXT NOT NULL DEFAULT CURRENT_USER
);

INSERT INTO Product VALUES
(1,'Keyboard',50,800),
(2,'Mouse',100,400);

CREATE OR REPLACE FUNCTION record_product_audit()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF TG_OP = 'UPDATE' THEN
        INSERT INTO Product_Audit
        (product_id, old_stock, new_stock, old_price, new_price,
         operation_type, changed_at, changed_by)
        VALUES
        (OLD.product_id, OLD.stock, NEW.stock, OLD.price, NEW.price,
         'UPDATE', CURRENT_TIMESTAMP, CURRENT_USER);
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO Product_Audit
        (product_id, old_stock, new_stock, old_price, new_price,
         operation_type, changed_at, changed_by)
        VALUES
        (OLD.product_id, OLD.stock, NULL, OLD.price, NULL,
         'DELETE', CURRENT_TIMESTAMP, CURRENT_USER);
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;

CREATE TRIGGER product_audit_trigger
AFTER UPDATE OR DELETE ON Product
FOR EACH ROW
EXECUTE FUNCTION record_product_audit();

UPDATE Product SET stock = 45, price = 825 WHERE product_id = 1;

DELETE FROM Product WHERE product_id = 2;

SELECT * FROM Product_Audit ORDER BY audit_id;
SELECT * FROM Product;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'db_admin_role') THEN
        CREATE ROLE db_admin_role;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'inventory_manager_role') THEN
        CREATE ROLE inventory_manager_role;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'read_only_auditor_role') THEN
        CREATE ROLE read_only_auditor_role;
    END IF;
END;
$$;

GRANT ALL PRIVILEGES ON Product, Product_Audit TO db_admin_role;
GRANT SELECT, INSERT, UPDATE ON Product TO inventory_manager_role;
GRANT SELECT ON Product, Product_Audit TO read_only_auditor_role;
REVOKE INSERT, UPDATE, DELETE ON Product_Audit FROM inventory_manager_role;
