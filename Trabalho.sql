CREATE TABLE Banco (
    IDBanco INT PRIMARY KEY, 
    Nome VARCHAR(100)
    );

CREATE TABLE Agencia(
    IDAgencia INT PRIMARY KEY,
    IDBanco INT NOT NULL,
    Nome VARCHAR(100),
    FOREIGN KEY (IDBanco) REFERENCES Banco(IDBanco)
);

CREATE TABLE Cliente(
    IDCliente INT PRIMARY KEY,
    CPF VARCHAR(11),
    Nome VARCHAR(100),
    IDAgencia INT NOT NULL,
    FOREIGN KEY (IDAgencia) REFERENCES Agencia(IDAgencia)
);

CREATE TABLE Conta(
    IDConta INT PRIMARY KEY,
    IDCliente INT NOT NULL,
    Saldo FLOAT
);

CREATE TABLE Transacao(
    IDTransacao INT PRIMARY KEY,
    IDConta INT NOT NULL,
    DataTransacao DATE,
    Valor FLOAT,
    Deposito BOOLEAN DEFAULT FALSE
);

SELECT IDCliente FROM Cliente WHERE Nome = "Davi Rocha";

