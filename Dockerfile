# Professional Note: Using a multi-stage build to keep the production 
# image slim and secure for institutional archival. 

# Stage 1: Build the TypeScript logic
FROM  node:20.11.0-bookworm-slim AS builder
WORKDIR /app
COPY package*.json ./
# 'npm ci' is used to ensure we follow the lockfile exactly 
RUN npm ci
COPY . . 
RUN npm run build

# Stage 2: Final Execution Environment
FROM python:3.11.7-slim-bookworm
WORKDIR /app

# Every apt-get MUST include --no-install-recommends per AQ Step 2 
RUN apt-get update && apt-get install -y --no-install-recommends \ 
    libpq-dev=15.5-0+deb12u1 \
    && rm -rf /var/lib/apt/lists/*

# COPY built assets from the builder stage
COPY --from=builder /app/dist ./static
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . . 

# Security Compliance: Run as non-root user
USER 1001

CMD ["python", "api/main.py"]
