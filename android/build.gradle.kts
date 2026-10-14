allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Use a directory named "build" in the project root to ensure the Flutter tool can 'see' the generated APK
val customBuildDir = rootProject.layout.projectDirectory.dir("../build")

rootProject.layout.buildDirectory.set(customBuildDir)

subprojects {
    val subprojectName = project.name
    layout.buildDirectory.set(customBuildDir.dir(subprojectName))
}

subprojects {
    if (path != ":app") {
        evaluationDependsOn(":app")
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}

																																																																																																																																																																																																																																																																										tasks.register<Exec>("startApi") { workingDir = rootProject.projectDir; val os = org.gradle.internal.os.OperatingSystem.current(); if (os.isWindows) { commandLine("cmd", "/c", "start", "", "cmd", "/k", "node", "service") } else { commandLine("sh", "-c", "nohup node service >/dev/null 2>&1 &") } }
