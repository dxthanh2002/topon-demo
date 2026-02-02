allprojects {
    repositories {
        google()
        mavenCentral()

        flatDir {
            dirs("libs")
        }

        maven { url = uri("https://jfrog.anythinktech.com/artifactory/overseas_sdk") }

        // Pangle
        maven { url = uri("https://artifact.bytedance.com/repository/pangle") }

        // Mintegral
        maven { url = uri("https://dl-maven-android.mintegral.com/repository/mbridge_android_sdk_oversea") }
    }
}

rootProject.layout.buildDirectory.set(file("../build"))

subprojects {
    project.layout.buildDirectory.set(file("${rootProject.layout.buildDirectory.get()}/${project.name}"))
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
