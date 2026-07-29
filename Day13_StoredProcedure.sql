-- CRUD Operations
-- CREATE
Use employee_db;
DELIMITER //
Create PROCEDURE Createtable()
BEGIN

create table product(Product_ID int, Product_Name varchar(50), Category varchar(50), Price decimal(10,2));

END //
DELIMITER ;

call Createtable();

-- INSERT
DELIMITER //
create PROCEDURE Insertrows(Prod_ID int,Prod_Name varchar(50), Ctgry varchar(50), Price_Amount Decimal(10,2))
BEGIN

INSERT into product(Product_ID, Product_Name, Category, Price)
values (Prod_ID, Prod_Name, Ctgry, Price_Amount);

END //
DELIMITER ;

call Insertrows(101, 'Watch', 'Electronics', 1500);
call Insertrows(102, 'Keyboard', 'Accessories', 700);
call Insertrows(103, 'Air Conditioner', 'Electronics', 29950.50);
call Insertrows(104, 'Bangles', 'Fashion Accessories', 200);
call Insertrows(105, 'Carrom Board', 'Toys', 450);
call Insertrows(106, 'Shoe', 'Footwears', 699);
 
 -- READ
 DELIMITER //
 CREATE PROCEDURE READTABLE()
 BEGIN
 select * from Product;
 END//
 Delimiter ;
 
 call READTABLE();
 
 -- UPDATE
 DELIMITER //
 CREATE PROCEDURE UPDATEROW(ID int, Price_Amount decimal(10,2))
 BEGIN
 update product set Price=Price_Amount where Product_ID=ID;
 END//
 DELIMITER ;
 set SQL_SAFE_UPDATEs=0;
 call UPDATEROW(105, 520);
 
 call READTABLE();
 
-- DELETE
DELIMITER // 
CREATE procedure DELETEROW(ID int)
BEGIN
delete from product where Product_ID=ID;
END //
DELIMITER ;

call DELETEROW(107);
call READTABLE();