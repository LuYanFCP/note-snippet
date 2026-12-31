#!/bin/sh
# POSIX sh on purpose — Cloudflare Pages invokes this with `sh ./build.sh`,
# the bash shebang is ignored, so no `pipefail`, no `[[ ... ]]`.

set -eu

# Install uv only if missing (most CI images already have it pre-installed)
if ! command -v uv >/dev/null 2>&1; then
  curl -LsSf https://astral.sh/uv/install.sh | sh
  PATH="${HOME}/.local/bin:${PATH}"
  export PATH
fi

# Forward GITHUB_TOKEN to the fetcher when present (CI auto-injects it).
# Locally you can `export GITHUB_TOKEN=...` or skip it for public repos.
if [ -n "${GITHUB_TOKEN:-}" ]; then
  uv run fetch_github_content.py --token "${GITHUB_TOKEN}"
else
  uv run fetch_github_content.py
fi

# 分享卡片（og:image）上的字体。CJK 字体较大，不进仓库，构建时现下；
# 钉在 release tag 上，免得上游改动悄悄换了字形。
# 衬线标题是主体：下载失败不致命，layouts/partials/og-image.html 找不到它就退回无图的小卡片。
# 辅助字体和引言斜体缺失时，模板会改用衬线字体。
mkdir -p assets/fonts
download_og_font() {
  dest="$1"
  url="$2"
  if [ ! -f "${dest}" ]; then
    curl -fsSL -o "${dest}" "${url}" \
      || { echo "warning: 下载 ${dest} 失败" >&2; rm -f "${dest}"; }
  fi
}
download_og_font assets/fonts/og-serif.otf \
  https://github.com/notofonts/noto-cjk/raw/Serif2.003/Serif/SubsetOTF/SC/NotoSerifSC-Bold.otf
download_og_font assets/fonts/og-sans.otf \
  https://github.com/notofonts/noto-cjk/raw/Sans2.004/Sans/SubsetOTF/SC/NotoSansSC-Regular.otf
download_og_font assets/fonts/og-italic.otf \
  https://github.com/adobe-fonts/source-serif/raw/3.001R/OTF/SourceSerifPro-It.otf

# Hugo build (minified for production)
hugo --minify
