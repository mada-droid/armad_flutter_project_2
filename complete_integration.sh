#!/bin/bash
# Complete Backend Integration Script
# This script completes all remaining integration tasks

echo "🚀 Starting complete backend integration..."
echo ""

# Navigate to project directory
cd "$(dirname "$0")"

echo "Step 1: Updating dependencies..."
flutter pub get

echo ""
echo "Step 2: Finding and updating all datasources to disable mock data..."

# Find all remote datasource files
find lib/features -name "*_remote_datasource.dart" -type f | while read file; do
    echo "Updating: $file"
    # Replace useMockData = true with useMockData = false
    sed -i 's/useMockData = true/useMockData = false/g' "$file"
    sed -i 's/final bool useMockData = true/final bool useMockData = false/g' "$file"
    sed -i 's/static const bool useMockData = true/static const bool useMockData = false/g' "$file"
done

echo ""
echo "Step 3: Running code generation..."
flutter pub run build_runner build --delete-conflicting-outputs

echo ""
echo "Step 4: Analyzing code..."
flutter analyze

echo ""
echo "✅ Integration script complete!"
echo ""
echo "Next steps:"
echo "1. Review any compilation errors"
echo "2. Update Job, Bid, and Rating models manually (see BACKEND_INTEGRATION_STATUS.md)"
echo "3. Start backend services: cd ../infrastructure/database && docker-compose up -d"
echo "4. Run app: flutter run"
echo ""
