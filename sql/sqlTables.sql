CREATE TABLE SportsProducts (
    ProductID INTEGER PRIMARY KEY,
    ProductLine TEXT,
    ProductCategory TEXT,
    ProductGroup TEXT,
    ProductName TEXT,
    SupplierCountry TEXT,
    SupplierName TEXT,
    SupplierID INTEGER
);

CREATE TABLE SportsSales (
    CustomerID INTEGER,
    CustomerStatus TEXT,
    OrderDate TEXT,
    DeliveryDate TEXT,
    OrderID INTEGER,
    ProductID INTEGER,
    Quantity INTEGER,
    Revenue REAL,
    UnitCost REAL,
    ProductLine TEXT,
    ProductCategory TEXT,
    ProductGroup TEXT,
    ProductName TEXT,
    SupplierCountry TEXT,
    SupplierName TEXT,
    SupplierID INTEGER,
    TotalCost REAL,
    Profit REAL,
    DeliveryDays REAL,
    OrderMonth TEXT,
    ProfitMargin REAL,
    FOREIGN KEY (ProductID) REFERENCES SportsProducts(ProductID)
);
