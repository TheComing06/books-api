SELECT 'CREATE DATABASE ${POSTGRES_DB}'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = '${POSTGRES_DB}')\gexec;

CREATE TABLE users(
    id uuid PRIMARY KEY DEFAULT uuidv7() NOT NULL,
    email varchar(50) UNIQUE NOT NULL,
    password_hash varchar(60) NOT NULL,
    created_at date DEFAULT CURRENT_DATE NOT NULL
);

CREATE TABLE books(
    id uuid PRIMARY KEY DEFAULT uuidv7() NOT NULL,
    user_id uuid REFERENCES users(id) ON DELETE CASCADE,
    title varchar(300),
    author varchar(300),
    year smallint,
    genre varchar(50),
    created_at date DEFAULT CURRENT_DATE NOT NULL
);