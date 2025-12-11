-- find all products
SELECT 
    *
FROM
    bestbuy.products;
-- find all products that cost $1400
SELECT 
    *
FROM
    bestbuy.products
WHERE
    bestbuy.products.Price = 1400;
-- find all products that cost $11.99 or $13.99
SELECT 
    *
FROM
    bestbuy.products
WHERE
    bestbuy.products.Price = 11.99
        OR bestbuy.products.Price = 13.99;
-- find all products that do NOT cost 11.99 - using NOT
SELECT 
    *
FROM
    bestbuy.products
WHERE
    NOT bestbuy.products.Price = 11.99;
-- find all products and sort them by price from greatest to least
SELECT 
    *
FROM
    bestbuy.products
ORDER BY bestbuy.products.Price DESC;
-- find all employees who don't have a middle initial
SELECT 
    *
FROM
    bestbuy.employees
WHERE
    bestbuy.employees.MiddleInitial IS NULL;
-- find distinct product prices
SELECT DISTINCT
    (bestbuy.products.Price)
FROM
    bestbuy.products;
-- find all employees whose first name starts with the letter ‘j’
SELECT 
    *
FROM
    bestbuy.employees
WHERE
    bestbuy.employees.FirstName LIKE 'J%';
-- find all Macbooks
SELECT 
    *
FROM
    bestbuy.products
WHERE
    bestbuy.products.Name LIKE '%Macbook%';
-- find all products that are on sale
SELECT 
    *
FROM
    bestbuy.products
WHERE
    bestbuy.products.OnSale != 0;
-- The convention is that zero is a false boolean.
-- find the average price of all products
SELECT 
    AVG(bestbuy.products.Price)
FROM
    bestbuy.products;
-- find all Geek Squad employees who don't have a middle initial
SELECT 
    *
FROM
    bestbuy.employees
WHERE
    bestbuy.employees.Title LIKE '%Geek Squad%'
        AND bestbuy.employees.MiddleInitial IS NULL;
-- find all products from the products table whose stock level is in the range -- of 500 to 1200. Order by Price from least to greatest. Hint: Use the between keyword
SELECT 
    *
FROM
    bestbuy.products
WHERE
    bestbuy.products.StockLevel BETWEEN 500 AND 1200
ORDER BY bestbuy.products.Price ASC;