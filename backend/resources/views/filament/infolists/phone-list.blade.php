<div class="flex flex-wrap gap-1">
    @php
        $state = $getState();
        $phones = [];
        
        $flatten = function ($item) use (&$flatten) {
            $result = [];
            if (is_array($item)) {
                foreach ($item as $subItem) {
                    $result = array_merge($result, $flatten($subItem));
                }
            } elseif (is_string($item) && str_starts_with(trim($item), '[')) {
                $decoded = json_decode($item, true);
                if (json_last_error() === JSON_ERROR_NONE && is_array($decoded)) {
                    $result = array_merge($result, $flatten($decoded));
                } else {
                    $result[] = (string) $item;
                }
            } else {
                if (!empty($item)) {
                    $result[] = (string) $item;
                }
            }
            return $result;
        };

        $phones = $flatten($state);
    @endphp

    @foreach ($phones as $phone)
        <span style="--c-50:var(--info-50);--c-400:var(--info-400);--c-600:var(--info-600);"
            class="fi-badge flex items-center justify-center gap-x-1 rounded-md text-xs font-medium ring-1 ring-inset px-2 min-w-[theme(spacing.6)] py-1 fi-color-custom bg-custom-50 text-custom-600 ring-custom-600/10 dark:bg-custom-400/10 dark:text-custom-400 dark:ring-custom-400/30">
            {{ $phone }}
        </span>
    @endforeach
</div>
