// Ending-only controller. Edit the data below, not the input/transition machinery.
// Dedicated extracted artwork, one numbered scene per entry; captions remain editable text.
pages = [
 {picture:spr_EndingScene01, text:"In 1944, the last commonly accepted sighting of the ivory-billed woodpecker was recorded."},
 {picture:spr_EndingScene02, text:"Then... silence."},
 {picture:spr_EndingScene03, text:"No nests. No photographs. No confirmed sightings. No calls from the trees."},
 {picture:spr_EndingScene04, text:"But this loss was not a single event. The forests did not suddenly fall silent."},
 {picture:spr_EndingScene05, text:"Habitat destruction, logging, hunting, and human neglect slowly took their toll."},
 {picture:spr_EndingScene06, text:"Survival depended on vast forests filled with ancient, dead, and fallen trees."},
 {picture:spr_EndingScene07, text:"As those forests disappeared, the woodpecker lost its vital habitat."},
 {picture:spr_EndingScene08, text:"In northeastern Louisiana, the Singer Tract offered one last refuge."},
 {picture:spr_EndingScene09, text:"More than 81,000 acres of ancient forest held a final hope."},
 {picture:spr_EndingScene10, text:"People raised funds, spread the word, and tried to buy the land."},
 {picture:spr_EndingScene11, text:"But the logging continued. The ancient forest was cut down."},
 {picture:spr_EndingScene12, text:"Perhaps this is the most heartbreaking part of the story."},
 {picture:spr_EndingScene13, text:"The ivory-billed woodpecker was not simply defeated by nature."},
 {picture:spr_EndingScene14, text:"It was slowly pushed out by a constantly changing world."},
 {picture:spr_EndingScene15, text:"One of North America's most magnificent woodpeckers disappeared within a few generations of human expansion."},
 {picture:spr_EndingScene16, text:"And this is the end of the giant."},
 {picture:spr_EndingScene17, text:"Extinction can begin long before the last individual dies--with the first forest cut down, the first warning ignored."},
 {picture:spr_EndingScene18, text:"What should we do before the next species also becomes history?"}
];
page_index = 0;
shown_characters = 0;
characters_per_second = 42;
fade_alpha = 1;
fade_seconds = 0.30;
phase = "in";
input_armed = false;
finished = false;
return_room = Menu;
local_lighting_managed = true;

// Kept callable for isolated regression tests as well as normal Step input.
tick = function(_dt, _pressed, _held) {
    if (finished) return;
    _dt = clamp(_dt, 0, 0.1);
    // Require a release after room entry and every consumed action.
    // Ignore clicks during fades; never queue them for the next page.
    if (_held) input_armed = false;
    else if (!_pressed) input_armed = true;
    if (phase == "out") {
        fade_alpha = min(1, fade_alpha + _dt / fade_seconds);
        if (fade_alpha >= 1) {
            page_index += 1;
            shown_characters = 0;
            phase = "in";
        }
        input_armed = false;
        return;
    }
    if (phase == "in") {
        fade_alpha = max(0, fade_alpha - _dt / fade_seconds);
        if (fade_alpha <= 0) phase = "ready";
        input_armed = false;
        return;
    }
    var _length = string_length(pages[page_index].text);
    if (_pressed && input_armed) {
        input_armed = false;
        if (shown_characters < _length) {
            shown_characters = _length;
        } else if (page_index == array_length(pages) - 1) {
            finished = true;
        } else if (pages[page_index].picture == pages[page_index+1].picture) {
            page_index += 1;
            shown_characters = 0;
        } else {
            phase = "out";
        }
        return;
    }
    shown_characters = min(_length, shown_characters + characters_per_second * _dt);
};

// The film owns the native video slot until completion, skip, or fallback.
film_path = "OneLastBird-Epilogue.mp4";
film_active = file_exists(film_path) && video_get_status() == video_status_closed;
film_surface = -1;
film_has_frame = false;
film_finished = false;
film_failed = false;
film_wait_seconds = 0;
film_last_position = -1;
film_skip_seconds = 0;
film_hint_seconds = 4;
film_input_armed = false;

close_film = function() {
    if (!film_active) return;

    film_active = false;
    film_surface = -1;
    if (video_get_status() != video_status_closed) video_close();
};

if (film_active) {
    audio_stop_sound(snd_AmbientSound);
    video_open(film_path);
}
