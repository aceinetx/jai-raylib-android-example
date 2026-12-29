MouseButton :: enum {
    LEFT;
    RIGHT;
    MIDDLE;
    SIDE;
    EXTRA;
    FORWARD;
    BACK;
};

is_mouse_button_pressed :: (button: MouseButton) -> bool #foreign raylib "IsMouseButtonPressed";
is_mouse_button_released :: (button: MouseButton) -> bool #foreign raylib "IsMouseButtonReleased";
get_mouse_position :: () -> Vector2 #foreign raylib "GetMousePosition";
get_mouse_wheel_move :: () -> float #foreign raylib "GetMouseWheelMove";

