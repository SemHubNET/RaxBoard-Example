/* ═══════════════════════════════════════════════════════════
   RaxBoard Design System v4.0 — Tailwind CSS v4
   Figma Token Map: Corporate Blue Primary Palette
   ═══════════════════════════════════════════════════════════ */

@import "tailwindcss";
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@400;500;600&display=swap');

/* ─── Content Sources (Tailwind v4 class detection) ──────── */
@source "../../templates/**/*.php";
@source "../js/**/*.js";

/* ─── Design Tokens (@theme) ──────────────────────────────── */
@theme {
  /* Colors — Primary (Corporate Blue) */
  --color-primary-50: #eff6ff;
  --color-primary-100: #dbeafe;
  --color-primary-200: #bfdbfe;
  --color-primary-300: #93c5fd;
  --color-primary-400: #60a5fa;
  --color-primary-500: #3b82f6;
  --color-primary-600: #2563eb;
  --color-primary-700: #1d4ed8;
  --color-primary-800: #1e40af;
  --color-primary-900: #1e3a8a;

  /* Colors — Accent (Teal) */
  --color-accent-400: #2dd4bf;
  --color-accent-500: #14b8a6;
  --color-accent-600: #0d9488;

  /* Colors — Semantic */
  --color-success: #22c55e;
  --color-warning: #f59e0b;
  --color-danger: #ef4444;
  --color-info: #3b82f6;

  /* ── Figma Semantic Tokens ── */
  --color-background: var(--background);
  --color-foreground: var(--foreground);
  --color-surface: var(--surface);
  --color-surface-raised: var(--surface-raised);
  --color-surface-overlay: #f3f4f6;
  --color-card: var(--card);
  --color-card-foreground: var(--card-foreground);
  --color-popover: var(--popover);
  --color-popover-foreground: var(--popover-foreground);
  --color-muted: var(--muted);
  --color-muted-foreground: var(--muted-foreground);
  --color-secondary: var(--secondary);
  --color-secondary-foreground: var(--secondary-foreground);
  --color-destructive: var(--destructive);
  --color-destructive-foreground: var(--destructive-foreground);
  --color-input: var(--input);
  --color-input-background: var(--input-background);
  --color-ring: var(--ring);
  --color-text-primary: var(--text-primary);
  --color-text-secondary: var(--text-secondary);

  /* Surface — Dark */
  --color-dark-bg: #121212;
  --color-dark-surface: #1e1e1e;
  --color-dark-elevated: #282828;

  /* Border */
  --color-border: var(--border);
  --color-border-dark: #2d2f3a;

  /* Text (legacy aliases) */
  --color-text-tertiary: #9ca3af;
  --color-text-dark-primary: #f0f2f5;
  --color-text-dark-secondary: #8b92a5;

  /* Radius */
  --radius-sm: calc(var(--radius) - 2px);
  --radius-md: var(--radius);
  --radius-lg: calc(var(--radius) + 2px);
  --radius-xl: calc(var(--radius) + 4px);
  --radius-2xl: calc(var(--radius) + 6px);
  --radius-full: 9999px;

  /* Shadows */
  --shadow-xs: 0 1px 2px rgba(0, 0, 0, 0.05);
  --shadow-sm: 0 1px 3px rgba(0, 0, 0, 0.1), 0 1px 2px rgba(0, 0, 0, 0.06);
  --shadow-md: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
  --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
  --shadow-xl: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
  --shadow-glow: none;

  /* Font */
  --font-sans: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', system-ui, sans-serif;
  --font-display: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', system-ui, sans-serif;
  --font-mono: 'JetBrains Mono', 'Fira Code', ui-monospace, monospace;

  /* Transitions */
  --ease-spring: cubic-bezier(0.4, 0, 0.2, 1);

  /* Animation durations */
  --duration-fast: 150ms;
  --duration-normal: 200ms;
  --duration-slow: 300ms;
}

/* ─── Figma Root Variables (Light Mode) ──────────────────── */
:root {
  --font-size: 16px;
  --background: #f6f7fb;
  --foreground: #111827;
  --surface: #ffffff;
  --surface-raised: #f9fafb;
  --card: #ffffff;
  --card-foreground: #111827;
  --popover: #ffffff;
  --popover-foreground: #111827;
  --primary: #3b82f6;
  --primary-foreground: #ffffff;
  --accent: #14b8a6;
  --accent-foreground: #ffffff;
  --success: #22c55e;
  --warning: #f59e0b;
  --danger: #ef4444;
  --secondary: #f3f4f6;
  --secondary-foreground: #111827;
  --muted: #f3f4f6;
  --muted-foreground: #6b7280;
  --destructive: #ef4444;
  --destructive-foreground: #ffffff;
  --border: #e5e7eb;
  --input: #e5e7eb;
  --input-background: #ffffff;
  --switch-background: #e5e7eb;
  --text-primary: #111827;
  --text-secondary: #6b7280;
  --font-weight-medium: 600;
  --font-weight-normal: 400;
  --ring: #3b82f6;
  --radius: 0.375rem;
}

/* ─── Dark Mode Variables ────────────────────────────────── */
[data-theme="dark"],
.dark {
  --background: #121212;
  --foreground: #f0f2f5;
  --surface: #1e1e1e;
  --surface-raised: #282828;
  --card: #1e1e1e;
  --card-foreground: #f0f2f5;
  --popover: #1e1e1e;
  --popover-foreground: #f0f2f5;
  --primary: #3b82f6;
  --primary-foreground: #ffffff;
  --accent: #14b8a6;
  --accent-foreground: #ffffff;
  --success: #22c55e;
  --warning: #f59e0b;
  --danger: #ef4444;
  --secondary: #282828;
  --secondary-foreground: #f0f2f5;
  --muted: #282828;
  --muted-foreground: #8b92a5;
  --destructive: #ef4444;
  --destructive-foreground: #ffffff;
  --border: #2d2f3a;
  --input: #2d2f3a;
  --input-background: #1e1e1e;
  --switch-background: #282828;
  --text-primary: #f0f2f5;
  --text-secondary: #8b92a5;
  --ring: #3b82f6;
}

