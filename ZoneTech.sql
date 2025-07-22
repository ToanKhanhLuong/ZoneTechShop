
-- Database Creation
CREATE DATABASE ProductManagement;
GO
USE ProductManagement;
GO


--Create Role
CREATE TABLE Role (
    role_ID INT PRIMARY KEY IDENTITY(1,1),
    role_name NVARCHAR(50)
);
-- Role insert
SET IDENTITY_INSERT Role ON;
INSERT INTO Role (role_ID, role_name) VALUES 
(1, 'Customer'), 
(2, 'Shipper'), 
(3, 'Sale'), 
(4, 'Manager'), 
(5, 'Admin');
SET IDENTITY_INSERT Role OFF;
GO

CREATE TABLE Users (
    user_id INT PRIMARY KEY IDENTITY(1,1),
    phone NVARCHAR(15),
    password NVARCHAR(100),
    address NVARCHAR(255),
    email NVARCHAR(100),
    name NVARCHAR(100),
	profileUser NVARCHAR(255),
    role_ID INT FOREIGN KEY REFERENCES Role(role_ID)
);

CREATE TABLE Category (
    category_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100)
);

CREATE TABLE Brand (
    brand_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100),
    description NVARCHAR(255)
);

CREATE TABLE Supplier (
    supplierID INT PRIMARY KEY IDENTITY(1,1),
    supplierName NVARCHAR(100),
    warehouse_id INT
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100),
    description NVARCHAR(MAX),
    price DECIMAL(10, 2),
    stock INT,
    category_id INT FOREIGN KEY REFERENCES Category(category_id),
    brand_id INT FOREIGN KEY REFERENCES Brand(brand_id),
    supplier_id INT FOREIGN KEY REFERENCES Supplier(supplierID),
    manufacture_date DATE,
    warranty_period INT,
    origin NVARCHAR(100)
);

CREATE TABLE ProductImage (
    image_id INT PRIMARY KEY IDENTITY(1,1),
    product_id INT FOREIGN KEY REFERENCES Product(product_id),
    image_url NVARCHAR(255),
    is_main BIT
);

CREATE TABLE ProductVariant (
    variant_id INT PRIMARY KEY IDENTITY(1,1),
    product_id INT FOREIGN KEY REFERENCES Product(product_id),
    spec NVARCHAR(255),
    stock INT,
    price DECIMAL(10, 2)
);

CREATE TABLE Cart (
    cart_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES Users(user_id),
    created_id DATE
);

CREATE TABLE Cart_Item (
    cart_item_id INT PRIMARY KEY IDENTITY(1,1),
    cart_id INT FOREIGN KEY REFERENCES Cart(cart_id),
    product_id INT FOREIGN KEY REFERENCES Product(product_id),
    variant_id INT FOREIGN KEY REFERENCES ProductVariant(variant_id),
    quantity INT
);

CREATE TABLE Feedback (
    feedback_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES Users(user_id),
    product_id INT FOREIGN KEY REFERENCES Product(product_id),
    comment NVARCHAR(MAX),
    rating INT
);

CREATE TABLE Warehouse (
    warehouse_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100),
    location NVARCHAR(255),
    user_id INT FOREIGN KEY REFERENCES Users(user_id)
);

CREATE TABLE Inventory (
    inventory_id INT PRIMARY KEY IDENTITY(1,1),
    warehouse_id INT FOREIGN KEY REFERENCES Warehouse(warehouse_id),
    product_id INT FOREIGN KEY REFERENCES Product(product_id),
    variant_id INT FOREIGN KEY REFERENCES ProductVariant(variant_id),
    quantity INT
);

CREATE TABLE Bills (
    bills_id INT PRIMARY KEY IDENTITY(1,1),
    billsName NVARCHAR(100),
    billsQuantity INT,
    billsDate DATE,
    billsAmount DECIMAL(10, 2),
    SupplierID INT FOREIGN KEY REFERENCES Supplier(SupplierID)
);

CREATE TABLE PostCategory (
    category_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100),
    description NVARCHAR(255)
);

CREATE TABLE Post (
    post_id INT PRIMARY KEY IDENTITY(1,1),
    title NVARCHAR(255),
    content NVARCHAR(MAX),
    author_id INT FOREIGN KEY REFERENCES Users(user_id),
    publishDate DATE,
    category_id INT FOREIGN KEY REFERENCES PostCategory(category_id),
    tags NVARCHAR(255)
);

CREATE TABLE PostComment (
    comment_id INT PRIMARY KEY IDENTITY(1,1),
    article_id INT FOREIGN KEY REFERENCES Post(post_id),
    user_id INT FOREIGN KEY REFERENCES Users(user_id),
    comment_text NVARCHAR(MAX),
    commentDate DATE
);

CREATE TABLE Promotion (
    promotion_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100),
    description NVARCHAR(255),
    start_date DATE,
    end_date DATE
);

