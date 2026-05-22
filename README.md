# Check Guest House

A premium guest house and villa booking platform for Pakistan, built with Next.js 15, React 19, Tailwind CSS, and Firebase.

## Features

### For Guests
- Search and filter verified properties across Pakistan
- View detailed property information with image galleries
- Book stays with CNIC verification and document upload
- Track booking status in real-time
- Save favorite properties
- WhatsApp integration for instant inquiries

### For Admins
- Complete property management (CRUD)
- Booking approval workflow with status tracking
- User management with blacklist capability
- Analytics dashboard with revenue metrics
- Platform settings and commission configuration

## Tech Stack

- **Frontend**: Next.js 15, React 19, TypeScript, Tailwind CSS
- **Animations**: Framer Motion
- **Backend**: Firebase (Auth, Firestore, Storage)
- **UI Components**: Custom components with Radix UI primitives
- **Icons**: Lucide React

## Getting Started

1. Clone the repository
2. Install dependencies: `npm install`
3. Set up Firebase project and add config to `.env.local`
4. Run development server: `npm run dev`
5. Open [http://localhost:3000](http://localhost:3000)

## Environment Variables

```
NEXT_PUBLIC_FIREBASE_API_KEY=
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=
NEXT_PUBLIC_FIREBASE_PROJECT_ID=
NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET=
NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID=
NEXT_PUBLIC_FIREBASE_APP_ID=
```

## Project Structure

```
src/
  app/           # Next.js App Router pages
  components/    # Reusable UI components
  context/       # React context providers
  firebase/      # Firebase config and services
  hooks/         # Custom React hooks
  lib/           # Utility functions
  types/         # TypeScript type definitions
```

## Deployment

Deploy to Vercel:
```bash
npm run build
vercel --prod
```

## License

MIT License - Check Guest House Team
