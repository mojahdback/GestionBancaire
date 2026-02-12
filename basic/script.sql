CREATE TABLE Conseiller(
    conseller_id INT PRIMARY KEY,
    nom VARCHAR(50),
    matricule VARCHAR(20)

);

CREATE TABLE Client(
    client_id INT PRIMARY KEY,
    nom VARCHAR(50),
    prenom VARCHAR(50),
    telephone VARCHAR(20),
    conseiller_id INT,
    FOREIGN KEY (conseiller_id) REFERENCES Conseiller(conseiller_id)

);

CREATE TABLE Compte(
    iban VARCHAR(34) PRIMARY KEY,
    solde_initial DECIMAL(15,2),
    type_compte VARCHAR(20),
    client_id INT,
    FOREIGN KEY (client_id) REFERENCES Client(client_id)
);


CREATE TABLE Transaction (
    transaction_id INT PRIMARY KEY,
    montant DECIMAL(15,2),
    date_transaction DATE,
    iban VARCHAR(34),
    FOREIGN KEY (iban) REFERENCES Compte(iban)

);