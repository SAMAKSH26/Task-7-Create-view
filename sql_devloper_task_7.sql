SELECT * FROM customer
SELECT * FROM product
SELECT * FROM supplier
SELECT * FROM orders

-- I have to create view which gives details of customers from 'germany'

CREATE VIEW germany_customer 
AS
SELECT * FROM customer
WHERE country='Germany'

GO

SELECT * FROM germany_customer

--Create view which gives the products  supplied by suppliers from 'USA'

CREATE VIEW USA_product 
AS
SELECT productName FROM product
WHERE supplierId IN (SELECT supplier_id FROM supplier
                        WHERE country='USA')
 GO

 SELECT * FROM USA_product