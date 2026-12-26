import sys
import os

# Add backend to path
sys.path.insert(0, r"C:\Users\simpl\Documents\CC+YT_AT\backend")

from app.core.database import init_db
from sqlalchemy import create_engine

# Initialize database
engine = create_engine(
    "sqlite:///./video_agency.db",
    connect_args={"check_same_thread": False}
)
init_db()
print("Database initialized successfully")
print(f"Tables: {engine.table_names()}")