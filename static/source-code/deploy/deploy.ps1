$ErrorActionPreference = "Stop"
if (-not $env:BUCKET) { throw "Cần đặt `$env:BUCKET" }
if (-not $env:DISTRIBUTION_ID) { throw "Cần đặt `$env:DISTRIBUTION_ID" }
$Region = if ($env:REGION) { $env:REGION } else { "ap-northeast-1" }

aws sts get-caller-identity --query Arn --output text

Push-Location frontend
npm ci
npx tsc --noEmit
npm run build
Pop-Location

aws s3 sync frontend/dist/assets "s3://$($env:BUCKET)/assets" --region $Region --cache-control "public,max-age=31536000,immutable"
aws s3 sync frontend/dist "s3://$($env:BUCKET)" --region $Region --exclude "assets/*" --cache-control "no-cache" --delete
aws cloudfront create-invalidation --distribution-id $env:DISTRIBUTION_ID --paths "/index.html" "/worklets/*" "/"
Write-Host "Xong."
