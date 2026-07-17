#!/usr/bin/env bash
# Đưa site policy lên GitHub Pages. Chạy SAU khi đã `gh auth login`.
set -e
export PATH="/opt/homebrew/bin:$PATH"
REPO="meo-on-thi-gplx"
USER="$(gh api user --jq '.login')"
cd "$(dirname "$0")"

echo "→ Tạo repo public $USER/$REPO (nếu chưa có) và đẩy code..."
if gh repo view "$USER/$REPO" >/dev/null 2>&1; then
  git remote remove origin 2>/dev/null || true
  git remote add origin "git@github.com:$USER/$REPO.git"
  git push -u origin main --force
else
  gh repo create "$REPO" --public --source=. --remote=origin --push \
    --description "Trang chính sách & hỗ trợ ứng dụng Mẹo Ôn Thi GPLX Ô Tô (CSN Team)"
fi

echo "→ Bật GitHub Pages (nhánh main, thư mục gốc)..."
gh api -X POST "repos/$USER/$REPO/pages" -f "source[branch]=main" -f "source[path]=/" \
  >/dev/null 2>&1 || gh api -X PUT "repos/$USER/$REPO/pages" -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1 || true

BASE="https://$USER.github.io/$REPO"
echo ""
echo "✓ Xong. Các URL (Pages build ~1-2 phút):"
echo "  Chính sách bảo mật : $BASE/chinh-sach-bao-mat.html"
echo "  Hỗ trợ            : $BASE/ho-tro.html"
echo "  Điều khoản        : $BASE/dieu-khoan.html"
echo "  Giới thiệu        : $BASE/"
