USE LeafStore;
GO

-- Categories
INSERT INTO dbo.Categories (CategoryName, Description)
VALUES
    ('Robusto',   'Short and thick, about 12 cm'),
    ('Corona',    'Classic medium size, about 14 cm'),
    ('Churchill', 'Long and elegant, about 18 cm');

-- Suppliers
INSERT INTO dbo.Suppliers (SupplierName, Country, Email)
VALUES
    ('Tabacalera Isla Verde', 'Dominican Republic', 'sales@islaverde.example'),
    ('Hojas del Valle',       'Nicaragua',          'contact@hojasdelvalle.example'),
    ('Casa Monteverde',       'Honduras',           NULL);

-- Customers
INSERT INTO dbo.Customers (FullName, Email, Phone)
VALUES
    ('Andrei Popescu', 'andrei.popescu@example.com', '0711000001'),
    ('Ioana Marin',    'ioana.marin@example.com',    '0711000002'),
    ('Mihai Ionescu',  'mihai.ionescu@example.com',  NULL),
    ('Elena Dumitru',  'elena.dumitru@example.com',  '0711000004'),
    ('Radu Stan',      'radu.stan@example.com',      '0711000005');

-- Products (CategoryID: 1 Robusto, 2 Corona, 3 Churchill | SupplierID: 1 Isla Verde, 2 Valle, 3 Monteverde)
INSERT INTO dbo.Products (ProductName, CategoryID, SupplierID, Price, StockQuantity, IsActive)
VALUES
    ('Isla Verde Robusto',        1, 1, 45.00, 120, 1),
    ('Isla Verde Corona',         2, 1, 38.50,  80, 1),
    ('Valle Oscuro Robusto',      1, 2, 52.00,  60, 1),
    ('Valle Churchill Reserva',   3, 2, 75.00,  25, 1),
    ('Monteverde Corona Suave',   2, 3, 32.00, 150, 1),
    ('Monteverde Churchill',      3, 3, 68.00,   0, 1),
    ('Valle Petit Corona',        2, 2, 29.90,  40, 0),
    ('Isla Verde Churchill Gran', 3, 1, 89.00,  15, 1);

-- Orders
INSERT INTO dbo.Orders (CustomerID, OrderDate, TotalAmount)
VALUES
    (1, '2026-10-05', 128.50),
    (2, '2026-10-12', 171.00),
    (1, '2026-11-02', 104.00),
    (3, '2026-11-15', 168.00),
    (1, '2026-12-01',  89.00),
    (4, '2026-12-10', 237.00),
    (1, '2026-12-20', 195.00);

-- OrderItems (UnitPrice = pretul din ziua comenzii)
INSERT INTO dbo.OrderItems (OrderID, ProductID, Quantity, UnitPrice)
VALUES
    (1, 1, 2, 45.00),
    (1, 2, 1, 38.50),
    (2, 4, 1, 75.00),
    (2, 5, 3, 32.00),
    (3, 3, 2, 52.00),
    (4, 1, 4, 42.00),
    (5, 8, 1, 89.00),
    (6, 5, 5, 32.00),
    (6, 2, 2, 38.50),
    (7, 4, 2, 75.00),
    (7, 1, 1, 45.00);
GO

-- verificare
SELECT * FROM dbo.Products;
SELECT * FROM dbo.OrderItems;