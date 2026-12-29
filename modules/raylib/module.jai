Texture :: struct {
	id: u32;
	width: s32;
	height: s32;
	mipmaps: s32;
	format: s32;

	load_from_image :: (image: Image) -> Texture #foreign raylib "LoadTextureFromImage";
	load_from_image_memory :: (fileType: *u8, fileData: *u8, dataSize: s32) -> Texture {
		image := Image.load_from_memory(fileType, fileData, dataSize);
		if !image.data  return .{};

		return load_from_image(image);
	}
	unload :: (texture: Texture) #foreign raylib "UnloadTexture";

	draw :: (texture: Texture, posX: s32, posY: s32, tint: Color) #foreign raylib "DrawTexture";
	draw_rec :: (texture: Texture, rec: Rectangle, position: Vector2, tint: Color) #foreign raylib "DrawTextureRec";
}

RenderTexture :: struct {
	id: u32;
	texture: Texture;
	depth: Texture;

	load :: (x: s32, y: s32) -> RenderTexture #foreign raylib "LoadRenderTexture";
	unload :: (texture: RenderTexture) #foreign raylib "UnloadRenderTexture";

	begin :: (target: RenderTexture) #foreign raylib "BeginTextureMode";
	end :: () #foreign raylib "EndTextureMode";
}

Image :: struct {
	data: *();
	width: s32;
	height: s32;
	mipmaps: s32;
	format: s32;

	load_from_memory :: (fileType: *u8, fileData: *u8, dataSize: s32) -> Image #foreign raylib "LoadImageFromMemory";
	unload :: (image: Image) #foreign raylib "UnloadImage";
}

Camera2D :: struct {
    offset: Vector2;
    target: Vector2;
    rotation: float;
    zoom: float = 1.0;

    begin :: (camera: Camera2D) #foreign raylib "BeginMode2D";
    end :: () #foreign raylib "EndMode2D";
};

init_window :: (x: s32, y: s32, title: *u8) #foreign raylib "InitWindow";
close_window :: () #foreign raylib "CloseWindow";
window_should_close :: () -> bool #foreign raylib "WindowShouldClose";
begin_drawing :: () #foreign raylib "BeginDrawing";
end_drawing :: () #foreign raylib "EndDrawing";
clear_background :: (color: Color) #foreign raylib "ClearBackground";
text_format :: (text: *u8, args: ..Any) -> *u8 #foreign raylib "TextFormat" #c_call;
is_window_resized :: () -> bool #foreign raylib "IsWindowResized";

get_screen_width :: () -> s32 #foreign raylib "GetScreenWidth";
get_screen_height :: () -> s32 #foreign raylib "GetScreenHeight";
get_screen_size :: () -> Vector2(s32) #expand {
    return .{ get_screen_width(), get_screen_height() };
}

set_window_size :: (x: s32, y: s32) #foreign raylib "SetWindowSize";

set_window_size :: (size: Vector2($T)) {
    set_window_size(xx size.x, xx size.y);
}

get_frame_time :: () -> float #foreign raylib "GetFrameTime";

draw_circle :: (centerX: int, centerY: int, radius: float, color: Color) #foreign raylib "DrawCircle";
draw_circle :: (center: Vector2($T), radius: float, color: Color) {
    draw_circle(xx center.x, xx center.y, radius, color);
}

#load "vector2.jai";
#load "color.jai";
#load "shader.jai";
#load "math.jai";
#load "easings.jai";
#load "keyboard.jai";
#load "mouse.jai";
#load "config_flags.jai";
#load "text.jai";
#load "rectangle.jai";
#load "library.jai";
#load "gestures.jai";

#scope_module
#import "Math";
