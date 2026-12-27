<?php
declare(strict_types=1);

/** Escape values for HTML text and quoted HTML attributes. */
function e(mixed $value): string
{
    return htmlspecialchars((string) $value, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}
