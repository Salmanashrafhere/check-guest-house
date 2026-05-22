# 🚀 Deploy to GitHub & Vercel - Complete Guide

## Quick Start (One Command)

```bash
cd check-guest-house
bash setup-github.sh
```

This will initialize git, add all files, and create the initial commit.

---

## 📋 Step-by-Step Manual Setup

### Step 1: Create GitHub Repository

1. Go to [github.com/new](https://github.com/new)
2. Enter **Repository name**: `check-guest-house` (or your preferred name)
3. Set **Visibility**: Public (or Private)
4. **DO NOT** initialize with README (we already have one)
5. Click **Create repository**

### Step 2: Push Code to GitHub

```bash
# Navigate to project
cd check-guest-house

# Initialize git (if not done)
git init
git branch -M main

# Add remote (replace with your URL)
git remote add origin https://github.com/YOUR_USERNAME/check-guest-house.git

# Push everything
git add .
git commit -m "Initial commit: Check Guest House platform"
git push -u origin main
```

### Step 3: Setup Vercel Deployment

#### Option A: Vercel Dashboard (Recommended)

1. Go to [vercel.com](https://vercel.com) and login with GitHub
2. Click **Add New Project**
3. Import your `check-guest-house` repository
4. Vercel will auto-detect Next.js settings
5. Add Environment Variables (see below)
6. Click **Deploy**

#### Option B: Vercel CLI

```bash
# Install Vercel CLI
npm i -g vercel

# Login
vercel login

# Deploy
vercel --prod
```

### Step 4: Add Environment Variables

In Vercel Dashboard → Project Settings → Environment Variables, add:

| Variable | Value | Environment |
|----------|-------|-------------|
| `NEXT_PUBLIC_FIREBASE_API_KEY` | Your Firebase API Key | Production, Preview, Development |
| `NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN` | your-project.firebaseapp.com | Production, Preview, Development |
| `NEXT_PUBLIC_FIREBASE_PROJECT_ID` | your-project-id | Production, Preview, Development |
| `NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET` | your-project.appspot.com | Production, Preview, Development |
| `NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID` | Your sender ID | Production, Preview, Development |
| `NEXT_PUBLIC_FIREBASE_APP_ID` | Your app ID | Production, Preview, Development |

### Step 5: Setup GitHub Actions (Auto-Deploy)

1. Go to your GitHub repository → **Settings** → **Secrets and variables** → **Actions**
2. Click **New repository secret** and add:

| Secret Name | How to Get It |
|-------------|---------------|
| `VERCEL_TOKEN` | [vercel.com/account/tokens](https://vercel.com/account/tokens) → Create Token |
| `VERCEL_ORG_ID` | Run `vercel teams ls` or check `.vercel/project.json` |
| `VERCEL_PROJECT_ID` | Run `cat .vercel/project.json` after `vercel link` |

3. Also add all Firebase secrets here (same as environment variables above)

### Step 6: Redeploy

```bash
# Make any small change
echo "# Deployed" >> README.md

# Commit and push - this triggers auto-deployment
git add .
git commit -m "Setup CI/CD pipeline"
git push origin main
```

Watch the deployment in:
- GitHub → Actions tab
- Vercel Dashboard

---

## 🔧 Firebase Setup (Required)

### 1. Create Firebase Project

1. Go to [console.firebase.google.com](https://console.firebase.google.com)
2. Click **Create Project** → Name it `check-guest-house`
3. Enable **Google Analytics** (optional)
4. Click **Create**

### 2. Enable Authentication

1. Go to **Authentication** → **Get Started**
2. Enable **Email/Password** provider
3. Enable **Google** provider (add your domain to authorized domains)
4. Enable **Phone** provider (if needed)

### 3. Setup Firestore Database

1. Go to **Firestore Database** → **Create Database**
2. Choose **Start in production mode**
3. Select region (asia-south1 for Pakistan)
4. Click **Enable**

### 4. Deploy Security Rules

1. Go to **Firestore Database** → **Rules**
2. Copy contents from `firestore.rules` in this project
3. Click **Publish**

### 5. Setup Storage

1. Go to **Storage** → **Get Started**
2. Choose **Start in production mode**
3. Copy contents from `storage.rules` in this project
4. Click **Publish**

### 6. Get Firebase Config

1. Go to **Project Settings** (gear icon)
2. Under **General** → **Your apps** → **Web app**
3. Click **Register app** (name: check-guest-house-web)
4. Copy the config object values to your `.env.local` and Vercel environment variables

---

## 📱 WhatsApp Business Setup

1. Create WhatsApp Business account at [business.whatsapp.com](https://business.whatsapp.com)
2. Get your business phone number
3. Update the number in:
   - `src/components/layout/WhatsAppButton.tsx`
   - Admin Settings page

---

## 🎨 Customization

### Change Brand Colors
Edit `tailwind.config.ts`:
```typescript
colors: {
  gold: {
    // Your custom gold shades
  }
}
```

### Add More Cities
Edit `src/app/(main)/search/page.tsx` → `pakistaniCities` array

### Update Contact Info
Edit `src/components/layout/Footer.tsx`

---

## 🚨 Troubleshooting

### Build Fails on Vercel
```bash
# Check if build works locally
npm run build

# If it fails, check:
# 1. All env variables are set
# 2. No TypeScript errors: npx tsc --noEmit
# 3. No missing dependencies
```

### Firebase Auth Not Working
- Add your Vercel domain to Firebase Auth → Settings → Authorized domains
- Format: `check-guest-house.vercel.app`

### Images Not Loading
- Check Firebase Storage rules are published
- Check CORS settings in Firebase Storage

---

## 📞 Support

- **GitHub Issues**: Create an issue in your repository
- **Vercel Docs**: [vercel.com/docs](https://vercel.com/docs)
- **Firebase Docs**: [firebase.google.com/docs](https://firebase.google.com/docs)
- **Next.js Docs**: [nextjs.org/docs](https://nextjs.org/docs)

---

**🎉 Your Check Guest House platform is ready to go live!**
