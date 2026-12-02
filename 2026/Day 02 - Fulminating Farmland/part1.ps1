<#
You ride the train to its first stop: a large farm surrounded by fields. The Elves explain that you're not actually here

for anything the farm grows; apparently, this farm also collects thunder from passing storms. This explains the
surprisingly rumbly crates being loaded onto the train.

In an attempt to distance yourself from the noise, you take a walk and explore some of the farm. After a few minutes,
you come across some Elves tinkering with an interesting-looking robot.

From a brief conversation, you learn that the robot's job is to follow a long series of colorful waypoints,
automatically watering, fertilizing, and weeding as it travels. The Elves are trying to figure out how far the robot's
current program will take it.

The waypoints appear in a repeating pattern of six colors: red (r), orange (o), yellow (y), green (g), blue (b), and
violet (v). The robot starts at a red waypoint. So, the first few waypoints look like this:

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv...

The robot has a program (your puzzle input) which tells it which color of waypoint to go to next. The robot always goes
to the very next waypoint of the indicated color. So, if the robot were at a red waypoint, an instruction of o would
cause it to travel a distance of 1 (to the waypoint directly in front of it), while an instruction of r would cause it
to travel a distance of 6 before it found the next red waypoint.

For example, using ^ to mark the robot's current position, suppose the robot had a program of obbvb:

```
roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
^ initial robot position

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
 ^ robot travels distance 1 to next orange waypoint

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
    ^ robot travels distance 3 to next blue waypoint

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
          ^ robot travels distance 6 to next blue waypoint

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
           ^ robot travels distance 1 to next violet waypoint

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
                ^ robot travels distance 5 to next blue waypoint
After these instructions, the robot has traveled a total distance of 16.
```

Here are a few more examples:

- A robot with program roygbv would travel a total distance of 11.
- A robot with program vbgyor would travel a total distance of 30.
- A robot with program vvvvvv would travel a total distance of 35.

However, the robot's actual program is much longer. Starting at a red waypoint, what distance would the program cause
the robot to travel?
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

$currentColour = 'r'
$distanceMoved = 0

$rawInput.GetEnumerator() | ForEach-Object {
    $distanceMoved += $colourDistanceMap[$currentColour][$_.ToString()]
    $currentColour = $_.ToString()
}

$distanceMoved