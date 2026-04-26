select *
from Products p, Categories c
where p.category_id = c.category_id
and c.category_name = N'Nước giải khát'
and p.price >= 10000 and p.price <= 50000
and p.stock > 0;

select *
from Customers
where full_name like N'Nguyễn%'
or address like N'%Hà Nội%';

select o.order_id, o.order_date, o.status, c.full_name
from Orders o, Customers c
where o.customer_id = c.customer_id
order by o.order_date desc;

select c.full_name, o.order_date, p.product_name, od.quantity, od.price
from Orders o, Customers c, OrderDetails od, Products p
where o.customer_id = c.customer_id
and o.order_id = od.order_id
and od.product_id = p.product_id;

select *
from Customers c
where not exists (
select 1
from Orders o
where o.customer_id = c.customer_id
);
