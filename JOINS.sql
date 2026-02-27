-- 1. Ta fram alla ordrar för en kund med kundid ”ALFKI”. 
-- Visa kundnamn, kundid, orderid, orderdatum och shippeddate.
SELECT
	c.CompanyName,
	c.CustomerID,
	o.OrderID,
	o.OrderDate,
	o.ShippedDate
	FROM Customers c
	JOIN Orders o ON c.CustomerID = o.CustomerID
	WHERE c.CustomerID = 'ALFKI'

-- -------------------------------------------------------------------------------------------
-- 2. Läs ut KundNamn, Address, City, Postalcode för alla kunder som har en order som är skapad
-- innan 1998-01-31.
SELECT
	c.CompanyName,
	c.Address,
	c.City,
	c.PostalCode
	FROM Customers c
	JOIN Orders o ON c.CustomerID = o.CustomerID
	WHERE o.OrderDate < '1998-01-31'

-- -------------------------------------------------------------------------------------------
-- 3. Läs ut pris, produktnamn och supplierns namn för alla produkter som har ett pris större än 8.
SELECT
    p.UnitPrice,
    p.ProductName,
    s.CompanyName
FROM Products p
JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE p.UnitPrice > 8;

-- -------------------------------------------------------------------------------------------
-- 4. Läs ut namn på alla produkter i den order som har orderid 10287.
SELECT
	p.ProductName
	FROM [Order Details] od
	JOIN Products p ON p.ProductID = od.ProductID
	WHERE od.OrderID = 10287

-- -------------------------------------------------------------------------------------------
-- 5. Ta fram alla produkter som suppliern med id 1 levererar. 
-- Visa produktens namn och supplierns namn.
SELECT
	p.ProductName,
	s.CompanyName
	FROM Products p
	JOIN Suppliers s ON p.SupplierID = s.SupplierID
	WHERE s.SupplierID = 1

-- -------------------------------------------------------------------------------------------
-- 6. Ta fram alla produkter som kunden ”Alfreds Futterkiste” köpt. 
-- Visa kundnamn, gatuadress,postort, postnr samt produktens namn och quantity.
SELECT
	c.CompanyName,
	c.Address,
	c.City,
	c.PostalCode,
	p.ProductName,
	od.Quantity
	FROM Customers c
	JOIN Orders o ON c.CustomerID = o.CustomerID
	JOIN [Order Details] od ON o.OrderID = od.OrderID
	JOIN Products p ON od.ProductID = p.ProductID
	WHERE c.CompanyName = 'Alfreds Futterkiste'

-- -------------------------------------------------------------------------------------------
-- 7. Ta fram alla produkter som leverantören ”Grandma Kelly's Homestead” levererar och som
-- innehåller texten ”berry” någonstans i produktnamnet. 
-- Texten kan vara angiven med både stora och små bokstäver. 
-- Resultatet skall bara visa antalet produkter utan att visa någon information om produkterna.
SELECT
	COUNT(*)
	FROM Products p
	JOIN Suppliers s ON p.SupplierID = s.SupplierID
	WHERE s.CompanyName = 'Grandma Kelly''s Homestead' AND p.ProductName LIKE '%berry%'

-- -------------------------------------------------------------------------------------------
-- 8. Räkna hur många orderrader som innehåller produkten ”Chai”. 
-- Räkna sedan hur många exemplar av produkten (kvantitet) som sålts dvs ingår i någon order.
SELECT
	COUNT(*),
	SUM(od.Quantity)
	FROM [Order Details] od
	JOIN Products p ON od.ProductID = p.ProductID
	WHERE p.ProductName = 'Chai'

-- -------------------------------------------------------------------------------------------
-- 9. Ta fram alla leverantörer som finns i USA och har produkter inom kategorin ”Condiments”.
SELECT
	s.CompanyName
	FROM Suppliers s
	JOIN Products p ON s.SupplierID = p.SupplierID
	JOIN Categories c ON p.CategoryID = c.CategoryID
	WHERE s.Country = 'USA' AND c.CategoryName = 'Condiments'

-- -------------------------------------------------------------------------------------------
-- 10. Ta fram alla produkter som sålts under februari månad år 1998 . 
-- Visa produktnamn, priset på orderraden och vilken leverantör som levererar produkten. 
-- Sortera på kategori och visa även namnet på kategorin för produkten.
SELECT
	p.ProductName,
	od.UnitPrice,
	s.CompanyName,
	c.CategoryName
	FROM [Order Details] od
	JOIN Orders o ON od.OrderID = o.OrderID
	JOIN Products p ON od.ProductID = p.ProductID
	JOIN Suppliers s ON p.SupplierID = s.SupplierID
	JOIN Categories c ON p.CategoryID = c.CategoryID
	WHERE o.OrderDate >= '1998-02-01' AND o.OrderDate < '1998-03-01'
	ORDER BY c.CategoryName

