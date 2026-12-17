<?php

declare(strict_types=1);

const INNER = 1;
const MIDDLE = 5;
const OUTER = 10;

function score(float $xAxis, float $yAxis): int
{
	$hypot = hypot($xAxis, $yAxis);
  return match(true) {
    $hypot <= INNER => 10,
    $hypot <= MIDDLE => 5,
    $hypot <= OUTER => 1,
    default => 0,
  };
}
