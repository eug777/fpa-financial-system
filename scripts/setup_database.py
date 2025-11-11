import sqlite3
import os

def setup_database():
    """Create the complete FP&A financial database structure"""
    
    # Connect to database
    conn = sqlite3.connect('data/fpa_financial_system.db')
    cursor = conn.cursor()
    
    print("Creating FP&A Financial System Database...")
    
    # Read and execute SQL schema
    with open('docs/database_schema.sql', 'r') as sql_file:
        sql_script = sql_file.read()
        cursor.executescript(sql_script)
    
    print("Database setup completed successfully!")
    conn.commit()
    conn.close()

if __name__ == "__main__":
    setup_database()
