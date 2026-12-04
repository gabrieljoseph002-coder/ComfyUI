#requires -Version 5
$ErrorActionPreference = "Stop"

$pair = & orca pair --address 192.168.1.157 --json 2>$null
if ($LASTEXITCODE -ne 0) {
    throw "Unable to obtain a pairing offer from the existing Ghost Orca server"
}

try {
    $pairResult = $pair | ConvertFrom-Json
    $pairingCode = $pairResult.result.pairingUrl
} catch {
    throw "Ghost pairing output was not valid JSON"
}
if ([string]::IsNullOrWhiteSpace($pairingCode)) {
    throw "Ghost pairing output did not contain a pairingUrl"
}

$result = @{
    schemaVersion = 1
    pairingCode = $pairingCode
    projectRoot = "O:/Data/WORKSPACE/repos/ComfyUI"
}
$result | ConvertTo-Json -Compress -Depth 6
