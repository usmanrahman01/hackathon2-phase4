# -------------------------------
# Backend Dockerfile for FastAPI Todo
# -------------------------------

FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    g++ \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# Copy only requirements.txt files first
COPY requirements.txt .
COPY src/requirements.txt ./src/requirements.txt

# Install Python dependencies globally
RUN pip install --no-cache-dir -r requirements.txt
RUN pip install --no-cache-dir -r src/requirements.txt

# Copy the whole backend folder
COPY . .

# Expose the FastAPI port
EXPOSE 8000

# Set environment variable for Python
ENV PYTHONUNBUFFERED=1

# Run the app
CMD ["uvicorn", "src.main:app", "--host", "0.0.0.0", "--port", "8000"]
