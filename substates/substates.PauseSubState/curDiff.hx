package substates.substates.PauseSubState;
import backend.Difficulty;
var steps = -20;
function onSubstateCreate() {
    steps = 0;
}
var takes = false;
function onUpdatePost(e) {
    if (controls.ACCEPT){
        if (!steps && difficultyChoices==menuItems){
            trace("jii");
            //curSelected = difficultyChoices.indexOf(Difficulty.getString());
            changeSelection(Difficulty.list.indexOf(Difficulty.getString()),true);
            //FlxG.state.closeSubState();
        }
        steps = difficultyChoices==menuItems;
        
        //close();

    }
}
