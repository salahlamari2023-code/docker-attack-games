CREATE TABLE employes (
  id SERIAL PRIMARY KEY,
  nom TEXT,
  prenom TEXT,
  sexe TEXT,
  telephone TEXT,
  jours_travail TEXT,
  salaire INT,
  matricule TEXT,      
  num_assurance TEXT    
);

INSERT INTO employes (nom, prenom, sexe, telephone, jours_travail, salaire, matricule, num_assurance) VALUES
  ('Benali', 'Amine', 'M', '05 55 00 00 01', 'Dim-Jeu', 50000, 'FAKE-EMP-001', 'FAKE-ASS-001'),
  ('Haddad', 'Sara', 'F', '05 55 00 00 02', 'Dim-Jeu', 55000, 'FAKE-EMP-002', 'FAKE-ASS-002');


CREATE TABLE clients (
  id SERIAL PRIMARY KEY,
  nom TEXT,
  num_compte TEXT,     
  dernier_retrait DATE,
  montant INT
);

INSERT INTO clients (nom, num_compte, dernier_retrait, montant) VALUES
  ('Client Test 1', 'FAKE-CPT-0001', '2026-01-01', 1000),
  ('Client Test 2', 'FAKE-CPT-0002', '2026-01-02', 2000);


CREATE TABLE secrets (
  id SERIAL PRIMARY KEY,
  flag TEXT
);

INSERT INTO secrets (flag) VALUES ('CODE213{sql_injection_adminbank}');