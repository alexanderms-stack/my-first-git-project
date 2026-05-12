# Start with a lightweight version of Python
FROM python:3.11-slim

# Set the working directory inside the container
WORKDIR /app

# Copy the requirements file and install dependencies
COPY requirements.txt .
RUN pip install -r requirements.txt

# Copy the rest of your application code into the container
COPY . .

# Tell Docker that the app will use port 5000
EXPOSE 5000

# The command to run when the container starts
CMD ["python", "app.py"]