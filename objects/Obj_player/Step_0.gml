var leftKey = keyboard_check(vk_left);
var rightKey = keyboard_check(vk_right);
var downKey = keyboard_check(vk_down);
var upKey = keyboard_check(vk_up);

xspd = (rightKey - leftKey) * move_spd;
yspd = (downKey - upKey) * move_spd;


x += xspd;
y += yspd;

//set_sprite

if yspd == 0
{
	if xspd > 0 {face = RIGHT};
	if xspd < 0 {face = LEFT};
}
if xspd > 0 && face == LEFT {face = RIGHT};
if xspd < 0 && face == RIGHT {face = LEFT};

if xspd == 0 {
	if yspd > 0 {face = DOWN};
	if yspd < 0 {face = UP};
}
if yspd > 0 && face == UP {face = DOWN};
if yspd < 0 && face == DOWN {face = UP};

sprite_index = sprite[face];

//animate
if xspd == 0 && yspd == 0 {
	image_index = 0;
}

depth = -bbox_bottom;