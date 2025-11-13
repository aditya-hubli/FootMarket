import type { Metadata } from "next";
import { Geist, Geist_Mono } from "next/font/google";
import "./globals.css";
import ConditionalHeader from "@/components/ConditionalHeader";
import AutoLogout from "@/components/AutoLogout";

const geist = Geist({
  subsets: ["latin"],
  variable: "--font-geist",
});

const geistMono = Geist_Mono({
  subsets: ["latin"],
  variable: "--font-geist-mono",
});

export const metadata: Metadata = {
  title: "FootMarket - Football Player Database",
  description: "A comprehensive football player database replica with transfer history, market values, and club information",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en">
      <body className={`${geist.variable} ${geistMono.variable} font-sans antialiased bg-gray-50 min-h-screen flex flex-col`}>
        <AutoLogout />
        <ConditionalHeader />
        <main className="flex-1">
          {children}
        </main>
      </body>
    </html>
  );
}
