create database project;
use project;
select*from book;
select*from members;
select*from issued;

-- SELECT + WHERE-- 

select * from book where category="programming";
select * from members where joindate > 2024-01-01;
select * from book where price > 500;
select * from members where city="chennai";
select * from book where available="yes";
select * from issued where fine > 50;
select * from members where name like 'm%';
select * from book where price between 300 and 800;
select * from book where available="no";
select * from members where month (joindate)=1;

-- SELECT + JOIN-- 

Select m.name, b.title from issued i join members m on i.memberID = m.memberID
join book b on i.bookID = b.bookID;
select members.name,issued.IssueDate,issued.DueDate from issued join members on issued.MemberID=members.MemberID;
select book.title,members.city from issued join members on issued.MemberID=members.memberID
join book on issued.BookID=book.bookID;
select book.title,members.name,members.city from issued join members on 
issued.MemberID=members.memberID join book on 
issued.BookID=book.bookID where members.city="chennai" ;
select members.name,book.title from issued join members on 
issued.MemberID=members.memberID join book on 
issued.BookID=book.bookID where category="programming";
select members.name,book.title from issued join members on 
issued.MemberID=members.memberID join book on 
issued.BookID=book.bookID where issued.Fine>100;
select book.Title,book.category from Book left join issued on book.BookID = issued.BookID
where issued.BookID is null and book.Available = "Yes";
select members.name,count(issued.BookID) from issued join members on issued.memberID = members.MemberID
group by members.name having count(issued.BookID) > 1;
select members.name,book.price from issued join members on issued.MemberID=members.memberID 
join book on issued.BookID=book.bookID;
select book.bookID,book.title,members.name,issued.DueDate,issued.ReturnDate from
issued join book on issued.BookID=book.BookID 
join members on issued.MemberID=members.MemberID where issued.returnDate > issued.dueDate;

-- GROUP BY+ HAVING-- 

select count(*),category from book group by category;
select sum(fine),memberID from issued group by MemberID;
select count(*),memberID from issued group by memberID;
select count(*),category from book group by category having count(*)>10;
select count(*),city from members group by city having count(*)>5;
select sum(fine),memberID from issued group by MemberID having sum(Fine)>100;
select count(*),bookID from issued group by BookID having count(*)>3;
select avg(price),category from book group by category having avg(price);
select count(*),memberID from issued group by MemberID having count(*)>5;
select avg(price),category from book group by category having avg(price)>600;

-- ORDER BY + LIMIT-- 

select * from book order by price limit 5;
select * from members order by joinDate desc limit 10;
select MemberID,sum(fine) from issued group by MemberID order by sum(fine) desc limit 5;
select * from book order by price asc limit 3;
select * from book order by price desc limit 1 offset 1;

-- SUBQUERIES--  

select * from book where price > (select avg(price) from book);
select * from members where memberID=(select memberID from issued group by 
MemberID order by count(*) desc limit 1);
select * from members where memberID=(select memberID from issued order by fine desc limit 1);
select * from book where bookID not in (select distinct bookID from issued);
select* from members where memberID  not in (select distinct memberID from issued);
select * from book where price=(select max(price) from book);
select* from members where memberID in(select memberID from issued 
group by MemberID having sum(fine) > (select avg(fine) from issued));
select * from book join issued on book.BookID = issued.BookID 
where issued.MemberID = (select MemberID from members order by joinDate asc limit 1);
select * from Members where MemberID in (select MemberID from issued group by MemberID having count(*) = 1);
select * from book where bookID =(select bookID from issued group by BookID order by count(*) desc limit 1);

-- UPDATE AND DELETE--

update book set available ="Yes" where bookID in 
(select bookID from issued where returnDate is not null);
update book set price = price*1.10 where category="programming";
delete from issued where fine=0 and ReturnDate is not null;

-- STORED PROCEDURE--  

select * from members where memberID not in (select distinct memberID from issued);
select * from book where price > 1000 ;





