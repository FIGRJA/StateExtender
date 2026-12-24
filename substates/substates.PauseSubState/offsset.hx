package substates.substates.PauseSubState;
import backend.ClientPrefs;
var text ;
function onSubstateCreate(ss) {
    text = new FlxText(FlxG.width-165,FlxG.height-22,163,"",15);
    ss.add(text);
}
var col = -0.5;
function onUpdatePost(e) {
    text.text = "audio offset: "+ClientPrefs.data.noteOffset;
    if (FlxG.keys.pressed.SHIFT){
        var old = ClientPrefs.data.noteOffset;

        if (controls.UI_LEFT_P){
            ClientPrefs.data.noteOffset -=1;
            col = -0.5;
        }
        if (controls.UI_RIGHT_P){
            ClientPrefs.data.noteOffset +=1;
            col = -0.5;
        }
        if (controls.UI_LEFT){
            if (col>=0)
                ClientPrefs.data.noteOffset -= 1;
            col += e;
        }
        if (controls.UI_RIGHT){
            if (col>=0)
                ClientPrefs.data.noteOffset += 1;
            col += e;
        }
        if (controls.RESET){
            ClientPrefs.data.noteOffset = 0;
        }

        if(old!=ClientPrefs.data.noteOffset){//its wrong but...
            FlxG.sound.music.time = Conductor.songPosition + ClientPrefs.data.noteOffset/*  - old */;
            // Conductor.songPosition += ClientPrefs.data.noteOffset - old;
            Conductor.offset = -ClientPrefs.data.noteOffset;
        }
    }
}
function onSubstateDestroy(ss) {
    //trace( ClientPrefs.data.noteOffset - old);
}