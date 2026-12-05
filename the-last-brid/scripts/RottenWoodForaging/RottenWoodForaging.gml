/// World-anchored deadwood food sources; keep the existing six availability keys.
function RottenWoodSprite(_variant)
{
    var _v = clamp(floor(_variant), 0, 2);
    var _time = variable_global_exists("time") ? global.time : 0;
    if (room == Forest && _time >= 5)
        return [spr_ForageStumpA_N, spr_ForageStumpB_N, spr_ForageStumpC_N][_v];
    if (room == Forest && _time >= 3)
        return [spr_ForageStumpA_M, spr_ForageStumpB_M, spr_ForageStumpC_M][_v];
    return [spr_ForageStumpA_D, spr_ForageStumpB_D, spr_ForageStumpC_D][_v];
}

function RottenWoodAvailable(_wood)
{
    return instance_exists(_wood) && global.day <= _wood.DestroyDay
        && is_string(_wood.treeNum) && variable_global_exists(_wood.treeNum)
        && variable_global_get(_wood.treeNum) && _wood.alarm[0] < 0;
}

function RottenWoodTarget(_bird)
{
    if (room != Forest || !instance_exists(_bird) || HunterDeathActive()
        || global.DEnd || global.transition_Day || global.transition_Feed
        || _bird.forage_pending) return noone;
    var _best = noone;
    var _distance = 97;
    for (var _i = 0; _i < instance_number(obj_RottenWood); _i++)
    {
        var _wood = instance_find(obj_RottenWood, _i);
        if (!RottenWoodAvailable(_wood)) continue;
        var _d = point_distance(_bird.x, _bird.y,
            clamp(_bird.x, _wood.bbox_left, _wood.bbox_right),
            clamp(_bird.y, _wood.bbox_top, _wood.bbox_bottom));
        if (_d < _distance) { _distance = _d; _best = _wood; }
    }
    return _best;
}

function RottenWoodBegin(_wood, _bird)
{
    if (_wood == noone || RottenWoodTarget(_bird) != _wood) return false;
    variable_global_set(_wood.treeNum, false);
    _wood.available = false;
    _bird.forage_pending = true;
    global.tree = _wood;
    if (global.day == 7) global.TreeExplode = true;
    _bird.xspd = 0; _bird.yspd = 0; _bird.fly = false; _bird.trans = false;
    if (!_bird.FkeyCD)
    {
        _bird.FkeyCD = true;
        audio_play_sound(snd__buttonClick, 0, false);
        _bird.alarm[4] = 10;
    }
    global.YT = false;
    _wood.alarm[0] = 5;
    return true;
}

