param(
    [string]$inputFile,
    [string]$outputFile,
    [string]$wordsPerFile
)

$lines = Get-Content -Path $inputFile -Encoding UTF8
$result = @()

foreach($line in $lines) {
    $line = $line -replace '\s*\([^)]+\)', ''
    $line = $line -replace [char]0x2022, ''
    $line = $line.Trim()
    if($line -ne '') {
        $result += $line
    }
}

if([string]::IsNullOrEmpty($wordsPerFile)) {
    $result -join ', ' | Set-Content -Path $outputFile -Encoding UTF8
    Write-Output "Done! Cleaned output saved to: $outputFile"
} else {
    $batchSize = [int]$wordsPerFile
    $count = 0
    $fileNum = 1
    $currentBatch = @()
    
    foreach($word in $result) {
        $currentBatch += $word
        $count++
        
        if($count -ge $batchSize) {
            $outputPath = $outputFile.Replace('.txt', "_$fileNum.txt")
            $currentBatch -join ', ' | Set-Content -Path $outputPath -Encoding UTF8
            Write-Output "Saved $count words to: $outputPath"
            $count = 0
            $fileNum++
            $currentBatch = @()
        }
    }
    
    if($currentBatch.Count -gt 0) {
        $outputPath = $outputFile.Replace('.txt', "_$fileNum.txt")
        $currentBatch -join ', ' | Set-Content -Path $outputPath -Encoding UTF8
        Write-Output "Saved $($currentBatch.Count) words to: $outputPath"
    }
    
    Write-Output "Done! Total files created: $($fileNum - 1)"
}