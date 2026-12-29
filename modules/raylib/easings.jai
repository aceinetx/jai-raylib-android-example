// https://github.com/raylib-extras/reasings/blob/main/src/reasings.h

ease_linear_none :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    return change * elapsed / duration + begin;
}

ease_linear_in :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    return change * elapsed / duration + begin;
}

ease_linear_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    return change * elapsed / duration + begin;
}

ease_linear_in_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    return change * elapsed / duration + begin;
}

ease_sine_in :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    return -change * changeos(t / duration * (PI / 2.0)) + change + begin;
}

ease_sine_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    return change * sin(t / duration * (PI / 2.0)) + begin;
}

ease_sine_in_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    return -change / 2.0 * (cos(PI * elapsed / duration) - 1.0) + begin;
}

ease_circ_in :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    elapsed /= duration;
    return -change * (sqrt(1.0 - elapsed * elapsed) - 1.0) + begin;
}

ease_circ_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    elapsed = elapsed / duration - 1.0;
    return change * sqrt(1.0 - elapsed * elapsed) + begin;
}

ease_circ_in_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    elapsed /= duration / 2.0;
    if elapsed < 1.0 {
        return -change / 2.0 * (sqrt(1.0 - elapsed * elapsed) - 1.0) + begin;
    }
    elapsed -= 2.0;
    return change / 2.0 * (sqrt(1.0 - elapsed * elapsed) + 1.0) + begin;
}

ease_cubic_in :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    elapsed /= duration;
    return change * elapsed * elapsed * elapsed + begin;
}

ease_cubic_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    elapsed = elapsed / duration - 1.0;
    return change * (elapsed * elapsed * elapsed + 1.0) + begin;
}

ease_cubic_in_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    elapsed /= duration / 2.0;
    if elapsed < 1.0 {
        return change / 2.0 * elapsed * elapsed * elapsed + begin;
    }
    elapsed -= 2.0;
    return change / 2.0 * (elapsed * elapsed * elapsed + 2.0) + begin;
}

ease_quad_in :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    elapsed /= duration;
    return change * elapsed * elapsed + begin;
}

ease_quad_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    elapsed /= duration;
    return -change * elapsed * (elapsed - 2.0) + begin;
}

ease_quad_in_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    elapsed /= duration / 2.0;
    if elapsed < 1.0 {
        return change / 2.0 * (elapsed * elapsed) + begin;
    }
    return -change / 2.0 * (((elapsed - 1.0) * (elapsed - 3.0)) - 1.0) + begin;
}

ease_expo_in :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    if elapsed == 0.0 return begin;
    return change * pow(2.0, 10.0 * (t / duration - 1.0)) + begin;
}

ease_expo_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    if elapsed == duration return begin + change;
    return change * (-pow(2.0, -10.0 * elapsed / duration) + 1.0) + begin;
}

ease_expo_in_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    if elapsed == 0.0 return begin;
    if elapsed == duration return begin + change;

    elapsed /= duration / 2.0;
    if elapsed < 1.0 {
        return change / 2.0 * pow(2.0, 10.0 * (elapsed - 1.0)) + begin;
    }
    return change / 2.0 * (-pow(2.0, -10.0 * (elapsed - 1.0)) + 2.0) + begin;
}

ease_back_in :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    s: float32 = 1.70158;
    postFix := elapsed / duration;
    return change * postFix * elapsed * ((s + 1.0) * elapsed - s) + begin;
}

ease_back_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    s: float32 = 1.70158;
    elapsed = elapsed / duration - 1.0;
    return change * (elapsed * elapsed * ((s + 1.0) * elapsed + s) + 1.0) + begin;
}

ease_back_in_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    s: float32 = 1.70158;
    elapsed /= duration / 2.0;

    if elapsed < 1.0 {
        s *= 1.525;
        return change / 2.0 * (elapsed * elapsed * ((s + 1.0) * elapsed - s)) + begin;
    }

    elapsed -= 2.0;
    s *= 1.525;
    return change / 2.0 * (elapsed * elapsed * ((s + 1.0) * elapsed + s) + 2.0) + begin;
}

ease_bounce_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    elapsed /= duration;

    if elapsed < 1.0 / 2.75 {
        return change * (7.5625 * elapsed * elapsed) + begin;
    } else if elapsed < 2.0 / 2.75 {
        elapsed -= 1.5 / 2.75;
        return change * (7.5625 * elapsed * elapsed + 0.75) + begin;
    } else if elapsed < 2.5 / 2.75 {
        elapsed -= 2.25 / 2.75;
        return change * (7.5625 * elapsed * elapsed + 0.9375) + begin;
    } else {
        elapsed -= 2.625 / 2.75;
        return change * (7.5625 * elapsed * elapsed + 0.984375) + begin;
    }
}

ease_bounce_in :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    return change - ease_bounce_out(d - elapsed, 0.0, change, duration) + begin;
}

ease_bounce_in_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    if elapsed < duration / 2.0 {
        return ease_bounce_in(elapsed * 2.0, 0.0, change, duration) * 0.5 + begin;
    }
    return ease_bounce_out(elapsed * 2.0 - duration, 0.0, change, duration) * 0.5 + change * 0.5 + begin;
}

ease_elastic_in :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    if elapsed == 0.0 return begin;
    elapsed /= duration;
    if elapsed == 1.0 return begin + change;

    p := duration * 0.3;
    a := change;
    s := p / 4.0;
    elapsed -= 1.0;
    postFix := a * pow(2.0, 10.0 * elapsed);

    return -(postFix * sin((elapsed * duration - s) * (2.0 * PI) / p)) + begin;
}

ease_elastic_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    if elapsed == 0.0 return begin;
    elapsed /= duration;
    if elapsed == 1.0 return begin + change;

    p := duration * 0.3;
    a := change;
    s := p / 4.0;

    return a * pow(2.0, -10.0 * elapsed) * sin((elapsed * duration - s) * (2.0 * PI) / p) + change + begin;
}

ease_elastic_in_out :: inline (elapsed: float32, begin: float32, change: float32, duration: float32) -> float32 {
    if elapsed == 0.0 return begin;
    elapsed /= duration / 2.0;
    if elapsed == 2.0 return begin + change;

    p := duration * (0.3 * 1.5);
    a := change;
    s := p / 4.0;

    if elapsed < 1.0 {
        elapsed -= 1.0;
        postFix := a * pow(2.0, 10.0 * elapsed);
        return -0.5 * (postFix * sin((elapsed * duration - s) * (2.0 * PI) / p)) + begin;
    }

    elapsed -= 1.0;
    postFix := a * pow(2.0, -10.0 * elapsed);
    return postFix * sin((elapsed * duration - s) * (2.0 * PI) / p) * 0.5 + change + begin;
}

#scope_file
#import "Math";
