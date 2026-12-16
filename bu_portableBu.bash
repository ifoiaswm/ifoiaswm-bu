#!/bin/bash
set -e
if command -v zip >/dev/null 2>&1; then
	echo "[OK] Found zip on device."
	if [ -f "$HOME/bu_portable.zip" ]; then
		echo "[OK] Can make zip."
		if zip -r -9 "$HOME/bu_portable.zip" "."; then
			echo "[OK] Made portable copy. See your home folder '$HOME'."
			exit 0
		else
			echo "[ERROR] Did not make portable copy."
			exit 1
		fi
	else
		echo "[ERROR] Output file already exists. Take a look at '$HOME'."
		exit 1
	fi
else
	echo "[ERROR] Install zip to make portable copy of local ifoiaswm-bu."
	exit 1
fi
