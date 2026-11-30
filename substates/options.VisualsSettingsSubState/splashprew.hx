package substates.options.VisualsSettingsSubState;

import objects.SustainSplash;
import flixel.math.FlxRect;
import objects.NoteSplash.PixelSplashShaderRef;
import objects.Note;
import shaders.RGBPalette.RGBShaderReference;
import flixel.group.FlxGroup.FlxTypedGroup;
import backend.MusicBeatState;
import backend.Conductor;
//function onCreatePost() {
//    for( o in optionsArray){
//        if (o.variable=="holdSkin"){
//            o.onChange = 
//        }
//
//    }
//}

var grpHoldSplashes:FlxTypedGroup;
function onSubstateCreate() {
    
    grpHoldSplashes = new FlxTypedGroup();
    super.add(grpHoldSplashes);
    SustainSplash.startCrochet = Conductor.stepCrochet;
    SustainSplash.frameRate = Math.floor(24 / 100 * Conductor.bpm);
		for (note in notes.members){
		var holdSplash:SustainSplash = new SustainSplash();
		holdSplash.alpha = 0.0001;
        holdSplash.x = 100;
        holdSplash.y = 100;
		note.useRGBShader = true;
			//var swagNote:Note = new Note(spawnTime, noteColumn, oldNote);
		}
}
var playHold = false;
var beats = 0;
function onUpdate(e) {
    Conductor.songPosition = FlxG.sound.music.time;
}

function onUpdatePost(e) {
    if (curOption.variable.indexOf("hold")==0){
        if(!super.notesShown)
        {
            for (note in notes.members)
            {
                FlxTween.cancelTweensOf(note);
                FlxTween.tween(note, {y: noteY}, Math.abs(note.y / (200 + noteY)) / 3, {ease: FlxEase.quadInOut});
            }
        }
        super.notesShown = true;
        playHold = true;
    }else{
		if (playHold) {
			clearSplashPool();
			for (i in 0...notes.members.length){
				notes.members[i].animation.play("static",true,false);
				notes.members[i].rgbShader.enabled = false;
			}
		}
        playHold = false;
    }
    if ((curBeat!=beats) && playHold){
        beats = curBeat;
        spawnHoldSplash(curBeat%2==0);
    }
    //for( i in grpHoldSplashes.members){
    //    //trace(i);
    //    //i.update(e);
    //    i.setPosition(i.strumNote.x, i.strumNote.y);
    //}
	//if(FlxG.state.persistentUpdate) MusicBeatState.timePassedOnState += e;
    
}
function clearSplashPool() {
    for (sp in grpHoldSplashes.members) {
        if (sp == null) continue;
        if (sp.animation != null) {
            sp.animation.finishCallback = null;
            sp.animation.stop();
        }
        sp.kill();
        //sp.destroy();          // если хочешь реально освободить (текстуры/шейдер)
    }
    grpHoldSplashes.clear();
}

function spawnHoldSplash(ends) {
    //trace(ends);
    //var end:Note = note.isSustainNote ? note.parent.tail[note.parent.tail.length - 1] : note.tail[note.tail.length - 1];
	clearSplashPool();
    for (i in 0...notes.members.length){
    	var splash:SustainSplash = grpHoldSplashes.recycle(SustainSplash);
        setupSusSplash(splash,notes.members[i],i,ends);
        splash.camera = FlxG.camera;
		notes.members[i].animation.play(ends?"static":"pressed",true,false);
		notes.members[i].rgbShader.enabled = !ends;
        //grpHoldSplashes.add(splash);
        //trace(splash.y);
        //trace(splash.x);
        //trace(notes.members[i]);
    }
    //trace( grpHoldSplashes.members);
}
 function setupSusSplash(sp,strum:StrumNote,noteNum, isEnd):Void
	{
		//if (!isEnd) return;
		//final lengthToGet:Int = !daNote.isSustainNote ? daNote.tail.length : daNote.parent.tail.length;
		//final timeToGet:Float = !daNote.isSustainNote ? daNote.strumTime : daNote.parent.strumTime;
		//final timeThingy:Float = (startCrochet * lengthToGet + (timeToGet - Conductor.songPosition + ClientPrefs.data.ratingOffset)) / playbackRate * .001;

		//var tailEnd:Note = !daNote.isSustainNote ? daNote.tail[daNote.tail.length - 1] : daNote.parent.tail[daNote.parent.tail.length - 1];

		sp.animation.play('hold', true, false, 0);//trace(sp.animation.curAnim?.name, sp.animation.curAnim?.looped);
		if (sp.animation.curAnim != null)
		{
			//sp.animation.curAnim.frameRate = sp.frameRate;
			sp.animation.curAnim.frameRate = 24;
			sp.animation.curAnim.looped = true;
			
		}
		sp.clipRect = new FlxRect(0, 0, sp.frameWidth, sp.frameHeight);

		//if (daNote.shader != null)
		//{
			new RGBShaderReference(sp, Note.initializeGlobalRGBShader(noteNum));
			//sp.shader = new PixelSplashShaderRef().shader;
			//sp.shader.data.r.value =  strum.shader.data.r.value;
			//sp.shader.data.g.value =  strum.shader.data.g.value;
			//sp.shader.data.b.value =  strum.shader.data.b.value;
			//sp.shader.data.mult.value = ClientPrefs.data.arrowRGB[].mult.value;
		//}

		sp.strumNote = strum;
		sp.alpha = ClientPrefs.data.holdSplashAlpha;
		sp.offset.set(108, 100);

		//if (sp.timer != null)
		//	sp.timer.cancel();

		if (ClientPrefs.data.holdSplashAlpha != 0 && isEnd){
			//timer = new FlxTimer().start(timeThingy, (idk:FlxTimer) ->
			//{
				//if (sp.animation != null)
				//{
					
					sp.alpha = ClientPrefs.data.holdSplashAlpha ;
					sp.animation.play('end', true, false, 0);
					if (sp.animation.curAnim != null)
					{
						sp.animation.curAnim.looped = false;
						sp.animation.curAnim.frameRate = 24;
					}
					sp.clipRect = null;
					sp.animation.finishCallback = (idkEither:Dynamic) ->
					{//trace('finish end', sp.alive);
					    sp.kill();
					}
					return;
				//}
				//sp.kill();
			}
			//});
	}