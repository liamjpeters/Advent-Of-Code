<#
The train comes to a stop in a large, misty forest. The Elves are here for petrichor, and they need the highest quality
petrichor possible. The best petrichor comes from natural forests, but the Elves are having trouble remembering whether
this part of the forest is natural or artificial.

The local afforestation protocols call for trees in artificial forests to be somewhat evenly spaced, causing them to
sometimes appear in predictable arrangements. Even if the forest has been left unattended for a while, these predictable
arrangements can sometimes still be detected.

That's where you come in. The Elves hand you a map of all of the trees in the area (your puzzle input).

The map is a grid where each position either contains a tree (#) or just ground (.). Your job is to count the number of
times that four trees occur exactly at the four corners of a grid-aligned square.

For example, each of these small maps contains one square:

#...#
.....
.....
.....
#...#

.#..#
.....
.....
.#..#

.....
.....
.....
.##..
.##..
.....

#.###
.##.#
##.##
.#.#.
.##.#

These maps each contain two squares:

#..#
.##.
.##.
#..#

#...#
.....
..#.#
.....
#.#.#

#...#..
.......
..#...#
.......
#...#..
.......
..#...#

.##..
.##.#
.....
#.##.
..##.

This map contains 5 squares (four small and one large):

#.#.#
.....
#.#.#
.....
#.#.#
This map contains 30 squares:

#####
#####
#####
#####
#####

Analyze your map of all the trees in the area. How many squares does the map contain?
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

# For each square, consider all possible valid side lengths and check if the corners are within
# the grid and also a tree.
$squareCount = 0
for ($y = 0; $y -lt $rowCount - 1; $y++) {
    for ($x = 0; $x -lt $colCount - 1; $x++) {
        
        if (-not $map[$x][$y]) {
            continue
        }

        # Possible widths is the column count - current x.
        $possibleWidths = $colCount - $x
        # Possible heights is the row count - current y
        $possibleHeights = $rowCount - $y

        $possibleSideLengths = [Math]::Min($possibleWidths, $possibleHeights)
        for ($i = 1; $i -lt $possibleSideLengths; $i++) {
            try {
                if (
                    $map[$x][$y] -and
                    $map[$x+$i][$y] -and
                    $map[$x][$y+$i] -and
                    $map[$x+$i][$y+$i]
                ) {
                    $squareCount += 1
                }
            } catch {
                Write-Host "Oops checking ($x,$y)"
            }
        }

    }
}

$squareCount