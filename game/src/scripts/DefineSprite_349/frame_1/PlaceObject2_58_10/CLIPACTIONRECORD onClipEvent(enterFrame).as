onClipEvent(enterFrame){
   with(_parent)
   {
      if(turn != "turn:" + _root.game_board.turns)
      {
         status.gotoAndStop(_root.game_board.human_condition + 1);
         turn = "turn:" + _root.game_board.turns;
      }
   }
}