CREATE TABLE Discount (
    discount_id INT PRIMARY KEY IDENTITY(1,1),
    startDate DATE,
    endDate DATE,
    discountType NVARCHAR(50),
    condition NVARCHAR(255),
    amount DECIMAL(10, 2),
    promotion_id INT FOREIGN KEY REFERENCES Promotion(promotion_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES Users(user_id),
    order_date DATE,
    total_price DECIMAL(10, 2),
    status NVARCHAR(50),
    promotion_id INT FOREIGN KEY REFERENCES Promotion(promotion_id)
);

CREATE TABLE Order_Item (
    order_item_id INT PRIMARY KEY IDENTITY(1,1),
    order_id INT FOREIGN KEY REFERENCES Orders(order_id),
    product_id INT FOREIGN KEY REFERENCES Product(product_id),
    quantity INT,
    price DECIMAL(10, 2)
);

CREATE TABLE PaymentMethod (
    paymentMethod_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100),
    type NVARCHAR(50)
);

CREATE TABLE Payment (
    payment_id INT PRIMARY KEY IDENTITY(1,1),
    order_id INT FOREIGN KEY REFERENCES Orders(order_id),
    paymentDate DATE,
    transaction_id NVARCHAR(100),
    amount DECIMAL(10,2),
    paymentMethod_id INT FOREIGN KEY REFERENCES PaymentMethod(paymentMethod_id),
    paymentStatus NVARCHAR(50)
);

CREATE TABLE Conversation (
    conversation_id INT PRIMARY KEY IDENTITY(1,1),
    sender_id INT FOREIGN KEY REFERENCES Users(user_id),
    receiver_id INT FOREIGN KEY REFERENCES Users(user_id),
    message NVARCHAR(MAX),
    send_at DATETIME
);

CREATE TABLE DeliveryOrder (
    deliveryOrder_id INT PRIMARY KEY IDENTITY(1,1),
    order_id INT FOREIGN KEY REFERENCES Orders(order_id),
    user_id INT FOREIGN KEY REFERENCES Users(user_id),
    shippingDate DATE,
    estimatedDeliveryDate DATE,
    trackingNumber NVARCHAR(100),
    shippingStatus NVARCHAR(50)
);

--Token ForgetPassword
CREATE TABLE tokenForgetPassword (
    id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT NOT NULL,
    token NVARCHAR(255) NOT NULL,
    expiry_time DATETIME2 NOT NULL,
    is_used BIT NOT NULL DEFAULT 0,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

--Feedback Website
CREATE TABLE FeedbackWeb (
    id INT IDENTITY(1,1) PRIMARY KEY,
    design_rating INT CHECK (design_rating BETWEEN 1 AND 5),
    overall_rating INT CHECK (overall_rating BETWEEN 1 AND 5),
    comment NVARCHAR(MAX),
    contact_info NVARCHAR(255) NOT NULL,
    visit_purpose NVARCHAR(255),
    goal_achieved NVARCHAR(255),
    visit_frequency NVARCHAR(255),
    submitted_at DATETIME DEFAULT GETDATE()
);

CREATE TABLE Wishlist (
    wishlist_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES Users(user_id),
    name NVARCHAR(100) DEFAULT 'My Wishlist',
    created_at DATETIME DEFAULT GETDATE()
);

CREATE TABLE Wishlist_Item (
    wishlist_item_id INT PRIMARY KEY IDENTITY(1,1),
    wishlist_id INT FOREIGN KEY REFERENCES Wishlist(wishlist_id),
    variant_id INT FOREIGN KEY REFERENCES ProductVariant(variant_id),
    added_at DATETIME DEFAULT GETDATE(),
    note NVARCHAR(255),
    quantity INT DEFAULT 1
);

CREATE TABLE SpecType (
    spec_type_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(50),          -- e.g., "CPU"
    display_name NVARCHAR(100), -- e.g., "Bộ xử lý"
    group_name NVARCHAR(100),   -- e.g., "Hiệu năng"
    unit NVARCHAR(20)           -- e.g., "GHz", "GB", "W"
);

CREATE TABLE ProductSpec (
    spec_id INT PRIMARY KEY IDENTITY(1,1), 
    variant_id INT FOREIGN KEY REFERENCES ProductVariant(variant_id),
    spec_type_id INT FOREIGN KEY REFERENCES SpecType(spec_type_id),
    spec_value NVARCHAR(255),
    display_order INT
);

CREATE TABLE ProductReviewArticle (
    review_id INT PRIMARY KEY IDENTITY(1,1),
    product_id INT FOREIGN KEY REFERENCES Product(product_id),
    user_id INT FOREIGN KEY REFERENCES Users(user_id), -- Người viết bài
    title NVARCHAR(255),
    summary NVARCHAR(255),
    content NVARCHAR(MAX),
    image_url NVARCHAR(255),
    created_at DATETIME DEFAULT GETDATE(),
    published BIT DEFAULT 1,
    review_type NVARCHAR(50) DEFAULT 'admin-review' -- admin-review, sale-review,...
);