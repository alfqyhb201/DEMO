import preset from "../../../../vendor/filament/filament/tailwind.config.preset";

export default {
    darkMode: 'class',
    presets: [preset],
    content: [
        "../../../../app/Filament/Admin/**/*.php",
        "../../../../resources/views/filament/admin/**/*.blade.php",
        "../../../../vendor/filament/**/*.blade.php",
    ],
    theme: {
        extend: {
            colors: {
                // "Deep Space" Palette - Replaces Default Gray
                gray: {
                    50: '#F5F3FF',  // Very Light Violet-White
                    100: '#EDE9FE',
                    200: '#DDD6FE',
                    300: '#C4B5FD',
                    400: '#A78BFA',
                    500: '#8B5CF6', // Light Purple (Text)
                    600: '#7C3AED',
                    700: '#6D28D9',
                    800: '#1E1B4B', // Deep Violet-Navy (Cards)
                    900: '#0F0E17', // Almost Black (Background)
                    950: '#05050A', // Pure Deep Black
                },
                jabali: {
                    primary: "#05050A", // Deep Space Black
                    secondary: "#7C3AED", // Electric Purple (Primary Action)
                    accent: "#FBBF24", // Neon Gold
                    background: "#0F0E17", // Deep Dark BG
                    surface: "#1E1B4B", // Deep Violet Surface
                    
                    // Neon Accents
                    neonPurple: "#8B5CF6",
                    neonBlue: "#3B82F6",
                    neonGreen: "#10B981",
                    neonPink: "#EC4899",
                },
                // Override standard colors for "Pop"
                primary: {
                    50: '#f5f3ff',
                    100: '#ede9fe',
                    200: '#ddd6fe',
                    300: '#c4b5fd',
                    400: '#a78bfa',
                    500: '#8b5cf6',
                    600: '#7c3aed', // Electric Purple
                    700: '#6d28d9',
                    800: '#5b21b6',
                    900: '#4c1d95',
                    950: '#2e1065',
                }
            },
            fontFamily: {
                sans: ['Tajawal', 'sans-serif'],
            },
            boxShadow: {
                'glass': '0 8px 32px 0 rgba(31, 38, 135, 0.37)',
                'neon': '0 0 10px rgba(124, 58, 237, 0.5), 0 0 20px rgba(124, 58, 237, 0.3)', // Purple Glow
                'neon-gold': '0 0 10px rgba(251, 191, 36, 0.5), 0 0 20px rgba(251, 191, 36, 0.3)', // Gold Glow
                'card-glow': '0 0 0 1px rgba(255, 255, 255, 0.05), 0 4px 6px -1px rgba(0, 0, 0, 0.5), 0 2px 4px -1px rgba(0, 0, 0, 0.06)',
            },
            backgroundImage: {
                'neon-gradient': 'linear-gradient(135deg, #7C3AED 0%, #3B82F6 100%)',
                'gold-gradient': 'linear-gradient(135deg, #F59E0B 0%, #FBBF24 100%)',
                'dark-glass': 'linear-gradient(180deg, rgba(30, 27, 75, 0.7) 0%, rgba(15, 14, 23, 0.9) 100%)',
            },
            animation: {
                "fade-in": "fadeIn 0.5s ease-out",
                "pulse-glow": "pulseGlow 2s cubic-bezier(0.4, 0, 0.6, 1) infinite",
            },
            keyframes: {
                fadeIn: {
                    "0%": { opacity: "0" },
                    "100%": { opacity: "1" },
                },
                pulseGlow: {
                    "0%, 100%": { opacity: "1", boxShadow: "0 0 10px rgba(124, 58, 237, 0.5)" },
                    "50%": { opacity: ".8", boxShadow: "0 0 20px rgba(124, 58, 237, 0.8)" },
                }
            },
        },
    },
};
