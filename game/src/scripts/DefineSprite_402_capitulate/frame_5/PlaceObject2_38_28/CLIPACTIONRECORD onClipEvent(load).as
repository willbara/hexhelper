onClipEvent(load){
   caption = "Cancel";
   operation = function(button)
   {
      _root.game_board.play();
      button._parent.removeMovieClip();
   };
   style = "white";
}
