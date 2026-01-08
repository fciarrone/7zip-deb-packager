#!/bin/bash

# =================================================================
# 7-Zip .deb Package Builder for Linux (amd64 / x86_64)
# =================================================================

# 1. Configuration
# Version from 1st argument or default
VERSION="${1:-25.01}"

# Architecture Naming
DEB_ARCH="amd64"      # Standard for Debian/Ubuntu 64-bit
SOURCE_ARCH="x64"     # Standard used in 7-Zip filenames

# Clean version for URL (25.01 -> 2501)
URL_VER=$(echo "$VERSION" | tr -d '.')

PACKAGE_NAME="7zip-linux"
DEB_NAME="${PACKAGE_NAME}_${VERSION}_${DEB_ARCH}.deb"
WORKING_DIR="7zip_build_workspace"

echo "----------------------------------------------------------"
echo "Building Package: $DEB_NAME"
echo "Target Arch:      $DEB_ARCH (x86_64)"
echo "Target Version:   $VERSION"
echo "----------------------------------------------------------"

# 2. Clean up
rm -rf "$WORKING_DIR"
rm -f "$DEB_NAME"

# 3. Create structure
mkdir -p "$WORKING_DIR/pkg/DEBIAN"
mkdir -p "$WORKING_DIR/pkg/usr/bin"

cd "$WORKING_DIR" || exit 1

# 4. Download Official Binary (Explicitly x64)
echo "-> Downloading 7-Zip ${SOURCE_ARCH} v$VERSION..."
WGET_URL="https://www.7-zip.org/a/7z${URL_VER}-linux-${SOURCE_ARCH}.tar.xz"

if ! wget -q "$WGET_URL" -O 7zip.tar.xz; then
    echo "ERROR: Failed to download from $WGET_URL"
    exit 1
fi

# 5. Extract
echo "-> Extracting ${SOURCE_ARCH} binaries..."
tar -xf 7zip.tar.xz -C pkg/usr/bin/

# 6. Symlink
echo "-> Creating '7z' symlink for x86_64 binary..."
ln -s 7zz pkg/usr/bin/7z

# 7. Control File (Using Debian Architecture naming)
echo "-> Generating DEBIAN/control file for ${DEB_ARCH}..."
cat <<EOF > pkg/DEBIAN/control
Package: $PACKAGE_NAME
Version: $VERSION
Section: utils
Priority: optional
Architecture: $DEB_ARCH
Maintainer: GitHub Actions <noreply@github.com>
Description: 7-Zip file archiver (7zz) for x86_64
 7-Zip is a file archiver with a high compression ratio.
 This package contains the standalone 64-bit Linux binary (7zz)
 compiled for x86_64 (amd64) architecture.
EOF

# 8. Permissions
chmod -R 755 pkg/usr/bin
chmod 755 pkg/DEBIAN
chmod 644 pkg/DEBIAN/control

# 9. Build
echo "-> Building $DEB_ARCH .deb package..."
dpkg-deb --build pkg "$DEB_NAME"

# 10. Finalize
mv "$DEB_NAME" ../
cd ..
rm -rf "$WORKING_DIR"

echo "----------------------------------------------------------"
echo "SUCCESS: $DEB_NAME (Architecture: $DEB_ARCH) is ready."
echo "----------------------------------------------------------"