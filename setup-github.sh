#!/bin/bash

echo "🚀 Check Guest House - GitHub Setup Script"
echo "============================================"
echo ""

# Check if git is initialized
if [ ! -d .git ]; then
    echo "📦 Initializing Git repository..."
    git init
    git branch -M main
else
    echo "✅ Git already initialized"
fi

# Add all files
echo "📁 Adding files to git..."
git add .

# Commit
echo "💾 Creating initial commit..."
git commit -m "🎉 Initial commit: Check Guest House - Premium Booking Platform

Features:
- Complete authentication (Email, Google, Phone)
- Property search with advanced filters
- Villa detail pages with image galleries
- 3-step booking with CNIC verification
- User dashboard with bookings & saved properties
- Admin panel with analytics & management
- WhatsApp integration
- Terms & Conditions compliance
- Luxury black/gold theme with animations

Tech Stack: Next.js 15, React 19, TypeScript, Tailwind CSS, Firebase"

# Instructions for connecting to GitHub
echo ""
echo "============================================"
echo "✅ Local repository ready!"
echo ""
echo "Next steps to push to GitHub:"
echo ""
echo "1. Create a new repository on GitHub:"
echo "   https://github.com/new"
echo ""
echo "2. Run these commands (replace YOUR_USERNAME and REPO_NAME):"
echo ""
echo "   git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git"
echo "   git push -u origin main"
echo ""
echo "3. For SSH (recommended):"
echo "   git remote add origin git@github.com:YOUR_USERNAME/REPO_NAME.git"
echo "   git push -u origin main"
echo ""
echo "4. Add GitHub Secrets for Vercel deployment:"
echo "   - VERCEL_TOKEN"
echo "   - VERCEL_ORG_ID"
echo "   - VERCEL_PROJECT_ID"
echo "   - NEXT_PUBLIC_FIREBASE_* (all 6 variables)"
echo ""
echo "📖 Full deployment guide: README.md"
echo "============================================"
