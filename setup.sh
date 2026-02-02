#!/bin/bash

echo "🚀 Setting up Laravel Docker project..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker and try again."
    exit 1
fi

# Create src directory if it doesn't exist
if [ ! -d "src" ]; then
    echo "📁 Creating src directory..."
    mkdir src
fi

# Check if Laravel is already installed
if [ ! -f "src/artisan" ]; then
    echo "📦 Installing Laravel..."
    docker run --rm -v $(pwd)/src:/app composer create-project laravel/laravel .
    
    # Wait a moment for files to be written
    sleep 2
    
    # Copy environment file
    if [ -f "src/.env.example" ]; then
        cp src/.env.example src/.env
        echo "✅ Created .env file from .env.example"
    fi
else
    echo "✅ Laravel is already installed"
fi

# Update .env file with local MySQL database settings
if [ -f "src/.env" ]; then
    echo "🔧 Updating .env file with local MySQL settings..."
    # Use host.docker.internal for Docker containers to access host MySQL
    sed -i.bak 's/DB_HOST=.*/DB_HOST=host.docker.internal/' src/.env
    sed -i.bak 's/DB_DATABASE=.*/DB_DATABASE=neo_docker/' src/.env
    sed -i.bak 's/DB_USERNAME=.*/DB_USERNAME=root/' src/.env
    sed -i.bak 's/DB_PASSWORD=.*/DB_PASSWORD=password/' src/.env
    rm -f src/.env.bak
    echo "✅ Updated database configuration to use local MySQL"
fi

# Build and start containers
echo "🐳 Building Docker containers..."
docker-compose build

echo "🚀 Starting Docker containers..."
docker-compose up -d

# Note: Using local MySQL, ensure it's running before proceeding
echo "⏳ Note: Make sure your local MySQL is running..."
sleep 2

# Generate application key
echo "🔑 Generating application key..."
docker-compose exec -T php php artisan key:generate

# Run migrations
echo "📊 Running database migrations..."
docker-compose exec -T php php artisan migrate

# Set permissions
echo "🔐 Setting permissions..."
docker-compose exec -T php chmod -R 775 storage bootstrap/cache
docker-compose exec -T php chown -R www-data:www-data storage bootstrap/cache

echo ""
echo "✅ Setup complete!"
echo ""
echo "🌐 Your Laravel application is available at: http://localhost:8080"
echo "📊 MySQL is available at: localhost:3306"
echo ""
echo "Useful commands:"
echo "  docker-compose up -d          # Start containers"
echo "  docker-compose down            # Stop containers"
echo "  docker-compose exec php bash   # Access PHP container"
echo "  docker-compose logs -f         # View logs"
echo ""
