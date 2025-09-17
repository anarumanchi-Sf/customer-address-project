-- Oracle Database Schema for Customer Addresses
-- Run this script to create the necessary table structure

-- Create the customer_addresses table
CREATE TABLE customer_addresses (
    id VARCHAR2(36) PRIMARY KEY,
    customer_id VARCHAR2(50) NOT NULL,
    address_type VARCHAR2(20) NOT NULL,
    street VARCHAR2(255) NOT NULL,
    city VARCHAR2(100) NOT NULL,
    state VARCHAR2(10) NOT NULL,
    zip_code VARCHAR2(20) NOT NULL,
    country VARCHAR2(5) DEFAULT 'US' NOT NULL,
    is_default NUMBER(1) DEFAULT 0 CHECK (is_default IN (0,1)),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create an index on customer_id for better query performance
CREATE INDEX idx_customer_addresses_customer_id ON customer_addresses(customer_id);

-- Create an index on customer_id and is_default for default address queries
CREATE INDEX idx_customer_addresses_default ON customer_addresses(customer_id, is_default);

-- Create a sequence for generating sequential IDs if needed (optional)
-- CREATE SEQUENCE customer_address_seq START WITH 1 INCREMENT BY 1;

-- Add comments to document the table structure
COMMENT ON TABLE customer_addresses IS 'Table to store customer address information';
COMMENT ON COLUMN customer_addresses.id IS 'Unique identifier for the address (UUID)';
COMMENT ON COLUMN customer_addresses.customer_id IS 'Reference to the customer ID';
COMMENT ON COLUMN customer_addresses.address_type IS 'Type of address (home, work, shipping, billing)';
COMMENT ON COLUMN customer_addresses.is_default IS 'Flag indicating if this is the default address (1=true, 0=false)';

-- Grant permissions (adjust as needed for your database user)
-- GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO customer_db;
