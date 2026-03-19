// obj_ui - Draw GUI Event
draw_set_font(-1);

// --- Barra de vida ---
var bar_x = 20;
var bar_y = 20;
var bar_w = 200;
var bar_h = 20;
var hp_ratio = obj_player.hp / 5; // 5 = hp máximo

// Fondo de la barra
draw_set_color(c_dkgray);
draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + bar_h, false);

// Barra de vida (cambia de color según hp)
if (hp_ratio > 0.6) draw_set_color(c_green);
else if (hp_ratio > 0.3) draw_set_color(c_yellow);
else draw_set_color(c_red);
draw_rectangle(bar_x, bar_y, bar_x + (bar_w * hp_ratio), bar_y + bar_h, false);

// Borde
draw_set_color(c_white);
draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + bar_h, true);

// Texto HP
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_color(c_white);
draw_text(bar_x + bar_w + 10, bar_y + bar_h/2, "HP: " + string(obj_player.hp) + "/5");

// --- Dificultad y vuelta ---
draw_set_halign(fa_right);
draw_set_valign(fa_top);
var txt = "Dificultad: " + string(round(obj_world.difficulty * 10) / 10)
        + "\nVuelta: " + string(obj_world.lap);
draw_text(display_get_gui_width() - 20, 20, txt);

draw_set_halign(fa_left);