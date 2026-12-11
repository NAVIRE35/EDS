PRAGMA foreign_keys = ON;

-- Table Patient
CREATE TABLE patient (
    id_patient INTEGER PRIMARY KEY,
    nom TEXT NOT NULL,
    prenom TEXT NOT NULL,
    date_naissance DATE NOT NULL,
    sexe TEXT CHECK(sexe IN ('H', 'F')) NOT NULL,
    num_secu TEXT UNIQUE NOT NULL,
    adresse TEXT
);

-- Table Service
CREATE TABLE service (
    id_service INTEGER PRIMARY KEY,
    nom_service TEXT NOT NULL,
    type_service TEXT NOT NULL
);

-- Table Personnel
CREATE TABLE personnel (
    id_personnel INTEGER PRIMARY KEY,
    nom TEXT NOT NULL,
    prenom TEXT NOT NULL,
    role TEXT CHECK(role IN ('médecin', 'infirmier', 'aide-soignant', 'administratif')) NOT NULL,
    specialite TEXT,
    id_service INTEGER,
    FOREIGN KEY (id_service) REFERENCES service(id_service)
);

-- Table Admission
CREATE TABLE admission (
    id_admission INTEGER PRIMARY KEY,
    id_patient INTEGER NOT NULL,
    date_admission DATE NOT NULL,
    date_sortie DATE,
    motif_admission TEXT,
    id_service INTEGER NOT NULL,
    FOREIGN KEY (id_patient) REFERENCES patient(id_patient),
    FOREIGN KEY (id_service) REFERENCES service(id_service)
);

-- Table Prescription
CREATE TABLE prescription (
    id_prescription INTEGER PRIMARY KEY,
    id_admission INTEGER NOT NULL,
    id_personnel INTEGER NOT NULL,
    date_prescription DATE NOT NULL,
    description TEXT NOT NULL,
    type TEXT CHECK(type IN ('médicament', 'examen', 'soin', 'autre')) NOT NULL,
    FOREIGN KEY (id_admission) REFERENCES admission(id_admission),
    FOREIGN KEY (id_personnel) REFERENCES personnel(id_personnel)
);

-- Table Acte Médical
CREATE TABLE acte_medical (
    id_acte INTEGER PRIMARY KEY,
    id_admission INTEGER NOT NULL,
    id_personnel INTEGER NOT NULL,
    date_acte DATE NOT NULL,
    description TEXT NOT NULL,
    code_ccam TEXT,
    FOREIGN KEY (id_admission) REFERENCES admission(id_admission),
    FOREIGN KEY (id_personnel) REFERENCES personnel(id_personnel)
);
