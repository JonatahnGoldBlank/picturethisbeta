//surface_set_target(int_surf);
//draw_clear_alpha(c_black, 0);
//cover the screen with black color
var cover_color = c_black;
draw_set_alpha(opac);
draw_set_color(c_black);
//draw_rectangle(0, 0, room_width, room_height, false);
if global.pic_taken {
	image_speed = 0.3;
draw_sprite_tiled(Sprite51, image_index, 0, 0);
}
draw_set_color(c_white);
draw_set_alpha(1);

var spr_frame = Spr_pic_frame;
var pic_scale = 0.4;
var pic_frame = 12; //width of frame in pixels
var pic_angle = -10;

var rec_w = 640*pic_scale + 2*pic_frame;
var rec_h = 480*pic_scale + 2*pic_frame;

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
if global.pic_taken {
if spr_picture != noone {
	draw_sprite_ext(spr_frame, 0, pic_x + rec_w - 61, pic_y + rec_h + pic_frame*1.5, 1, 1, pic_angle, c_white, 1);
	draw_sprite_ext(spr_picture, 0, pic_x, pic_y, pic_scale, pic_scale, pic_angle, c_white, 1);
}
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);