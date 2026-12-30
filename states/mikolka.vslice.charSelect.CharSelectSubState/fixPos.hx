package states.mikolka.vslice.charSelect.CharSelectSubState;
import mikolka.vslice.charSelect.CharSelectGF;
import mikolka.funkin.custom.mobile.MobileScaleMode;
import mikolka.funkin.Constants;
import mikolka.funkin.players.Save;
var sec = 0;
MobileScaleMode.gameCutoutSize.x = FlxG.width-1280;
var constGFX = MobileScaleMode.gameCutoutSize.x / 3;
// var constX
var gfClones = [];
var curCharm ;
function onCreatePost() {
    curCharm = getCurrentSelected();
    for (i in 0...2){
        var gfClone = new CharSelectGF(constGFX);
        gfClone.switchGF(Constants.DEFAULT_CHARACTER);
        gfClone.alpha = 0;
        gfClones.push(gfClone);
        insert(members.indexOf(gfChill),gfClone);
    }
    super.playerChillOut.x -= constGFX*2.2;
    super.playerChillOut.x += 40;
    super.playerChill.x -= constGFX*2.2;
    super.playerChill.x += 40;
    super.gfChill.x = constGFX;
    //trace(gfClones);
    //gfClones.add(gfChill);
    //gfClone 
}
function onUpdate(e) {
    
    if (getCurrentSelected()!=curCharm){
        var newGF = gfClones.shift();
        gfClones.push(super.gfChill);
        var oldGF = super.gfChill;
        super.gfChill = newGF;
        //super.gfChill.alpha = 1;
        //trace(gfClones);
        newGF.x = constGFX-200;
        newGF.y = 0;
        newGF.visible = false;
        oldGF.visible = availableChars.exists(curCharm) && Save.instance.charactersSeen.contains(availableChars[curCharm]);
		//gfChill.switchGF(character);
        FlxTween.cancelTweensOf(oldGF);
        FlxTween.cancelTweensOf(newGF);
        FlxTween.tween(oldGF,{"y":-300,"alpha":0},0.2);
        FlxTween.tween(newGF,{"x":constGFX,"alpha":1},0.2);
        curCharm = getCurrentSelected();
    }
}
function onUpdatePost(e) {
    //if (curStep % 4 != 0||curStep==sec)return;
    //trace(camFollow);
    //camFollow.x = ( FlxG.width/2 ) - 0.5 + ( 10 * cursorX ) + ( FlxG.width - 1280 ) / 2; 
    //camFollow.y = ( FlxG.camera.height/2 ) - 0.5 + ( 10 * cursorY );
    //trace(camFollow.x);
    //sec = curStep;
}

