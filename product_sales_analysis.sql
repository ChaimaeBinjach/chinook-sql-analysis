-- Top-selling tracks
SELECT 
  t.Name AS TrackName,
  al.Title AS AlbumTitle,
  ar.Name AS ArtistName,
  SUM(il.Quantity) AS TotalUnitsSold,
  SUM(il.UnitPrice * il.Quantity) AS TotalRevenue
FROM InvoiceLine il
JOIN Track t ON il.TrackId = t.TrackId
JOIN Album al ON t.AlbumId = al.AlbumId
JOIN Artist ar ON al.ArtistId = ar.ArtistId
GROUP BY t.TrackId
ORDER BY TotalUnitsSold DESC
LIMIT 10;

-- Revenue per country
SELECT 
  Invoice.BillingCountry,
  SUM(InvoiceLine.UnitPrice * InvoiceLine.Quantity) AS TotalRevenue
FROM Invoice
JOIN InvoiceLine ON Invoice.InvoiceId = InvoiceLine.InvoiceId
GROUP BY Invoice.BillingCountry
ORDER BY TotalRevenue DESC;
