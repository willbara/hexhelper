on(rollOver){
   if(board.available_parties[3] == -1)
   {
      return undefined;
   }
   board.turn_party = 3;
}
