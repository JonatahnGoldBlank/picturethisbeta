sprites[0] = Spr_giza_sky;
sprites[1] = Spr_giza_bg0;
sprites[2] = Spr_giza_bg1;
sprites[3] = Spr_giza_bg2;
sprites[4] = Spr_giza_pyramid0;
sprites[5] = Spr_giza_pyramid_giza;
sprites[6] = Spr_giza_pyramid1;
sprites[7] = Spr_giza_3little_prmds;
sprites[8] = Spr_giza_tourists;
sprites[9] = Sprite42;

spr_num = array_length(sprites);

pos_x = [];
pos_y = [];
y_anchor = 360;

for (var i = 0; i < spr_num; i ++){
	var spr = sprites[i];
	
	pos_x[i] = sprite_get_xoffset(spr);
	pos_y[i] = sprite_get_yoffset(spr);
}

uni_xpos = 0;
uni_ypos = 0;

r_snap = 585;
l_snap = -800;
d_snap = 200;
u_snap = -246.9;

var x_start = -349;
var y_start = -151;

for (var i = 0; i < spr_num; i ++) {
	var _px = ((pos_y[i] - y_anchor))/(room_height);
	
	if (uni_xpos > l_snap) && (uni_xpos < r_snap) {
		pos_x[i] += (x_start)*_px;
	}
	if (uni_ypos > u_snap) && (uni_ypos < d_snap) {
		pos_y[i] += (y_start)*_px;
	}
	
	uni_xpos += (x_start)*_px;
	uni_ypos += (y_start)*_px;
}