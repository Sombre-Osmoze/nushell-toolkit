use ../../library/paths.nu directory

export-env {
    # Android SDK Environment
    let sdk_root = "/home/osmoze/Developer/Toolchains/Android"
    
    $env.ANDROID_SDK_ROOT = $sdk_root
    $env.ANDROID_HOME = $sdk_root
    $env.PATH = ($env.PATH 
        | prepend $"($sdk_root)/cmdline-tools/latest/bin"
    )
    # Use system adb (SDK's is x86_64, we're on aarch64)
    
    # Walk up from PWD to find the nearest Android project (build.gradle or build.gradle.kts)
    let tree = directory tree $env.PWD
    let result = $tree | each { |it|
        let gradle_file = ($it.path | path join "build.gradle")
        let gradle_kts = ($it.path | path join "build.gradle.kts")
        if (($gradle_file | path exists) or ($gradle_kts | path exists)) { $it.path }
    } | compact

    if not ($result | is-empty) {
        let root = $result | first
        $env.ANDROID_PROJECT_ROOT = $root
    }
}

# Verify SDK layout
export def "verify-sdk" [] {
    let sdk_root = $env.ANDROID_SDK_ROOT
    print $"SDK Root: ($sdk_root)"
    print $"platform-tools: (if ($sdk_root | path join "platform-tools" | path exists) { "✓" } else { "✗" })"
    print $"cmdline-tools: (if ($sdk_root | path join "cmdline-tools/latest/bin" | path exists) { "✓" } else { "✗" })"
    print $"build-tools: (if ($sdk_root | path join "build-tools" | path exists) { "✓" } else { "✗" })"
    print $"platforms: (if ($sdk_root | path join "platforms" | path exists) { "✓" } else { "✗" })"
}

# List connected devices
export def "devices" [] {
    adb devices
}

# Build debug APK
export def "build" [
    --release (-r)    # Build release variant
] {
    let variant = if $release { "assembleRelease" } else { "assembleDebug" }
    let project_root = if ("ANDROID_PROJECT_ROOT" in $env) { $env.ANDROID_PROJECT_ROOT } else { $env.PWD }
    cd $project_root
    print $"(ansi cyan) Building(ansi reset) ($project_root | path basename) → ($variant)"
    ./gradlew $variant
}

# Install APK on connected device
export def "install" [
    --release (-r)    # Install release variant
] {
    let variant = if $release { "installRelease" } else { "installDebug" }
    let project_root = if ("ANDROID_PROJECT_ROOT" in $env) { $env.ANDROID_PROJECT_ROOT } else { $env.PWD }
    cd $project_root
    print $"(ansi cyan) Installing(ansi reset) ($project_root | path basename)"
    ./gradlew $variant
}

# Launch app activity
export def "launch" [
    package: string
    --activity: string = ".MainActivity"
] {
    print $"(ansi cyan) Launching(ansi reset) ($package)/($activity)"
    adb shell am start -n $"($package)/($activity)"
}

# Stream logcat
export def "logcat" [
    --filter (-f): string   # Filter log output
    --clear (-c)            # Clear logcat before streaming
] {
    if $clear { adb logcat -c }
    if $filter != null {
        adb logcat | grep $filter
    } else {
        adb logcat
    }
}

# Clean build artifacts
export def "clean" [] {
    let project_root = if ("ANDROID_PROJECT_ROOT" in $env) { $env.ANDROID_PROJECT_ROOT } else { $env.PWD }
    cd $project_root
    print $"(ansi yellow) Cleaning(ansi reset) ($project_root | path basename)"
    ./gradlew clean
}

# Rebuild (clean + build)
export def "rebuild" [
    --release (-r)
] {
    clean
    build --release=$release
}

# Full run: build + install + launch + logcat
export def "build-run" [
    package: string
    --activity: string = ".MainActivity"
    --release (-r)
] {
    print $"(ansi cyan)→ Building(ansi reset)..."
    install --release=$release
    print $"(ansi cyan)→ Launching(ansi reset) ($package)/($activity)..."
    launch $package --activity $activity
    print $"(ansi cyan)→ Logcat(ansi reset) (Ctrl+C to stop)..."
    adb logcat
}

# List activities for a package
export def "list-activities" [
    package: string
] {
    adb shell cmd package resolve-activity --components $package
}

# Completion: list installed packages
def "nu-complete android-packages" []: nothing -> list<string> {
    try {
        adb shell pm list packages --3
            | lines
            | each { |line| $line | str replace "package:" "" }
    } catch { [] }
}

# Uninstall app from device
export def "uninstall" [
    package: string@"nu-complete android-packages"
] {
    print $"(ansi yellow) Uninstalling(ansi reset) ($package)"
    adb uninstall $package
}
