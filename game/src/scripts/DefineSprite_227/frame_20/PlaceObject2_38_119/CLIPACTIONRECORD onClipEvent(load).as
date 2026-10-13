onClipEvent(load){
   caption = "END TURN";
   operation = function()
   {
      board = _root.game_board;
      if(board.hw_parties_control[board.turn_party] == "human")
      {
         board.move_points = 0;
      }
   };
   style = "red";
}
