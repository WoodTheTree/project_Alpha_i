/*

//fullscreen 
if keyboard_check_pressed(vk_f11) {
	window_set_fullscreen(!window_get_fullscreen());
}



//movement input
right_key = keyboard_check(ord("D"))
left_key = keyboard_check(ord("A"))
up_key = keyboard_check(ord("W"))
down_key = keyboard_check(ord("S"))


//movement
if (!obj_dialog_manager.dialog_open) {
		xspd = (right_key - left_key) * mov_spd;
		yspd = (down_key - up_key) * mov_spd;
}
else {
	xspd = 0;
	yspd = 0;
}


//dialog check ig? 

if (obj_dialog_manager.dialog_open) {
	if (keyboard_check_pressed(vk_enter)) {
		
		obj_dialog_manager.text_index +=1;
		
		if (obj_dialog_manager.text_index >= array_length(obj_dialog_manager.dialog_text)) {
		obj_dialog_manager.dialog_open = false;
		}
	}
}
// if dialog hasnt been open yet (●'◡'●)
else { 
	var npc = instance_place(x,y,obj_npc_parent);
	if (instance_exists(npc)) {
		show_debug_message("touch npc");
		if (keyboard_check_pressed(vk_enter)) {
			show_debug_message("enter pressed");
			with (obj_dialog_manager) {
				dialog_text = npc.npc_dialog;
				text_index = 0;
				dialog_open = true;
				show_debug_message("dialog open");
				}

			}
		}
}



//sprite
mask_index = sprite[DOWN]
if yspd == 0
 {
    if xspd > 0 {face = RIGHT};
    if xspd < 0 {face = LEFT};
 }
if xspd > 0 && face ==LEFT {face = RIGHT};
if xspd < 0 && face ==RIGHT {face =LEFT};
if xspd == 0
 {
if yspd > 0 {face = DOWN};
if yspd < 0 {face = UP};
 }
 
if yspd > 0 && face == UP {face = DOWN};
if yspd < 0 && face == DOWN {face = UP};
sprite_index = sprite[face];

//wall
if place_meeting(x + xspd , y , obj_wall) == true
   {
	   xspd = 0;
   }
if place_meeting(x  , y + yspd , obj_wall) == true
    {
		yspd = 0;
	}
	
//player movement speed
x += xspd;
y += yspd;

//animation stop
if xspd ==0 && yspd ==0 
{ 
	image_index = 0;
}

depth = -bbox_bottom;
*/
// get dialog manager safely
var dm = instance_find(obj_dialog_manager,0);

//fullscreen 
if keyboard_check_pressed(vk_f11) {
    window_set_fullscreen(!window_get_fullscreen());
}

//movement input
right_key = keyboard_check(ord("D"));
left_key  = keyboard_check(ord("A"));
up_key    = keyboard_check(ord("W"));
down_key  = keyboard_check(ord("S"));

//movement
if (dm == noone || !dm.dialog_open) {
    xspd = (right_key - left_key) * mov_spd;
    yspd = (down_key - up_key) * mov_spd;
}
else {
    xspd = 0;
    yspd = 0;
}

//dialog progress
if (dm != noone && dm.dialog_open) {

    if (keyboard_check_pressed(vk_enter)) {

        dm.text_index += 1;

        if (dm.text_index >= array_length(dm.dialog_text)) {
            dm.dialog_open = false;
        }

    }

}
else {

    var npc = instance_place(x,y,obj_npc_parent);

    if (instance_exists(npc)) {

        if (keyboard_check_pressed(vk_enter)) {

            if (dm != noone) {

                dm.dialog_text = npc.npc_dialog;
                dm.text_index = 0;
                dm.dialog_open = true;

            }

        }

    }

}

//sprite
mask_index = sprite[DOWN];

if yspd == 0 {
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

//wall
if place_meeting(x + xspd , y , obj_wall) {
    xspd = 0;
}

if place_meeting(x , y + yspd , obj_wall) {
    yspd = 0;
}

//player movement
x += xspd;
y += yspd;

//animation stop
if xspd == 0 && yspd == 0 { 
    image_index = 0;
}

depth = -bbox_bottom;
	