/* ─── Base Layer ──────────────────────────────────────────── */
@layer base {
  * {
    border-color: var(--border);
  }

  html {
    font-size: var(--font-size, 16px);
    -webkit-font-smoothing: antialiased;
    -moz-osx-font-smoothing: grayscale;
    scroll-behavior: smooth;
  }

  body {
    font-family: var(--font-sans);
    background: var(--background);
    color: var(--foreground);
    line-height: var(--rb-line-height, 1.6);
    font-weight: var(--font-weight-normal);
  }

  h1 {
    font-size: var(--rb-font-size-largest, 1.5rem);
    font-weight: var(--rb-font-weight-bold, var(--font-weight-medium));
    line-height: 1.5;
  }

  h2 {
    font-size: var(--rb-font-size-larger, 1.25rem);
    font-weight: var(--rb-font-weight-bold, var(--font-weight-medium));
    line-height: 1.5;
  }

  h3 {
    font-size: var(--rb-font-size-large, 1.125rem);
    font-weight: var(--rb-font-weight-semibold, var(--font-weight-medium));
    line-height: 1.5;
  }

  h4 {
    font-size: var(--rb-font-size-normal, 1rem);
    font-weight: var(--rb-font-weight-semibold, var(--font-weight-medium));
    line-height: 1.5;
  }

  label {
    font-size: 1rem;
    font-weight: var(--font-weight-medium);
  }

  a {
    color: var(--rb-link-color, var(--primary));
    text-decoration: none;
    transition: color var(--duration-fast) var(--ease-spring);
  }

  a:hover {
    color: var(--rb-link-hover-color, var(--color-primary-400));
  }

  ::selection {
    background: var(--color-primary-200);
    color: var(--color-primary-900);
  }

  [data-theme="dark"] ::selection,
  .dark ::selection {
    background: var(--color-primary-800);
    color: var(--color-primary-100);
  }

  code,
  pre {
    font-family: var(--font-mono);
  }

  [x-cloak] {
    display: none !important;
  }
}

/* ─── Component Layer ─────────────────────────────────────── */
@layer components {

  /* ── Buttons ── */
  .btn {
    @apply inline-flex items-center justify-center gap-2 font-medium transition-colors duration-200 cursor-pointer border-0 outline-none select-none;
    font-family: var(--font-sans);
    border-radius: var(--rb-btn-border-radius, var(--radius-sm));
    padding: var(--rb-btn-padding-v, 0.45rem) var(--rb-btn-padding-h, 0.85rem);
    font-size: var(--rb-btn-font-size, 0.8125rem);
    line-height: 1.5;
  }

  .btn:active {
    background-color: var(--rb-btn-primary-hover, var(--color-primary-700));
  }

  .btn-primary {
    background: var(--rb-btn-primary-bg, var(--color-primary-500));
    color: var(--rb-btn-primary-text, white);
  }

  .btn-primary:hover {
    background: var(--rb-btn-primary-hover, var(--color-primary-700));
  }

  .btn-secondary {
    background: var(--rb-btn-secondary-bg, var(--color-primary-50));
    color: var(--rb-btn-secondary-text, var(--color-primary-600));
  }

  [data-theme="dark"] .btn-secondary {
    background: rgba(37, 99, 235, 0.15);
    color: var(--color-primary-300);
  }

  .btn-secondary:hover {
    background: var(--color-primary-100);
  }

  .btn-danger {
    background: var(--rb-btn-danger-bg, rgba(239, 68, 68, 0.1));
    color: var(--color-danger);
  }

  .btn-danger:hover {
    background: var(--color-danger);
    color: white;
  }

  .btn-ghost {
    background: transparent;
    color: var(--color-text-secondary);
  }

  .btn-ghost:hover {
    background: var(--rb-btn-ghost-hover-bg, var(--color-surface-overlay));
    color: var(--color-text-primary);
  }

  [data-theme="dark"] .btn-ghost:hover {
    background: var(--rb-btn-ghost-hover-bg, var(--color-dark-elevated));
    color: var(--color-text-dark-primary);
  }

  .btn-lg {
    padding: 0.65rem 1.25rem;
    font-size: 0.875rem;
  }

  .btn-sm {
    padding: 0.3rem 0.65rem;
    font-size: 0.75rem;
  }

  .btn-pill {
    border-radius: var(--radius-full);
  }

  .btn-icon {
    padding: 0.45rem;
    border-radius: var(--rb-btn-border-radius, var(--radius-sm));
    width: 32px;
    height: 32px;
    justify-content: center;
  }

  /* ── Cards ── */
  .card {
    background: var(--rb-card-bg, var(--color-surface));
    border: var(--rb-border-size, 1px) solid var(--rb-card-border, var(--color-border));
    border-radius: var(--rb-card-border-radius, var(--radius-lg));
    overflow: hidden;
    transition: border-color var(--duration-normal) var(--ease-spring),
      box-shadow var(--duration-normal) var(--ease-spring);
  }

  [data-theme="dark"] .card {
    background: var(--rb-card-dark-bg, var(--color-dark-surface));
    border-color: var(--rb-card-dark-border, var(--color-border-dark));
  }

  .card:hover {
    border-color: var(--rb-card-hover-border, var(--color-primary-200));
  }

  [data-theme="dark"] .card:hover {
    border-color: rgba(37, 99, 235, 0.5);
  }

  .card-header {
    @apply flex items-center justify-between;
    padding: 0.85rem 1.25rem;
    border-bottom: 1px solid var(--rb-card-border, var(--color-border));
    font-weight: 700;
    font-size: 0.875rem;
  }

  [data-theme="dark"] .card-header {
    border-color: var(--rb-card-dark-border, var(--color-border-dark));
  }

  .card-body {
    padding: 1.25rem;
  }

  .card-footer {
    @apply flex items-center justify-between;
    padding: 0.75rem 1.25rem;
    border-top: 1px solid var(--rb-card-border, var(--color-border));
  }

  [data-theme="dark"] .card-footer {
    border-color: var(--rb-card-dark-border, var(--color-border-dark));
  }

  /* ── Badges ── */
  .badge {
    @apply inline-flex items-center gap-1 font-semibold;
    padding: 0.15rem 0.5rem;
    border-radius: var(--rb-badge-border-radius, var(--radius-full));
    font-size: var(--rb-badge-font-size, 0.65rem);
  }

  .badge-primary {
    background: var(--rb-badge-primary-bg, var(--color-primary-50));
    color: var(--rb-badge-primary-text, var(--color-primary-600));
  }

  .badge-success {
    background: var(--rb-badge-success-bg, rgba(34, 197, 94, 0.1));
    color: var(--color-success);
  }

  .badge-warning {
    background: var(--rb-badge-warning-bg, rgba(245, 158, 11, 0.1));
    color: var(--color-warning);
  }

  .badge-danger {
    background: var(--rb-badge-danger-bg, rgba(239, 68, 68, 0.1));
    color: var(--color-danger);
  }

  .badge-info {
    background: rgba(59, 130, 246, 0.1);
    color: var(--color-info);
  }

  [data-theme="dark"] .badge-primary {
    background: rgba(37, 99, 235, 0.15);
    color: var(--color-primary-300);
  }

  /* ── Alerts ── */
  .alert {
    @apply flex items-center gap-3;
    padding: 0.75rem 1rem;
    border-radius: var(--radius-md);
    font-size: 0.8125rem;
    font-weight: 500;
    animation: fadeSlideIn var(--duration-slow) var(--ease-spring);
  }

  .alert-success {
    background: rgba(34, 197, 94, 0.1);
    color: var(--color-success);
    border: 1px solid rgba(34, 197, 94, 0.2);
  }

  .alert-danger {
    background: rgba(239, 68, 68, 0.1);
    color: var(--color-danger);
    border: 1px solid rgba(239, 68, 68, 0.2);
  }

  .alert-warning {
    background: rgba(245, 158, 11, 0.1);
    color: var(--color-warning);
    border: 1px solid rgba(245, 158, 11, 0.2);
  }

  .alert-info {
    background: rgba(59, 130, 246, 0.1);
    color: var(--color-info);
    border: 1px solid rgba(59, 130, 246, 0.2);
  }

  /* ── Form Controls ── */
  .form-control {
    @apply block w-full outline-none;
    padding: var(--rb-input-padding, 0.55rem 0.75rem);
    background: var(--rb-input-bg, var(--color-surface-raised));
    border: 1px solid var(--rb-input-border, var(--color-border));
    border-radius: var(--rb-input-border-radius, var(--radius-sm));
    font-family: var(--font-sans);
    font-size: var(--rb-input-font-size, 0.8125rem);
    color: var(--color-text-primary);
    transition: all var(--duration-normal) var(--ease-spring);
  }

  .form-control::placeholder {
    color: var(--rb-input-placeholder, var(--color-text-tertiary));
  }

  .form-control:focus {
    border-color: var(--rb-input-focus-border, var(--color-primary-500));
    box-shadow: 0 0 0 2px var(--rb-input-focus-shadow, rgba(37, 99, 235, 0.12));
  }

  [data-theme="dark"] .form-control {
    background: var(--rb-input-dark-bg, var(--color-dark-bg));
    border-color: var(--rb-input-dark-border, var(--color-border-dark));
    color: var(--color-text-dark-primary);
  }

  [data-theme="dark"] .form-control:focus {
    border-color: var(--color-primary-400);
    box-shadow: 0 0 0 2px rgba(37, 99, 235, 0.2);
  }

  .form-group {
    margin-bottom: 1rem;
  }

  .form-group label {
    @apply block font-semibold;
    margin-bottom: 0.35rem;
    font-size: 0.8125rem;
  }

  /* ── Avatar ── */
  .avatar {
    @apply inline-flex items-center justify-center font-bold;
    width: 36px;
    height: 36px;
    border-radius: var(--radius-sm);
    background: var(--color-primary-600);
    color: #fff;
    font-size: 0.8rem;
    flex-shrink: 0;
  }

  .avatar-sm {
    width: 24px;
    height: 24px;
    font-size: 0.6rem;
  }

  .avatar-lg {
    width: 48px;
    height: 48px;
    font-size: 1rem;
  }

  .avatar-xl {
    width: 64px;
    height: 64px;
    font-size: 1.25rem;
  }

  /* ── Breadcrumb ── */
  .breadcrumb {
    @apply flex items-center gap-2 flex-wrap;
    padding: 0.75rem 0;
    font-size: 0.8rem;
    color: var(--color-text-tertiary);
  }

  .breadcrumb a {
    color: var(--color-text-secondary);
  }

  .breadcrumb a:hover {
    color: var(--color-primary-500);
  }

  /* ── Pagination ── */
  .pagination {
    @apply flex items-center justify-center gap-1;
    padding: 1rem;
  }

  .pagination a,
  .pagination span {
    @apply inline-flex items-center justify-center font-medium;
    min-width: 32px;
    height: 32px;
    padding: 0 0.5rem;
    border-radius: var(--radius-sm);
    font-size: 0.75rem;
    color: var(--color-text-secondary);
    transition: all var(--duration-fast);
  }

  .pagination a:hover {
    background: var(--color-primary-50);
    color: var(--color-primary-600);
  }

  .pagination .active {
    background: var(--color-primary-500);
    color: white;
  }

  /* ── Stats Cards ── */
  .stats-grid {
    @apply grid gap-4;
    grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
  }

  .stat-card {
    @apply flex flex-col items-center text-center;
    padding: 1.25rem 0.75rem;
    background: var(--color-surface);
    border: 1px solid var(--color-border);
    border-radius: var(--radius-lg);
    transition: all var(--duration-normal) var(--ease-spring);
  }

  [data-theme="dark"] .stat-card {
    background: var(--color-dark-surface);
    border-color: var(--color-border-dark);
  }

  .stat-card:hover {
    transform: translateY(-2px);
    box-shadow: var(--shadow-lg);
  }

  .stat-value {
    font-size: 1.5rem;
    font-weight: 800;
    letter-spacing: -0.02em;
  }

  .stat-label {
    font-size: 0.7rem;
    color: var(--color-text-tertiary);
    margin-top: 0.15rem;
  }

  /* ── Skeleton Loader ── */
  .skeleton {
    background: linear-gradient(90deg, var(--color-surface-overlay) 25%, var(--color-surface-raised) 50%, var(--color-surface-overlay) 75%);
    background-size: 200% 100%;
    animation: skeleton-shimmer 1.5s infinite;
    border-radius: var(--radius-sm);
  }

  [data-theme="dark"] .skeleton {
    background: linear-gradient(90deg, var(--color-dark-elevated) 25%, var(--color-dark-surface) 50%, var(--color-dark-elevated) 75%);
    background-size: 200% 100%;
  }

  /* ── Empty State ── */
  .empty-state {
    @apply flex flex-col items-center justify-center text-center;
    padding: 3rem 1.5rem;
    color: var(--color-text-tertiary);
  }

  /* ── Gradient text removed ── */
  .gradient-text {
    color: var(--color-primary-600);
    font-weight: 700;
  }

  [data-theme="dark"] .gradient-text {
    color: var(--color-primary-400);
  }
}

