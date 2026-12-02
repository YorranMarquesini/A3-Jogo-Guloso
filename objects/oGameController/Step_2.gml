var _pad = scr_gamepad_slot();

// ============================================================
//  F11 alterna tela cheia.
//
//  Repare no que NÃO tem mais aqui: nenhum view_set_wport com o
//  tamanho da janela. Era isso que fazia a tela cheia bagunçar.
//  Tela cheia só muda o tamanho da JANELA — o GameMaker estica
//  a tela interna pra dentro dela.
// ============================================================

if (keyboard_check_pressed(fullscreen_key)) {
    var _indo_pra_tela_cheia = !window_get_fullscreen();
    window_set_fullscreen(_indo_pra_tela_cheia);

    // saindo da tela cheia: pede de volta o tamanho de janela escolhido
    if (!_indo_pra_tela_cheia && variable_global_exists("win_want_w")) {
        window_request_size(global.win_want_w, global.win_want_h);
    }
}

// O GameMaker redimensiona a application_surface sozinho quando a janela
// muda de tamanho. Isto desfaz e mantém a resolução do jogo travada.
if (screen_needs_fix()) {
    screen_apply_base();
}

// Insiste no tamanho de janela pedido até o Windows obedecer.
window_apply_pending();

// ENTER pausa somente durante gameplay livre.
if (instance_exists(oPlayer)
&& !(instance_exists(oCagliostro) && oCagliostro.state == "dying")
&& !instance_exists(oBossBriefing)
&& !instance_exists(oPauseMenu)
&& !instance_exists(oGameOver)
&& !instance_exists(obj_dialogo)
&& !instance_exists(oCagliostroCutscene)
&& !instance_exists(oStageTransition)
&& !instance_exists(oPhase2Landing)) {
    var _dir = pad_directions(_pad);
    if (!global.god_mode && cheat_step(god_sequence, _dir, _pad)) {
        global.god_mode = true;
    } else if (controls_read(Bind.pause, _pad)) {
        cheat_history = [];
        instance_create_depth(0, 0, -10000, oPauseMenu);
    }
} else {
    cheat_history = [];
}
