draw_text :: (text: *u8, posX: s32, posY: s32, fontSize: s32, color: Color) #foreign raylib "DrawText";

draw_text :: (text: string, posX: s32, posY: s32, fontSize: s32, color: Color) {
    draw_text(temp_c_string(text), posX, posY, fontSize, color);
}

draw_text :: (text: string, pos: Vector2($T), fontSize: s32, color: Color) {
    draw_text(temp_c_string(text), xx pos.x, xx pos.y, fontSize, color);
}

#scope_file
#import "Basic";
