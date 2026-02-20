-- Afficher le nom du client en face de chaque numéro d'IBAN (2 tables).
SELECT c.nom ,c.prenom , cp.iban 
FROM client c 
join compte cp on c.client_id = cp.client_id;

-- Lister toutes les transactions (montant et date) appartenant au client "Jean Dupont" (3 tables).
SELECT t.montant, t.date_transaction
FROM Client c
JOIN Compte cp ON c.client_id = cp.client_id
JOIN Transaction t ON cp.iban = t.iban
WHERE c.nom = 'Ali' AND c.prenom = 'Hassan';

-- Afficher la liste des clients gérés par le conseiller dont le matricule est 'C001'.

SELECT c.nom ,c.prenom 
FROM client c 
JOIN conseiller cs ON cs.conseller_id = c.conseiller_id
where cs.matricule = 'C001';

-- Lister les comptes (IBAN) ayant effectué au moins une transaction d'un montant supérieur à 1000 €.
SELECT DISTINCT cp.iban
FROM compte cp
join transaction t on cp.iban = t.iban
where t.montant > 1000;

-- Afficher les noms des clients qui possèdent un compte de type "Courant".

SELECT DISTINCT c.nom , c.prenom
FROM client c
join compte cp on cp.client_id = c.client_id
where cp.type_compte = 'Courant';

