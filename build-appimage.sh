#!/usr/bin/env bash
set -Eeuo pipefail

# Constrói um AppImage x86_64 a partir do pacote Linux oficial do Ventoy.
# Uso: ./build-appimage.sh [VERSAO] [SHA256_DO_TAR_GZ] [DIRETORIO_DE_SAIDA]
VERSION="${1:-1.1.18}"
EXPECTED_SHA256="${2:-d86ff9de63d94c8b8f1f6b14d23c55af4b88e8207bf2893890892a6a97b1ad54}"
OUTPUT_DIR="${3:-.}"
RUNTIME_SHA256="617aa77314d57c8b8e4fae9c3f0b35af7b30d5529cb69e98f64f92510ed98a46"
RUNTIME_URL="https://github.com/AppImage/type2-runtime/releases/download/continuous/runtime-x86_64"
SOURCE_URL="https://github.com/ventoy/Ventoy/releases/download/v${VERSION}/ventoy-${VERSION}-linux.tar.gz"

for tool in curl tar sha256sum mksquashfs file; do
    command -v "$tool" >/dev/null || { echo "Erro: dependência ausente: $tool" >&2; exit 1; }
done
[[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Erro: versão inválida: $VERSION" >&2; exit 2; }
[[ "$EXPECTED_SHA256" =~ ^[a-fA-F0-9]{64}$ ]] || { echo "Erro: informe o SHA-256 oficial do pacote Linux." >&2; exit 2; }

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_DIR="$(mkdir -p -- "$OUTPUT_DIR" && cd -- "$OUTPUT_DIR" && pwd)"
WORK_DIR="$(mktemp -d)"
trap 'rm -rf -- "$WORK_DIR"' EXIT
ARCHIVE="$WORK_DIR/ventoy-${VERSION}-linux.tar.gz"
RUNTIME="$WORK_DIR/runtime-x86_64"
APPDIR="$WORK_DIR/Ventoy.AppDir"
OUT="$OUTPUT_DIR/Ventoy-${VERSION}-x86_64.AppImage"

printf 'Baixando Ventoy %s do repositório oficial...\n' "$VERSION"
curl --fail --location --retry 3 --output "$ARCHIVE" "$SOURCE_URL"
printf '%s  %s\n' "$EXPECTED_SHA256" "$ARCHIVE" | sha256sum --check --status || {
    echo "Erro: SHA-256 do pacote oficial não confere; nenhum AppImage foi criado." >&2
    exit 1
}

printf 'Baixando runtime x86_64 do AppImage...\n'
curl --fail --location --retry 3 --output "$RUNTIME" "$RUNTIME_URL"
printf '%s  %s\n' "$RUNTIME_SHA256" "$RUNTIME" | sha256sum --check --status || {
    echo "Erro: SHA-256 do runtime AppImage não confere." >&2
    exit 1
}

mkdir -p "$APPDIR/usr/bin"
# O tarball oficial grava caminhos no formato ./ventoy-VERSION/...
tar -xzf "$ARCHIVE" --strip-components=2 -C "$APPDIR/usr/bin"
printf '%s\n' "$VERSION" > "$APPDIR/usr/bin/appimage-version"
install -m 0644 "$SCRIPT_DIR/ventoy.desktop" "$APPDIR/ventoy.desktop"
install -m 0644 "$APPDIR/usr/bin/WebUI/static/img/VentoyLogo.png" "$APPDIR/ventoy.png"
install -m 0755 "$SCRIPT_DIR/AppRun.script" "$APPDIR/AppRun"

# Cada bloco do AppImage é montado por um usuário local; os utilitários Ventoy
# precisam de privilégios elevados para acessar e alterar dispositivos de bloco.
# mksquashfs cria o sistema de arquivos e o runtime oficial fornece o formato Type 2.
mksquashfs "$APPDIR" "$WORK_DIR/appimage.squashfs" \
    -noappend -all-root -no-xattrs -comp zstd -b 1M -processors 1 >/dev/null
cat "$RUNTIME" "$WORK_DIR/appimage.squashfs" > "$OUT"
chmod 0755 "$OUT"

if ! file "$OUT" | grep -q 'ELF 64-bit.*x86-64'; then
    rm -f "$OUT"
    echo "Erro: o arquivo final não foi identificado como AppImage x86_64." >&2
    exit 1
fi
printf '%s  %s\n' "$(sha256sum "$OUT" | cut -d' ' -f1)" "$(basename "$OUT")" > "$OUTPUT_DIR/SHA256SUMS"
printf 'AppImage pronto: %s\n' "$OUT"
printf 'SHA-256: %s\n' "$(sha256sum "$OUT" | cut -d' ' -f1)"
