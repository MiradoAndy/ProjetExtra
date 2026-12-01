CREATE DATABASE projetextra;
\c projetextra

CREATE TABLE role (
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(50)
);

CREATE TABLE sexe (
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(50)
);

CREATE TABLE patient (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50),
    prenom VARCHAR(50),
    sexe_id INT,
    date_de_naissance DATE,
    utilisateur_id INT,
    FOREIGN KEY (sexe_id) REFERENCES sexe(id),
    FOREIGN KEY (utilisateur_id) REFERENCES utilisateur(id)
);

CREATE TABLE utilisateur (
    id SERIAL PRIMARY KEY,
    email VARCHAR(50),
    mdp VARCHAR(50),
    role_id INT,
    est_actif BOOLEAN,
    FOREIGN KEY (role_id) REFERENCES role(id)
);