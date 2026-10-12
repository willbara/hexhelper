on(release){
   if(board.available_parties[2] == -1)
   {
      return undefined;
   }
   playSound("s_blop",100,"other");
   if(signPact(2,_root.game_board))
   {
      gotoAndStop("success");
      play();
   }
   else
   {
      gotoAndStop("fail");
      play();
   }
}
