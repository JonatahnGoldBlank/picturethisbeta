var picKey = keyboard_check_pressed(ord("X"));

if !global.pic_taken {
	//delete old picture
	if sprite_exists(spr_picture){
		sprite_delete(spr_picture);
	}
}

if picKey && can_takephoto {
	global.pic_taken = true;
	//delete old picture
//	if spr_picture != noone {
//		sprite_delete(spr_picture);
//	}
	
	//get surface
	var surf = application_surface;
	var spr = sprite_create_from_surface(
	surf, 
	0, 
	0, 
	surface_get_width(surf), 
	surface_get_height(surf), 
	false, 
	false, 
	0, 
	0
	);
	
	spr_picture = spr;
	can_takephoto = false;
} 

if spr_picture != noone {
	//change x and y of the picture
	var pic_spd = 3;
	if pic_x < 100 {pic_x += pic_spd };
	if pic_y < 10 {pic_y += pic_spd };
} 

if global.pic_taken {
	if opac <= 1 {
		opac += 0.07;
}
	
	if !global.button_showed {
	var b1=	instance_create_depth(450, 300, -99, Obj_next);
	var b2=	instance_create_depth(450, 380, -99, Obj_button_restart);
		//global.button_showed = true;
	}
	
	
//	if !global.button_showed {
//		global.pic_taken = false;
//	}
}

if !global.pic_taken {
	can_takephoto = true;
}