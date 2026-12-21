#include QMK_KEYBOARD_H

enum combos {
    AGENT_COMBO,
    DICTATE_COMBO,
    COMBO_LENGTH
};

const uint16_t PROGMEM agent_combo[]   = {KC_LEFT, KC_DOWN, COMBO_END};
const uint16_t PROGMEM dictate_combo[] = {KC_RGHT, KC_UP, COMBO_END};

combo_t key_combos[COMBO_LENGTH] = {
    [AGENT_COMBO]   = COMBO(agent_combo, KC_LCTL),
    [DICTATE_COMBO] = COMBO(dictate_combo, KC_RSFT),
};

const uint16_t PROGMEM keymaps[][MATRIX_ROWS][MATRIX_COLS] = {
    [0] = LAYOUT(
        KC_ESC,  KC_1,    KC_2,    KC_3,    KC_4,    KC_5,        KC_6,    KC_7,    KC_8,    KC_9,    KC_0,    KC_BSPC,
        KC_TAB,  KC_Q,    KC_W,    KC_E,    KC_R,    KC_T,        KC_Y,    KC_U,    KC_I,    KC_O,    KC_P,    KC_BSLS,
        KC_LSFT, KC_A,    KC_S,    KC_D,    KC_F,    KC_G,        KC_H,    KC_J,    KC_K,    KC_L,    KC_SCLN, KC_QUOT,
        KC_LGUI, KC_Z,    KC_X,    KC_C,    KC_V,    KC_B,        KC_UP,   MO(1),   KC_N,    KC_M,    KC_COMM, KC_DOT, KC_SLSH, KC_ENT,
                                   KC_LEFT, KC_DOWN, KC_RGHT,     KC_SPC,  KC_RCTL, KC_RALT
    ),
    [1] = LAYOUT(
        KC_GRV,  KC_EXLM, KC_AT,   KC_HASH, KC_DLR,  KC_PERC,     KC_CIRC, KC_AMPR, KC_ASTR, KC_LPRN, KC_RPRN, KC_BSPC,
        KC_TAB,  KC_UNDS, KC_LBRC, KC_RBRC, KC_BSLS, QK_BOOT,     QK_BOOT, RGB_MOD, KC_LCBR, KC_RCBR, KC_PIPE, XXXXXXX,
        KC_LSFT, KC_TILD, KC_MINS, KC_PEQL, XXXXXXX, RGB_MOD,     KC_PSLS, KC_PAST, KC_PMNS, KC_PPLS, KC_PEQL, XXXXXXX,
        KC_LGUI, KC_BRID, KC_BRIU, KC_KB_VOLUME_DOWN, KC_KB_VOLUME_UP, KC_KB_MUTE, MS_UP, MO(0), XXXXXXX, XXXXXXX, XXXXXXX, XXXXXXX, XXXXXXX, KC_ENT,
                                   MS_LEFT, MS_DOWN, MS_RGHT,     KC_SPC,  KC_RCTL, KC_RALT
    )
};
