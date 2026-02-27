--1.  Visa totala antalet beställningar varje enskild kund har gjort. Visa KundId 
--och antal orders.
SELECT
	c.CustomerID,
	COUNT(o.OrderID) AS TotalOrders
	FROM Customers c
	JOIN Orders o ON c.CustomerID = o.CustomerID
	GROUP BY c.CustomerID


--2. Beräkna det genomsnittliga priset för alla produkter i varje kategori. Visa CategoryID och genomsnittliga priset. 
SELECT
	c.CategoryID,
	AVG(p.UnitPrice) AS AveragePrice
	FROM Categories c
	JOIN Products p ON c.CategoryID = p.CategoryID
	GROUP BY c.CategoryID

--3. Visa varje anställds EmployeeID och den totala summan av försäljningar de har hanterat. Använd (antal * pris) för att beräkna summan .
SELECT
	e.EmployeeID,
	SUM(od.Quantity * od.UnitPrice) AS TotalSales
	FROM Employees e
	JOIN Orders o ON e.EmployeeID = o.EmployeeID
	JOIN [Order Details] od ON o.OrderID = od.OrderID
	GROUP BY e.EmployeeID

--4. Visa varje leverantörs namn, varje kategorinamn och antalet produkter som levererats av varje leverantör per kategori.
SELECT
	s.CompanyName,
	c.CategoryName,
	COUNT(p.ProductID) AS ProductCount
	FROM Suppliers s
	JOIN Products p ON s.SupplierID = p.SupplierID
	JOIN Categories c ON p.CategoryID = c.CategoryID
	GROUP BY s.CompanyName, c.CategoryName
