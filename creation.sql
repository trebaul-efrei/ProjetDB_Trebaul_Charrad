drop schema museesdb;
create schema museesdb;
use museesdb;

CREATE TABLE Artiste(
   ar_id INT,
   ar_nom VARCHAR(50),
   ar_prenom VARCHAR(50),
   ar_sexe VARCHAR(50),
   PRIMARY KEY(ar_id)
);

CREATE TABLE Ville(
   vi_id INT,
   vi_nom VARCHAR(50),
   vi_pays VARCHAR(50),
   PRIMARY KEY(vi_id)
);

CREATE TABLE Musée(
   mu_id INT,
   mu_nom VARCHAR(50),
   mu_description VARCHAR(100),
   vi_id INT NOT NULL,
   PRIMARY KEY(mu_id),
   FOREIGN KEY(vi_id) REFERENCES Ville(vi_id)
);

CREATE TABLE Oeuvre(
   oe_id INT,
   oe_titre VARCHAR(50),
   oe_annee INT,
   ar_id INT NOT NULL,
   mu_id INT NOT NULL,
   PRIMARY KEY(oe_id),
   FOREIGN KEY(ar_id) REFERENCES Artiste(ar_id),
   FOREIGN KEY(mu_id) REFERENCES Musée(mu_id)
);

CREATE TABLE prete(
   mu_id INT,
   oe_id INT,
   pret_date_début DATE,
   pret_date_fin DATE,
   PRIMARY KEY(mu_id, oe_id),
   FOREIGN KEY(mu_id) REFERENCES Musée(mu_id),
   FOREIGN KEY(oe_id) REFERENCES Oeuvre(oe_id)
);
