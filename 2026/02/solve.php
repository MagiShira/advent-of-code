<?php

const COLORS = 'roygbv';

function distance(string $program): int {
    $pos = 0; $total = 0;
    foreach (str_split($program) as $c) {
        $next = strpos(COLORS, $c);
        $total += ($next - $pos + 5) % 6 + 1;
        $pos = $next;
    }
    return $total;
}

function greedyDistance(string $program): int {
    $counts = array_map(fn($c) => substr_count($program, $c), str_split(COLORS));
    $pos = 0; $total = 0;
    for ($i = 0; $i < strlen($program); $i++) {
        $back = 0;
        while ($counts[($pos - $back + 6) % 6] === 0) $back++;
        $pos = ($pos - $back + 6) % 6;
        $counts[$pos]--;
        $total += 6 - $back;
    }
    return $total;
}

$program = trim(file_get_contents(__DIR__ . '/input'));
echo 'P1: ' . distance($program) . "\n";
echo 'P2: ' . greedyDistance($program) . "\n";
