on(release){
   if(_parent.hw_parties_control[_parent.turn_party] == "human")
   {
      if(army.hint._visible)
      {
         army.hint.play();
      }
      if(selected)
      {
         if(!_parent.selected_army && army && army.party == _parent.turn_party)
         {
            playSound("s_blop",100,"other");
            _parent.selected_army = army;
            selectFields(getPossibleMoves(this),_parent);
         }
         else if(_parent.selected_army && _parent.selected_army == army)
         {
            playSound("s_bup",25,"other");
            _parent.selected_army = null;
            selectFields(getMovableArmies(_parent.turn_party,_parent),_parent);
         }
         else if(_parent.selected_army)
         {
            playSound("s_blop",100,"other");
            moveArmy(_parent.selected_army,this);
            _parent.selected_army = null;
            selectFields(getMovableArmies(_parent.turn_party,_parent),_parent);
            _parent.move_points--;
         }
      }
      else if(_parent.selected_army)
      {
         playSound("s_bup",25,"other");
         _parent.selected_army = null;
         selectFields(getMovableArmies(_parent.turn_party,_parent),_parent);
      }
   }
   else if(_parent.hw_init && selected)
   {
      playSound("s_blop",100,"other");
      _parent.hw_parties_control[party] = "human";
      _parent._parent.play("start");
   }
}
