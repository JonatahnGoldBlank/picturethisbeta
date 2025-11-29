var leftKey = keyboard_check(vk_left);
var rightKey = keyboard_check(vk_right);
var upKey = keyboard_check(vk_up);
var downKey = keyboard_check(vk_down);

var move_spd = 5;

l_snap = -822.73;
r_snap = 58.53;
u_snap = -146.61;
d_snap = 315.33;

for (var i = 0; i <= dots_num; i ++) {
	var _px = ((dot_y[i] - y_anchor - 148)*move_spd)/(room_height);
	
	if (uni_xpos > l_snap) && (uni_xpos < r_snap) {
		dot_x[i] += (rightKey - leftKey)*_px;
	}
	if (uni_ypos > u_snap) && (uni_ypos < d_snap) {
		dot_y[i] += (downKey - upKey)*_px;
	}
	
	uni_xpos += (rightKey - leftKey)*_px;
	uni_ypos += (downKey - upKey)*_px;
}

uni_xpos = clamp(uni_xpos, l_snap, r_snap);
uni_ypos = clamp(uni_ypos, u_snap, d_snap);
//the problem is that when the dots reach the yanchor their px is 0 and it is the variable risponsible for their spd 
//so they stop moving at all