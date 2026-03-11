#!/bin/bash

# Start backend and redis services in the background
echo "Starting local services..."
docker compose up -d postgres redis mongodb pubsub-emulator

# Check if services started successfully
if [ $? -eq 0 ]; then
    echo "✅ Services started successfully!"
    echo "🗄️  Redis running on: http://localhost:6379"
    echo "🚀 Backend running on: http://localhost:8080"
    echo ""
    echo "To view logs: docker compose logs -f"
    echo "To stop services: docker compose down"
else
    echo "❌ Failed to start services"
    exit 1
fi