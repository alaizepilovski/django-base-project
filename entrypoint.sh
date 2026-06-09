#!/bin/bash
set -e

echo "🚀 Starting initialization script..."

# Only run migrations and setup if RUN_MIGRATIONS is set to true
if [ "$RUN_MIGRATIONS" = "true" ]; then
    echo "📁 Ensuring static and media directories exist..."
    mkdir /app/src/staticfiles || true
    mkdir /app/src/static || true
    mkdir /app/src/media || true
    mkdir /app/src/files || true
    mkdir /app/logs || true

    echo "🔄 Running database migrations..."
    python manage.py migrate --noinput

    echo "👤 Creating cache table..."
    python manage.py createcachetable || true

    echo "📊 Collecting static files..."
    python manage.py collectstatic --noinput --clear
 
    echo "removendo celerybeat-schedule"
    rm -f /app/celerybeat-schedule
else
    echo "⏭️  Skipping migrations (RUN_MIGRATIONS not set to true)"
fi

echo "✅ Initialization complete!"

# Execute the main command (passed as arguments to this script)
exec "$@"