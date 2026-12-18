USE delivery_service;

-- Creation table couriers 

CREATE TABLE couriers (
    id  INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    vehicle_type ENUM('motorcycle' , 'car') NOT NULL,
    description TEXT NULL
);

-- Creation table deliveries

CREATE TABLE deliveries(
    id INT PRIMARY KEY AUTO_INCREMENT ,
    order_reference VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    amount DECIMAL(8,2) CHECK(amount>0) NOT NULL,
    status ENUM('pending' , 'delivered') NOT NULL,
    delivery_date DATE NOT NULL,
    courier_id INT NOT NULL,
    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);

-- Insertion et manipulation des données

-- Inserer 6 livreur dans la table couriers
INSERT INTO couriers (name ,phone, vehicle_type, description)
    VALUES
    ('amine' ,'0612358535' ,'car' ,'Livreur ponctuel'),
    ('achraf' ,'0667895032' ,'motorcycle' ,'Livreur sérieux et endurant'),
    ('diyaa' ,'0617642910' ,'motorcycle' ,'Livreur ponctuel et dynamique,'),
    ('hamza' ,'06614578189' ,'car' ,'Livreur autonome et rigoureux'),
    ('adam' ,'0715642317' ,'car' ,'Coursier fiable et organisé'),
    ('mohammed' ,'0618678514' ,'motorcycle' ,'Chauffeur-livreur réactif');

-- SELECT * FROM couriers pour voir si insertion fait

-- 30 livraisons dans la table deliveries
INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id)
    VALUES
    ('ORD-2026-001' ,'Livraison de 2 pizzas' , 35.00, 'pending', '2026-12-16' ,1),
    ('ORD-2026-002' ,'Livraison de 5 pc' , 40.00, 'delivered', '2026-12-15' ,2),
    ('ORD-2026-003' ,'Livraison de fruits et légumes' , 45.00, 'pending', '2026-12-14' ,3),
    ('ORD-2026-004' ,'Livraison de  repas' , 55.00, 'pending', '2026-12-13' ,4),
    ('ORD-2026-005' ,'Commande de 2 montres' , 34.00, 'delivered', '2026-11-16' ,5),
    ('ORD-2026-006' ,'Commande de matériel sportif' , 60.00, 'delivered', '2026-10-8' ,6),
    ('ORD-2026-007' ,'Livraison de 2 imprimantes' , 22.00, 'pending', '2026-12-19' ,4),
    ('ORD-2026-008' ,'Commande de jouets' , 55.00, 'delivered', '2026-12-12' ,6),
    ('ORD-2026-009' ,'Livraison de colis personnel' , 54.00, 'pending', '2026-12-16' ,4),
    ('ORD-2026-010' ,'Commande de produits de beauté' , 56.00, 'delivered', '2026-10-16' ,3),
    ('ORD-2026-011' ,'Livraison de 4 chaises' , 37.00, 'delivered', '2026-10-15' ,5),
    ('ORD-2026-012' ,'Commande de produits électroniques' , 35.00, 'pending', '2026-10-9' ,2),
    ('ORD-2026-013' ,'Livraison de gâteaux' , 33.00, 'pending', '2026-12-1' ,3),
    ('ORD-2026-014' ,'Commande de matériel de bureau' , 35.00, 'delivered', '2026-12-16' ,5),
    ('ORD-2026-015' ,'Livraison de pièces automobiles' , 38.00, 'pending', '2026-08-8' ,6),
    ('ORD-2026-016' ,'Commande de 3 sacs' , 36.00, 'pending', '2026-08-16' ,1),
    ('ORD-2026-017' ,'Livraison de fleurs' , 43.00, 'delivered', '2026-09-16' ,3),
    ('ORD-2026-018' ,'Commande de vêtements pour enfants' , 25.00, 'pending', '2026-07-10' ,5),
    ('ORD-2026-019' ,'Commande de 5 livres' , 32.00, 'pending', '2026-04-16' ,6),
    ('ORD-2026-020' ,'Livraison de meubles' , 33.00, 'delivered', '2026-03-20' ,2),
    ('ORD-2026-021' ,'Commande de produits cosmétiques' , 28.00, 'pending', '2026-12-16' ,1),
    ('ORD-2026-022' ,'Livraison de boissons' , 56.00, 'delivered', '2026-02-22' ,4),
    ('ORD-2026-023' ,'Commande de 2 ordinateurs' , 23.00, 'pending', '2026-04-23' ,6),
    ('ORD-2026-024' ,'Livraison de fournitures scolaires' , 38.00, 'delivered', '2026-09-16' ,6),
    ('ORD-2026-025' ,'Commande de chaussures' , 29.00, 'pending', '2026-12-23' ,2),
    ('ORD-2026-026' ,'Livraison de médicaments' , 58.00, 'delivered', '2026-05-16' ,3),
    ('ORD-2026-027' ,'Commande de 3 téléphones' , 23.00, 'pending', '2026-06-16' ,1),
    ('ORD-2026-028' ,'Livraison de produits alimentaires' , 58.00, 'pending', '2026-11-02' ,2),
    ('ORD-2026-029' ,'Commande de vêtements' , 60.00, 'delivered', '2026-11-24' ,3),
    ('ORD-2026-030' ,'Commande de stylo' , 20.00, 'delivered', '2026-11-23' ,4);
