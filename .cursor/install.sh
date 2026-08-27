#!/usr/bin/env bash
set -euo pipefail

# NOTE ON PLATFORM SUPPORT
# ------------------------
# This repository is a WPF desktop application targeting .NET Framework 4.5
# (WinExe) backed by SQL Server. That is a Windows-only stack: WPF has no
# implementation on Linux and the .NET Framework 4.5 reference assemblies are
# not available here, so the GUI application itself cannot be built or run on
# this Linux Cloud Agent VM.
#
# This install step provisions the modern .NET SDK so that a Cloud Agent can
# still edit, analyze, and compile/run the repository's portable (non-WPF) C#
# code on Linux. Building or running the full WPF app requires Windows with
# Visual Studio / the .NET Framework 4.5 targeting pack.

if command -v dotnet >/dev/null 2>&1; then
  echo "dotnet already installed: $(dotnet --version)"
  exit 0
fi

sudo apt-get update -y
sudo apt-get install -y dotnet-sdk-8.0

echo "Installed .NET SDK: $(dotnet --version)"
