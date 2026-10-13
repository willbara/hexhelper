if(hw_parties_control[turn_party] == "computer")
{
   if(wait <= 0)
   {
      makeMove(turn_party,this,init);
      init = false;
   }
   else
   {
      wait--;
   }
}
else if(hw_parties_control[turn_party] == "human")
{
   if(!_root.ts_army_hint)
   {
      hw_parties_armies[turn_party][0].hint._visible = true;
   }
   if(!_root.ts_your_turn)
   {
      wnd = _parent.attachMovie("your_turn","wnd",_parent.getNextHighestDepth());
      wnd._x = 400;
      wnd._y = 300;
   }
}
