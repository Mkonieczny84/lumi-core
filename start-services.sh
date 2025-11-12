#!/bin/bash
# Start both Node.js and Python services in parallel

# Start Python forecasting service
echo "Starting Python forecasting service on port 8000..."
cd python-forecasting-service && python main.py > /tmp/python-forecasting.log 2>&1 &
PYTHON_PID=$!
echo "Python service started with PID: $PYTHON_PID"

# Wait for Python service to be ready
sleep 3

# Start Node.js server
echo "Starting Node.js server on port 5000..."
cd ..
NODE_ENV=development tsx server/index.ts
