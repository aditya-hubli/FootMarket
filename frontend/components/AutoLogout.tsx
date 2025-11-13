'use client';

import { useEffect } from 'react';
import { useRouter } from 'next/navigation';

export default function AutoLogout() {
  const router = useRouter();

  useEffect(() => {
    const handleBeforeUnload = async () => {
      // Call logout API when window/tab is closing
      await fetch('/api/auth/logout', {
        method: 'POST',
        keepalive: true // Ensures request completes even as page unloads
      });
    };

    // Only add beforeunload listener - fires when browser/tab is actually closing
    window.addEventListener('beforeunload', handleBeforeUnload);

    // Cleanup
    return () => {
      window.removeEventListener('beforeunload', handleBeforeUnload);
    };
  }, [router]);

  return null;
}
