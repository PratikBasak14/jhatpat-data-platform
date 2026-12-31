CREATE TABLE `customers` (
  `customer_id` varchar(255) PRIMARY KEY,
  `full_name` varchar(255),
  `email` varchar(255),
  `phone` varchar(255),
  `gender` varchar(255),
  `date_of_birth` date,
  `address_line` varchar(255),
  `pincode` varchar(255),
  `city` varchar(255),
  `created_at` timestamp,
  `updated_at` timestamp
);

CREATE TABLE `products` (
  `product_id` varchar(255) PRIMARY KEY,
  `product_name` varchar(255),
  `brand` varchar(255),
  `category` varchar(255),
  `sub_category` varchar(255),
  `unit_size` varchar(255),
  `mrp` decimal,
  `selling_price` decimal,
  `is_active` boolean,
  `created_at` timestamp,
  `updated_at` timestamp
);

CREATE TABLE `dark_stores` (
  `store_id` varchar(255) PRIMARY KEY,
  `store_name` varchar(255),
  `pincode` varchar(255),
  `city` varchar(255),
  `state` varchar(255),
  `latitude` decimal,
  `longitude` decimal,
  `opens_at` time,
  `closes_at` time,
  `is_active` boolean,
  `updated_at` timestamp
);

CREATE TABLE `riders` (
  `rider_id` varchar(255) PRIMARY KEY,
  `full_name` varchar(255),
  `phone` varchar(255),
  `vehicle_type` varchar(255),
  `home_store_id` varchar(255),
  `rating` decimal,
  `joined_at` timestamp,
  `is_active` boolean,
  `updated_at` timestamp
);

CREATE TABLE `orders` (
  `order_id` varchar(255) PRIMARY KEY,
  `customer_id` varchar(255),
  `store_id` varchar(255),
  `rider_id` varchar(255),
  `order_status` varchar(255),
  `order_amount` decimal,
  `discount_amount` decimal,
  `promo_code` varchar(255),
  `delivery_address` varchar(255),
  `delivery_pincode` varchar(255),
  `promised_at` timestamp,
  `created_at` timestamp,
  `updated_at` timestamp
);

CREATE TABLE `order_items` (
  `order_item_id` varchar(255) PRIMARY KEY,
  `order_id` varchar(255),
  `product_id` varchar(255),
  `quantity` int,
  `unit_price` decimal,
  `discount_amount` decimal,
  `line_amount` decimal,
  `created_at` timestamp
);

CREATE TABLE `payments` (
  `payment_id` varchar(255) PRIMARY KEY,
  `order_id` varchar(255),
  `attempt_number` int,
  `payment_method` varchar(255),
  `gateway_name` varchar(255),
  `gateway_txn_id` varchar(255),
  `amount` decimal,
  `payment_status` varchar(255),
  `failure_reason` varchar(255),
  `created_at` timestamp,
  `updated_at` timestamp
);

CREATE TABLE `order_status_events` (
  `event_id` varchar(255) PRIMARY KEY,
  `order_id` varchar(255),
  `old_status` varchar(255),
  `new_status` varchar(255),
  `changed_by` varchar(255),
  `event_at` timestamp,
  `received_at` timestamp
);

ALTER TABLE `riders` ADD FOREIGN KEY (`home_store_id`) REFERENCES `dark_stores` (`store_id`);

ALTER TABLE `orders` ADD FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`);

ALTER TABLE `orders` ADD FOREIGN KEY (`store_id`) REFERENCES `dark_stores` (`store_id`);

ALTER TABLE `orders` ADD FOREIGN KEY (`rider_id`) REFERENCES `riders` (`rider_id`);

ALTER TABLE `order_items` ADD FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

ALTER TABLE `order_items` ADD FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

ALTER TABLE `payments` ADD FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

ALTER TABLE `order_status_events` ADD FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);
