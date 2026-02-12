
-- Ajouter une colonne 'Adresse' au client
alter table client 
add adreess VARCHAR(50);


-- changer le type de 'Solde' 

alter table compte
MODIFY solde_initial decimal(18,2);

-- ajouter une colonne 'Statut' au compte.

alter table compte
add status VARCHAR(50);

-- supprimer la table Conseiller.

DROP TABLE conseiller;



