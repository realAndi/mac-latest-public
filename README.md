# mac-latest

Download the latest macOS installer (`InstallAssistant.pkg`) directly from Apple's CDN in one line.

## Usage

```sh
curl -sL https://raw.githubusercontent.com/realAndi/mac-latest-public/main/mac-latest.sh | sh
```

This will:
1. Query Apple's public software update catalog
2. Find the newest macOS version available
3. Download `InstallAssistant.pkg` (~13-17 GB) to your current directory

## What it finds

The script parses Apple's [sucatalog](https://swscan.apple.com/content/catalogs/others/index-15-14-13-12-10.16-10.15-10.14-10.13-10.12-10.11-10.10-10.9-mountainlion-lion-snowleopard-leopard.merged-1.sucatalog) to discover all available `InstallAssistant.pkg` entries, picks the highest version, and downloads it.

No dependencies beyond stock macOS tools (`curl`, `grep`, `sed`, `sort`).

## URL shortener

Point any URL shortener at the raw GitHub URL above to make the one-liner even shorter:

```sh
curl -sL your.short/url | sh
```
