sala_inicial = IntroCutscene;
global.god_mode = false;
if (!variable_global_exists("dev_mode")) global.dev_mode = false;
menu_principal = ["JOGAR", "OPCOES", "CREDITOS", "SAIR"];
if (global.dev_mode) array_push(menu_principal, "DEV MODE");
opcoes = menu_principal;
seletor_aberto = false;
fases = [Tutoras, Room1, BossRoom, Fase2, Fase2Boss];
opcoes_fases = ["TUTORIAL", "FASE 1", "CHEFE DA FASE 1", "FASE 2", "CHEFE DA FASE 2", "CUTSCENES", "VOLTAR"];
cenas = [
    { titulo: "INTRO DO ESTUDIO", destino: StudioIntro },
    { titulo: "CENA INICIAL", destino: IntroCutscene },
    { titulo: "TRANSICAO DE FASE", destino: PhaseTransition },
    { titulo: "FINAL BOM", destino: FinalCutscene, ruim: false },
    { titulo: "FINAL RUIM", destino: FinalCutscene, ruim: true },
    { titulo: "CREDITOS FINAIS", destino: FinalCredits }
];
opcoes_cenas = [];
for (var i = 0; i < array_length(cenas); i++) array_push(opcoes_cenas, cenas[i].titulo);
array_push(opcoes_cenas, "VOLTAR");
galeria_aberta = false;

function abrir_seletor_dev(_galeria, _selecao) {
    seletor_aberto = true;
    galeria_aberta = _galeria;
    opcoes = _galeria ? opcoes_cenas : opcoes_fases;
    total_opcoes = array_length(opcoes);
    opcao_selecionada = _selecao;
    menu_selection_time = 0;
}

dev_sequence = [Bind.up, Bind.down, Bind.up, Bind.down, Bind.left, Bind.right, Bind.left, Bind.right, Bind.attack, Bind.toss];
cheat_history = [];
total_opcoes = array_length(opcoes);
opcao_selecionada = 0;
largura_opcao = 300;
altura_opcao = 46;

if (dev_cena_em_exibicao()) {
    abrir_seletor_dev(true, global.dev_cena);
    global.dev_cena = -1;
}

// Cada abertura do jogo escolhe uma paisagem e a mantem ao voltar de outras salas.
var _menu_path = working_directory + "menu/";
menu_sprites = [
    sprite_add(_menu_path + "menu_dawn_clean.png", 1, false, false, 0, 0),
    sprite_add(_menu_path + "menu_temple_clean.png", 1, false, false, 0, 0),
    sprite_add(_menu_path + "menu_wasteland_clean.png", 1, false, false, 0, 0)
];
if (!variable_global_exists("menu_variant")) {
    randomize();
    global.menu_variant = irandom(array_length(menu_sprites) - 1);
}
menu_variant = global.menu_variant;
menu_background = menu_sprites[menu_variant];
menu_time = 0;
menu_selection_time = 0;

// Cor ambiental de cada tela: amanhecer, templo e mundo poluido.
menu_accent = [make_color_rgb(147, 190, 88), make_color_rgb(87, 181, 132), make_color_rgb(190, 145, 61)];

menu_mouse_x = -1;
menu_mouse_y = -1;
