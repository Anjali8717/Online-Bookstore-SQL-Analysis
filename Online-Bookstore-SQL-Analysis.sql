

CREATE TABLE Books(
		Book_id serial PRIMARY KEY,
		Title VARCHAR(100),
		Author VARCHAR(100),
		Genre VARCHAR(100),
		Published_year INT,
		Price NUMERIC(10, 2),
		Stock INT
);

DROP TABLE IF EXISTS customers;
CREATE TABLE customers(
		Customer_id SERIAL PRIMARY KEY, 
		Name VARCHAR(100),
		Email VARCHAR(100),
		Phone VARCHAR(15),
		City VARCHAR(50),
		Country VARCHAR(150)
);

DROP TABLE IF EXISTS orders;
CREATE TABLE orders(
		Order_id SERIAL PRIMARY KEY,
		Customer_id INT REFERENCES customers(Customer_id),
		Book_id INT REFERENCES Books(Book_id),
		Order_date DATE,
		Quantity INT,
		Total_amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM customers;
SELECT * FROM orders;


--1. Retrieve all the books in the "fiction" genre.
SELECT * FROM books
WHERE Genre = 'Fiction';

--2. Find books published after the year 1950.
SELECT * FROM books
WHERE published_year > 1950;

--3. Select all the users from canada.
SELECT * FROM customers
WHERE country ='canada';

--4. Show orders placed in November 2023.
SELECT * FROM orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

--5. Retrieve the total stock of the books available.
SELECT SUM(stock) AS Total_stock 
FROM Books;

--6. Find the details of the most expensive book.
SELECT * FROM books ORDER BY price DESC LIMIT 1;

--7. Show all customers who ordered more than 1 quantity of a book.
SELECT * FROM orders
WHERE quantity >1;

--8. Retrieve all the orders where the total amount exceeds $20.
SELECT * FROM orders
WHERE total_amount >20;

--9. List all the genres available in the books table.
SELECT DISTINCT genre FROM books;

--10. Find the books with the lowest stock.
SELECT * FROM Books ORDER BY stock ASC LIMIT 1;

--11. Calculate the total revenue generated from all orders.
SELECT SUM(total_amount) AS Total_revenue 
FROM orders;

------ADVANCED QUESTIONS------


--1. Retrieve the total number of books sold for each genre:
SELECT b.genre, SUM(o.quantity) AS total_books_sold
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.genre;


--2. Find the average price of books in the "Fantasy" genre;
SELECT AVG(price) as average_price
FROM books
WHERE genre = 'Fantasy';


--3. List the customers who have placed atleast 2 orders;
SELECT o.customer_id, c.name, COUNT(o.order_id) AS order_count
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT(order_id) >=2;


--4. Find the most frequently ordered book:
SELECT o.book_id, b.title, COUNT(order_id) AS order_count
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY o.book_id, b.title
ORDER BY order_count desc LIMIT 1;

--5. Show the top 3 most expensive books of 'Fantasy' genre.
SELECT * FROM books
WHERE genre = 'Fantasy'
ORDER BY price DESC LIMIT 3;

--6. Retrieve the total quantity of books sold by each author;
SELECT b.author, SUM(o.quantity) AS books_sold
FROM orders o
JOIN books b ON b.book_id = o.book_id
GROUP BY b.author;

--7. List the cities where customers who spent over $30 are located.
SELECT DISTINCT c.city, total_amount
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
WHERE o.total_amount >30;

--8. Find the customers who spent most on orders.
SELECT c.customer_id, c.name, SUM(o.total_amount) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC LIMIT 1;

--9. Calculate the remaining stock after fulfilling all the oreders
SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity), 0) AS order_quantity,
b.stock- COALESCE(SUM(o.quantity), 0) AS remaining_quantity
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id;

