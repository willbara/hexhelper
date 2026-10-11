onClipEvent(load){
   caption = "Give a speech";
   operation = function(button)
   {
      board = _root.game_board;
      addMoraleForAll(50,board.human,board);
      board._parent.give_speech.inactive(true);
      board.hw_parties_speech_given[board.human] = true;
      board.play();
      button._parent.removeMovieClip();
   };
   style = "red";
}
