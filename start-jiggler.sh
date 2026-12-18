#!/bin/sh
cd "$(dirname "$0")"
exec pwsh -NoProfile -File ./jiggler.ps1
