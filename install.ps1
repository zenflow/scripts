$bin = Join-Path $PSScriptRoot 'bin'
$path = [Environment]::GetEnvironmentVariable('Path', 'User')

if (($path -split ';') -contains $bin) {
    "$bin is already on PATH."
} else {
    [Environment]::SetEnvironmentVariable('Path', "$path;$bin", 'User')
    "Added $bin to PATH. Open a new terminal to use it."
}
