# Use the exact approved image reference from your Repo page
FROM python:3.11.7-slim-bookworm

WORKDIR /app

# The build system handles the COPY . . and setup 
# based on your approved repository image.
COPY . .

# Ensure the environment is ready for your specific test
RUN pip install --no-cache-dir pytest==8.2.2