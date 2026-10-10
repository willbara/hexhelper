onClipEvent(load){
   caption = "Give up";
   operation = function(button)
   {
      board = _root.game_board;
      board._parent.play();
      button._parent.removeMovieClip();
   };
   style = "red";
}
