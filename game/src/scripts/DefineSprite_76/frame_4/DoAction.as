selected_army = null;
l_move_points = move_points = hw_parties_armies[turn_party].length;
if(move_points > 5)
{
   l_move_points = move_points = 5;
}
init = true;
if(hw_parties_control[turn_party] == "human")
{
   selectFields(getMovableArmies(turn_party,this),this);
}
else
{
   selectFields(null,this);
}
updateBoard(this);
duel = false;
di = 0;
var i = 0;
while(i < 4)
{
   if(hw_parties_capitals[i].party == i)
   {
      di++;
   }
   i++;
}
if(di < 3)
{
   duel = true;
}
if(turn_party == human)
{
   lh_area = hw_parties_lands[turn_party].length;
   turns++;
   _parent.give_speech.inactive(hw_parties_speech_given[turn_party]);
   _parent.sign_pact.inactive(hw_pact_signed && !duel);
   _parent.end_turn.inactive(false);
}
else
{
   _parent.give_speech.inactive(true);
   _parent.sign_pact.inactive(true);
   _parent.end_turn.inactive(true);
}
