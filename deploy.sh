#!/bin/bash

# Snake Game - Quick Deploy Script for Akash Network
# This script automates the Docker build and push process

set -e

echo "🐍 Snake Game - Akash Deployment Helper"
echo "========================================"
echo ""

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Error: Docker is not installed. Please install Docker first."
    exit 1
fi

# Get Docker Hub username
read -p "Enter your Docker Hub username: " DOCKERHUB_USERNAME

if [ -z "$DOCKERHUB_USERNAME" ]; then
    echo "❌ Error: Docker Hub username cannot be empty"
    exit 1
fi

IMAGE_NAME="snake-game"
FULL_IMAGE_NAME="$DOCKERHUB_USERNAME/$IMAGE_NAME:latest"

echo ""
echo "📦 Building Docker image..."
docker build -f infra/Dockerfile -t $IMAGE_NAME:latest .

echo ""
echo "🏷️  Tagging image as $FULL_IMAGE_NAME..."
docker tag $IMAGE_NAME:latest $FULL_IMAGE_NAME

echo ""
echo "🔐 Logging in to Docker Hub..."
docker login

echo ""
echo "⬆️  Pushing image to Docker Hub..."
docker push $FULL_IMAGE_NAME

echo ""
echo "📝 Updating deploy.yaml..."
# Update the deploy.yaml file with the correct image name
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    sed -i '' "s|YOUR_DOCKERHUB_USERNAME/snake-game:latest|$FULL_IMAGE_NAME|g" infra/deploy.yaml
else
    # Linux
    sed -i "s|YOUR_DOCKERHUB_USERNAME/snake-game:latest|$FULL_IMAGE_NAME|g" infra/deploy.yaml
fi

echo ""
echo "✅ Success! Your Docker image is ready for Akash deployment."
echo ""
echo "📋 Next steps:"
echo "1. Make sure you have AKT tokens in your Akash wallet"
echo "2. Run: akash tx deployment create infra/deploy.yaml --from YOUR_WALLET"
echo "3. Follow the Akash deployment process in the README.md"
echo ""
echo "Your image: $FULL_IMAGE_NAME"
echo ""
