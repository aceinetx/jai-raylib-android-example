#import "Basic";
#import "Compiler";
#import "Android/Toolchain";

#run {
    set_build_options_dc(.{do_output = false});

    w := compiler_create_workspace("jai-raylib-android-example");
    options := get_build_options(w);
    options.output_type = .EXECUTABLE;
    options.output_path = "build";
    options.output_executable_name = "jai-raylib-android-example";

    android := false;

    args := get_build_options().compile_time_command_line;

    for arg: args {
        if arg == "-android" {
            android = true;
        }
    }

    if android {
        print("*** Building for android, you also need to build the gradle project after this process\n");

        options.os_target = .ANDROID;
        options.cpu_target = .ARM64;

        // raylib's Android asset loader wraps fopen; see raylib's Android Makefile.
        options.additional_linker_arguments = [
            "-Wl,--wrap=fopen",
            "-Wl,-u,ANativeActivity_onCreate", // the linker removes this symbol otherwise
            "-lEGL",
            "-lGLESv2",
            "-llog",
            "-lOpenSLES",
            "-lm",
            "-lc",
            "-ldl",
            "-landroid"
        ];

        options.output_type = .DYNAMIC_LIBRARY;
        options.output_executable_name = "libexample";

        config: Android_Project_Config;
        config.app_name = "jai-raylib-android-example";
        config.app_id = "com.example.example";
        config.screen_orientation = .PORTRAIT;
        config.lib_name = "example";
        config.project_path = "build/android";
        if !generate_android_project(*config) {
            compiler_report(tprint("Failed to create android project \"%\"", config.project_path));
            return;
        }

        options.output_path = tprint("%/app/src/main/jniLibs/arm64-v8a", config.project_path);
    }

    if options.os_target == {
        case .LINUX;
            options.additional_linker_arguments = [
                "-lX11",
                "-lGL",
                "-lm",
            ];
        case;
    }

    set_build_options(options, w);

    add_build_file("src/main.jai", w);
}
