#!/bin/bash
echo "ifoiaswm-bu © ifoiaswm 2026"
echo "(Not affiliated with other products)"
echo "[SUPPORT ME] I develop this tool in my free time. I have an average of 10 minutes of free time every weekend and I work very hard every day. Really. Please support this project by following on GitHub. Thank you."
echo
echo "      ▓▓▓▓▓▓▓▓▓▓▓ ▓▓▓▓▓▓▓▓▓▓▓                     "
echo "  ▓▓▓▓█████▓▓        ▓▓▓████▓▓▓▓                  "
echo " ▓▓███████▓▓▓         ▓▓███████▓▓▓                "
echo " ▓▓██████▓▓▓           ▓▓██████▓▓▓                "
echo " ▓▓██████▓▓            ▓▓▓█████▓▓           ██    "
echo " ▓▓▓█████▓▓▓          ▓▓▓██████▓▓         ██      "
echo "  ▓▓███████▓▓        ▓▓▓██████▓▓         ██       "
echo "   ▓▓███████▓▓▓▓   ▓▓▓███████▓▓        █░█        "
echo "█▓▓▓▓▓▓█████▓▓▓▓▓▓▓▓▓▓▓██████▓█▓▓█   █░░█         "
echo "█▓▓▓▓▓▓▓█▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓█▓▓▓▓█░░▓██▒░░█          "
echo "█▓▓████████████████████████████▓█░░░░░█           "
echo "█▓▓█▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▓▓▓░░░░░░██         "
echo "█▓▓█▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▓▓█░░▒███▒░▒█       "
echo "█▓▓█▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▓█░░██▒▒▓  ██▓██    "
echo "█▓▓█▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▓░██  ███      ███  "
echo "█▓▓█▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒██▓█ █▓█            "
echo "█▓▓█▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒█▓▓▓██▓█             "
echo "█▓▓▓▓▓▓▓▓▓▓▓▒   ░▒▒░  ░▒▓▓▓▓▓▓▓█▒███              "
echo "█▓▓▓▓▓▓▓▓▓▓▒░░▒░░  ░▒▒ ▒▓▓▓▓▓▓██▒▒▒▓█             "
echo "█▓▓▓▓▓▓▓▓▓▓▒░░░░░░░░▒▒▒▓▓▓▓▓▓▓█▒▒▒▒█              "
echo "█▓▓▓▓▓▓█████▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓█▒▒▒▒█               "
echo "█▓▓▓▓▓▓▓█ ░░  ▓░█▒▒████▓▓▓▓▓█▒▒▒▒█                "
echo "█▓▓▓▓▓▓▓▓▓█░ █  █  ▒▓  ███▓▓▒▒▒▒██                "
echo "█▓▓▓▓▓▓▓▓▓▓▓▓▓████████▓▓▓▓▓█▒▒▒▒▓█                "
echo "█▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓█▒▒▒▒█▓█                "
echo "██████████████████████████████████                "
echo
if [ -n "$BASH_VERSION" ]; then
	echo "[OK] This is a supported Shell. You are using bash."
	if [[ "$OSTYPE" == "linux-gnu"* ]]; then
		echo "[OK] You are running Linux."
		if command -v zip >/dev/null 2>&1; then
			echo "[OK] Found zip on your device."
			if command -v unzip >/dev/null 2>&1; then
				echo "[OK] Found unzip on your device."
				if [ "$EUID" -eq 0 ]; then
					echo "[OK] This tool will work in root mode. However, it is strongly NOT recommended. You may risk you data. If you see this message but did not run as root or do not even understand this whole text, press Ctrl+C and get help. If you are REALLY sure about this, press ENTER 10 times in a row to confirm it."
					for i in {1..10}; do
						echo "PRESS ENTER TO CONTINUE ($i/10)"
						if ! IFS= read -r bu_safetyEnter; then
							echo "[ERROR] Input unavailable."
							exit 1
						fi
						if [[ -n "$bu_safetyEnter" ]]; then
							echo "[ERROR] Cancelled. Do not run with root privileges, only if needed."
							exit 1
						fi
					done
				fi
				bu_pwd="$PWD"
				if [ -f "./bu.sb3" ]; then
					if [ -d "./bu-work" ]; then
						echo "[OK] Workdir exists."
						if [ -z "$(ls -A ./bu-work)" ]; then
							echo "[OK] Workdir is empty."
							if mkdir "./bu-work/output"; then
								echo "[OK] Created output directory."
								if mkdir "./bu-work/project"; then
									echo "[OK] Created project directory."
									if unzip "./bu.sb3" -d "./bu-work/project"; then
										echo "[OK] Extracted assets of project."
										if [ -f "./ifoiaswm-bu_buildDirs.conf" ]; then
											echo "[OK] Found config for included dirs."
											while IFS= read -r line_1  || [ -n "$line_1" ]; do
												if [[ "$line_1" != /* && ! "$line_1" =~ (^|/)\.\.(/|$) ]]; then
													if [ -d "$line_1" ]; then
														if cp -r "$line_1" "./bu-work/output"; then
															echo "[OK] Copied '$line_1'."
															if [ -f "./bu-work/output/$line_1/ifoiaswm-bu/ifoiaswm-bu_assetPath.conf" ]; then
																IFS= read -r bu_assetPath < "./bu-work/output/$line_1/ifoiaswm-bu/ifoiaswm-bu_assetPath.conf"
																if [[ "$bu_assetPath" != /* && ! "$bu_assetPath" =~ (^|/)\.\.(/|$) ]]; then
																	if [ -d "./bu-work/output/$line_1/ifoiaswm-bu/$bu_assetPath" ]; then
																		if [ -z "$(ls -A "./bu-work/output/$line_1/ifoiaswm-bu/$bu_assetPath")" ]; then
																			echo "[OK] Asset dir at 'output/$line_1/ifoiaswm-bu/$bu_assetPath' seems empty."
																			if cp -a "./bu-work/project/." "./bu-work/output/$line_1/ifoiaswm-bu/$bu_assetPath/"; then
																				echo "[OK] Copy from 'bu-work/project' to 'bu-work/output/$line_1/ifoiaswm-bu/$bu_assetPath' succeeded."
																				if [ -f "./bu-work/output/$line_1/ifoiaswm-bu/ifoiaswm-bu_beforeBu.bash" ]; then
																					echo "[OK] BeforeBu script was provided."
																					if (cd "./bu-work/output/$line_1/ifoiaswm-bu/" && bash "./ifoiaswm-bu_beforeBu.bash"); then
																						echo "[OK] BeforeBu script finished."
																					else
																						echo "[ERROR] BeforeBu script failed, but continuing..."
																					fi
																				else
																					echo "[OK] BeforeBu script was not provided."
																				fi
																				if (cd "$bu_pwd/bu-work/output/$line_1/ifoiaswm-bu" && zip -r -9 "$bu_pwd/bu-work/output/$line_1.zip" .); then
																					echo "[OK] Successfully built for '$line_1'."
																					if [ -f "./bu-work/output/$line_1/ifoiaswm-bu/ifoiaswm-bu_afterBu.bash" ]; then
																						echo "[OK] AfterBu script was provided."
																						if (cd "./bu-work/output/$line_1/ifoiaswm-bu/" && bash "./ifoiaswm-bu_afterBu.bash"); then
																							echo "[OK] AfterBu script finished."
																						else
																							echo "[ERROR] AfterBu script failed, but continuing..."
																						fi
																					else
																						echo "[OK] AfterBu script was not provided."
																					fi
																					
																				else
																					echo "[ERROR] Archive creation error for '$line_1'."
																					exit 1
																				fi
																			else
																				echo "[ERROR] Copy from 'bu-work/project' to 'bu-work/output/$line_1/ifoiaswm-bu/$bu_assetPath' failed."
																				exit 1
																			fi
																		else
																			echo "[ERROR] Asset dir 'bu-work/output/$line_1/ifoiaswm-bu/$bu_assetPath' has content in it. Remove content from that folder, assets of the current project will go there."
																			exit 1
																		fi
																	else
																		echo "[ERROR] Invalid directory in config 'bu-work/output/$line_1/ifoiaswm-bu/ifoiaswm-bu_assetPath.conf'."
																		exit 1
																	fi
																else
																	echo "[ERROR] Dangerous asset path: your system was defended from an attack which would harm your system. Only download trusted platform templates from trusted users. I strongly recommend to download ifoiaswm-bu again and run a clean build first."
																	exit 1
																fi
															else
																echo "[ERROR] Unable to locate config file for asset directory. Create one manually in 'bu-work/output/$line_1/ifoiaswm-bu' with name 'ifoiaswm-bu_assetPath.conf' and add relative asset directory path, for example: './resources/app/assets/'."
																exit 1
															fi
														else
															echo "[ERROR] Failed to copy '$line_1'."
															exit 1
														fi
													else
														echo "[ERROR] Platform '$line_1' cannot be found."
														exit 1
													fi
												else
													echo "[ERROR] Dangerous platform: your system was defended from an attack which would harm your system. Only download trusted platform templates from trusted users. I strongly recommend to download ifoiaswm-bu again and run a clean build first."
													exit 1
												fi
											done < "./ifoiaswm-bu_buildDirs.conf"
										else
											echo "[ERROR] Config for included dirs is missing. Create it with 'bu_buildDirs_autoset.bash' or make a file with name 'ifoiaswm-bu_buildDirs.conf' and add every dir you want to use for build, one per line, like './web-zip' as a line, etc."
											exit 1
										fi
									else
										echo "[ERROR] Extraction of source code failed. Upload a valid file or try again later."
										exit 1
									fi
								else
									echo "[ERROR] Creation of project directory failed. Create it manually in 'bu-work' with name 'project'."
									exit 1
								fi
							else
								echo "[ERROR] Creation of output directory failed. Create it manually in 'bu-work' with name 'output'."
								exit 1
							fi
						else
							echo "[ERROR] Workdir is not empty. Clear its contents."
							exit 1
						fi
					else
						echo "[ERROR] Missing workdir. Create folder at '$bu_pwd' with name 'bu-work'."
						exit 1
					fi
				else
					echo "[ERROR] Please insert the source code (sb3 file) of your project next to the script with name 'bu.sb3'."
					exit 1
				fi
			else
				echo "[ERROR] Unable to find unzip on your device. Please install that package."
				exit 1
			fi
		else
			echo "[ERROR] Unable to find zip on your device. Please install that package."
			exit 1
		fi
	else
		echo "[ERROR] This OS is unsupported. Please use Linux instead."
		exit 1
	fi
else
	echo "[ERROR] This Shell is unsupported. Please use bash instead."
	exit 1
fi
