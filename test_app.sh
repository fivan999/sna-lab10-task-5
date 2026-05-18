#!/bin/bash
echo "Starting container for testing..."
docker build -t test-app .
docker run -d -p 5000:5000 --name test-container test-app
sleep 3
echo "Testing endpoint..."
if curl -f http://localhost:5000 | grep -q "Hello from Dockerized App"; then
    echo "✅ Test passed!"
    docker stop test-container
    docker rm test-container
    exit 0
else
    echo "❌ Test failed!"
    docker stop test-container
    docker rm test-container
    exit 1
fi
