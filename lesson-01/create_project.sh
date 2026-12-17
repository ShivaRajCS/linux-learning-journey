#!/bin/bash

PROJECT="linux-python-app"

echo "Creating Python project..."

mkdir -p "$PROJECT/backend"
mkdir -p "$PROJECT/frontend"
mkdir -p "PROJECT/tests"


touch "$PROJECT/main.py"
touch "$PROJECT/README.md"
touch "$PROJECT/requirements.txt"

touch "$PROJECT/backend/database.py"
touch "$PROJECT/frontend/app.py"

echo "Project created successfully!"

find "$PROJECT" -print

