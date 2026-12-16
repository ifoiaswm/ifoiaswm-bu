#!/bin/bash
set -e
if command -v find >/dev/null 2>&1; then
	echo "[OK] Found 'find'."
	if (find . -mindepth 1 -maxdepth 1 -type d -not -name "bu-work" > ./ifoiaswm-bu_buildDirs.conf); then
		echo "[OK] Built dir config."
		exit 0
	else
		echo "[ERROR] Something went wrong."
		exit 1
	fi
else
	echo "[ERROR] Install 'find'."
	exit 1
fi
