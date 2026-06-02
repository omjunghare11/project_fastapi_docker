# Base Image
FROM python:3.14.5-slim

# Set working dir
WORKDIR /app

# Copy requirements file
COPY requirements.txt .

# Install dependencies
RUN pip install -r requirements.txt

# Copy project files
COPY . .

EXPOSE 8000

# Start FastAPI Server
CMD [ "uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000" ]
