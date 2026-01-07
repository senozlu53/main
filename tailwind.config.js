/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
        colors: {
            "primary": "#0d59f2",
            "background-light": "#f5f6f8",
            "background-dark": "#101622",
            "surface-dark": "#1a2332",
        },
        fontFamily: {
            "display": ["Space Grotesk", "sans-serif"],
            "body": ["Noto Sans", "sans-serif"],
        },
        borderRadius: {"DEFAULT": "1rem", "lg": "2rem", "xl": "3rem", "full": "9999px"},
        boxShadow: {
            'glow': '0 0 20px -5px rgba(13, 89, 242, 0.5)',
            'glow-sm': '0 0 10px -2px rgba(13, 89, 242, 0.4)',
        }
    },
  },
  plugins: [],
}