-- SELECT * FROM deliveries; pour voir  insertion de 30 livraisons

-- Modifier les montants, les statuts et des livraisons
UPDATE deliveries 
SET amount = 70,
    status = 'pending'
WHERE id = 30;

-- modifier la date de la livraisons
UPDATE deliveries
SET delivery_date =  '2026-06-15'
WHERE id = 30;

--  Répartir les livraisons sur plusieurs mois

UPDATE deliveries
SET delivery_date = '2026-05-18' 
WHERE id = 29;

UPDATE deliveries
SET delivery_date = '2026-11-18' 
WHERE id = 2;

UPDATE deliveries
SET delivery_date = '2026-10-20'
WHERE id = 3;

UPDATE deliveries
SET delivery_date = '2026-9-28'
WHERE id = 4;

UPDATE deliveries
SET delivery_date = '2026-8-03'
WHERE id = 5;

-- Modifier une livraison existante
 UPDATE deliveries
 SET description ='Materiel sportif'
 WHERE id = 5;

UPDATE deliveries
SET description ='fruits et legumes'
WHERE id = 3;

UPDATE deliveries
SET description ='Materiel de pc'
WHERE id = 6;

-- Supprimer une livraison 
DELETE FROM deliveries
WHERE id = 10;

-- Recherche et filtrage des livraisons

-- afficher toutes les livraisons enregistrées
SELECT * FROM deliveries;

-- Afficher uniquement les livraisons en attente
SELECT * FROM deliveries
WHERE status = 'pending';

-- Afficher uniquement les livraisons effectuées
SELECT * FROM deliveries
WHERE status = 'delivered';

-- Rechercher les livraisons dont le montant dépasse 33 DH.
SELECT * FROM deliveries
WHERE amount >500.00;

--  Afficher les livraisons effectuées entre deux dates
SELECT * FROM deliveries
WHERE delivery_date BETWEEN '2026-10-01' AND '2026-12-31';

-- Rechercher les livraisons associées à un livreur précis
SELECT * FROM deliveries
WHERE courier_id = 2;

-- Rechercher les livraisons dont la description contient un mot précis
SELECT * FROM deliveries
WHERE description LIKE '%commande%';

--  Afficher les livraisons triées par prix
SELECT * FROM deliveries
ORDER BY amount  DESC;

-- Afficher les 5 livraisons ayant les montants les plus élevés.
SELECT * FROM deliveries
ORDER BY amount DESC
LIMIT 5;

-- Afficher les 10 dernières livraisons enregistrées.
SELECT * FROM deliveries
ORDER BY id DESC
LIMIT 10;

-- Calculs et statistiques sur les livraisons

-- Calculer le montant total des livraisons.
SELECT SUM(amount)FROM deliveries;

-- Calculer le montant total des livraisons effectuées.
SELECT  SUM(amount) FROM deliveries
WHERE status = 'delivered';

-- Calculer le montant total des livraisons en attente
SELECT  SUM(amount) FROM deliveries
WHERE status = 'pending';

-- Calculer le nombre total de livraisons.
SELECT COUNT(*) FROM deliveries;

-- Calculer le montant moyen des livraisons
SELECT AVG(amount) FROM deliveries;

-- Identifier la livraison ayant le montant le plus élevé.
SELECT MAX(amount) FROM deliveries;

-- Identifier la livraison ayant le montant le moins élevé.
SELECT MIN(amount) FROM deliveries;

--  Calculer le montant total des livraisons effectuées pendant un mois précis.
SELECT SUM(amount) FROM deliveries
WHERE status = 'delivered'
AND MONTH(delivery_date) = 12;

--  Calculer le nombre total de livraisons effectuées pendant un mois précis.
SELECT COUNT(amount) FROM deliveries
WHERE status = 'delivered'
AND MONTH(delivery_date) = 12;

-- BONUS 

--  Afficher chaque livraison avec le nom du livreur responsable 
SELECT deliveries.order_reference, couriers.name
FROM deliveries 
INNER JOIN couriers ON deliveries.courier_id = couriers.id;

-- Avec WHERE 
SELECT deliveries.order_reference, couriers.name
FROM deliveries
INNER JOIN couriers
WHERE couriers.id = deliveries.courier_id;