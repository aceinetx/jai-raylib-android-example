// I may open-source these bindings sometime later, so this is like a
// configurable part of the bindings, you may specify raylib library
// to use

#if OS == {
    case .ANDROID;
        raylib :: #library "../../thirdparty/raylib-builds/6.2/libraylib-android-arm64v8a-arm64-api24";
    case .LINUX;
        raylib :: #library "../../thirdparty/raylib-builds/6.2/libraylib-linux-x86_64";
    case;
        raylib :: #system_library "libraylib";
}
