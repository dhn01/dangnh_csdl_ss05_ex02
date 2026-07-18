-- Viết truy vấn con (Subquery) để tìm sản phẩm có doanh thu cao nhất trong bảng orders
-- Hiển thị: product_name, total_revenue
select p.product_name, sum(o.total_price) total_revenue
from products p
         join orders o on p.product_id = o.product_id
group by p.product_id, p.product_name
having sum(o.total_price) = (select max(tong)
                             from (select sum(o1.total_price) tong
                                   from orders o1
                                   group by p1.product_id) tmp);

-- Viết truy vấn hiển thị tổng doanh thu theo từng nhóm category (dùng JOIN + GROUP BY)
select p.category, sum(o.total_price) total_revenue
from products p
         join orders o on p.product_id = o.product_id
group by p.category;