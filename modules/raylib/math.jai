RAD_TO_DEG :: 180.0 / PI;
DEG_TO_RAD :: PI / 180.0;

rad_to_deg :: (radians: float) -> float #expand {
    return radians * (180.0 / PI);
}

deg_to_rad :: (degrees: float) -> float #expand {
    return degrees * (PI / 180.0);
}

// Vector2 stuff

distance :: inline (v1: Vector2($T), v2: Vector2(T)) -> float {
    v1f := Vector2(T).into(v1, float);
    v2f := Vector2(T).into(v2, float);
    result := sqrt((v1f.x - v2f.x)*(v1f.x - v2f.x) + (v1f.y - v2f.y)*(v1f.y - v2f.y));

    return result;
}

angle :: inline (v1: Vector2, v2: Vector2) -> float {
    dot : float = v1.x*v2.x + v1.y*v2.y;
    det : float = v1.x*v2.y - v1.y*v2.x;

    result : float = atan2(det, dot);

    return result;
}

line_angle :: inline (start: Vector2, end: Vector2) -> float {
    result : float = -atan2(end.y - start.y, end.x - start.x);

    return result;
}

angle_direction :: inline (angle: float) -> Vector2(s64) {
    if angle >= 90 - 45 && angle <= 90 + 45 {
        return {0, 1};
    }
    if angle <= 45 && angle >= -45 {
        return {1, 0};
    }
    if angle >= -90 - 45 && angle <= -90 + 45 {
        return {0, -1};
    }
    if angle >= -180 - 45 && angle <= -180 + 45 {
        return {-1, 0};
    }
    if angle >= 180 - 45 && angle <= 180 + 45 {
        return {};
    }
}

lerp :: inline (start: float, end: float, amount: float) -> float {
    result := start + amount*(end - start);

    return result;
}

lerp :: inline (color1: Color, color2: Color, factor: float) -> Color {
    color : Color;

    if (factor < 0.0) factor = 0.0;
    else if (factor > 1.0) factor = 1.0;

    color.r = cast (u8)((1.0 - factor)*color1.r + factor*color2.r);
    color.g = cast (u8)((1.0 - factor)*color1.g + factor*color2.g);
    color.b = cast (u8)((1.0 - factor)*color1.b + factor*color2.b);
    color.a = cast (u8)((1.0 - factor)*color1.a + factor*color2.a);

    return color;
}

lerp :: (v1: Vector2($T), v2: Vector2(T), amount: float) -> Vector2(float) {
    result := Vector2(float).{ };

    v1f := Vector2(float).from(v1);
    v2f := Vector2(float).from(v2);

    result.x = v1f.x + amount*(v2f.x - v1f.x);
    result.y = v1f.y + amount*(v2f.y - v1f.y);

    return result;
}
