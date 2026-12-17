--
-- Table structure for table `dashboard`
--

CREATE TABLE `dashboard` (
  `code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `grouping` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dashboard`
--

INSERT INTO `dashboard` (`code`, `grouping`, `value`) VALUES
('payment_waiting', 'payment', '0'),
('payment_pending', 'payment', '0'),
('payment_paid', 'payment', '0'),
('payment_refund', 'payment', '0'),
('payment_denied', 'payment', '0'),
('payment_expired', 'payment', '0'),
('product_order_waiting', 'product_order', '0'),
('product_order_processed', 'product_order', '0'),
('product_order_total_order', 'product_order', '0'),
('product_published', 'product', '0'),
('product_draft', 'product', '0'),
('product_ready_stock', 'product', '0'),
('product_out_of_stock', 'product', '0'),
('product_suspend', 'product', '0'),
('category_published', 'category', '0'),
('category_draft', 'category', '0'),
('news_info_featured', 'news_info', '0'),
('news_info_published', 'news_info', '0'),
('news_info_draft', 'news_info', '0'),
('app_version_active', 'app_version', '0'),
('app_version_inactive', 'app_version', '0'),
('setting_currency', 'setting', '0'),
('setting_tax', 'setting', '0'),
('notification_user', 'notification', '0'),
('update', 'update', '2022-04-30 05:21:29');

-- --------------------------------------------------------

--
-- Indexes for table `dashboard`
--
ALTER TABLE `dashboard`
  ADD PRIMARY KEY (`code`);
  
-- --------------------------------------------------------

INSERT INTO `config` (`code`, `grouping`, `value`) VALUES
('PAYMENT_MIDTRANS', 'PAYMENT', '{"active":true,"client_key":"YouMidtransCLientKey","server_key":"YourMidtransServerKey","mode":"SANDBOX"}');