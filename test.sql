-- 設問１
SELECT
id,
name as `名前`,
age as `年齢`,
gender as `性別`,
created_at as `登録日`
FROM `users`;

-- 設問２
SELECT
name as `名前`
from `users`
where created_at between '2024-01-01' and '2024-12-31';

-- 設問３
SELECT
name as `名前`
from `users`
where
gender = 'female'
and
age < 30;

-- 設問４
SELECT
product_name as `商品名`,
price as `価格`
from `products`;

-- 設問５
SELECT
name as `名前`,
order_date as `注文日`
from `users`
join `orders`
on users.id = orders.user_id;

-- 設問6
SELECT
product_name as `商品名`,
quantity as `数量`,
price as `価格`,
quantity * price as `金額`
from `products`
join `order_items`
on products.id = order_items.product_id;

-- 設問７
SELECT
name as `名前`,
count(orders.id) as `注文数`
from `users`
join `orders`
on users.id = orders.user_id
group by users.id;

-- 設問８
SELECT
name as `名前`,
sum(price * quantity) as `総購入金額`
from `users`
join `orders`
on users.id = orders.user_id
join `order_items`
on orders.id = order_items.order_id
join `products`
on products.id = order_items.product_id
group by users.id;

-- 設問９
SELECT
`名前`,
`注文金額の合計` as `最高金額`
from (
    SELECT
    users.name as `名前`,
    sum(price * quantity) as `注文金額の合計`
    from `products`
    join `order_items`
    on products.id = order_items.product_id
    join `orders`
    on orders.id = order_items.order_id
    join `users`
    on users.id = orders.user_id
    group by order_items.order_id,users.name
) as order_totals
where `注文金額の合計`= (
    SELECT MAX(`注文金額の合計`)
    from (
        SELECT
        sum(price * quantity) as `注文金額の合計`
        from `products`
        join `order_items`
        on products.id = order_items.product_id
        group by order_items.order_id
    )as all_totals
);

-- 設問10
SELECT
product_name as `商品名`,
sum(quantity) as `数量`
from `order_items`
join `products`
on products.id = order_items.product_id
group by product_name;

-- 設問11
SELECT
name as `名前`
from `users`
left join `orders`
on users.id = orders.user_id
where orders.id is NULL;

-- 設問12
SELECT
order_id as `注文ID`,
count(product_id)
from `order_items`
group by order_id
having count(product_id) >= 2;

-- 設問13
SELECT distinct
name as `名前`
from `users`
join `orders`
on users.id = orders.user_id
join `order_items`
on orders.id = order_items.order_id
join `products`
on order_items.product_id = products.id
where products.product_name = 'テレビ';

-- 設問14
SELECT
order_date as `注文日`,
name as `ユーザー名`,
product_name as `商品名`,
quantity as `数量`,
price * quantity as `合計金額`
from `users`
join `orders`
on users.id = orders.user_id
join `order_items`
on orders.id = order_items.order_id
join `products`
on order_items.product_id = products.id;

-- 設問15
SELECT
product_name as `商品名`,
from `products`
join `order_items`
on products.id = order_items.product_id
group by product_name
order by sum(quantity) DESC
limit 1;

-- 設問16
SELECT
date_format(order_date,'%Y-%m') as `年月`,
count(id) as `件数`
from `orders`
group by date_format(order_date, '%Y-%m');

-- 設問17
SELECT
product_name as `商品名`
from `products`
left join `order_items`
on products.id = order_items.product_id
where order_items.quantity is NULL;

-- 設問18
create index idx_order_items_product_id on order_items(product_id);

-- 設問19
SELECT
sub.name as `名前`,
AVG(`金額`) as `平均金額`
from (
    SELECT
    users.id,
    users.name,
    sum(price * quantity) as `金額`
    from `users`
    join `orders`
    on users.id = orders.user_id
    join `order_items`
    on orders.id = order_items.order_id
    join `products`
    on order_items.product_id = products.id
    group by orders.id, users.id, users.name
) as `sub`
group by sub.id,sub.name;

-- 設問20
SELECT
name as `名前`,
max(order_date) as `注文日`
from `users`
join `orders`
on users.id = orders.user_id
group by users.id, users.name;

-- 設問21
insert into
`users` (`id`, `name`, `age`, `gender`, `created_at`)
values
(6, '中村愛', 25, 'female', '2025-06-01');

-- 設問22
insert into
`products` (`id`, `product_name`, `price`)
values
(6, 'エアコン', 60000);

-- 設問23
insert into
`orders` (`id`, `user_id`, `order_date`)
values
(10, 1, '2025-06-10');

-- 設問24
insert into
`order_items` (`id`, `order_id`, `product_id`, `quantity`)
values
(10, 10, 6, 1);

-- 設問25
update
`users`
set
`age` = 24
where
`id` = 4;

-- 設問26
update
`products`
set
`price` = price * 1.1;

-- 設問27
update
`orders`
set
`order_date` = '2024-05-01'
where
`order_date` < '2024-05-01';

-- 設問28
delete
from
`users`
where
`id` = 6;

-- 設問29
delete
from `order_items`
where `order_id` = 5;

-- 設問30
delete `products`
from `products`
left join `order_items`
on products.id = order_items.product_id
where order_items.id is NULL;


































