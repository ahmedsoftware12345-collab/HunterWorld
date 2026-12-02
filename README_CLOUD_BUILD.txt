Hunter World - Android Cloud Build Package

This is a Godot 4.3 prototype plus a GitHub Actions workflow intended to build a debug APK in the cloud.

IMPORTANT:
- This ZIP is NOT an APK.
- The workflow has not been run; APK creation is not yet confirmed.
- The game is a local prototype, not an online MMORPG, and the visuals are still placeholder vector art.
- The workflow uses the community Docker image barichello/godot-ci:4.3, which bundles Godot, Android export templates and Android build tools.
- A GitHub account/repository is required to run the cloud workflow. Do not share passwords or private account details with anyone.

Mobile-only outline:
1. Extract this ZIP using your phone's file manager.
2. In a browser, create a new empty GitHub repository named HunterWorld (public repositories are easiest for this workflow).
3. Upload the extracted project files and folders to the repository root. Make sure the .github/workflows/android.yml file is included. Do not upload the ZIP as a single file.
4. Commit the upload to the main branch. GitHub Actions should start automatically.
5. Open the repository's Actions tab, choose "Build Hunter World APK", and wait for it to finish.
6. If it succeeds, open the run and download the artifact named HunterWorld-Android-APK. Extract the downloaded artifact ZIP to get HunterWorld.apk.
7. Install the APK on your Android phone. It is a debug build for testing.

If the build fails, open the failed Actions run and share a screenshot of the error log (hide any private information). Never share account passwords or access tokens.
