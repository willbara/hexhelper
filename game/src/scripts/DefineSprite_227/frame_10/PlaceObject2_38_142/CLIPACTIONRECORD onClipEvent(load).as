onClipEvent(load){
   caption = "RANDOM MAP";
   operation = function()
   {
      _root.map_number = -1;
      _root.game.gotoAndPlay("generate");
   };
   style = "red";
}
