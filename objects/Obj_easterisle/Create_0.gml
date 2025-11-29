spr_num = 5;

sprites[0] = Spr_easterisle_sky;
sprites[1] = Spr_easterisle_bg;
sprites[2] = Spr_easterisle_grass;
sprites[3] = Spr_easterisle_stone;
sprites[4] = Spr_easterisle_statue;
sprites[5] = Spr_easterisle_tourists;

pos_x = [];
pos_y = [];
y_anchor = 190;

for (var i = 0; i < spr_num+1; i ++){
	var spr = sprites[i];
	
	pos_x[i] = sprite_get_xoffset(spr) - 80;
	pos_y[i] = sprite_get_yoffset(spr);
}

uni_xpos = 0;
uni_ypos = 0;

l_snap = -443.76 + 100;
r_snap = 363.73 + 100;
u_snap = -165.25;
d_snap = 7.7;

var x_start = -273.21;
var y_start = -165.25;

for (var i = 0; i <= spr_num; i ++) {
	var _px = ((pos_y[i] - y_anchor - 100))/(room_height);
	
	if (uni_xpos > l_snap) && (uni_xpos < r_snap) {
		pos_x[i] += (x_start)*_px;
	}
	if (uni_ypos > u_snap) && (uni_ypos < d_snap) {
		pos_y[i] += (y_start)*_px;
	}
	
	uni_xpos += (x_start)*_px;
	uni_ypos += (y_start)*_px;
}