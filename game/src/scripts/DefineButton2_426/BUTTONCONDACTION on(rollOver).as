on(rollOver){
   if(board.available_parties[2] == -1)
   {
      return undefined;
   }
   board.turn_party = 2;
}
