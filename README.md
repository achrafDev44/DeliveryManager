# DeliveryManager :
    
    DeliveryManager est un projet de gestion de livraisons réalisé avec MySQL et Docker.

# Objectif :    

    Créer une base de données permettant de gérer les livreurs, les livraisons eet d'effectuer différenytes opérations SQL pour consulter  et analyser les données.

# Technologies :

    -MySQL
    -Docker
    -Docker Compose
    -SQL
    -VS Code
    -DataGrip

# Structure du projet :

    DeliveryManager/
    │
    ├── erd
    ├── .env
    ├── .gitignore
    ├── database.sql
    ├── docker-compose.yml
    └── README.md

# Installation et configuration :

    1- CLoner le projet :

        git clone https://github.com/achrafDev44/DeliveryManager.git

    2- Accéder au dossier :  

        cd DeliveryManager

    3- Démarrer le conteneur MySQL :

        sudo docker compose up -d

    4- Vérifier le conteneur :

        sudo docker compose ps 

    5- sudo docker exec -it delivery-mysql mysql -u delivery_user -p delivery_service

# Structure de la base de données :

    la base de données s'appelle delivery_service.

    Elle contient eux tables principales :

        *Table couries* : Cette table permet de stocker les informations des livreurs.

        *Table deliveries* : Cette table permet de stocker les informations des livraisons.

# Relation entre les tables : 

    Un livreur peut effectuer plusieurs livraisons.

    Chaque livraison est associée à un seul livreur grâce à la clé étrangère courier_id.

# Auteur 

    Achraf GHani