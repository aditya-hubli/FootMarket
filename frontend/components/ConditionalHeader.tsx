'use client';

import { usePathname } from 'next/navigation';
import Header from './Header';

export default function ConditionalHeader() {
  const pathname = usePathname();
  
  // Don't show header on admin pages, login, or signup
  const hideHeader = pathname?.startsWith('/admin') || pathname === '/login' || pathname === '/signup';
  
  if (hideHeader) {
    return null;
  }
  
  return <Header />;
}
