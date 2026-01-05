<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        \App\Models\Campaign::observe(\App\Observers\CampaignObserver::class);
        \App\Models\Task::observe(\App\Observers\TaskObserver::class);
        \App\Models\TaskCheckpoint::observe(\App\Observers\TaskCheckpointObserver::class);
        \App\Models\CampaignUser::observe(\App\Observers\CampaignUserObserver::class);
        \App\Models\Client::observe(\App\Observers\ClientObserver::class);

        \Illuminate\Support\Facades\Gate::before(function ($user, $ability) {
            return $user->hasRole('super_admin') ? true : null;
        });

        \Filament\Support\Facades\FilamentView::registerRenderHook(
            \Filament\View\PanelsRenderHook::HEAD_END,
            fn(): string => '<style>
                /* Premium Font */
                @import url("https://fonts.googleapis.com/css2?family=Cairo:wght@300;400;600;700&display=swap");

                :root {
                    --font-family-sans: "Cairo", sans-serif;
                    --jabali-red: #C41E3A;
                    --jabali-blue: #1E3A8A;
                    --jabali-grey: #374151;
                    --jabali-gold: #D4AF37;
                }

                body {
                    font-family: var(--font-family-sans);
                }

                /* =========================================
                   LIGHT MODE (Default)
                   ========================================= */
                body {
                    background-color: #f8fafc;
                    color: #1e293b;
                }

                /* Sidebar */
                .fi-sidebar {
                    background-color: rgba(255, 255, 255, 0.85) !important;
                    backdrop-filter: blur(12px);
                    border-right: 1px solid rgba(0, 0, 0, 0.05);
                }

                /* Cards & Sections */
                .fi-section, .fi-fo-wizard-step, .fi-ta-ctn, .fi-wi-stats-overview-stat {
                    background: rgba(255, 255, 255, 0.95);
                    border-radius: 1rem !important;
                    box-shadow: 0 4px 20px -2px rgba(0, 0, 0, 0.05) !important;
                    border: 1px solid rgba(30, 58, 138, 0.05); /* Subtle Blue Border */
                    transition: all 0.3s ease;
                }

                .fi-section:hover, .fi-wi-stats-overview-stat:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 10px 25px -5px rgba(30, 58, 138, 0.1) !important;
                }

                /* Inputs */
                input, select, textarea, .fi-input {
                    border-radius: 0.75rem !important;
                    border-color: #e2e8f0;
                    background-color: #ffffff;
                }
                
                input:focus, select:focus, textarea:focus {
                    border-color: var(--jabali-blue) !important;
                    box-shadow: 0 0 0 2px rgba(30, 58, 138, 0.1) !important;
                }

                /* Buttons */
                .fi-btn {
                    border-radius: 0.75rem !important;
                    font-weight: 700;
                    letter-spacing: 0.025em;
                }
                
                .fi-btn-primary {
                    background-color: var(--jabali-blue) !important;
                }

                /* Table Headers */
                .fi-ta-header-cell {
                    color: var(--jabali-blue);
                    font-weight: 800;
                    font-size: 0.8rem;
                    text-transform: uppercase;
                }

                /* =========================================
                   DARK MODE
                   ========================================= */
                .dark body {
                    background-color: #0B1120; /* Deep Navy */
                    background-image: radial-gradient(circle at 50% 0%, #172033 0%, #0B1120 70%);
                    color: #e2e8f0;
                }

                /* Dark Sidebar */
                .dark .fi-sidebar {
                    background-color: rgba(15, 23, 42, 0.85) !important;
                    backdrop-filter: blur(16px);
                    border-right: 1px solid rgba(255, 255, 255, 0.05);
                }

                /* Dark Cards (Glassmorphism) */
                .dark .fi-section, 
                .dark .fi-fo-wizard-step, 
                .dark .fi-ta-ctn, 
                .dark .fi-wi-stats-overview-stat {
                    background: rgba(30, 41, 59, 0.6) !important;
                    backdrop-filter: blur(12px);
                    border: 1px solid rgba(255, 255, 255, 0.05);
                    box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.3);
                }

                .dark .fi-section:hover {
                    border-color: rgba(196, 30, 58, 0.3); /* Red Glow on Hover */
                    box-shadow: 0 0 15px rgba(196, 30, 58, 0.1);
                }

                /* Dark Inputs */
                .dark input, .dark select, .dark textarea, .dark .fi-input {
                    background-color: rgba(15, 23, 42, 0.8) !important;
                    border-color: rgba(255, 255, 255, 0.1);
                    color: white;
                }

                .dark input:focus {
                    border-color: var(--jabali-red) !important;
                    box-shadow: 0 0 0 2px rgba(196, 30, 58, 0.2) !important;
                }

                /* Dark Table */
                .dark .fi-ta-header-cell {
                    color: #93c5fd; /* Light Blue */
                }
                
                .dark .fi-ta-row:hover {
                    background-color: rgba(255, 255, 255, 0.03);
                }

                /* Brand Badge/Logo Text */
                .fi-logo {
                    font-weight: 900;
                    background: linear-gradient(to right, var(--jabali-blue), var(--jabali-red));
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                }
                
                /* Scrollbar */
                ::-webkit-scrollbar { width: 8px; height: 8px; }
                ::-webkit-scrollbar-track { background: transparent; }
                ::-webkit-scrollbar-thumb { background: #94a3b8; border-radius: 4px; }
                .dark ::-webkit-scrollbar-thumb { background: #475569; }
            </style>'
        );
    }
}
