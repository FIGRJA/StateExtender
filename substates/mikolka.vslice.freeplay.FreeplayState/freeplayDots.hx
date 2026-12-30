//package states.mikolka.vslice.ui.MainMenuState;
import mikolka.vslice.freeplay.FreeplayState;
import flixel.math.FlxBasePoint as FlxPoint;
import psychlua.ModchartSprite;
import mikolka.funkin.custom.mobile.MobileScaleMode;
//import mikolka.compatibility.ModsHelper;
//import openfl.filters.ShaderFilter;
//import shaders.BlueFade;
<<<<<<< HEAD
var constGFX = MobileScaleMode.gameCutoutSize.x *2 / 7;
var created:Bool = false;
var dots:Array = [];
final DEFAULT_DOTS_GROUP_POS:Array<Int> = [320+constGFX, 175];
=======
var constGFX = MobileScaleMode.gameCutoutSize.x / 3;
var created:Bool = false;
var dots:Array = [];
final DEFAULT_DOTS_GROUP_POS:Array<Int> = [200+constGFX, 175];
>>>>>>> b8805fa (fix freeplayDots pos)
final groupOffset:Float = 14.7*2;
final maxDotsPerRow:Int = 10;
var lastcursong ;
var lastcurdiff ;
var timerCon;var black ;

//var fadeShader:BlueFade = new BlueFade();
//function onSubstateCreate() {
//    
//	var fadeShaderFilter:ShaderFilter = new ShaderFilter(fadeShader);
//	ModsHelper.setFiltersOnCam(rankCamera, [fadeShaderFilter]);
//}
function cheekExit(dot) {
    for (i in super.exitMovers.keys()) if (i[0] == dot) return;
    super.exitMovers.set([dot],{
        x: dot.x-300,
        speed: 0.42
    });
    //trace("replayced exit "+exitMovers);
        //trace("cheekExit: dots=" + dots.length + " firstAlive=" + (dots[0]?.alive) + " sameRef=" + (exitMovers.get(dots) != null));
}
function cheekExitChar(dot_) {
    for (i in super.exitMoversCharSel.keys()) if (i[0] == dot_) return;
    super.exitMoversCharSel.set([dot_],{
        y: dot_.y-270,
        speed: 0.8,
        wait: 0.1
    });
    //trace("replayced Char");
}
function onSubstateCreate() {
    //createDots();
}
function createDots() {
    destroy();
    //var _flxPoint = Type.getClass(grpDifficulties.velocity);
        var maxDotsPerRowC = Math.floor(diffIdsTotal.length/(Math.floor(diffIdsTotal.length/maxDotsPerRow)+1));
        //trace(Type.getClassName(Type.getClass(grpDifficulties.velocity)));
        //trace(new _flxPoint(1,42));
        for (d in diffIdsTotal){
            var dot = new ModchartSprite();
            //dot.reset();
            dot.loadGraphic(Paths.image('freeplay/seperator'));
            dot.x = DEFAULT_DOTS_GROUP_POS[0] + groupOffset * (dots.length%maxDotsPerRowC);
            dot.x -= groupOffset * (Math.min(diffIdsTotal.length,maxDotsPerRowC)) / 2; 
            dot.y = DEFAULT_DOTS_GROUP_POS[1] + groupOffset * Math.floor(dots.length/maxDotsPerRowC);
            //dot.velocity = new _flxPoint();
            //dot.velocity = new FlxPoint(0,0);
            dot.camera = funnyCam;
            //dot.scrollFactor.set(3,1);
            //trace(dot.x+" "+dot.y);
            super.add(dot);
            dots.push(dot);
            //trace(dot);
            cheekExit(dot);
            cheekExitChar(dot);
        }
        //trace();
        created = true;
        //trace("map id in cheekExit: " + exitMovers);
        //trace("map id in BACK:      " + FreeplayState.instance.exitMovers);
        //trace("same? " + (exitMovers == FreeplayState.instance.exitMovers));
}
function onUpdatePost(e) {
    //if (subState==null){destroy();return;}
    //if (Type.getClassName(Type.getClass(subState))!="mikolka.vslice.freeplay.FreeplayState")return;
    if (diffIdsTotal.length != dots.length){
        createDots();
    }else {
        for (d in dots){
            cheekExit(d);
            cheekExitChar(d);
        }
    }
    //if (busy){
    //}
    //trace(dots.length, dots[0]?.alive);
    if (lastcursong != curSelected||lastcurdiff !=currentDifficulty){
        lastcursong = curSelected;
        var chee = lastcursong!=0?(d)->{return super.curCapsule.songData.songDifficulties.contains(d);}:(_)->{return true;};
        for (d in diffIdsTotal){
            dots[diffIdsTotal.indexOf(d)].alpha = chee(d)?1:0.4;
            dots[diffIdsTotal.indexOf(d)].color = currentDifficulty==d?0xFFFFFFFF:0xFF666666;
        }
        //if (super.controls.FAVORITE){
        //for (grpSpr in exitMovers.keys())
		//	{
		//		var moveData = exitMovers.get(grpSpr);
		//		if (moveData == null)
		//			continue;
//////
		//		for (spr in grpSpr)
		//		{
		//			if (spr == null)
		//				continue;
//////
		//			var funnyMoveShit:MoveData = moveData;
//////
		//			var moveDataX = funnyMoveShit.x ?? spr.x;
		//			var moveDataY = funnyMoveShit.y ?? spr.y;
		//			var moveDataSpeed = funnyMoveShit.speed ?? 0.2;
		//			var moveDataWait = funnyMoveShit.wait ?? 0.0;
//////
		//			FlxTween.tween(spr, {x: moveDataX, y: moveDataY}, moveDataSpeed, {ease: FlxEase.expoIn});
//////
		//			//longestTimer = Math.max(longestTimer, moveDataSpeed + moveDataWait);
		//		}
		//	}
        //}
        
    }
    if (dj!=null){
        //trace(dj.currentState);
        if (dj.currentState == "Confirm"&&timerCon==null){
            timerCon = styleData?.getStartDelay() ?? 0.2;
		    funnyCam.filtersEnabled = true;
		    fadeShader.fade(1.0, 0, timerCon/6, {ease: FlxEase.quadIn,startDelay: timerCon*4/6});
            //black = new FlxSprite(0,0);
            //black.makeGraphic(FlxG.width,FlxG.height,0xFF000000);
            //black.alpha = 0;
            //black.camera = FlxG.cameras.list[FlxG.cameras.list.length-1];
            ////black.cameras = [rankCamera];
            //FlxG.state.subState.add(black);
            //FlxTween.tween(black,{'alpha': 1},timerCon/4,{startDelay: timerCon*3/4});
            trace("alarm "+timerCon);
        }
    }
}
function destroy() {
    if(!created)return;
    //trace("destroy");
    created = false;
    for (d in dots){
        d.destroy();
    }
    //dots = [];
    //black?.destroy();
}
function onDestroy() {
    destroy();
}