-- -------------------------------------------------------------------------------------------
-- 11. Ta fram alla leverantörer som finns i London och har produkter som kostar mer än 8,00.
SELECT
	s.CompanyName
	FROM Suppliers s
	JOIN Products p ON s.SupplierID = p.SupplierID
	WHERE s.City = 'London' AND p.UnitPrice > 8.00

-- -------------------------------------------------------------------------------------------
-- 12. Visa namn på de leverantörer vars namn börjar på bokstaven A och har levererat produkter
-- under februari månad år 1998 dvs vars produkter finns med i någon order under denna tid.
SELECT
	s.CompanyName
	FROM Suppliers s
	JOIN Products p ON s.SupplierID = p.SupplierID
	JOIN [Order Details] od ON p.ProductID = od.ProductID
	JOIN Orders o ON od.OrderID = o.OrderID
	WHERE s.CompanyName LIKE 'A%' AND o.OrderDate >= '1998-02-01' AND o.OrderDate < '1998-03-01'

-- -------------------------------------------------------------------------------------------
-- 13. Ta fram namn på alla kunder som har köpt produkten ”Inlagd Sill”. 
-- Visa också vilket datum de köpte produkten.
SELECT
	c.CompanyName,
	o.OrderDate
	FROM Customers c
	JOIN Orders o ON c.CustomerID = o.CustomerID
	JOIN [Order Details] od ON o.OrderID = od.OrderID
	JOIN Products p ON od.ProductID = p.ProductID
	WHERE p.ProductName = 'Inlagd Sill'
 
-- -------------------------------------------------------------------------------------------
-- 14. Vilken produktgrupp (category) har flest produkter? 
-- Hur många? 
-- Visa alla grupper och sortera så att den med flest produkter hamnar överst i listan.
SELECT
	c.CategoryName,
	COUNT(*) AS AntalProdukter
	FROM Categories c
	JOIN Products p ON c.CategoryID = p.CategoryID
	GROUP BY c.CategoryName
	ORDER BY AntalProdukter DESC

-- -------------------------------------------------------------------------------------------
-- 15. Hur många order har fraktbolag(shipper) ”United Package” skickat till Sverige under 1998?
-- Visa en siffra på hur många ordrar.
SELECT
	COUNT(*)
	FROM Orders o
	JOIN Shippers s ON o.ShipVia = s.ShipperID
	WHERE s.CompanyName = 'United Package' AND o.ShipCountry = 'Sweden' AND o.OrderDate >= '1998-01-01' AND o.OrderDate < '1999-01-01'

-- -------------------------------------------------------------------------------------------
-- 16. Ta fram alla produkter som kunden ”Ernst Handel” köpt. 
-- Visa kundnamn, gatuadress, postort, postnr samt leverantörens och produktens namn. 
-- I resultatet skall dels kundens postnr och postort slås ihop och visas som en kolumn med alias ”Postadress”. 
-- Dessutom skall leverantörens och produktens namn slås ihop till en kolumn med ett bindestreck emellan.
-- Alias för detta skall vara ”Produktinformation”.
SELECT
	c.CompanyName,
	c.Address,
	(c.PostalCode + ' ' + c.City) AS Postadress,
	(s.CompanyName + '-' + p.ProductName) AS Produktinformation
	FROM Customers c
	JOIN Orders o ON c.CustomerID = o.CustomerID
	JOIN [Order Details] od ON o.OrderID = od.OrderID
	JOIN Products p ON od.ProductID = p.ProductID
	JOIN Suppliers s ON p.SupplierID = s.SupplierID
	WHERE c.CompanyName = 'Ernst Handel'

-- -------------------------------------------------------------------------------------------
-- 17. Hur stor kvantitet av produkten ”Queso Cabrales” har sålts under februari
-- månad 1997? Visa bara en siffra.
SELECT
	SUM(od.Quantity)
	FROM [Order Details] od
	JOIN Orders o ON od.OrderID = o.OrderID
	JOIN Products p ON od.ProductID = p.ProductID
	WHERE p.ProductName = 'Queso Cabrales' AND o.OrderDate >= '1997-02-01' AND o.OrderDate < '1997-03-01'

-- -------------------------------------------------------------------------------------------
-- 18. Visa namn de leverantörer vars namn börjar på bokstaven B 
-- och har levererat produkter under 1998 dvs vars produkter finns med i någon order under denna tid. 
-- Visa deras Adress samt postnr och postort sammanslaget till en kolumn med alias ”Postadress”. 
SELECT
	s.CompanyName,
	(s.Address + ' ' + s.PostalCode + ' ' + s.City) AS Postadress
	FROM Suppliers s
	JOIN Products p ON s.SupplierID = p.SupplierID
	JOIN [Order Details] od ON p.ProductID = od.ProductID
	JOIN Orders o ON od.OrderID = o.OrderID
	WHERE s.CompanyName LIKE 'B%' AND o.OrderDate >= '1998-01-01' AND o.OrderDate < '1999-01-01'