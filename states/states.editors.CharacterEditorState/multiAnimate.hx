//package states.states.editors.CharacterEditorState;
//return;
import backend.ui.PsychUIButton;
import backend.ui.PsychUIInputText;
import animate.FlxAnimate;
import animate.frames.FlxAnimateFrames;
//import flxanimate.PsychFlxAnimate as FlxAnimate;
import Reflect;
//this.set("FlxAnimate",Type.typeof("flxanimate.PsychFlxAnimate"));
var state;

var imageInputText:PsychUIInputText;
function onCreatePost() {
    state = FlxG.state;
	var tab_group = state.UI_characterbox.getTab('Character').menu;
    imageInputText = new PsychUIInputText(15, 30, 200, character.imageFile, 8);
    //tab_group.remove(state.imageInputText);
    //tab_group.add(imageInputText);
    //var oldOCI = state.imageInputText.onChange ?? (_,_)->{};
    //state.imageInputText.onChange = (ls,s)->{
    //    //oldOCI(ls,s);
    //    trace(ls);
    //    trace(s);
    //    imageInputText.text = s;
    //};
    var reloadImage:PsychUIButton = new PsychUIButton(imageInputText.x + 210, imageInputText.y - 3, "Reload Image", function()
    {
        trace("hi "+super.imageInputText.text);
        var lastAnim = state.character.getAnimationName();
        state.character.imageFile = imageInputText.text;
        try{
			super.character.imageFile = super.imageInputText.text;
			super._char = super.imageInputText.text;
            //state.reloadCharacterImage();
            //state.addCharacter(true);
            reloadCharacterImageMultiAAtlas();
        }catch(e:Dynamic){
            trace(e);
            //reloadCharacterImageMultiAAtlas();
        }
        //if (!state.character.isAnimationNull())
        //{
        //    state.character.playAnim(lastAnim, true);
        //}
    });

    for (b in tab_group){
        if (b.label == "Reload Image"){
            tab_group.remove(b);
            tab_group.add(reloadImage);
            trace("found");
            break;
        }}
}

