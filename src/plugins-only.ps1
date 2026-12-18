param([ValidateSet('apply','restore')][string]$Action='apply')
$ErrorActionPreference='Stop'
try {
    Write-Host '[1/3] 检查插件环境...'
    $root=Join-Path $env:USERPROFILE '.raycast-zh-plugins'
    $pkg=Get-AppxPackage Raycast.Raycast
    if(!$pkg){throw '未找到 Raycast。'}
    $node=Join-Path $pkg.InstallLocation 'Raycast/backend/node.exe'
    if(!(Test-Path -LiteralPath $node)){throw '未找到 Raycast 运行时。'}
    if($Action -eq 'apply' -and (Test-Path "$env:USERPROFILE/.raycast-zh-CN/installation.json")){throw '请先卸载旧版主程序汉化。'}
    if($Action -eq 'restore' -and !(Test-Path "$root/plugins.json")){Write-Host '没有需要恢复的插件。';exit 0}
    [IO.Directory]::CreateDirectory($root) | Out-Null
    Write-Host '[2/3] 处理插件文件...'
    $runner=Join-Path $root ('node-'+[guid]::NewGuid().ToString()+'.exe')
    Copy-Item -LiteralPath $node -Destination $runner
    try {
        if((Get-FileHash $runner).Hash -ne (Get-FileHash $node).Hash){throw '运行时校验失败。'}
        $result=& $runner (Join-Path $PSScriptRoot 'bundle/run.cjs') $Action $root
    }finally{Remove-Item -LiteralPath $runner -Force}
    if($LASTEXITCODE -ne 0){throw '处理失败，已保留备份。'}
    $data=$result | ConvertFrom-Json
    if($Action -eq 'restore'){
        if($data.conflicts.Count){throw '插件已被手动修改，已保留备份。'}
        Write-Host "[3/3] 已恢复 $($data.restored) 个文件。"
    }else{
        $names=@($data.extensions.PSObject.Properties | ForEach-Object {$_.Name})
        Write-Host "[3/3] 已汉化 $($names.Count) 个插件，跳过 $($data.skipped.Count) 个文件。"
        if($names.Count){Write-Host ($names -join '、')}
    }
}catch{Write-Host $_.Exception.Message -ForegroundColor Red;exit 1}
