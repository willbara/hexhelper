on(rollOver){
   if(board.available_parties[1] == -1)
   {
      return undefined;
   }
   board.turn_party = 1;
}
