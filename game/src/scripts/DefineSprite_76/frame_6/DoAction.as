if(move_points > getMovableArmies(turn_party,this).length)
{
   move_points = getMovableArmies(turn_party,this).length;
}
if(move_points > 0)
{
   if(move_points < l_move_points)
   {
      if(turn_party == human || news != "" || hw_pact_just_broken >= 0)
      {
         hereIsTheNews(this);
         news = "";
         subject = null;
      }
      l_move_points = move_points;
      wait = 6;
      updateBoard(this);
   }
   gotoAndStop("move_loop");
   play();
}
else
{
   wait = 12;
   cleanupTurn(this);
   updateBoard(this);
   unitsSpawn(turn_party,this);
   if(turn_party == human || news != "" || hw_pact_just_broken >= 0)
   {
      hereIsTheNews(this);
      news = "";
      subject = null;
   }
   turn_party++;
   while(!hw_parties_armies[turn_party].length)
   {
      turn_party++;
      if(turn_party >= hw_parties_count)
      {
         turn_party = 0;
      }
   }
   gotoAndStop("turn_loop");
   play();
}
