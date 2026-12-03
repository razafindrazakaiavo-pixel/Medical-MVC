-- Données fictives réservées aux démonstrations locales.
-- Mot de passe des comptes demo : DemoMedical123!
-- Les entrées existantes ne sont pas remplacées.
USE medical;
START TRANSACTION;
USE medical;

INSERT INTO patient (id, nom, prenom, naissance, genre, adresse, telephone) VALUES
('7c723081-45be-4d68-9ba8-cfa717fd7d01', 'Rakoto', 'Aina', '1995-05-12', 'Femme', 'Antananarivo', '0340000001'),
('7c723081-45be-4d68-9ba8-cfa717fd7d02', 'Rabe', 'Mamy', '1987-10-23', 'Homme', 'Antsirabe', '0340000002'),
('7c723081-45be-4d68-9ba8-cfa717fd7d03', 'Rasoa', 'Voahangy', '2001-03-17', 'Femme', 'Toamasina', '0340000003'),
('2', 'iavo','Niana','2005-05-11', 'homme','Antananarivo', '0331562072');

INSERT INTO utilisateur (login, role, patient_id, password_hash) VALUES
('demo.medecin', 'MEDECIN', NULL, 'DemoMedical123!'),
('demo.aina', 'PATIENT', '7c723081-45be-4d68-9ba8-cfa717fd7d01', 'DemoMedical123!'),
('demo.mamy', 'PATIENT', '7c723081-45be-4d68-9ba8-cfa717fd7d02', 'DemoMedical123!'),
('demo.voahangy', 'PATIENT', '7c723081-45be-4d68-9ba8-cfa717fd7d03', 'DemoMedical123!');M utilisateur WHERE login = 'demo.voahangy' OR patient_id = '7c723081-45be-4d68-9ba8-cfa717fd7d03');


USE medical;

-- Afficher tous les patients
SELECT * FROM patient;

-- Afficher tous les utilisateurs
SELECT * FROM utilisateur;

-- Afficher uniquement les patients de démonstration
SELECT * FROM patient
WHERE id IN (
    '7c723081-45be-4d68-9ba8-cfa717fd7d01',
    '7c723081-45be-4d68-9ba8-cfa717fd7d02',
    '7c723081-45be-4d68-9ba8-cfa717fd7d03'
);

-- Afficher les comptes de démonstration
SELECT login, role, patient_id
FROM utilisateur
WHERE login LIKE 'demo.%';
COMMIT;
0
