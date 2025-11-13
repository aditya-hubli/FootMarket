# Transfermarkt Replica FrontendThis is a [Next.js](https://nextjs.org) project bootstrapped with [`create-next-app`](https://nextjs.org/docs/app/api-reference/cli/create-next-app).



A full-stack Next.js application replicating the Transfermarkt football database website with a modern blue theme and high-contrast design.## Getting Started



## FeaturesFirst, run the development server:



- 🏠 **Homepage** - Featured players, latest transfers, and top clubs```bash

- ⚽ **Players** - Browse and search all players with detailed profilesnpm run dev

- 🏆 **Clubs** - View club information, squads, and transfer history# or

- 📊 **Transfers** - Track all transfer market activityyarn dev

- 🎯 **Competitions** - Browse football competitions and leagues# or

- 🔍 **Search** - Global search functionality for players and clubspnpm dev

- 📱 **Responsive** - Mobile-first design that works on all devices# or

bun dev

## Tech Stack```



- **Framework:** Next.js 16 (App Router)Open [http://localhost:3000](http://localhost:3000) with your browser to see the result.

- **Language:** TypeScript

- **Styling:** Tailwind CSSYou can start editing the page by modifying `app/page.tsx`. The page auto-updates as you edit the file.

- **Database:** MySQL 8.0

- **Icons:** Lucide ReactThis project uses [`next/font`](https://nextjs.org/docs/app/building-your-application/optimizing/fonts) to automatically optimize and load [Geist](https://vercel.com/font), a new font family for Vercel.

- **Deployment:** Vercel

## Learn More

## Getting Started

To learn more about Next.js, take a look at the following resources:

### Prerequisites

- [Next.js Documentation](https://nextjs.org/docs) - learn about Next.js features and API.

- Node.js 18+ - [Learn Next.js](https://nextjs.org/learn) - an interactive Next.js tutorial.

- MySQL 8.0+

- npm or yarnYou can check out [the Next.js GitHub repository](https://github.com/vercel/next.js) - your feedback and contributions are welcome!



### Installation## Deploy on Vercel



1. Clone the repositoryThe easiest way to deploy your Next.js app is to use the [Vercel Platform](https://vercel.com/new?utm_medium=default-template&filter=next.js&utm_source=create-next-app&utm_campaign=create-next-app-readme) from the creators of Next.js.

2. Install dependencies:

```bashCheck out our [Next.js deployment documentation](https://nextjs.org/docs/app/building-your-application/deploying) for more details.

npm install
```

3. Set up environment variables - Create `.env.local`:
```env
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=your_password
DB_NAME=transfermarkt_replica
NEXT_PUBLIC_APP_URL=http://localhost:3000
```

4. Run the development server:
```bash
npm run dev
```

5. Open [http://localhost:3000](http://localhost:3000)

## Deployment to Vercel

Add environment variables in Vercel dashboard and deploy!

## License

Educational/Portfolio Project
