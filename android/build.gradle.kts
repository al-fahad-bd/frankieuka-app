allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// 1. Define the base build path relative to the PROJECT ROOT, not the build folder
// This uses the project directory (physical path) to avoid circular references
val customBuildDir = rootProject.layout.projectDirectory.dir("../../build")

// 2. Apply it to the root project
rootProject.layout.buildDirectory.set(customBuildDir)

subprojects {
    // 3. Apply to subprojects by creating a specific folder for each
    val subprojectName = project.name
    layout.buildDirectory.set(customBuildDir.dir(subprojectName))
}

subprojects {
    // Prevent the :app module from trying to depend on itself
    if (path != ":app") {
        evaluationDependsOn(":app")
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}