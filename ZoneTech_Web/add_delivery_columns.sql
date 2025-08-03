-- Add delivery confirmation fields to existing DeliveryOrder table
-- Run this script in your database to add the missing columns

-- Check if columns exist first
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'DeliveryOrder' AND COLUMN_NAME = 'deliveryImage')
BEGIN
    ALTER TABLE DeliveryOrder ADD deliveryImage NVARCHAR(500);
    PRINT 'Added deliveryImage column';
END
ELSE
BEGIN
    PRINT 'deliveryImage column already exists';
END

IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'DeliveryOrder' AND COLUMN_NAME = 'deliveryTitle')
BEGIN
    ALTER TABLE DeliveryOrder ADD deliveryTitle NVARCHAR(500);
    PRINT 'Added deliveryTitle column';
END
ELSE
BEGIN
    PRINT 'deliveryTitle column already exists';
END

-- Verify the columns were added
SELECT COLUMN_NAME, DATA_TYPE, IS_NULLABLE 
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_NAME = 'DeliveryOrder' 
ORDER BY ORDINAL_POSITION; 