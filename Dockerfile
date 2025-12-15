# From lightweight base image
FROM python:3.10-slim

# Set working Directory
WORKDIR /app

#Dependencies
COPY requirements.txt .

# STEP 4: Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# STEP 5: Copy application source code
COPY . .

# STEP 6: Expose Flask port
EXPOSE 5000

# STEP 7: Run the Flask app
CMD ["python", "app.py"]
