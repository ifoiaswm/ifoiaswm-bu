# ifoiaswm-bu
## Made by ifoiaswm (2026), used TurboWarp Packager's assets

*Support my work by following me*

**Port your Scratch (or TurboWarp) for many platform within seconds.**
*Used TurboWarp assets: TurboWarp Packager (packager.turbowarp.org). Thanks for providing them.*

Basic tutorial:

1. Download the latest .zip.
2. Replace bu.sb3 with your actual project. Rename yours to bu.sb3
3. Run bu.bash from Terminal.
4. The output files are in 'bu-work/output'. Copy the .zip files to your storage.
5. Success.

Please update the environments frequently (tech users only!):

1. Go to 'packager.turbowarp.org'.
2. Upload a sample .sb3 file.
3. At the bottom, select target OS (anything is fine, but single HTML).
4. Package then Download.
5. Place your zip in bu's folder.
6. Extract it.
7. Place that new folder or new files in a folder with the target OS name such as 'linux64-electron', for example.
8. Go to your new folder.
9. Dig down to your 'assets' (or 'Assets') directory.
10. Delete assets folder's all content BUT KEEP THAT DIRECTORY.
11. Write down assets folder's relative path to your new folder's 'ifoiaswm-bu_assetPath.conf' and use this template: './resources/app/assets/'.
12. Go back to bu's folder and find 'ifoiaswm-bu_buildDirs.conf'. Insert your path to the environment as a new line (and remove older environment line). Use this sample: './linux64-electron'.
12. Please make a backup of your bu folder.
13. Go test it. If fails, copy my 'ifoiaswm-bu_assetPath.conf' AND PLACE THAT FILE IN THE EXACT FOLDER AS I DID.

About beforeBu and afterBu scripts:

1. Go to your environment
2. Go to 'ifoiaswm-bu/' folder
3. Create 'ifoiaswm-bu_beforeBu.bash'. It is run before zip creation.
4. Create 'ifoiaswm-bu_afterBu.bash'. It is run after zip creation.
5. Embed your custom build script into them. Regular users, watch out - these files may contain malware, download from trusted users only! If you are using a 3rd-party environment, package your stuff with 'bu_noCustomBu.bash'.


Fixed:

- Fixed Security issues.

To do:

- Many things, of course.
