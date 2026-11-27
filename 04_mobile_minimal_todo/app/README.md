Put the built app here as `minimal-todo.apk` (it is not committed to git).

Build from source:
1. git clone https://github.com/avjinder/Minimal-Todo.git
2. Open the project in Android Studio and let it upgrade Gradle if asked
3. Build > Build APK(s) -> copy app/build/outputs/apk/debug/app-debug.apk here as minimal-todo.apk

Or pass any path at run time: robot -v APP_PATH:/path/to/app.apk tests/
