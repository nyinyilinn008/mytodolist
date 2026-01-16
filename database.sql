-- ============================================================================
-- TO-DO LIST DATABASE SCHEMA
-- ============================================================================
-- Run this SQL file in your PostgreSQL database to create the required tables
-- Database must be created manually first before running this script

-- Create tasks table
CREATE TABLE IF NOT EXISTS tasks (
    id VARCHAR(255) PRIMARY KEY,
    title TEXT NOT NULL,
    is_done BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create index on created_at for efficient sorting
CREATE INDEX IF NOT EXISTS idx_tasks_created_at ON tasks(created_at DESC);

-- Create index on is_done for filtering completed/incomplete tasks
CREATE INDEX IF NOT EXISTS idx_tasks_is_done ON tasks(is_done);
