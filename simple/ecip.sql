-- Afficher le nom et prénom de tous les clients classés par ordre alphabétique.
select nom ,prenom from client 
order by nom ASC;

-- Lister tous les comptes dont le solde est supérieur à 5000 €.
select * from compte 
where solde_initial > 5000;

-- Afficher les IBAN des comptes de type "Épargne".

SELECT iban FROM compte
WHERE type_compte = 'Épargne';

-- Récupérer les transactions effectuées entre le 01/01/2024 et le 31/12/2024.

SELECT * FROM transaction
WHERE date_transaction BETWEEN  '2010-03-04'  AND '2020-02-06'

-- Afficher le numéro de téléphone du client ayant l'ID numéro 10.

SELECT nom , telephone FROM `client` 
WHERE client_id = 109;