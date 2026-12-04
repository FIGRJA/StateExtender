package substates.substates.PauseSubState;


import flixel.addons.transition.FlxTransitionableState;
import openfl.display.BitmapData;
import flixel.graphics.tile.FlxDrawBaseItem;

var difsM = false;
var doble = false;
var a = false;
function onUpdate(e) {
    if (controls.ACCEPT){
        //steps +=1;
        //close();
        if (((difsM&&menuItems[curSelected] != "BACK")||menuItems[curSelected] == "Restart Song")&&!doble){
            trace("jii");
            PlayState.prevCamFollow = game.camFollow;
            //var obj = new FlxObject();
            game.camFollow.setPosition(game.camGame.viewX+game.camGame.viewWidth/2,game.camGame.viewY+game.camGame.viewHeight/2);
            //trace(obj);
            //PlayState.prevCamFollow = obj;
            setGlobalVar("prewZoom",FlxG.camera.zoom);
            takeScreenHUD();
            super.camera.visible = false;
            FlxTransitionableState.skipNextTransIn = true;
            FlxTransitionableState.skipNextTransOut = false;
        }
        doble = true;
        //a = true;
        //takeScreenHUD();

    }else
        doble = false;
}
function onUpdatePost(e) {
    difsM = difficultyChoices==menuItems;
}
function takeScreenHUD() {
    var bit = new BitmapData(FlxG.width, FlxG.height, true, 0x00FFFFFF);
    for (i in 0...(FlxG.cameras.list.length-1)){
        var cam = FlxG.cameras.list[i];
        if (i <= FlxG.cameras.list.indexOf(game.camGame) || cam == super.camera) continue;
        //var mat = new openfl.geom.Matrix(1, 0, 0, 1,cam.width/2, cam.height/2);
        //trace(cam._headOfDrawStack);
        //trace(FlxDrawBaseItem.drawCalls);
        //cam.draw();
        //cam.render();
        //trace(FlxDrawBaseItem.drawCalls);
        //bit.draw(cam.flashSprite);
        bit.draw(cam.canvas);
    }
    //previousLoadingScreen = bit;
    setGlobalVar('previousLoadingScreen',bit);
    previousLoadingScreen = new FlxSprite(0, 0, bit.clone());
    previousLoadingScreen.setGraphicSize(FlxG.width,FlxG.height);
    previousLoadingScreen.updateHitbox();
    previousLoadingScreen.camera = game.camOther;
    game.add(previousLoadingScreen);
    //takes=true;
}
function onDrawPost() {
    if (a){
        takeScreenHUD();
        a = false;
    }
}