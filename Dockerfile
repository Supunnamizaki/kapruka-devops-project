# Use official Python runtime as base image
FROM python:3.9-slim

# Set metadata
LABEL maintainer="kapruka-devops@example.com"
LABEL description="Kapruka E-Commerce Platform - DevOps Assignment 2"
LABEL version="1.0.0"

# Set working directory
WORKDIR /app

# Copy requirements and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application files
COPY app.py .

# Expose application port
EXPOSE 3000

# Set environment variables
ENV FLASK_APP=app.py
ENV PYTHONUNBUFFERED=1
ENV ENVIRONMENT=Production

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:3000/health')" || exit 1

# Run application
CMD ["python", "app.py"]
