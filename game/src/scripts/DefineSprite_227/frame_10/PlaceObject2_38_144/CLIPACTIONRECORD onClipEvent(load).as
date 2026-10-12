onClipEvent(load){
   caption = "CHANGE MAP";
   operation = function()
   {
      _root.map_number = _root.game.map_select.text;
      _root.game.gotoAndPlay("generate");
   };
   style = "red";
}
