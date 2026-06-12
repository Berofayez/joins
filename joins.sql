USE Northwind;

select productId
		, productName
        , unitPrice
        , categoryName
from products
join categories
on products.CategoryID = categories.CategoryID
order by CategoryName, ProductName;


select productId
		, productName
        , unitPrice
        , CompanyName
from products
join suppliers
on products.SupplierID = suppliers.SupplierID
where UnitPrice > 75
order by ProductName;


select productId
		, productName
        , unitPrice
        , categoryName
        , CompanyName
from products
join categories
on products.CategoryID = categories.CategoryID 
join suppliers
on products.SupplierID = suppliers.SupplierID
order by ProductName;



select productName
        , categoryName
from products
join categories
on products.CategoryID = categories.CategoryID
where unitPrice = (select max(UnitPrice) from products);


SELECT OrderID
       ,ShipName
       ,ShipAddress
       ,CompanyName AS ShippingCompany
FROM Orders 
JOIN Shippers 
    ON orders.ShipVia = shippers.ShipperID
WHERE ShipCountry = 'Germany';


SELECT orders.OrderID
       ,OrderDate
       ,ShipName
       ,ShipAddress
FROM Orders 
JOIN `Order Details` od
    ON orders.OrderID = od.OrderID
JOIN Products p
    ON od.ProductID = p.ProductID
WHERE p.ProductName = 'Sasquatch Ale';




