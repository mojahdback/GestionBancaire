INSERT INTO Conseiller (conseiller_id, nom, matricule)
VALUES (1, 'Mohammed MCD', 'MAT123');


INSERT INTO Client (client_id, nom, prenom, telephone, conseiller_id)
VALUES (101, 'Ali', 'Hassan', '0612345678', 1);


INSERT INTO Compte (iban, solde_initial, type_compte, client_id)
VALUES ('FR7612345678901234567890123', 5000.00, 'Courant', 101);
