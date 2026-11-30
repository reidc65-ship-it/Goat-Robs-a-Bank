var target_music = -1;

switch (room) {
    case rm_farm:
    case rm_barn:
        target_music = farm_music;
        break;

    case Room1:
        target_music = heist_music;
        break;
}

if (target_music != current_music) {
    if (current_music != -1) {
        audio_stop_sound(current_music);
    }

    current_music = target_music;

    if (current_music != -1) {
        audio_play_sound(current_music, 1, true);
    }
}