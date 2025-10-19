Write-Host "🚀 Starting Movie Ratings Analysis pipeline..." -ForegroundColor Cyan

# Run all Python scripts in order
python src/scrape.py
python src/clean.py
python src/eda.py
python src/viz.py

Write-Host "✅ Pipeline completed successfully!" -ForegroundColor Green
