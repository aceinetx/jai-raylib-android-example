Vector2 :: struct(T: Type = float) {
	x: T = 0;
	y: T = 0;

    into :: (vec: Vector2(T), $into: Type) -> Vector2(into) #expand {
        return .{ cast(into) vec.x, cast(into) vec.y };
    }

    from :: (vec: Vector2($Other)) -> Vector2(T) {
        return .{ cast(T) vec.x, cast(T) vec.y };
    }
}

operator + :: (a: Vector2($T), b: Vector2(T)) -> Vector2(T) {
    return {a.x + b.x, a.y + b.y};
}

operator - :: (a: Vector2($T), b: Vector2(T)) -> Vector2(T) {
    return {a.x - b.x, a.y - b.y};
}

operator * :: (a: Vector2($T), b: Vector2(T)) -> Vector2(T) {
    return {a.x * b.x, a.y * b.y};
}

operator * :: (a: Vector2($T), b: T) -> Vector2(T) {
    return {a.x * b, a.y * b};
}

operator / :: (a: Vector2($T), b: Vector2(T)) -> Vector2(T) {
    return {a.x / b.x, a.y / b.y};
}

operator / :: (a: Vector2($T), b: T) -> Vector2(T) {
    return {a.x / b, a.y / b};
}

eq :: (a: Vector2($T), b: Vector2(T)) -> bool #expand {
    return a.x == b.x && a.y == b.y;
}

operator == :: (a: Vector2($T), b: Vector2(T)) -> bool {
    return a.x == b.x && a.y == b.y;
}

get_hash :: (key: Vector2(s64)) -> u32 {
    h1 := get_hash(key.x);
    h2 := get_hash(key.y);
    both : []u32 = [h1, h2];
    return sdbm_hash(both.data, both.count * size_of(both[0]));
}

using Hash :: #import "Hash";
#poke_name Hash get_hash;
