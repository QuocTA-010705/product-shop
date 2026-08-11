create table orders(
	orderId varchar(35) primary key not null,
	account varchar(20) not null references accounts(account),
	custName nvarchar(50) not null,
	custAddr nvarchar(125) not null,
	custPhone varchar(15) not null,
	deliveDate datetime not null,
	totalValue int default 0,
	ordState int default 0,					-- 0: new | 1: approved | 2: Pending | 3: Received | -1: Cancel
)

create table orderDetails(
	orderId varchar(35) not null references orders (orderId),
	productId varchar(10) not null references products(productId),
	quantity int default 0,
	price int default 0, 
	discount int default 0,
	primary key(orderId, productId)
)
------------
create table viewHistory(
	id int identity(1,1) primary key,
	account varchar(20) not null references accounts(account),
	productId varchar(10) not null references products(productId),
	viewedDate Datetime default getdate()
)
create table cart(
	cartId int identity(1,1) primary key,
	account varchar(20) not null references accounts(account), 
	productId varchar(10) not null references products(productId),
	quantity int not null default 0,
	addedDate datetime default getdate()
)

INSERT INTO viewHistory (account, productId, viewedDate) VALUES
('user01', '10NOTEP256', '2024-01-15 09:00:00'),
('user01', '11MAX64213', '2024-01-15 12:00:00'),
('user01', '4062373305', '2024-01-15 09:00:00')

INSERT INTO cart (account, productId, quantity, addedDate) VALUES
('user01', '10NOTEP256', 2, '2024-01-15 09:20:00'),
('user01', '4062373305', 1, '2024-01-15 09:22:00');