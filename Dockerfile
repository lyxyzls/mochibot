FROM python:3.12-slim

WORKDIR /app

# Install dependencies first (cache-friendly)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# SQLite data lives in /app/data; attach a Railway Volume at this path for persistence.
RUN mkdir -p /app/data

CMD ["python", "-m", "mochi.main"]
