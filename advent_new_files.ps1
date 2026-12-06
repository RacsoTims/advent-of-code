# Create the necessary files for a given year of 'Advent of Code' programming puzzles

param (
    [string]$year,
    [int]$days    
)

$parentPath = "C:\Users\oscar\my_stuff\advent_of_code\"
$path = $parentPath + $year

if (-not (Test-Path -Path $path)) {
    New-Item -Path $path -ItemType Directory
}

$existingFileCount = (Get-ChildItem -Path "$path\*input.txt" | Measure-Object).Count

for ($day=$existingFileCount+1; $day -le $days; $day++){
    $part1 = "day{0}.py" -f $day
    $part2 = "day{0}_part2.py" -f $day
    $puzzle_input = "day{0}_input.txt" -f $day
    $example = "day{0}_example.txt" -f $day
    
    $inputPart1 = Get-Content -Path "$parentPath\part1_default.txt" -Raw
    $inputPart2 = Get-Content -Path "$parentPath\part2_default.txt" -Raw
    
    Set-Content -Path "$path\$part1" -Value $inputPart1
    Set-Content -Path "$path\$part2" -Value $inputPart2
    New-Item -Path "$path\$puzzle_input" -ItemType File
    New-Item -Path "$path\$example" -ItemType File
}