/* ─── Utilities Layer ─────────────────────────────────────── */
@layer utilities {

  /* Figma-compatible semantic utilities */
  .bg-background {
    background-color: var(--background);
  }

  .bg-surface {
    background-color: var(--surface);
  }

  .bg-surface-raised {
    background-color: var(--surface-raised);
  }

  .bg-card {
    background-color: var(--card);
  }

  .bg-muted\/50 {
    background-color: color-mix(in srgb, var(--muted) 50%, transparent);
  }

  .bg-muted\/30 {
    background-color: color-mix(in srgb, var(--muted) 30%, transparent);
  }

  .bg-primary\/10 {
    background-color: color-mix(in srgb, var(--primary) 10%, transparent);
  }

  .bg-primary\/5 {
    background-color: color-mix(in srgb, var(--primary) 5%, transparent);
  }

  .text-foreground {
    color: var(--foreground);
  }

  .text-muted-foreground {
    color: var(--muted-foreground);
  }

  .text-card-foreground {
    color: var(--card-foreground);
  }

  .text-primary-foreground {
    color: var(--primary-foreground);
  }

  .text-destructive {
    color: var(--destructive);
  }

  .text-dim {
    color: var(--muted-foreground);
  }

  .text-muted {
    color: var(--muted-foreground);
  }

  .border-border {
    border-color: var(--border);
  }

  .divide-border>*+* {
    border-color: var(--border);
  }

  .glass {
    backdrop-filter: blur(12px) saturate(1.5);
    -webkit-backdrop-filter: blur(12px) saturate(1.5);
    background: rgba(255, 255, 255, 0.7);
  }

  [data-theme="dark"] .glass,
  .dark .glass {
    background: rgba(20, 24, 39, 0.8);
  }

  /* Line clamp utilities */
  .line-clamp-1 {
    overflow: hidden;
    display: -webkit-box;
    -webkit-box-orient: vertical;
    -webkit-line-clamp: 1;
  }

  .line-clamp-2 {
    overflow: hidden;
    display: -webkit-box;
    -webkit-box-orient: vertical;
    -webkit-line-clamp: 2;
  }

  /* ── Hover Utilities (replaces inline onmouseover/onmouseout) ── */
  .hover-text-foreground {
    transition: color var(--duration-fast) var(--ease-spring);
  }

  .hover-text-foreground:hover {
    color: var(--foreground) !important;
  }

  .hover-bg-muted {
    transition: background-color var(--duration-fast) var(--ease-spring);
  }

  .hover-bg-muted:hover {
    background: color-mix(in srgb, var(--muted) 50%, transparent) !important;
  }

  .hover-bg-surface:hover {
    background: var(--surface) !important;
  }
}

