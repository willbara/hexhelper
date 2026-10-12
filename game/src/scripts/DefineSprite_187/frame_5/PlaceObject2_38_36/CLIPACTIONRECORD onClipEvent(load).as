onClipEvent(load){
   caption = "No, thanks";
   operation = function(button)
   {
      _root.ts_your_turn = true;
      button._parent._parent.play();
   };
   style = "white";
}
