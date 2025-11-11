import sqlite3
import csv
import os

def export_to_csv():
    # Connect to database
    conn = sqlite3.connect('fpa_financial_system.db')
    cursor = conn.cursor()
    
    # Get all views
    cursor.execute("SELECT name FROM sqlite_master WHERE type = 'view'")
    views = cursor.fetchall()
    
    # Export each view to CSV
    for view in views:
        view_name = view[0]
        cursor.execute(f"SELECT * FROM {view_name}")
        data = cursor.fetchall()
        
        # Get column names
        column_names = [description[0] for description in cursor.description]
        
        # Create CSV file
        filename = f"{view_name}.csv"
        with open(filename, 'w', newline='', encoding='utf-8') as csvfile:
            writer = csv.writer(csvfile)
            writer.writerow(column_names)
            writer.writerows(data)
        
        print(f"Exported {filename} with {len(data)} rows")
    
    conn.close()
    print("All financial reports exported to CSV!")

# Run export
export_to_csv()
