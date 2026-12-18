CREATE TABLE categorie (
id INTEGER PRIMARY KEY AUTOINCREMENT,
nom TEXT NOT NULL
);
INSERT INTO categorie (nom) VALUES ('Men''s'), ('Women''s'), ('Kid''s');

CREATE TABLE produit (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL,
    prix REAL,
    description TEXT,
    note INTEGER CHECK (note BETWEEN 1 AND 5),
    photo TEXT,
    categorie_id INTEGER
);

INSERT INTO produit (nom, prix, description, note, photo) VALUES
-- Men
('Chemise homme', 45000, 'Chemise élégante', 5, 'men-01.jpg'),
('Pantalon homme', 60000, 'Pantalon classique', 4, 'men-02.jpg'),
('Veste homme', 85000, 'Veste moderne', 5, 'men-03.jpg'),

-- Women
('Robe femme', 55000, 'Robe élégante', 5, 'women-01.jpg'),
('Jupe femme', 40000, 'Jupe moderne', 4, 'women-02.jpg'),
('Chemisier femme', 50000, 'Chemisier élégant', 5, 'women-03.jpg'),

-- Kids
('T-shirt enfant', 25000, 'T-shirt confortable', 4, 'kids-01.jpg'),
('Pantalon enfant', 35000, 'Pantalon décontracté', 5, 'kids-02.jpg'),
('Robe enfant', 40000, 'Robe élégante', 4, 'kids-03.jpg');

ALTER TABLE produit ADD COLUMN categorie_id INTEGER;

UPDATE produit SET categorie_id = 1
WHERE nom IN ('Chemise homme', 'Pantalon homme', 'Veste homme');

UPDATE produit SET categorie_id = 2
WHERE nom IN ('Robe femme', 'Jupe femme', 'Chemisier femme');

UPDATE produit SET categorie_id = 3
WHERE nom IN ('T-shirt enfant', 'Pantalon enfant', 'Robe enfant');