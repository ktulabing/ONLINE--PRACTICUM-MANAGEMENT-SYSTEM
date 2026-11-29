#!/usr/bin/env python3
"""Hostinger-safe zips: files only, forward slashes, no wrapping folder, no empty dirs."""
from __future__ import annotations

import os
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT_DIR = ROOT.parent

EXCLUDE_DIRS = {
    ".git",
    ".idea",
    ".vscode",
    ".cursor",
    "node_modules",
    "tests",
    "agent-transcripts",
    "vendor",  # separate zip
}
EXCLUDE_FILES = {
    ".env",
    "hostinger.deploy.json",
    "hostinger.deploy.json.example",
    "hostinger-deploy.ps1",
    "deploy.ps1",
    "deploy.bat",
    "deploy-zip.bat",
    "deploy-mailer.bat",
    "deploy-vendor.bat",
    "setup-hostinger.bat",
    "setup-hostinger.ps1",
    "build-mailer-zip.ps1",
    "build-vendor-zip.ps1",
    "upload.ps1",
    "HOSTINGER_DEPLOY.md",
    "QUICK_START.md",
    "README.md",
    "config/database.production.php",
}
EXCLUDE_SUFFIXES = (".zip",)
EXCLUDE_PREFIXES = ("debug-", "tmp_")


def is_excluded(rel: str, for_vendor: bool = False) -> bool:
    parts = rel.split("/")
    if for_vendor:
        if parts[0] != "vendor":
            return True
        return False

    if parts[0] in EXCLUDE_DIRS:
        return True
    name = parts[-1]
    if name in EXCLUDE_FILES or rel in EXCLUDE_FILES:
        return True
    if name.endswith(EXCLUDE_SUFFIXES):
        return True
    if name.startswith(EXCLUDE_PREFIXES):
        return True
    if rel.startswith("uploads/") and name not in (".htaccess", ".gitkeep"):
        return True
    return False


def write_zip(out: Path, files: list[tuple[str, Path]]) -> None:
    if out.exists():
        out.unlink()
    with zipfile.ZipFile(
        out,
        mode="w",
        compression=zipfile.ZIP_DEFLATED,
        compresslevel=6,
        allowZip64=False,
    ) as zf:
        for arcname, full in files:
            # Hostinger-safe: forward slashes only, files only (no empty dir entries)
            zf.write(full, arcname.replace("\\", "/"))


def collect_app() -> list[tuple[str, Path]]:
    items: list[tuple[str, Path]] = []
    for dirpath, dirnames, filenames in os.walk(ROOT):
        rel_dir = Path(dirpath).relative_to(ROOT).as_posix()
        top = rel_dir.split("/", 1)[0] if rel_dir != "." else ""
        if top in EXCLUDE_DIRS:
            dirnames[:] = []
            continue
        # prune excluded dirs in-place
        dirnames[:] = [d for d in dirnames if d not in EXCLUDE_DIRS]
        for name in filenames:
            full = Path(dirpath) / name
            rel = full.relative_to(ROOT).as_posix()
            if is_excluded(rel):
                continue
            items.append((rel, full))
    items.sort(key=lambda x: x[0])
    return items


def collect_vendor() -> list[tuple[str, Path]]:
    vendor = ROOT / "vendor"
    items: list[tuple[str, Path]] = []
    for dirpath, _, filenames in os.walk(vendor):
        for name in filenames:
            full = Path(dirpath) / name
            rel = full.relative_to(ROOT).as_posix()
            items.append((rel, full))
    items.sort(key=lambda x: x[0])
    return items


def main() -> None:
    app_files = collect_app()
    vendor_files = collect_vendor()

    app_zip = OUT_DIR / "1-APP-extract-sa-public_html.zip"
    vendor_zip = OUT_DIR / "2-VENDOR-extract-sa-public_html.zip"

    print(f"App files: {len(app_files)}")
    write_zip(app_zip, app_files)
    print(f"Created {app_zip} ({app_zip.stat().st_size / 1048576:.2f} MB)")

    print(f"Vendor files: {len(vendor_files)}")
    write_zip(vendor_zip, vendor_files)
    print(f"Created {vendor_zip} ({vendor_zip.stat().st_size / 1048576:.2f} MB)")

    # Self-check
    with zipfile.ZipFile(app_zip) as zf:
        names = zf.namelist()
        assert "index.php" in names, "missing index.php"
        assert "assets/css/style.css" in names, "missing css"
        assert not any(n.startswith("amaccmanagementsystem/") for n in names)
        assert not any(n.startswith("vendor/") for n in names)
        assert not any("\\" in n for n in names)
        print(f"APP OK — first entries: {names[:5]}")

    with zipfile.ZipFile(vendor_zip) as zf:
        names = zf.namelist()
        assert "vendor/autoload.php" in names
        assert not any("\\" in n for n in names)
        print(f"VENDOR OK — sample: {[n for n in names if n.endswith('PHPMailer.php')][:2]}")

    # Remove broken mega zip if present
    for junk in (
        OUT_DIR / "EXTRACT_IN_PUBLIC_HTML.zip",
        OUT_DIR / "amaccmanagementsystem.zip",
    ):
        if junk.exists():
            junk.unlink()
            print(f"Removed old: {junk.name}")


if __name__ == "__main__":
    main()
