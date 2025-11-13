import { NextResponse } from 'next/server';
import type { NextRequest } from 'next/server';
import { jwtVerify } from 'jose';

const secret = new TextEncoder().encode(
  process.env.JWT_SECRET || 'your-secret-key-change-this-in-production'
);

// Public routes that don't require authentication
const publicRoutes = ['/login', '/signup'];

// API routes that are public (don't require authentication)
const publicApiRoutes = [
  '/api/players',
  '/api/clubs',
  '/api/transfers',
  '/api/competitions',
  '/api/stats',
];

// Routes that should skip middleware completely
const skipPaths = ['/_next', '/favicon.ico', '/api/auth'];

export async function middleware(request: NextRequest) {
  const { pathname } = request.nextUrl;

  // Skip middleware for certain paths
  if (skipPaths.some(path => pathname.startsWith(path))) {
    return NextResponse.next();
  }

  // Allow API routes for authenticated users only (except auth endpoints and public APIs)
  if (pathname.startsWith('/api/')) {
    // Check if this is a public API route
    const isPublicApi = publicApiRoutes.some(route => pathname.startsWith(route));
    
    if (isPublicApi) {
      return NextResponse.next();
    }
    
    // For protected API routes, require authentication
    const token = request.cookies.get('auth-token')?.value;
    if (!token) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }
    try {
      await jwtVerify(token, secret);
      return NextResponse.next();
    } catch (error) {
      return NextResponse.json({ error: 'Invalid token' }, { status: 401 });
    }
  }

  // Check for auth token
  const token = request.cookies.get('auth-token')?.value;

  // If no token and trying to access any route (including homepage), redirect to login
  if (!token && !publicRoutes.includes(pathname)) {
    const loginUrl = new URL('/login', request.url);
    return NextResponse.redirect(loginUrl);
  }

  // If has token, verify it
  if (token) {
    try {
      const verified = await jwtVerify(token, secret);
      const payload = verified.payload as any;

      // If trying to access login/signup while logged in, redirect based on role
      if (pathname === '/login' || pathname === '/signup') {
        if (payload.role === 'admin') {
          return NextResponse.redirect(new URL('/admin', request.url));
        } else {
          return NextResponse.redirect(new URL('/', request.url));
        }
      }

      // Check admin access
      if (pathname.startsWith('/admin') && payload.role !== 'admin') {
        return NextResponse.redirect(new URL('/', request.url));
      }

      return NextResponse.next();
    } catch (error) {
      // Invalid token, clear it and redirect to login
      const response = NextResponse.redirect(new URL('/login', request.url));
      response.cookies.delete('auth-token');
      return response;
    }
  }

  return NextResponse.next();
}

export const config = {
  matcher: [
    /*
     * Match all request paths except for the ones starting with:
     * - _next/static (static files)
     * - _next/image (image optimization files)
     * - favicon.ico (favicon file)
     */
    '/((?!_next/static|_next/image|favicon.ico).*)',
  ],
};
