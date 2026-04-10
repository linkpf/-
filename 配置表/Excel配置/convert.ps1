# Convert Excel files to CSV

# Change to the script directory
Set-Location -Path $PSScriptRoot

# Path to the Python executable in the virtual environment
$pythonExe = "$PSScriptRoot\..\..\.venv\Scripts\python.exe"

# Path to the conversion script
$convertScript = "$PSScriptRoot\convert_excel.py"

# Run the conversion script
& $pythonExe $convertScript

# Pause to see output
Write-Host ""
Write-Host "Press Enter to exit..."
Read-Host