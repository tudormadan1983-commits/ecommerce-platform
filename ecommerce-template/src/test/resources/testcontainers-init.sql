DROP TABLE IF EXISTS refresh_tokens;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;

CREATE TABLE categories (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE products (
    id                  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name                VARCHAR(150) NOT NULL,
    description         TEXT,
    price               NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    stock               INTEGER        NOT NULL DEFAULT 0 CHECK (stock >= 0),
    category_id         BIGINT REFERENCES categories (id),
    discount_percentage NUMERIC(5, 2) CHECK (discount_percentage >= 0 AND discount_percentage <= 100),
    created_at          TIMESTAMP      NOT NULL DEFAULT now()
);

CREATE TABLE refresh_tokens (
    id         BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    token      VARCHAR(255) NOT NULL UNIQUE,
    user_id    BIGINT       NOT NULL REFERENCES users (id),
    expires_at TIMESTAMP    NOT NULL,
    revoked    BOOLEAN      NOT NULL DEFAULT false,
    created_at TIMESTAMP    NOT NULL DEFAULT now()
);

INSERT INTO categories (name) VALUES
    ( name 'Îmbrăcăminte'),
    ( name 'Accesorii'),
    ( name 'Băuturi');

INSERT INTO products (name, description, price, stock, category_id) VALUES
    ( name 'Tricou Impact',         description 'Tricou din bumbac cu logo Impact',       price 199.00,  stock 40, (SELECT category_id id FROM categories WHERE name = 'Îmbrăcăminte')),
    ( name 'Cană de cafea',         description 'Cană ceramică 350 ml',                   price 129.00,  stock 75, (SELECT category_id id FROM categories WHERE name = 'Accesorii')),
    ( name 'Sticlă de apă 750ml',   description 'Sticlă reutilizabilă',                   price 159.00,  stock 60, (SELECT category_id id FROM categories WHERE name = 'Băuturi'));