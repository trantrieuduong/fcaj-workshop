#!/usr/bin/env bash
# Build + đưa frontend lên S3 + làm mới CloudFront.
# Chạy trong Git Bash / WSL / macOS / Linux / CloudShell.
# Cách dùng:
#   BUCKET=ten-bucket-web DISTRIBUTION_ID=E123ABC ./deploy/deploy.sh
set -euo pipefail

: "${BUCKET:?Cần đặt BUCKET (tên bucket S3 Web UI, ví dụ xxx-speakapp)}"
: "${DISTRIBUTION_ID:?Cần đặt DISTRIBUTION_ID (ID CloudFront, dạng E1ABCDEF...)}"
REGION="${REGION:-ap-northeast-1}"
FRONTEND_DIR="${FRONTEND_DIR:-frontend}"

echo "==> Kiểm tra AWS identity"
aws sts get-caller-identity --query Arn --output text

echo "==> Build"
pushd "$FRONTEND_DIR" >/dev/null
npm ci
npx tsc --noEmit
npm run build
popd >/dev/null

DIST="$FRONTEND_DIR/dist"
[ -f "$DIST/index.html" ] || { echo "Không thấy $DIST/index.html"; exit 1; }

echo "==> Upload assets (file có hash trong tên, cache 1 năm)"
aws s3 sync "$DIST/assets" "s3://$BUCKET/assets" \
  --region "$REGION" \
  --cache-control "public,max-age=31536000,immutable"

echo "==> Upload phần còn lại (index.html, worklets, favicon...; không cache lâu)"
aws s3 sync "$DIST" "s3://$BUCKET" \
  --region "$REGION" \
  --exclude "assets/*" \
  --cache-control "no-cache" \
  --delete

echo "==> Làm mới CloudFront"
aws cloudfront create-invalidation \
  --distribution-id "$DISTRIBUTION_ID" \
  --paths "/index.html" "/worklets/*" "/" \
  --query 'Invalidation.Id' --output text

echo "Xong. Mở https://<domain CloudFront>/ (có thể mất ~1 phút để cập nhật)."
