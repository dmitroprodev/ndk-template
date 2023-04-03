ndk-template
============

A Gradle + NDK Android project that builds on a
phone (2023). I kept re-deriving the same CMake +
cargo-ndk + abiFilters maze for every Rust-on-
Android spike; this is the maze, solved once.

What is in it
--------------
    app/build.gradle.kts   NDK + CMake wiring,
                            abiFilters arm64-v8a
                            (the emulators lie
                            about the ABIs that
                            matter)
    cmake/CMakeLists.txt   links the prebuilt .so
                            produced by cargo
                            ndk
    jni/lib.rs             a hello-world Rust lib
    build-rust.sh          cargo ndk + copy into
                            jniLibs
Build
------

    ./build-rust.sh
    ./gradlew assembleDebug

Rules
------
* one ABI (arm64-v8a) in the template: the other
  ABIs are a copy-paste of the same config, and
  the first build should prove the pipeline, not
  the ABI list
* the .so is a build artifact of build-rust.sh,
  not a committed binary (gitignore + CI)
