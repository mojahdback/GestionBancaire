-- Afficher le solde total cumulé de tous les comptes de la banque.
select SUM(solde_initial) as total 
from compte;

-- Calculer la moyenne des montants des transactions pour le compte 'FR76...'.
SELECT AVG(montant) as avrge
from transaction 
WHERE iban = 'FR7699999999999999999999999';

-- Afficher le nombre de comptes ouverts par chaque client (Grouper par client).
SELECT c.nom , count(cp.iban) as nb_comptes
from client c
join compte cp on c.client_id = cp.client_id
GROUP BY c.client_id;

-- Afficher le nom du client qui possède le solde total (somme de ses comptes) le plus élevé.
select c.client_id ,c.nom  , SUM(cp.solde_initial) as top
from client c
join compte cp on c.client_id = cp.client_id
GROUP BY c.client_id , c.nom 
ORDER BY top DESC
limit 1;

-- Calculer la somme des transactions par mois pour l'année en cours.
SELECT MONTH(date_transaction) as month , SUM(montant) as total
from transaction
WHERE YEAR(date_transaction) = YEAR(CURDATE())
GROUP BY month
ORDER BY month;