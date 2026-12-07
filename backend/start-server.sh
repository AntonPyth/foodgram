#!/bin/bash

#!/bin/bash
set -e

echo "Running migrations..."
python manage.py migrate --noinput

echo "Collecting static files..."
python manage.py collectstatic --noinput

echo "Loading initial data..."
python manage.py load_db

echo "Starting server..."
exec gunicorn --bind 0.0.0.0:8080 foodgram.wsgi
