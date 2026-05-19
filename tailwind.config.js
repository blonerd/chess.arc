/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    './src/pages/**/*.{js,ts,jsx,tsx,mdx}',
    './src/components/**/*.{js,ts,jsx,tsx,mdx}',
    './src/app/**/*.{js,ts,jsx,tsx,mdx}',
  ],
  theme: {
    extend: {
      fontFamily: {
        display: ['var(--font-display)', 'serif'],
        body: ['var(--font-body)', 'sans-serif'],
      },
      colors: {
        arc: {
          gold: '#C9A84C',
          dark: '#0A0A0F',
          panel: '#12121A',
          border: '#1E1E2E',
          accent: '#4C9AC9',
        }
      }
    },
  },
  plugins: [],
}