/* ─── Animations ──────────────────────────────────────────── */
@keyframes fadeSlideIn {
  from {
    opacity: 0;
    transform: translateY(-8px);
  }

  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@keyframes fadeIn {
  from {
    opacity: 0;
  }

  to {
    opacity: 1;
  }
}

@keyframes slideUp {
  from {
    opacity: 0;
    transform: translateY(16px);
  }

  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@keyframes skeleton-shimmer {
  0% {
    background-position: -200% 0;
  }

  100% {
    background-position: 200% 0;
  }
}

@keyframes scaleIn {
  from {
    opacity: 0;
    transform: scale(0.95);
  }

  to {
    opacity: 1;
    transform: scale(1);
  }
}

.animate-fade-in {
  animation: fadeIn var(--duration-slow) var(--ease-spring);
}

.animate-slide-up {
  animation: slideUp var(--duration-slow) var(--ease-spring);
}

.animate-scale-in {
  animation: scaleIn var(--duration-slow) var(--ease-spring);
}

/* ─── Scrollbar ───────────────────────────────────────────── */
::-webkit-scrollbar {
  width: 6px;
  height: 6px;
}

::-webkit-scrollbar-track {
  background: transparent;
}

::-webkit-scrollbar-thumb {
  background: var(--color-text-tertiary);
  border-radius: var(--radius-full);
}

::-webkit-scrollbar-thumb:hover {
  background: var(--color-text-secondary);
}

/* ═══════════════════════════════════════════════════════════
   Widget System — Sidebar Cards
   ═══════════════════════════════════════════════════════════ */

.widget-card {
  background: var(--color-card-bg);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-lg);
  margin-bottom: 0.75rem;
  overflow: hidden;
}

.widget-header {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.625rem 0.875rem;
  font-size: 0.75rem;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 0.04em;
  color: var(--color-text-secondary);
  border-bottom: 1px solid var(--color-border);
}

.widget-header i {
  color: var(--color-primary-500);
  font-size: 0.7rem;
}

.widget-body {
  padding: 0.75rem;
}

.widget-stats-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 0.5rem;
  text-align: center;
}

.stat-item {
  display: flex;
  flex-direction: column;
  gap: 0.125rem;
}

.stat-value {
  font-size: 1rem;
  font-weight: 700;
  color: var(--color-text-primary);
}

.stat-label {
  font-size: 0.625rem;
  text-transform: uppercase;
  letter-spacing: 0.03em;
  color: var(--color-text-tertiary);
}

.widget-meta {
  font-size: 0.7rem;
  color: var(--color-text-tertiary);
  margin-top: 0.5rem;
  text-align: center;
}

.widget-list {
  list-style: none;
  margin: 0;
  padding: 0;
}

.widget-list-item {
  padding: 0.4rem 0;
  border-bottom: 1px solid color-mix(in srgb, var(--color-border) 50%, transparent);
}

.widget-list-item:last-child {
  border-bottom: none;
}

.widget-link {
  font-size: 0.8rem;
  font-weight: 600;
  color: var(--color-text-primary);
  text-decoration: none;
}

.widget-link:hover {
  color: var(--color-primary-500);
}

.widget-list-meta {
  display: block;
  font-size: 0.65rem;
  color: var(--color-text-tertiary);
}

.widget-user {
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.widget-avatar {
  width: 1.75rem;
  height: 1.75rem;
  border-radius: var(--radius-full);
  background: linear-gradient(135deg, var(--color-primary-500), var(--color-primary-700));
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 0.6rem;
  font-weight: 700;
  flex-shrink: 0;
}

.widget-avatar-lg {
  width: 2.5rem;
  height: 2.5rem;
  font-size: 0.9rem;
}

.widget-visitor {
  text-align: center;
}

.widget-visitor-header {
  display: flex;
  align-items: center;
  gap: 0.75rem;
  justify-content: center;
  margin-bottom: 0.75rem;
}

.widget-visitor-guest {
  text-align: center;
}

.widget-empty {
  font-size: 0.75rem;
  color: var(--color-text-tertiary);
  text-align: center;
  padding: 0.5rem 0;
}

/* ─── Trending Widget ─────────────────────── */

.widget-trending-item {
  display: flex;
  align-items: flex-start;
  gap: 0.5rem;
}

.trending-rank {
  width: 1.25rem;
  height: 1.25rem;
  border-radius: var(--radius-full);
  background: var(--color-primary-500);
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 0.6rem;
  font-weight: 700;
  flex-shrink: 0;
  margin-top: 0.1rem;
}

/* ─── Leaderboard Widget ──────────────────── */

.widget-leaderboard {
  list-style: none;
  margin: 0;
  padding: 0;
  counter-reset: none;
}

.leaderboard-item {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.375rem 0;
  border-bottom: 1px solid color-mix(in srgb, var(--color-border) 50%, transparent);
}

.leaderboard-item:last-child {
  border-bottom: none;
}

.leaderboard-rank {
  width: 1.25rem;
  text-align: center;
  font-size: 0.7rem;
  font-weight: 700;
  color: var(--color-text-tertiary);
}

.leaderboard-item.gold .leaderboard-rank {
  color: #f59e0b;
}

.leaderboard-item.silver .leaderboard-rank {
  color: #94a3b8;
}

.leaderboard-item.bronze .leaderboard-rank {
  color: #d97706;
}

.leaderboard-info {
  flex: 1;
  min-width: 0;
}

/* ═══════════════════════════════════════════════════════════
   Notable Members Page
   ═══════════════════════════════════════════════════════════ */

.notable-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 1rem;
}

.notable-card {
  background: var(--color-card-bg);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-lg);
  overflow: hidden;
}

.notable-card-header {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.75rem 1rem;
  font-size: 0.8rem;
  font-weight: 700;
  color: var(--color-text-secondary);
  border-bottom: 1px solid var(--color-border);
}