/// Original wood, with crawling food cues only while this source is available.
function RottenWoodLarvaSurface(_variant, _x)
{
    static _paths = [[[-400,-180],[-390,-171],[-380,-177],[-370,-180],[-360,-177],[-350,-170],[-340,-163],[-330,-161],[-320,-156],[-310,-156],[-300,-156],[-290,-154],[-280,-151],[-270,-143],[-260,-147],[-250,-149],[-240,-145],[-230,-149],[-220,-144],[-210,-135],[-200,-135],[-190,-128],[-180,-128],[-170,-130],[-160,-130],[-150,-122],[-140,-124],[-130,-127],[-120,-127],[-110,-125],[-100,-124],[-90,-128],[-80,-124],[-70,-120],[-60,-121],[-50,-119],[-40,-114],[-30,-109],[-20,-115],[-10,-108],[0,-109],[10,-111],[20,-111],[30,-117],[40,-114],[50,-107],[60,-107],[70,-110],[80,-116],[90,-118],[100,-116],[110,-122],[120,-121],[130,-117],[140,-119],[150,-122],[160,-127],[170,-133],[180,-133],[190,-129],[200,-127],[210,-132],[220,-135],[230,-139],[240,-133],[250,-131],[260,-133],[270,-136],[280,-143],[290,-145],[300,-147],[310,-149],[320,-147],[330,-153],[340,-156],[350,-157],[360,-161],[370,-159],[380,-160],[390,-165],[400,-167]],[[-400,-251],[-390,-253],[-380,-250],[-370,-251],[-360,-255],[-350,-257],[-340,-256],[-330,-244],[-320,-247],[-310,-239],[-300,-230],[-290,-229],[-280,-233],[-270,-229],[-260,-217],[-250,-217],[-240,-214],[-230,-221],[-220,-215],[-210,-215],[-200,-218],[-190,-220],[-180,-225],[-170,-225],[-160,-220],[-150,-214],[-140,-215],[-130,-208],[-120,-200],[-110,-197],[-100,-202],[-90,-209],[-80,-206],[-70,-205],[-60,-209],[-50,-200],[-40,-191],[-30,-187],[-20,-187],[-10,-189],[0,-185],[10,-186],[20,-187],[30,-190],[40,-197],[50,-195],[60,-202],[70,-202],[80,-207],[90,-205],[100,-197],[110,-192],[120,-193],[130,-193],[140,-184],[150,-181],[160,-184],[170,-184],[180,-185],[190,-176],[200,-176],[210,-181],[220,-185],[230,-184],[240,-186],[250,-193],[260,-192],[270,-192],[280,-194],[290,-190],[300,-187],[310,-193],[320,-200],[330,-202],[340,-207],[350,-205],[360,-203],[370,-208],[380,-205],[390,-206],[400,-209]],[[-400,-217],[-390,-212],[-380,-209],[-370,-212],[-360,-203],[-350,-202],[-340,-204],[-330,-192],[-320,-188],[-310,-188],[-300,-192],[-290,-197],[-280,-197],[-270,-195],[-260,-190],[-250,-188],[-240,-186],[-230,-180],[-220,-178],[-210,-177],[-200,-178],[-190,-182],[-180,-186],[-170,-192],[-160,-192],[-150,-196],[-140,-191],[-130,-189],[-120,-188],[-110,-192],[-100,-197],[-90,-199],[-80,-202],[-70,-207],[-60,-204],[-50,-206],[-40,-209],[-30,-205],[-20,-205],[-10,-203],[0,-200],[10,-193],[20,-197],[30,-194],[40,-184],[50,-182],[60,-184],[70,-184],[80,-183],[90,-182],[100,-187],[110,-190],[120,-188],[130,-186],[140,-189],[150,-192],[160,-196],[170,-194],[180,-197],[190,-199],[200,-194],[210,-188],[220,-187],[230,-186],[240,-182],[250,-180],[260,-181],[270,-185],[280,-192],[290,-194],[300,-189],[310,-190],[320,-194],[330,-199],[340,-202],[350,-205],[360,-199],[370,-202],[380,-207],[390,-206],[400,-203]]];
    var _path = _paths[clamp(floor(_variant),0,2)];
    for (var _i=1;_i<array_length(_path);_i++)
    {
        if (_x <= _path[_i][0])
        {
            var _a=_path[_i-1];var _b=_path[_i];
            return lerp(_a[1],_b[1],clamp((_x-_a[0])/max(1,_b[0]-_a[0]),0,1));
        }
    }
    return _path[array_length(_path)-1][1];
}

function RottenWoodDraw()
{
    var _filter=gpu_get_texfilter();gpu_set_texfilter(false);
    draw_self();
    if (RottenWoodAvailable(id) && !global.DEnd && !HunterDeathActive())
    {
        var _view=MidgroundChunksView();
        if (bbox_right>=_view[0] && bbox_left<=_view[0]+_view[2])
        {
            RottenWoodScentDraw();
            var _phase=ForestWindPhase();
            static _worms=[[spr_Worm1,spr_Worm2,spr_Worm3],[spr_Worm1_M,spr_Worm2_M,spr_Worm3_M],[spr_Worm1_N,spr_Worm2_N,spr_Worm3_N]];
            var _pose=floor(current_time*.008) mod 12;
            for(var _i=0;_i<3;_i++)
            {
                var _x=RottenWoodCueX(log_variant,_i)+[0,1,2,3,2,1,0,-1,-2,-3,-2,-1][(_pose+_i*4) mod 12];
                var _y=RottenWoodLarvaSurface(log_variant,_x)-22;
                // Exact collectible artwork, complete rather than sliced icon pixels.
                draw_sprite_ext(_worms[_phase][_i],0,
                    round(x+(_x-20)*image_xscale),round(y+_y*image_yscale),
                    .65*image_xscale,.65*image_yscale,0,c_white,image_alpha);
            }
        }
    }
    gpu_set_texfilter(_filter);
}

/// Use the original standalone F-key prompt and its original GUI position.
function RottenWoodPromptDraw(_bird)
{
    if (RottenWoodTarget(_bird) == noone) return;
    draw_sprite(spr_Fkey, 0, 616, 616);
}
