FROM python:3.13-slim

WORKDIR /app

# Copy and install dependencies first to reuse Docker's build cache
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy frequently edited app code last
COPY app.py .

EXPOSE 8000
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]