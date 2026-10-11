onClipEvent(load){
   caption = "Too bad";
   operation = function(button)
   {
      _root.game_board.play();
      button._parent.removeMovieClip();
   };
   style = "red";
}
