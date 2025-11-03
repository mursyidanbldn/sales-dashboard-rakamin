SELECT
  O.Date AS order_date,
  PC.CategoryName AS category_name,
  P.ProdName AS product_name,
  CAST(P.Price AS FLOAT64) AS product_price,
  CAST(O.Quantity AS INT64) AS order_qty,
  (CAST(O.Quantity AS INT64) * CAST(P.Price AS FLOAT64)) AS total_sales,
  C.CustomerEmail AS cust_email,
  C.CustomerCity AS cust_city
FROM
  `vix-muamalat-project.tokoku_data.Orders` AS O
JOIN
  `vix-muamalat-project.tokoku_data.Customers` AS C
  ON O.CustomerID = C.CustomerID
JOIN
  `vix-muamalat-project.tokoku_data.Products` AS P
  ON O.ProdNumber = P.ProdNumber
JOIN
  `vix-muamalat-project.tokoku_data.ProductCategory` AS PC
  ON P.Category = PC.CategoryID
ORDER BY
  order_date ASC;
