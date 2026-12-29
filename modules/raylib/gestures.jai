Gesture :: enum {
    NONE        :: 0;
    TAP         :: 1;
    DOUBLETAP   :: 2;
    HOLD        :: 4;
    DRAG        :: 8;
    SWIPE_RIGHT :: 16;
    SWIPE_LEFT  :: 32;
    SWIPE_UP    :: 64;
    SWIPE_DOWN  :: 128;
    PINCH_IN    :: 256;
    PINCH_OUT   :: 512;
}

set_gestures_enabled :: (flags: Gesture) -> void #foreign raylib "SetGesturesEnabled";
is_gesture_detected :: (gesture: Gesture) -> bool #foreign raylib "IsGestureDetected";
get_gesture_detected :: (void) -> int #foreign raylib "GetGestureDetected";
get_gesture_hold_duration :: (void) -> float #foreign raylib "GetGestureHoldDuration";
get_gesture_drag_vector :: (void) -> Vector2 #foreign raylib "GetGestureDragVector";
get_gesture_drag_angle :: (void) -> float #foreign raylib "GetGestureDragAngle";
get_gesture_pinch_vector :: (void) -> Vector2 #foreign raylib "GetGesturePinchVector";
get_gesture_pinch_angle :: (void) -> float #foreign raylib "GetGesturePinchAngle";
