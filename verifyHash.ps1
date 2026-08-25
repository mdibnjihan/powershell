Write-Output "This script will only load the verifyHash function."
Write-OUtput "Type verifyHash into terminal to use the function."
function verifyHash {
$input = Read-Host "Enter expected hash"
$path = Read-Host "Enter file location"
$algorithm = Read-Host "Enter algorithm"
$hash = (Get-FileHash $path -Algorithm $algorithm).Hash
	# Debug
	Write-Output "Input hash: $input"
	Write-Output "File hash: $hash"
if ($hash -eq $input) {
	Write-Output "Success: File Matched."
} else {
	Write-Output "Security Error: Hash mismatch"
}
}