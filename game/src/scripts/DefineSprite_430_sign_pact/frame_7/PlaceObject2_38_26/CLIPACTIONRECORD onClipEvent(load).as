onClipEvent(load){
   caption = "OK";
   operation = function(button)
   {
      _root.game_board.play();
      button._parent.removeMovieClip();
   };
   style = "red";
}
