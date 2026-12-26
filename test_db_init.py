"""Test script to initialize the database."""
import sys
import os

# Add backend to path
sys.path.insert(0, r"C:\Users\simpl\Documents\CC+YT_AT\backend")

from sqlalchemy import create_engine
from app.core.database import init_db

# Initialize database
engine = create_engine(
    "sqlite:///./video_agency.db",
    connect_args={"check_same_thread": False}
)
init_db()
print("Database initialized successfully")
print(f"Engine created: {engine}")
print(f"Tables: {engine.table_names()}")