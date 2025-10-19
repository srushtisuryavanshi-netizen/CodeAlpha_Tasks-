#!/usr/bin/env bash

# Activate virtual environment
echo "🔹 Activating virtual environment..."
source .venv/bin/activate 2>/dev/null || source venv/bin/activate 2>/dev/null || echo "⚠️ Virtual environment not found, please activate manually."

# Run the full project pipeline
echo "🚀 Starting CodeAlpha Data Analytics pipeline..."

python src/scrape.py
python src/clean.py
python src/eda.py
python src/viz.py

echo "✅ Pipeline completed successfully!"
