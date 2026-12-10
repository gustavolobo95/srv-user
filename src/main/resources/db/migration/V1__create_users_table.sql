CREATE TABLE users
(
    id          UUID                     NOT NULL,
    full_name   VARCHAR(150)             NOT NULL,
    email       VARCHAR(254)             NOT NULL,
    created_at  TIMESTAMP WITH TIME ZONE NOT NULL,
    updated_at  TIMESTAMP WITH TIME ZONE NOT NULL,

    CONSTRAINT pk_users PRIMARY KEY (id)
);

-- Treat email address as case-insensitive for uniqueness.
CREATE UNIQUE INDEX uk_users_email_lower ON users (LOWER(email));