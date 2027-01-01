import './globals.css';
import type { Metadata } from 'next';
export const metadata: Metadata = { title: 'Amarat Wood Store | Timber, Doors & Plywood in Bengaluru', description: 'Retail and wholesale supplier of timber, wooden doors, door and window frames, plywood and laminates in Rampura, Bengaluru.' };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) { return <html lang="en"><body>{children}</body></html>; }
