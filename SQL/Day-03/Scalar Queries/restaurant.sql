-- CREATE TABLE restaurants (restaurant_id INT PRIMARY KEY, name VARCHAR(20), city VARCHAR(15), cuisine VARCHAR(12));
-- CREATE TABLE dishes (dish_id INT PRIMARY KEY, restaurant_id INT, dish_name VARCHAR(20), price INT, calories INT);
-- CREATE TABLE reviews (review_id INT PRIMARY KEY, restaurant_id INT, rating INT, reviewed_on DATE);


INSERT INTO restaurants VALUES
(1,'Spice Route','Bengaluru','Indian'),(2,'Pasta Point','Chennai','Italian'),
(3,'Dragon Bowl','Hyderabad','Chinese'),(4,'Taco Town','Pune','Mexican'),
(5,'Curry Leaf','Chennai','Indian'),(6,'Noodle Nest','Bengaluru','Chinese'),
(7,'Pizza Plaza','Hyderabad','Italian'),(8,'Green Plate','Pune','Indian');

INSERT INTO dishes VALUES
(1,1,'Butter Chicken',320,650),(2,1,'Paneer Tikka',260,480),(3,1,'Dal Makhani',220,420),
(4,2,'Penne Alfredo',340,720),(5,2,'Lasagna',380,810),(6,2,'Tiramisu',180,390),
(7,3,'Fried Rice',200,560),(8,3,'Manchurian',230,510),(9,3,'Hot Pot',420,640),
(10,4,'Burrito',280,700),(11,4,'Nachos',190,450),(12,4,'Quesadilla',240,590),
(13,5,'Chettinad Chicken',350,610),(14,5,'Meals',150,720),(15,5,'Filter Coffee',60,90),
(16,6,'Hakka Noodles',210,580),(17,6,'Spring Rolls',130,340),(18,6,'Dim Sum',250,380),
(19,7,'Margherita',300,760),(20,7,'Garlic Bread',120,310),(21,7,'Pepperoni',390,880),
(22,8,'Millet Bowl',200,350),(23,8,'Veg Thali',180,620),(24,8,'Buttermilk',40,60),
(25,1,'Biryani',300,780),(26,3,'Schezwan Rice',220,590);

INSERT INTO reviews VALUES
(1,1,5,'2025-10-01'),(2,1,4,'2025-10-02'),(3,1,5,'2025-10-03'),(4,2,3,'2025-10-04'),
(5,2,4,'2025-10-05'),(6,2,2,'2025-10-06'),(7,3,4,'2025-10-07'),(8,3,5,'2025-10-08'),
(9,3,3,'2025-10-09'),(10,4,2,'2025-10-10'),(11,4,3,'2025-10-11'),(12,4,3,'2025-10-12'),
(13,5,5,'2025-10-13'),(14,5,4,'2025-10-14'),(15,5,4,'2025-10-15'),(16,6,3,'2025-10-16'),
(17,6,4,'2025-10-17'),(18,6,2,'2025-10-18'),(19,7,4,'2025-10-19'),(20,7,3,'2025-10-20'),
(21,7,5,'2025-10-21'),(22,8,4,'2025-10-22'),(23,8,5,'2025-10-23'),(24,8,5,'2025-10-24'),
(25,1,4,'2025-10-25'),(26,5,5,'2025-10-26');



/*
Show the dishes priced above the average dish price. 
Display the dish name and price, highest first.
*/
SELECT d.dish_name,d.price
FROM dishes d
WHERE d.price > (SELECT AVG(d1.price) FROM dishes d1)
ORDER BY d.price DESC;

/*
Show the most expensive dish across all restaurants, 
with the name of the restaurant that serves it.
*/
SELECT r.name,d.dish_name,d.price
FROM restaurants r 
JOIN dishes d ON d.restaurant_id=r.restaurant_id
WHERE d.price = (SELECT MAX(d1.price) FROM dishes d1);

/*
Which restaurants have an average dish price above the average price of all dishes? 
Show the restaurant name and its average dish price rounded to 2 decimals, highest first.
*/
SELECT r.name,ROUND(AVG(d.price),2) as Avg
FROM restaurants r 
JOIN dishes d ON d.restaurant_id=r.restaurant_id
GROUP BY r.restaurant_id,r.name
HAVING ROUND(AVG(d.price),2) > (SELECT AVG(d1.price) FROM dishes d1)
ORDER BY Avg DESC;


/*
Show the dishes whose calories are below the average calories of dishes 
served by Indian restaurants. Display the dish name, the restaurant name and the calories.
*/
SELECT d.dish_name,r.name,d.calories
FROM dishes d 
JOIN restaurants r ON r.restaurant_id=d.restaurant_id
WHERE d.calories < (SELECT AVG(d1.calories) FROM dishes d1 
                                        JOIN restaurants r1 ON r1.restaurant_id=d1.restaurant_id
                                        WHERE r1.cuisine='Indian');


/*
Which restaurants have an average review rating above the average of all reviews? 
Show the restaurant name and its average rating rounded to 2 decimals, highest first.
*/
SELECT r.name,ROUND(AVG(re.rating * 1.0),2) AS Avg_Review
FROM restaurants r 
JOIN reviews re ON re.restaurant_id=r.restaurant_id
GROUP BY r.name,r.restaurant_id
HAVING ROUND(AVG(re.rating * 1.0),2) > (SELECT AVG(rev.rating * 1.0) FROM reviews rev)
ORDER BY Avg_Review DESC;