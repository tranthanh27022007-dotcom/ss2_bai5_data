CREATE TABLE wallets (
    wallet_id INT AUTO_INCREMENT PRIMARY KEY,              -- PRIMARY KEY

    user_id INT NOT NULL UNIQUE,                           -- NOT NULL + UNIQUE

    balance DECIMAL(15,2) NOT NULL DEFAULT 0,              -- NOT NULL + DEFAULT

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,         -- DEFAULT

    CONSTRAINT chk_balance CHECK (balance >= 0),

    CONSTRAINT fk_wallet_user
        FOREIGN KEY (user_id)
        REFERENCES `user`(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,         -- PRIMARY KEY

    wallet_id INT NOT NULL,                                -- NOT NULL

    type VARCHAR(20) NOT NULL,                             -- NOT NULL

    amount DECIMAL(15,2) NOT NULL,                         -- NOT NULL

    status VARCHAR(20) NOT NULL DEFAULT 'PENDING',         -- DEFAULT

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,         -- DEFAULT

    CONSTRAINT chk_amount CHECK (amount > 0),

    CONSTRAINT chk_type CHECK (type IN ('DEPOSIT', 'WITHDRAW', 'PAYMENT')),

    CONSTRAINT chk_status CHECK (status IN ('PENDING', 'SUCCESS', 'FAILED')),

    CONSTRAINT fk_transaction_wallet
        FOREIGN KEY (wallet_id)
        REFERENCES wallets(wallet_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);