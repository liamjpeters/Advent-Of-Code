<#
Unfortunately, you've confirmed the Elves' suspicions: this program simply won't take the robot far enough.

The Elves would just give the robot a longer program, but some of the keys on their keyboard are broken, so they can't
type the letters they need. The only thing they can do is rearrange the colors in the existing program.

However, they do know a trick for making the robot travel long distances. Whenever the robot is about to move, it should
always get the instruction that would cause it to move the furthest. So, if the robot is at an orange waypoint, it would
be best if the robot's next instruction were o (for distance 6); if there aren't any o instructions left, the next-best
instruction would be r (for distance 5), and so on.

So, your job is to rearrange the colors in the robot's program so that each color causes the robot to move as far as
possible. For example, suppose the robot had an initial program of rybryb:

```
The robot starts at a red waypoint.
The first instruction in the rearranged program could be r (distance 6), y (distance 2), or b (distance 4), so the first instruction should be r.
The next instruction could again be r (distance 6), y (distance 2), or b (distance 4), so the next instruction should be r.
Next, there are no more r instructions left to use; the options are y (distance 2) or b (distance 4). So, the next instruction should be b.
Now, the options are b (distance 6) or y (distance 4), so the next instruction should again be b.
Finally, the only instructions left are all y, so the last two instructions will both be y (distance 4, then distance 6).
So, the program rybryb could be rearranged into rrbbyy, giving a total distance of 32.
```

Here are a few more examples:

- The program vrvbvg could be rearranged into rvvvbg, a total distance of 33.
- The program groovyyoyo could be rearranged for a total distance of 55.
- The program roygbvroygbvroygbv could be rearranged for a total distance of 103.

Use the Elves' trick to rearrange the instructions in the program. Starting at a red waypoint, what distance would the
rearranged program cause the robot to travel?
#>

$colourDistanceMap = @{
    'r' = @{
        'r' = 6
        'o' = 1
        'y' = 2
        'g' = 3
        'b' = 4
        'v' = 5
    }
    'o' = @{
        'r' = 5
        'o' = 6
        'y' = 1
        'g' = 2
        'b' = 3
        'v' = 4
    }
    'y' = @{
        'r' = 4
        'o' = 5
        'y' = 6
        'g' = 1
        'b' = 2
        'v' = 3
    }
    'g' = @{
        'r' = 3
        'o' = 4
        'y' = 5
        'g' = 6
        'b' = 1
        'v' = 2
    }
    'b' = @{
        'r' = 2
        'o' = 3
        'y' = 4
        'g' = 5
        'b' = 6
        'v' = 1
    }
    'v' = @{
        'r' = 1
        'o' = 2
        'y' = 3
        'g' = 4
        'b' = 5
        'v' = 6
    }
}

$rawInput = Get-Content "$PSScriptRoot\input.txt" -Raw
$sortedInput = $rawInput.GetEnumerator() | Sort-Object {
    switch ($_) {
        'r' { 0 }
        'o' { 5 }
        'y' { 4 }
        'g' { 3 }
        'b' { 2 }
        'v' { 1 }
        Default {
            throw "Unknown letter: '$($_)'"
        }
    }
}

$currentColour = 'r'
$distanceMoved = 0

$sortedInput.GetEnumerator() | ForEach-Object {
    $distanceMoved += $colourDistanceMap[$currentColour][$_.ToString()]
    $currentColour = $_.ToString()
}

$distanceMoved