.notable-card-header i {
  color: #f59e0b;
}

.notable-card-body {
  padding: 0.75rem 1rem;
}

.notable-list {
  list-style: none;
  margin: 0;
  padding: 0;
}

.notable-item {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.4rem 0;
  border-bottom: 1px solid color-mix(in srgb, var(--color-border) 40%, transparent);
}

.notable-item:last-child {
  border-bottom: none;
}

.notable-rank {
  width: 1.25rem;
  text-align: center;
  font-weight: 700;
  font-size: 0.75rem;
  color: var(--color-text-tertiary);
}

.notable-item.gold .notable-rank {
  color: #f59e0b;
}

.notable-item.silver .notable-rank {
  color: #94a3b8;
}

.notable-item.bronze .notable-rank {
  color: #d97706;
}

.notable-avatar {
  width: 1.75rem;
  height: 1.75rem;
  border-radius: var(--radius-full);
  background: linear-gradient(135deg, var(--color-primary-500), var(--color-primary-700));
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 0.6rem;
  font-weight: 700;
  flex-shrink: 0;
}

.notable-info {
  flex: 1;
  min-width: 0;
}

.notable-name {
  font-size: 0.8rem;
  font-weight: 600;
  color: var(--color-text-primary);
  text-decoration: none;
}

.notable-name:hover {
  color: var(--color-primary-500);
}

.notable-value {
  display: block;
  font-size: 0.65rem;
  color: var(--color-text-tertiary);
}

/* ═══════════════════════════════════════════════════════════
   Diff Viewer (Edit History)
   ═══════════════════════════════════════════════════════════ */

.diff-viewer {
  font-family: 'JetBrains Mono', 'Fira Code', monospace;
  font-size: 0.75rem;
  line-height: 1.6;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
  overflow-x: auto;
}

.diff-line {
  padding: 0.125rem 0.5rem;
  white-space: pre-wrap;
  word-break: break-word;
}

