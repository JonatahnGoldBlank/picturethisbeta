x = mouse_x;
y = mouse_y;

x = clamp(x, 0, room_width);
y = clamp(y, 0, room_height);

if place_meeting(x, y, Obj_start_button){
	if mouse_check_button_pressed(mb_left){
		warp = instance_create_depth(0,0, -99, Obj_warp);
	}
}

//if instance_exists(warp){
//	show_debug_message("sgdhsdh");
//	if (warp.image_index == warp.image_number -1){
//		room_goto(Rm_paris);
//	}
//}

if !global.pic_taken && (room != Rm_transition) && (room != Rm_liminal) {
	visible = false;
} else if (global.pic_taken) {visible = true};