#import "Basic";
#import "raylib";

main :: (){
    #if OS == {
        case .ANDROID;
            set_config_flags(ConfigFlags.FULLSCREEN_MODE);
            init_window(0, 0, "example");
        case;
            set_config_flags(ConfigFlags.WINDOW_RESIZABLE);
            init_window(600, 800, "example");
    }

    defer close_window();

    while !window_should_close() {
        begin_drawing();
        defer end_drawing();

        clear_background(Colors.WHITE);

        draw_text("Hello, World!", get_screen_size() / 2, 48, Colors.BLACK);
    }
}
