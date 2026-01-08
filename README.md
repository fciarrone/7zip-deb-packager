# 7-Zip .deb Packager for Linux (x86_64)

This project provides an automated pipeline to track, build, and package the latest official **7-Zip for Linux** into a Debian (`.deb`) format. It ensures that you always have access to the latest version of `7zz` with a convenient `7z` alias.

## 🚀 How It Works

The project uses a two-stage automation flow:

1.  **Auto Check (`auto_check.yml`)**: A daily job scrapes the [official 7-Zip site](https://www.7-zip.org/download.html). If a new version is detected, it creates a new Git Tag (e.g., `v25.01`).
2.  **Release Pipeline (`release.yml`)**: Triggered by the new tag, this workflow runs the build script, generates the `.deb` package, creates a SHA256 checksum, and publishes a GitHub Release.

## 📦 Features

* **Architecture**: Optimized for `x86_64` (standard Intel/AMD 64-bit).
* **Alias Included**: Automatically creates a symbolic link so you can use the `7z` command instead of the standalone `7zz`.
* **Integrity**: Every release includes a `.sha256` file to verify the installer.
* **Standardized**: Built using `dpkg-deb` following Debian packaging standards.

## 🛠️ Installation

1.  Go to the [Latest Release](https://github.com/fciarrone/7zip-deb-packager/releases/latest) page.
2.  Download the `.deb` file.
3.  Install it using `dpkg`:

```bash
sudo dpkg -i 7zip-linux_*.deb