INSERT INTO role (libelle) VALUES ('public') , ('patient') , ('medecin');
INSERT INTO sexe (libelle) VALUES ('male') , ('femelle') , ('marary saina');

ALTER TABLE patient ADD COLUMN utilisateur_id INT;
ALTER TABLE patient ADD FOREIGN KEY (utilisateur_id) REFERENCES utilisateur(id);