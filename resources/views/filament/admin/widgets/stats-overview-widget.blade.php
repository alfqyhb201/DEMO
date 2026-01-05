<x-filament-widgets::widget>
    <div class="grid gap-6 md:grid-cols-2 xl:grid-cols-4">
        @foreach ($this->getCachedStats() as $stat)
            @php
                $color = $stat->getColor() ?? 'gray';
                $icon = $stat->getDescriptionIcon();
                $description = $stat->getDescription();
                $value = $stat->getValue();
                $label = $stat->getLabel();
                
                // Map colors to Semantic Theme Colors
                $colorClasses = match ($color) {
                    'success' => 'text-jabali-success bg-jabali-success/10 border-jabali-success/20',
                    'danger' => 'text-jabali-danger bg-jabali-danger/10 border-jabali-danger/20',
                    'warning' => 'text-jabali-warning bg-jabali-warning/10 border-jabali-warning/20',
                    'primary' => 'text-jabali-secondary bg-jabali-secondary/10 border-jabali-secondary/20',
                    default => 'text-gray-500 bg-gray-100 border-gray-200 dark:text-gray-400 dark:bg-white/5 dark:border-white/10',
                };

                $iconColor = match ($color) {
                    'success' => 'text-jabali-success',
                    'danger' => 'text-jabali-danger',
                    'warning' => 'text-jabali-warning',
                    'primary' => 'text-jabali-secondary',
                    default => 'text-gray-400',
                };
            @endphp

            <div class="fi-wi-stats-overview-stat relative overflow-hidden rounded-2xl bg-white p-6 shadow-premium border border-gray-100 transition duration-300 hover:-translate-y-1 hover:shadow-2xl group dark:bg-gray-800 dark:border-white/10">
                <!-- Glow Effect -->
                <div class="absolute -right-6 -top-6 h-24 w-24 rounded-full bg-gradient-to-br from-jabali-secondary/5 to-transparent blur-2xl transition duration-500 group-hover:from-jabali-secondary/10"></div>
                
                <div class="flex items-start justify-between relative z-10">
                    <div>
                        <p class="text-sm font-medium text-gray-500 dark:text-gray-400">{{ $label }}</p>
                        <h3 class="mt-2 text-3xl font-bold text-jabali-primary dark:text-white tracking-tight font-sans">{{ $value }}</h3>
                    </div>
                    
                    <div class="rounded-xl p-3 {{ $colorClasses }}">
                        @if ($icon)
                            <x-filament::icon
                                :icon="$icon"
                                class="h-6 w-6 {{ $iconColor }}"
                            />
                        @endif
                    </div>
                </div>

                @if ($description)
                    <div class="mt-4 flex items-center gap-2 relative z-10">
                        @if ($stat->getDescriptionIcon())
                            <x-filament::icon
                                :icon="$stat->getDescriptionIcon()"
                                class="h-4 w-4 {{ $iconColor }}"
                            />
                        @endif
                        <span class="text-xs font-medium {{ $iconColor }}">
                            {{ $description }}
                        </span>
                    </div>
                @endif
                
                <!-- Bottom Gradient Line -->
                <div class="absolute bottom-0 left-0 h-1 w-full bg-gradient-to-r from-transparent via-jabali-secondary/50 to-transparent opacity-0 transition duration-300 group-hover:opacity-100"></div>
            </div>
        @endforeach
    </div>
</x-filament-widgets::widget>
