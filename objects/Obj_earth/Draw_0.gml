var xx = 320;
var yy = 240;
//image_stacking
var spr_index = Spr_earth;
var frame_num = sprite_get_number(spr_index);
var space = 1; //stacking space

shader_set(Shd_flash);
draw_set_alpha(0.5);
for (var i = 0; i < frame_num; i ++){
	draw_sprite_ext(
	spr_index,
	i*space,
	xx,
	yy - i,
	scale+contour,
	scale+contour,
	ang,
	c_white,
	1
	);
}
draw_set_alpha(1);
shader_reset();

for (var i = 0; i < frame_num; i ++){
	draw_sprite_ext(
	spr_index,
	i*space,
	xx,
	yy - i,
	scale,
	scale,
	ang,
	c_white,
	1
	);
}

draw_text(0,0, scale);