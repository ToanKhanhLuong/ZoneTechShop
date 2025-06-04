-- Create ProductImage table
CREATE TABLE ProductImage (
    image_id INT IDENTITY(1,1) PRIMARY KEY,
    product_id INT NOT NULL,
    image_url NVARCHAR(500) NOT NULL,
    is_main BIT NOT NULL DEFAULT 0,
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

-- Create ProductVariant table
CREATE TABLE ProductVariant (
    variant_id INT IDENTITY(1,1) PRIMARY KEY,
    product_id INT NOT NULL,
    spec NVARCHAR(255) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
); 