function reloadCharacterImageMultiAAtlas()
{
    var lastAnim:String = state.character.getAnimationName();
    var anims:Array<AnimArray> = state.character.animationsArray.copy();

    //state.character.atlas = FlxDestroyUtil.destroy(state.character.atlas);
    //state.character.isAnimateAtlas = false;
    //state.character.color = FlxColor.WHITE;
    //state.character.alpha = 1;
    //already done

    //if (Paths.fileExists('images/' + state.character.imageFile + '/Animation.json', TEXT))
    //{
    //state.character.atlas = new FlxAnimate();
    //state.character.atlas.showPivot = false;
    //    try
    //    {
    //        Paths.loadAnimateAtlas(character.atlas, character.imageFile);
    //    }
    //    catch (e:Dynamic)
    //    {
    //        FlxG.log.warn('Could not load atlas ${character.imageFile}: $e');
    //    }
    //}
    //else
    //{
    var a = multiAnimate(super.imageInputText.text.split(','));
    trace(a);
      state.character.frames = a;
      trace("done");
    state.character.isAnimateAtlas = true;
    //}

    for (anim in anims)
    {
        var animAnim:String = '' + anim.anim;
        var animName:String = '' + anim.name;
        var animFps:Int = anim.fps;
        var animLoop:Bool = !!anim.loop; // Bruh
        var animIndices:Array<Int> = anim.indices;
        state.addAnimation(animAnim, animName, animFps, animLoop, animIndices);
    }

    if (anims.length > 0)
    {
        if (lastAnim != '')
            state.character.playAnim(lastAnim, true);
        else
            state.character.dance();
    }
}
var lastTextImage = '';
function onUpdatePost(e) {
    if (imageInputText.text!=lastTextImage ){
        imageInputText.text = super.imageInputText.text;
        lastTextImage = super.imageInputText.text;
    }
}
function formatIntToString(val:Int, count:Int) {
	if (val < 0)
		count -= 1;
	var s:String = "";
	// val = Math.abs(val);
	for (i in 0...count) {
		s = val % 10 + s;
		val = Std.int(val / 10);
	}
    trace(s);
	return s;
}
function addAtlas(atlas,frames) {
    if (frames.parent == null)
        throw "Cannot add atlas with null parent";
    trace(Type.getClassName(Type.getClass(atlas)));
    //atlas.parents ??= [];
    //if (atlas.parents.indexOf(frames.parent) == -1)
    //    atlas.parents.push(frames.parent);
    for (frame in frames.frames)
        atlas.pushFrame(frame);
    return atlas;
    
}
function multiAnimate(keys) {
    try{
        var CFrames = new FlxAnimateFrames();
        for (key in keys){
            trace(key);
            var extraFrames = Paths.loadAnimateAtlas(key);
            trace(extraFrames);
            CFrames.combineAtlas(CFrames,extraFrames);
        }
        return CFrames;
    }catch(e:Dynamic){trace(e);}
    var lastF = 0;
    trace(keys[0]);
    var parentFrames = Paths.loadAnimateAtlas(keys[0]);
    trace(parentFrames);

		if (keys.length > 1)
		{
			//var original = parentFrames;
			//parentFrames = new FlxAnimateFrames();
			//addAtlas(parentFrames,original);

			for (i in 1...keys.length)
			{
            lastF = parentFrames.frames.length;
            trace(lastF);
            //lastF = 0089;
            trace("a "+keys[i]);
            var extraFrames = Paths.loadAnimateAtlas(keys[i]);
            //for (i in extraFrames.frames){
            //    trace(i);
            //    i.name = formatIntToString(Std.int(i.name)+Std.int(lastF),4);
            //    trace(i);
            //}
            combineAtlas(parentFrames,extraFrames);
            //trace(extraFrames);
            //if (extraFrames != null)
            //    addAtlas(parentFrames,extraFrames);
            //    //parentFrames.addAtlas(extraFrames,true);
            //trace(parentFrames);
			}
		}
            trace(parentFrames?.parents);
		return parentFrames;
    //for (i in arrs){
    //    FlxAnimateFrames.fromSpriteMap(cast myData, img);
    //}
}
function loadAnimateAtlas(folderOrImg:Dynamic, spriteJson:Dynamic = null, animationJson:Dynamic = null,settings:FlxAnimateSettings = null):Null<FlxAnimateFrames>
	{
		var imageKey:String = null;
		var animData:AnimationJson = null;

		if (folderOrImg is String)
		{
			var dir = getPath("images/" + folderOrImg);
			// We actually DO support system in Animate!
			if (spriteJson == null)
			{
				if (NativeFileSystem.exists(Path.join([dir, "spritemap1.json"])))
					spriteJson = NativeFileSystem.getContent(Path.join([dir, "spritemap1.json"])).replace("﻿"," ");
				else
				{
					trace(Path.join([dir, "spritemap1.json"]) + " is missing!!");
					return null;
				}
			}
			if (animationJson == null)
			{
				if(FunkinSprite.ANIMATION_OBJECTS.exists(folderOrImg)){
					trace("Cache hit!");
					animData = FunkinSprite.ANIMATION_OBJECTS.get(folderOrImg);
				}
				else if (NativeFileSystem.exists(Path.join([dir, "Animation.json"]))){
					animationJson = NativeFileSystem.getContent(Path.join([dir, "Animation.json"]));
					animData = Json.parse(animationJson);
				}
				else
				{
					trace(Path.join([dir, "Animation.json"]) + " is missing!!");
					return null;
				}
			}
			else{
				animData = Json.parse(animationJson);
			}
			imageKey = Path.join([folderOrImg, "spritemap1"]);
			folderOrImg = image(imageKey);
		}
		
		// Apparently those files can have garbage data because ????
		//* https://www.fileformat.info/info/unicode/char/feff/index.htm
		var frames = FlxAnimateFrames.fromAnimate(animData,
			[{json:spriteJson,source:folderOrImg}]
			,null,imageKey,false,settings);
		var Img:FlxGraphic = cast folderOrImg;
		// Stop flixel-animate from destroying graphics
		// because we do that
		frames.parent.destroyOnNoUse = false;
		return frames;
	}

function _removeBOM(str:String) //Removes BOM byte order indicator
	{
		if (str.charCodeAt(0) == 0xFEFF) str = str.substr(1); //myData = myData.substr(2);
		return str;
	}