.diff-removed {
  background: color-mix(in srgb, #ef4444 15%, transparent);
  color: #fca5a5;
}

.diff-added {
  background: color-mix(in srgb, #22c55e 15%, transparent);
  color: #86efac;
}

.diff-context {
  color: var(--color-text-tertiary);
}

.diff-sign {
  display: inline-block;
  width: 1rem;
  font-weight: 700;
  user-select: none;
}

/* ─── Toast Notifications ─────────────────────────── */
.rax-toast-container {
  position: fixed;
  top: 1rem;
  right: 1rem;
  z-index: 9999;
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
  max-width: 380px;
}

.rax-toast {
  display: flex;
  align-items: flex-start;
  gap: 0.6rem;
  padding: 0.75rem 1rem;
  background: var(--color-surface);
  border: 1px solid var(--color-border);
  border-radius: 6px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.2);
  transform: translateX(120%);
  transition: transform 0.3s cubic-bezier(0.4, 0, 0.2, 1), opacity 0.3s;
  opacity: 0;
}

.rax-toast--visible {
  transform: translateX(0);
  opacity: 1;
}

.rax-toast--info {
  border-left: 3px solid var(--color-primary);
}

.rax-toast--success {
  border-left: 3px solid #22c55e;
}

.rax-toast--warning {
  border-left: 3px solid #f59e0b;
}

.rax-toast--error {
  border-left: 3px solid #ef4444;
}

.rax-toast__icon {
  font-size: 1.1rem;
  flex-shrink: 0;
  margin-top: 1px;
}

.rax-toast__body {
  flex: 1;
  font-size: 0.85rem;
  color: var(--color-text-primary);
  line-height: 1.4;
}

.rax-toast__close {
  background: none;
  border: none;
  cursor: pointer;
  color: var(--color-text-tertiary);
  font-size: 1.2rem;
  padding: 0;
  line-height: 1;
}

.rax-toast__close:hover {
  color: var(--color-text-primary);
}

/* ─── Live Thread Banner ──────────────────────────── */
.rax-live-banner {
  display: none;
  padding: 0.5rem 1rem;
  background: linear-gradient(135deg, var(--color-primary), color-mix(in srgb, var(--color-primary) 80%, #000));
  color: #fff;
  text-align: center;
  font-size: 0.85rem;
  cursor: pointer;
  border-radius: 4px;
  margin-bottom: 0.5rem;
  animation: rax-pulse 2s infinite;
}

.rax-live-banner--visible {
  display: block;
}

@keyframes rax-pulse {

  0%,
  100% {
    opacity: 1;
  }

  50% {
    opacity: 0.85;
  }
}

/* ─── Thread Viewers (Presence) ───────────────────── */
.rax-presence {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.4rem 0;
  font-size: 0.8rem;
  color: var(--color-text-secondary);
}

.rax-presence__dot {
  width: 6px;
  height: 6px;
  background: #22c55e;
  border-radius: 50%;
  display: inline-block;
}

.rax-presence__avatars {
  display: flex;
  gap: -4px;
}

.rax-presence__avatar {
  width: 22px;
  height: 22px;
  border-radius: 50%;
  border: 2px solid var(--color-surface);
  margin-left: -4px;
  background: var(--color-primary);
  color: #fff;
  font-size: 0.6rem;
  display: flex;
  align-items: center;
  justify-content: center;
}

/* ─── Bottom Navigation (Mobile) ──────────────────── */
.rax-bottom-nav {
  display: none;
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  z-index: 9000;
  background: var(--color-surface);
  border-top: 1px solid var(--color-border);
  padding: 0.3rem 0 env(safe-area-inset-bottom, 0);
  justify-content: space-around;
  backdrop-filter: blur(12px);
}

@media (max-width: 768px) {
  .rax-bottom-nav {
    display: flex;
  }

  .page-sidebar {
    display: none;
  }
}

.rax-bnav__item {
  display: flex;
  flex-direction: column;
  align-items: center;
  font-size: 0.65rem;
  color: var(--color-text-tertiary);
  text-decoration: none;
  padding: 0.3rem 0.5rem;
  transition: color 0.2s;
  min-width: 50px;
}

.rax-bnav__item.active {
  color: var(--color-primary);
}

.rax-bnav__icon {
  width: 22px;
  height: 22px;
  margin-bottom: 2px;
}

.rax-bnav__item--create .rax-bnav__icon {
  background: var(--color-primary);
  border-radius: 50%;
  padding: 4px;
  color: white;
  width: 28px;
  height: 28px;
}

/* ─── A2HS Banner ─────────────────────────────────── */
.rax-a2hs {
  position: fixed;
  bottom: 75px;
  left: 1rem;
  right: 1rem;
  z-index: 9500;
  background: var(--color-surface);
  border: 1px solid var(--color-primary);
  border-radius: 8px;
  padding: 0.75rem 1rem;
  display: flex;
  align-items: center;
  gap: 0.75rem;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.3);
  animation: rax-slide-up 0.3s ease;
}

@keyframes rax-slide-up {
  from {
    transform: translateY(100px);
    opacity: 0;
  }

  to {
    transform: translateY(0);
    opacity: 1;
  }
}

.rax-a2hs span {
  flex: 1;
  font-size: 0.85rem;
}

.rax-a2hs__btn {
  background: var(--color-primary);
  color: white;
  border: none;
  border-radius: 6px;
  padding: 0.4rem 1rem;
  cursor: pointer;
  font-size: 0.8rem;
  white-space: nowrap;
}

.rax-a2hs__close {
  background: none;
  border: none;
  cursor: pointer;
  color: var(--color-text-tertiary);
  font-size: 1.2rem;
}

/* ─── Pull to Refresh ─────────────────────────────── */
.rax-ptr {
  height: 0;
  overflow: hidden;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: height 0.2s;
}

.rax-ptr__spinner {
  width: 24px;
  height: 24px;
  border: 2px solid var(--color-border);
  border-top-color: var(--color-primary);
  border-radius: 50%;
}

.rax-ptr--loading .rax-ptr__spinner {
  animation: spin 0.6s linear infinite;
}

@keyframes spin {
  to {
    transform: rotate(360deg);
  }
}

/* ─── Swipe Toast ─────────────────────────────────── */
.rax-swipe-toast {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  background: rgba(0, 0, 0, 0.8);
  color: white;
  padding: 0.4rem 0.8rem;
  border-radius: 4px;
  font-size: 0.75rem;
  z-index: 10;
  animation: rax-fade 1.5s forwards;
}

@keyframes rax-fade {
  0% {
    opacity: 1;
  }

  100% {
    opacity: 0;
  }
}

/* ─── Touch-Optimized Mobile ──────────────────────── */
@media (max-width: 768px) {

  .thread-item,
  .structItem {
    min-height: 60px;
    padding: 0.75rem;
    position: relative;
    overflow: hidden;
  }

  .post-actions button {
    min-height: 44px;
    min-width: 44px;
  }

  .reaction-bar button {
    padding: 0.5rem 0.75rem;
  }

  .quote-btn,
  .reply-btn {
    min-height: 44px;
    font-size: 0.85rem;
  }

  .pagination a,
  .pagination span {
    min-width: 36px;
    min-height: 36px;
    padding: 0.4rem;
  }
}

/* ─── Active Navigation Item ─────────────────────────────── */
.rb-nav-active {
  color: var(--primary) !important;
  background: color-mix(in srgb, var(--primary) 8%, transparent) !important;
  position: relative;
}

.rb-nav-active::after {
  content: '';
  position: absolute;
  bottom: -2px;
  left: 50%;
  transform: translateX(-50%);
  width: 60%;
  height: 2px;
  background: var(--primary);
  border-radius: 1px;
}

/* ─── Moderation State Indicators ────────────────────────── */

/* Post — Moderated (Awaiting Approval) */
.post-moderated {
  border-left: 3px solid var(--warning, #f59e0b) !important;
  background: color-mix(in srgb, var(--warning, #f59e0b) 4%, var(--surface)) !important;
  position: relative;
}

.post-moderated::before {
  content: '';
  position: absolute;
  inset: 0;
  background: repeating-linear-gradient(-45deg,
      transparent,
      transparent 10px,
      color-mix(in srgb, var(--warning, #f59e0b) 3%, transparent) 10px,
      color-mix(in srgb, var(--warning, #f59e0b) 3%, transparent) 20px);
  pointer-events: none;
  border-radius: inherit;
  z-index: 0;
}

/* Post — Deleted */
.post-deleted {
  border-left: 3px solid var(--danger, #ef4444) !important;
  background: color-mix(in srgb, var(--danger, #ef4444) 4%, var(--surface)) !important;
  opacity: 0.75;
  position: relative;
}

.post-deleted::before {
  content: '';
  position: absolute;
  inset: 0;
  background: repeating-linear-gradient(-45deg,
      transparent,
      transparent 10px,
      color-mix(in srgb, var(--danger, #ef4444) 3%, transparent) 10px,
      color-mix(in srgb, var(--danger, #ef4444) 3%, transparent) 20px);
  pointer-events: none;
  border-radius: inherit;
  z-index: 0;
}

/* State Banner — Thread-level status notice */
.state-banner {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 10px 16px;
  border-radius: var(--radius-lg, 8px);
  font-size: 0.8125rem;
  font-weight: 600;
  animation: fadeSlideIn 0.3s ease;
}

.state-banner--moderated {
  background: color-mix(in srgb, var(--warning, #f59e0b) 10%, transparent);
  border: 1px solid color-mix(in srgb, var(--warning, #f59e0b) 25%, transparent);
  border-left: 3px solid var(--warning, #f59e0b);
  color: var(--warning, #f59e0b);
}

.state-banner--deleted {
  background: color-mix(in srgb, var(--danger, #ef4444) 10%, transparent);
  border: 1px solid color-mix(in srgb, var(--danger, #ef4444) 25%, transparent);
  border-left: 3px solid var(--danger, #ef4444);
  color: var(--danger, #ef4444);
}

.state-banner--locked {
  background: color-mix(in srgb, var(--info, #3b82f6) 10%, transparent);
  border: 1px solid color-mix(in srgb, var(--info, #3b82f6) 25%, transparent);
  border-left: 3px solid var(--info, #3b82f6);
  color: var(--info, #3b82f6);
}

/* Post mini state label */
.post-state-label {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  padding: 2px 8px;
  border-radius: var(--radius-full, 9999px);
  font-size: 0.65rem;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 0.04em;
}

.post-state-label--moderated {
  background: color-mix(in srgb, var(--warning, #f59e0b) 15%, transparent);
  color: var(--warning, #f59e0b);
}

.post-state-label--deleted {
  background: color-mix(in srgb, var(--danger, #ef4444) 15%, transparent);
  color: var(--danger, #ef4444);
}

/* Thread row in listing — moderated */
.thread-row-moderated {
  opacity: 0.65;
}

.thread-row-moderated:hover {
  opacity: 0.85;
}

/* ═══════════════════════════════════════════════════════════
   Modern Form Controls — Glassmorphism Style
   ═══════════════════════════════════════════════════════════ */

/* ── Text Inputs & Textareas ── */
.input,
input.input,
textarea.input,
select.input {
  display: block;
  width: 100%;
  padding: 0.55rem 0.85rem;
  background: var(--input-background);
  border: 1.5px solid var(--border);
  border-radius: var(--radius-md, 0.5rem);
  font-family: var(--font-sans);
  font-size: 0.8125rem;
  color: var(--foreground);
  outline: none;
  transition: border-color 0.2s ease, box-shadow 0.2s ease, background 0.2s ease;
}

.input::placeholder {
  color: var(--muted-foreground);
  opacity: 0.65;
}

.input:hover {
  border-color: color-mix(in srgb, var(--primary) 40%, var(--border));
}

.input:focus {
  border-color: var(--primary);
  box-shadow: 0 0 0 3px color-mix(in srgb, var(--primary) 12%, transparent);
  background: var(--surface);
}

.input:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

/* Small variant */
.input-sm,
.input.input-sm {
  padding: 0.35rem 0.65rem;
  font-size: 0.75rem;
  border-radius: calc(var(--radius-md, 0.5rem) - 2px);
}

/* ── Select Dropdown ── */
select.input,
.input[is="select"] {
  appearance: none;
  -webkit-appearance: none;
  -moz-appearance: none;
  padding-right: 2.25rem;
  background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 24 24' fill='none' stroke='%236b7280' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
  background-repeat: no-repeat;
  background-position: right 0.65rem center;
  background-size: 12px;
  cursor: pointer;
}

select.input:focus {
  background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 24 24' fill='none' stroke='%233b82f6' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
}

/* ── Modern Checkbox ── */
input[type="checkbox"].mod-checkbox,
.inline-mod-cb {
  appearance: none;
  -webkit-appearance: none;
  width: 18px;
  height: 18px;
  border: 2px solid var(--border);
  border-radius: 5px;
  background: var(--input-background);
  cursor: pointer;
  position: relative;
  transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
  flex-shrink: 0;
}

input[type="checkbox"].mod-checkbox:hover,
.inline-mod-cb:hover {
  border-color: var(--primary);
  box-shadow: 0 0 0 3px color-mix(in srgb, var(--primary) 10%, transparent);
}

input[type="checkbox"].mod-checkbox:checked,
.inline-mod-cb:checked {
  background: var(--primary);
  border-color: var(--primary);
}

input[type="checkbox"].mod-checkbox:checked::after,
.inline-mod-cb:checked::after {
  content: '';
  position: absolute;
  top: 2px;
  left: 5px;
  width: 5px;
  height: 9px;
  border: solid white;
  border-width: 0 2px 2px 0;
  transform: rotate(45deg);
}

/* ── Modern Radio ── */
input[type="radio"].mod-radio {
  appearance: none;
  -webkit-appearance: none;
  width: 18px;
  height: 18px;
  border: 2px solid var(--border);
  border-radius: 50%;
  background: var(--input-background);
  cursor: pointer;
  position: relative;
  transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
  flex-shrink: 0;
}

input[type="radio"].mod-radio:hover {
  border-color: var(--primary);
  box-shadow: 0 0 0 3px color-mix(in srgb, var(--primary) 10%, transparent);
}

input[type="radio"].mod-radio:checked {
  border-color: var(--primary);
}

input[type="radio"].mod-radio:checked::after {
  content: '';
  position: absolute;
  top: 3px;
  left: 3px;
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: var(--primary);
}

/* Danger radio variant */
input[type="radio"].mod-radio-danger:checked {
  border-color: var(--danger);
}

input[type="radio"].mod-radio-danger:checked::after {
  background: var(--danger);
}

/* ── Modern Toggle Switch ── */
.mod-switch {
  appearance: none;
  -webkit-appearance: none;
  width: 36px;
  height: 20px;
  background: var(--switch-background);
  border-radius: 10px;
  position: relative;
  cursor: pointer;
  transition: background 0.25s ease;
  flex-shrink: 0;
  border: none;
}

.mod-switch::after {
  content: '';
  position: absolute;
  top: 2px;
  left: 2px;
  width: 16px;
  height: 16px;
  border-radius: 50%;
  background: white;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.2);
  transition: transform 0.25s cubic-bezier(0.4, 0, 0.2, 1);
}

.mod-switch:checked {
  background: var(--primary);
}

.mod-switch:checked::after {
  transform: translateX(16px);
}

/* ── Mod Tools Dropdown ── */
.mod-dropdown {
  background: var(--surface);
  border: 1px solid var(--border);
  border-radius: var(--radius-lg, 0.75rem);
  box-shadow: 0 10px 40px -8px rgba(0, 0, 0, 0.2), 0 4px 12px -2px rgba(0, 0, 0, 0.1);
  backdrop-filter: blur(12px);
  -webkit-backdrop-filter: blur(12px);
  overflow: hidden;
  min-width: 220px;
}

[data-theme="dark"] .mod-dropdown {
  box-shadow: 0 10px 40px -8px rgba(0, 0, 0, 0.5), 0 4px 12px -2px rgba(0, 0, 0, 0.3);
}

.mod-dropdown-item {
  display: flex;
  align-items: center;
  gap: 10px;
  width: 100%;
  padding: 9px 14px;
  font-size: 0.8rem;
  font-weight: 500;
  color: var(--foreground);
  background: transparent;
  border: none;
  cursor: pointer;
  text-align: left;
  transition: background 0.15s ease;
  text-decoration: none;
}

.mod-dropdown-item:hover {
  background: color-mix(in srgb, var(--primary) 8%, transparent);
}

.mod-dropdown-item i {
  width: 18px;
  text-align: center;
  font-size: 0.7rem;
  flex-shrink: 0;
}

.mod-dropdown-divider {
  height: 1px;
  background: var(--border);
  margin: 4px 0;
}

.mod-dropdown-section {
  padding: 6px 14px 4px;
  font-size: 0.6rem;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 0.06em;
  color: var(--muted-foreground);
}

/* ═══════════════════════════════════════════════════════════
   RESPONSIVE BREAKPOINT SYSTEM
   ╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌
   xs: < 480px   (small mobile)
   sm: 480-767px (large mobile)
   md: 768-1023px (tablet)
   lg: 1024-1279px (small desktop)
   xl: >= 1280px (full desktop)
   ═══════════════════════════════════════════════════════════ */

/* ── XL (≥ 1280px) — Full Desktop ────────────────────────── */
/* Default styles already designed for this. No changes needed. */

/* ── LG (< 1280px) — Small Desktop ──────────────────────── */
@media (max-width: 1279px) {

  /* Slightly reduce sidebar width */
  aside.w-72 {
    width: 240px !important;
  }
}

/* ── MD (< 1024px) — Tablet ─────────────────────────────── */
@media (max-width: 1023px) {

  /* Hide sidebar on tablets — content takes full width */
  aside.w-72,
  .discuss-sidebar {
    display: none !important;
  }

  /* Forum index: full width for content */
  .flex.gap-6>.flex-1 {
    width: 100%;
  }

  /* Members grid → 2 columns */
  .grid.grid-cols-1.sm\\:grid-cols-2.lg\\:grid-cols-3 {
    grid-template-columns: repeat(2, 1fr) !important;
  }

  /* Stats cards → 2 columns on tablet */
  div[style*="grid-template-columns:repeat(4,1fr)"] {
    grid-template-columns: repeat(2, 1fr) !important;
  }

  /* Online/Newest → stacked */
  div[style*="grid-template-columns:1fr 1fr"] {
    grid-template-columns: 1fr !important;
  }

  /* Profile: stack header layout */
  .flex.gap-12 {
    flex-direction: column;
    gap: 1.5rem;
  }

  /* Profile stats → inline */
  .flex.gap-8.shrink-0 {
    justify-content: flex-start;
    gap: 2rem;
  }
}

/* ── SM (< 768px) — Large Mobile ────────────────────────── */
@media (max-width: 767px) {

  /* Typography scaling */
  h1 {
    font-size: 1.25rem !important;
  }

  h2 {
    font-size: 1.1rem !important;
  }

  h3 {
    font-size: 1rem !important;
  }

  /* Container padding */
  .px-0 {
    padding-left: 0.5rem !important;
    padding-right: 0.5rem !important;
  }

  /* Forum node: hide stats, keep last post preview */
  .hidden.sm\\:flex.items-center.gap-6 {
    display: none !important;
  }

  /* Forum node: hide last post column */
  .hidden.md\\:flex {
    display: none !important;
  }

  /* Forum node row: reduce padding */
  div[style*="border-bottom: 1px solid var(--border)"].flex.items-center.gap-4 {
    padding: 0.75rem 1rem !important;
    gap: 0.75rem !important;
  }

  /* Thread view: postbit collapse (already handled by sm:flex in markup) */
  /* Post container: reduce padding */
  .rounded-xl.overflow-hidden.transition-colors {
    border-radius: 0.5rem;
  }

  /* Members grid → 1 column */
  .grid.grid-cols-1.sm\\:grid-cols-2.lg\\:grid-cols-3,
  .grid.grid-cols-1.sm\\:grid-cols-2 {
    grid-template-columns: 1fr !important;
  }

  /* Profile header: stack avatar + name vertically */
  .flex.items-end.gap-6.mb-4 {
    flex-direction: column;
    align-items: center;
    text-align: center;
    gap: 1rem;
  }

  /* Profile: cover image shorter */
  .h-48 {
    height: 8rem !important;
  }

  /* Profile: smaller avatar */
  .w-32.h-32 {
    width: 5rem !important;
    height: 5rem !important;
  }

  /* Profile: reduce negative margin */
  .relative.-mt-16 {
    margin-top: -2.5rem !important;
  }

  /* Profile actions: center */
  .flex.gap-2.pb-2 {
    justify-content: center;
    flex-wrap: wrap;
  }

  /* Quick stats → horizontal scroll */
  .flex.gap-8.shrink-0 {
    gap: 1.5rem;
    justify-content: center;
  }

  /* Breadcrumb: smaller text */
  .breadcrumb,
  nav.breadcrumb,
  nav.flex.items-center.gap-2 {
    font-size: 0.72rem;
  }

  /* Thread header: column layout */
  .flex.items-start.gap-3 {
    gap: 0.5rem;
  }

  /* Pagination: compact */
  .pagination a,
  .pagination span {
    min-width: 28px;
    height: 28px;
    font-size: 0.7rem;
    padding: 0 0.35rem;
  }

  /* BBCode toolbar: scrollable */
  .bbcode-toolbar {
    overflow-x: auto !important;
    flex-wrap: nowrap !important;
    -webkit-overflow-scrolling: touch;
    scrollbar-width: none;
  }

  .bbcode-toolbar::-webkit-scrollbar {
    display: none;
  }

  /* Reply editor: full width buttons */
  .flex.items-center.justify-between.mt-3 {
    flex-direction: column;
    gap: 0.5rem;
  }

  .flex.items-center.justify-between.mt-3 .btn {
    width: 100%;
  }

  /* Sort tabs: horizontal scroll */
  .flex.items-center.gap-1.mb-4.overflow-x-auto {
    padding-bottom: 0.5rem;
  }

  /* Thread tools: smaller */
  .w-8.h-8.rounded-lg.flex.items-center.justify-center {
    width: 2rem;
    height: 2rem;
  }

  /* Stats cards → 2 columns */
  div[style*="grid-template-columns:repeat(4,1fr)"] {
    grid-template-columns: repeat(2, 1fr) !important;
  }

  /* Staff team grid */
  div[style*="grid-template-columns:repeat(auto-fill,minmax(220px,1fr))"] {
    grid-template-columns: 1fr !important;
  }
}

/* ── XS (< 480px) — Small Mobile ────────────────────────── */
@media (max-width: 479px) {

  /* Even tighter typography */
  h1 {
    font-size: 1.15rem !important;
  }

  /* Container: edge-to-edge */
  .px-6 {
    padding-left: 0.75rem !important;
    padding-right: 0.75rem !important;
  }

  .px-5 {
    padding-left: 0.75rem !important;
    padding-right: 0.75rem !important;
  }

  /* Card padding reduction */
  .card-body {
    padding: 0.75rem;
  }

  .card-header {
    padding: 0.6rem 0.75rem;
  }

  /* Buttons: compact */
  .btn {
    padding: 0.35rem 0.65rem;
    font-size: 0.75rem;
  }

  .btn-sm {
    padding: 0.25rem 0.5rem;
    font-size: 0.7rem;
  }

  /* Profile tabs: smaller */
  .flex.gap-2.overflow-x-auto.pb-1 button {
    padding: 0.4rem 0.65rem;
    font-size: 0.72rem;
  }

  /* Profile header: narrower avatar */
  .w-32.h-32 {
    width: 4rem !important;
    height: 4rem !important;
  }

  /* Thread title smaller */
  .text-2xl.font-semibold.mb-2 {
    font-size: 1.1rem !important;
  }

  /* Quick stats → 2 columns wrap */
  .flex.gap-8.shrink-0 {
    display: grid !important;
    grid-template-columns: repeat(3, 1fr);
    gap: 0.5rem;
  }

  /* Modal: full-width on small screens */
  div[style*="max-width:480px"],
  div[style*="max-width: 480px"] {
    width: 95% !important;
    max-width: none !important;
  }

  /* Stats cards → 1 per row on very small */
  div[style*="grid-template-columns:repeat(4,1fr)"] {
    grid-template-columns: 1fr 1fr !important;
    gap: 0.5rem !important;
  }

  /* Pagination: very compact */
  .pagination {
    padding: 0.5rem;
    gap: 0.25rem;
  }

  .pagination a,
  .pagination span {
    min-width: 24px;
    height: 24px;
    font-size: 0.65rem;
  }
}

/* ── Touch-Friendly Targets ──────────────────────────────── */
@media (hover: none) and (pointer: coarse) {

  /* Ensure minimum 44px tap targets */
  .btn,
  .pagination a,
  .pagination span,
  .breadcrumb a,
  .bbcode-btn {
    min-height: 44px;
    min-width: 44px;
  }

  /* Remove hover effects on touch devices */
  .card:hover {
    transform: none;
    box-shadow: none;
  }

  .stat-card:hover {
    transform: none;
  }
}

/* ── Print Styles ────────────────────────────────────────── */
@media print {

  header,
  footer,
  aside,
  nav,
  .bbcode-toolbar,
  .inline-mod-bar,
  .btn,
  .pagination,
  .breadcrumb {
    display: none !important;
  }

  body {
    background: white;
    color: black;
    font-size: 12pt;
  }

  .card {
    border: 1px solid #ccc;
    box-shadow: none;
  }
}