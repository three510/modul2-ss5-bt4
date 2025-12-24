USE sql_ss05;
CREATE TABLE products(
    product_id INT PRIMARY KEY  AUTO_INCREMENT,
    product_name VARCHAR(50) NOT NULL ,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10) NOT NULL
);
INSERT INTO products(product_name, category, price)
VALUES ('ip17pro','phone',32000000),
       ('ip17promax','phone',38000000),
       ('ip8','phone',7000000),
       ('macbookairM1','laptop',35000000),
       ('macbookproM2','laptop',28000000),
       ('macbookpro2019','laptop',10000000);
SELECT * FROM products;

-- sản phẩm có giá cao hơn giá t.bình của tất cả các s.phẩm
SELECT product_name,category,price
FROM products
WHERE price > (SELECT AVG(price)
               FROM products);

-- yêu cầu lấy ra sản phẩm có giá cao nhất trong từng danh mục
SELECT category, MAX(price) -- tìm ra cặp sp có giá cao nhất trong từng danh mục
FROM products
GROUP BY category;

SELECT product_id, product_name, category, price
FROM products -- cặp (category, price) đại diện cho từng cặp dòng trong bảng
WHERE (category, price) IN (SELECT category, MAX(price)-- "IN" là mang các cặp đó đi so sánh lọc - trùng với kết quả
               FROM products                           -- mà t đã tìm ở bên trên thì lấy cặp mà trùng với k.q bên trên ra
               GROUP BY category);
-- H.thị các danh mục sản phẩm
-- có ít nhất 1 sản phẩm có giá trên 20000000
-- cách 1
SELECT DISTINCT category  -- 1 dòng duy nhất thỏa mãn điều kiện
FROM products
WHERE price > 20000000;
-- cách2
SELECT category  -- nhóm tất cả các category giống nhau  theo cột category trong bảng table lại
FROM products    -- mang price của các category lấy dc đi so sánh với 20tr
GROUP BY category-- s.dụng "MAX" vì sẽ có tìm dc ít nhắt la 1 giá trị lớn nhất > 20tr. nếu dùng "MIN" thì sẽ ko ra
HAVING MAX(price) > 20000000;
