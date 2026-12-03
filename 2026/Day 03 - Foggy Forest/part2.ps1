<#
As you're finishing your analysis, one of the Elves points out that the local afforestation protocols don't actually
require that the trees be planted in a grid-aligned way. The resulting squares might be rotated!

Your job is once again to count squares, but now, you'll need to include squares at any rotation. For example, these
maps each contain one square:

#...#
.....
.....
.....
#...#

.#...
....#
.....
#....
...#.

..#..
.....
#...#
.....
..#..

....#..
.......
#......
.......
......#
.......
..#....

These maps each contain 6 squares (four small squares, a medium square, and a large square):

#..#..#
.......
.......
#..#..#
.......
.......
#..#..#

..#....
....#..
.#....#
...#...
#....#.
..#....
....#..

This map contains 5 squares:

#.###
.##.#
##.##
.#.#.
.##.#

This map contains 196 squares:

#######
#######
#######
#######
#######
#######
#######

Analyze your map again. Allowing for rotated squares, how many squares does the map contain?
#>


$rawInput = Get-Content "$PSScriptRoot\input.txt"

$map = [System.Collections.Generic.List[bool[]]]::new()

# Read into a 2D array of true/false values (indicating whether a tree is present)
$rawInput | ForEach-Object {
    $array = $_.ToCharArray() | ForEach-Object { $_ -eq '#' }
    $map.Add($array) | Out-Null
}

$rowCount = $map.Count
$colCount = $map[0].Length

# Collect tree coordinates so each pair can be considered as a possible side.
$trees = [System.Collections.Generic.List[object]]::new()
for ($y = 0; $y -lt $rowCount; $y++) {
    for ($x = 0; $x -lt $colCount; $x++) {
        if ($map[$y][$x]) {
            $trees.Add([int[]]@($x, $y))
        }
    }
}

# Store canonical corner sets because each square can be found from each of its sides.
$squares = [System.Collections.Generic.HashSet[string]]::new()
for ($i = 0; $i -lt $trees.Count - 1; $i++) {
    $a = $trees[$i]
    for ($j = $i + 1; $j -lt $trees.Count; $j++) {
        $b = $trees[$j]
        $dx = $b[0] - $a[0]
        $dy = $b[1] - $a[1]

        for ($direction = -1; $direction -le 1; $direction += 2) {
            $perpendicularX = -$dy * $direction
            $perpendicularY = $dx * $direction
            $cx = $a[0] + $perpendicularX
            $cy = $a[1] + $perpendicularY
            $dxCorner = $b[0] + $perpendicularX
            $dyCorner = $b[1] + $perpendicularY

            if (
                $cx -lt 0 -or $cx -ge $colCount -or
                $cy -lt 0 -or $cy -ge $rowCount -or
                $dxCorner -lt 0 -or $dxCorner -ge $colCount -or
                $dyCorner -lt 0 -or $dyCorner -ge $rowCount
            ) {
                continue
            }

            if (-not $map[$cy][$cx] -or -not $map[$dyCorner][$dxCorner]) {
                continue
            }

            $corners = [string[]]@(
                "$($a[0]),$($a[1])",
                "$($b[0]),$($b[1])",
                "$cx,$cy",
                "$dxCorner,$dyCorner"
            )
            [Array]::Sort($corners, [StringComparer]::Ordinal)
            $key = $corners -join '|'
            $null = $squares.Add($key)
        }
    }
}

$squares.Count