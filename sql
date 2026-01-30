from fastapi import FastAPI, HTTPException
from sqlalchemy import create_engine, text
from sqlalchemy.exc import OperationalError

app = FastAPI()

# Database connection string
DATABASE_URL = "postgresql://username:password@localhost:5432/database_name"

# Create engine
engine = create_engine(DATABASE_URL)

@app.get("/")
def read_root():
    return {"message": "FastAPI PostgreSQL Connection Test"}

@app.get("/test-db")
def test_database_connection():
    try:
        # Test the connection
        with engine.connect() as connection:
            result = connection.execute(text("SELECT version()"))
            version = result.fetchone()[0]
            return {
                "status": "success",
                "message": "Database connection successful",
                "postgresql_version": version
            }
    except OperationalError as e:
        raise HTTPException(status_code=500, detail=f"Database connection failed: {str(e)}")

@app.get("/health")
def health_check():
    try:
        with engine.connect() as connection:
            connection.execute(text("SELECT 1"))
        return {"status": "healthy", "database": "connected"}
    except:
        return {"status": "unhealthy", "database": "disconnected"}















pip install fastapi uvicorn psycopg2-binary sqlalchemy --break-system-packages
