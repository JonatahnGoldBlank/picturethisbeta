dot_x[0] = 230;
dot_x[1] = 234;
dot_x[2] = 420;
dot_x[3] = 376;
dot_x[4] = 298;
dot_x[5] = 210;
dot_x[6] = 76;
dot_x[7] = 384;
dot_x[8] = 320;
dot_x[9] = 352;

dot_y[0] = 252;
dot_y[1] = 243;
dot_y[2] = 252;
dot_y[3] = 246;
dot_y[4] = 248;
dot_y[5] = 240;
dot_y[6] = 238;
dot_y[7] = 320;
dot_y[8] = 448;
dot_y[9] = 416;

sprites[0] = Spr_eiffle;
sprites[1] = Spr_bulidings;
sprites[2] = Spr_trees5;
sprites[3] = Spr_trees4;
sprites[4] = Spr_trees3;
sprites[5] = Spr_trees2;
sprites[6] = Spr_trees1;
sprites[7] = Spr_seine;
sprites[8] = Spr_fence;
sprites[9] = Spr_tourist;


dots_num = 9;

y_anchor = 240;

uni_xpos = 0;
uni_ypos = 0;

//starting point
var x_start = 200;
var y_start = 50;

move_spd = 5;
l_snap = -822.73;
r_snap = 58.53;
u_snap = -146.61;
d_snap = 315.33;

for (var i = 0; i <= dots_num; i ++) {
	var _px = ((dot_y[i] - y_anchor - 148))/(room_height);
	
	if (uni_xpos > l_snap) && (uni_xpos < r_snap) {
		dot_x[i] += (x_start)*_px;
	}
	if (uni_ypos > u_snap) && (uni_ypos < d_snap) {
		dot_y[i] += (y_start)*_px;
	}
	
	uni_xpos += (x_start)*_px;
	uni_ypos += (y_start)*_px;
}