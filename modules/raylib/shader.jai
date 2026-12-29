Shader :: struct {
	id: u32;
	locs: *s32;

	load_from_memory :: (vsCode: *u8, fsCode: *u8) -> Shader #foreign raylib "LoadShaderFromMemory";
	unload :: (shader: Shader) #foreign raylib "UnloadShader";

	begin :: (shader: Shader) #foreign raylib "BeginShaderMode";
	end :: () #foreign raylib "EndShaderMode";

	get_location :: (shader: Shader, uniformName: *u8) -> s32 #foreign raylib "GetShaderLocation";

	UniformType :: struct {
		FLOAT     : s32 : 0;
		VEC2      : s32 : 1;
		VEC3      : s32 : 2;
		VEC4      : s32 : 3;
		INT       : s32 : 4;
		IVEC2     : s32 : 5;
		IVEC3     : s32 : 6;
		IVEC4     : s32 : 7;
		UINT      : s32 : 8;
		UIVEC2    : s32 : 9;
		UIVEC3    : s32 : 10;
		UIVEC4    : s32 : 11;
		SAMPLER2D : s32 : 12;
	}

	_set_value :: (shader: Shader, locIndex: s32, value: *void, uniformType: s32) #foreign raylib "SetShaderValue";
	_set_value_v :: (shader: Shader, locIndex: s32, value: *(), uniformType: s32) #foreign raylib "SetShaderValue";

	set_value :: (shader: Shader, locIndex: s32, value: float) {
		_set_value(shader, locIndex, *value, UniformType.FLOAT);
	}
}
