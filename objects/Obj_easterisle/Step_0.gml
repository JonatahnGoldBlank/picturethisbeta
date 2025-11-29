var leftKey = keyboard_check(vk_left);
var rightKey = keyboard_check(vk_right);
var upKey = keyboard_check(vk_up);
var downKey = keyboard_check(vk_down);

var move_spd = 5;
var yoffset = 80;
var xoffset = 100;

for (var i = 0; i <= spr_num; i ++) {
	var _px = ((pos_y[i] - y_anchor - 100)*move_spd)/(room_height);
	
	if (uni_xpos > l_snap) && (uni_xpos < r_snap) {
		pos_x[i] += (rightKey - leftKey)*_px;
	}
	if (uni_ypos > u_snap) && (uni_ypos < d_snap) {
		pos_y[i] += (downKey - upKey)*_px;
	}
	
	uni_xpos += (rightKey - leftKey)*_px;
	uni_ypos += (downKey - upKey)*_px;
}

uni_xpos = clamp(uni_xpos, l_snap, r_snap);
uni_ypos = clamp(uni_ypos, u_snap, d_snap);