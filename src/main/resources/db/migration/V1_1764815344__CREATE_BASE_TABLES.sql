CREATE TYPE order_status AS ENUM ('pending', 'paid', 'sent', 'delivered', 'cancelled');
CREATE TYPE delivery_status AS ENUM ('awaiting_pickup', 'in_transit', 'delivered');
CREATE TYPE transaction_type AS ENUM ('income', 'withdraw');
CREATE TABLE users (
                       user_id SERIAL PRIMARY KEY,
                       email VARCHAR UNIQUE NOT NULL,
                       password_hash  varchar NOT NULL,
                       full_name      VARCHAR NOT NULL,
                       inn            VARCHAR UNIQUE NOT NULL,
                       phone          VARCHAR
);
CREATE TABLE sellers (
                         seller_id   SERIAL PRIMARY KEY,
                         user_id     INT REFERENCES users(user_id) ON DELETE CASCADE,
                         is_active   BOOLEAN DEFAULT TRUE
);
CREATE TABLE categories (
                            category_id SERIAL PRIMARY KEY,
                            name        VARCHAR NOT NULL,
                            parent_id   INT REFERENCES categories(category_id) ON DELETE SET NULL
);
CREATE TABLE products (
                          product_id      SERIAL PRIMARY KEY,
                          seller_id       INT REFERENCES sellers(seller_id) ON DELETE CASCADE,

                          title           VARCHAR NOT NULL,
                          description     TEXT,
                          price           NUMERIC(12,2) NOT NULL,

                          category_id     INT REFERENCES categories(category_id) ON DELETE SET NULL,
                          quantity        INT,

                          created_at      TIMESTAMP DEFAULT NOW()
);
CREATE TABLE delivery_points (
                                 point_id        SERIAL PRIMARY KEY,
                                 country         VARCHAR NOT NULL,
                                 city            VARCHAR NOT NULL,
                                 address         VARCHAR NOT NULL
);
CREATE TABLE orders (
                        order_id        SERIAL PRIMARY KEY,
                        buyer_id        INT REFERENCES users(user_id) ON DELETE SET NULL,
                        product_id      INT REFERENCES products(product_id) ON DELETE SET NULL,

                        status          order_status DEFAULT 'pending',
                        total_price     NUMERIC(12,2) NOT NULL,

                        created_at      TIMESTAMP DEFAULT NOW()
);
CREATE TABLE deliveries (
                            delivery_id         SERIAL PRIMARY KEY,
                            order_id            INT REFERENCES orders(order_id) ON DELETE CASCADE,

                            sender_point_id     INT REFERENCES delivery_points(point_id),
                            receiver_point_id   INT REFERENCES delivery_points(point_id),

                            tracking_number     VARCHAR UNIQUE,
                            status              delivery_status DEFAULT 'awaiting_pickup'
);
CREATE TABLE reviews (
                         review_id    SERIAL PRIMARY KEY,
                         user_id      INT REFERENCES users(user_id) ON DELETE CASCADE,
                         seller_id    INT REFERENCES sellers(seller_id) ON DELETE CASCADE,
                         product_id   INT REFERENCES products(product_id) ON DELETE CASCADE,

                         rating       INT CHECK (rating BETWEEN 1 AND 5),
                         comment      TEXT,
                         created_at   TIMESTAMP DEFAULT NOW()
);
CREATE TABLE carts (
                       cart_id   SERIAL PRIMARY KEY,
                       user_id   INT REFERENCES users(user_id) ON DELETE CASCADE
);
CREATE TABLE cart_items (
                            item_id     SERIAL PRIMARY KEY,
                            cart_id     INT REFERENCES carts(cart_id) ON DELETE CASCADE,
                            product_id  INT REFERENCES products(product_id) ON DELETE CASCADE,
                            quantity    INT DEFAULT 1 CHECK (quantity > 0)
);
CREATE TABLE wallets (
                         seller_id INT PRIMARY KEY REFERENCES sellers(seller_id) ON DELETE CASCADE,
                         balance   NUMERIC(14,2) DEFAULT 0
);
CREATE TABLE wallet_transactions (
                                     tx_id        SERIAL PRIMARY KEY,
                                     seller_id    INT REFERENCES sellers(seller_id) ON DELETE CASCADE,
                                     amount       NUMERIC(14,2) NOT NULL,
                                     type         transaction_type NOT NULL,
                                     created_at   TIMESTAMP DEFAULT NOW()
);
CREATE TABLE chats (
                       chat_id     SERIAL PRIMARY KEY,
                       buyer_id    INT REFERENCES users(user_id) ON DELETE CASCADE,
                       seller_id   INT REFERENCES sellers(seller_id) ON DELETE CASCADE,
                       created_at  TIMESTAMP DEFAULT NOW()
);
CREATE TABLE messages (
                          message_id   SERIAL PRIMARY KEY,
                          chat_id      INT REFERENCES chats(chat_id) ON DELETE CASCADE,
                          sender_id    INT REFERENCES users(user_id) ON DELETE CASCADE,
                          message_text TEXT NOT NULL,
                          created_at   TIMESTAMP DEFAULT NOW()
);
