onClipEvent(enterFrame){
   with(_parent)
   {
      human._alpha = 100;
      peace._alpha = 100;
      human._visible = board.hw_parties_control[party] == "human";
      peace._visible = board.hw_peace == party;
      if(board.hw_parties_status[party] < 0)
      {
         name_field.text = name;
      }
      else
      {
         name_field.text = board.hw_status_names[board.hw_parties_status[party]] + " of " + name;
      }
      morale = board.hw_parties_morale[party];
      switch(board.hw_parties_status[party])
      {
         case -1:
            central._visible = false;
            left._visible = false;
            right._visible = false;
            lions.show(false);
            crown.show(false);
            break;
         case 0:
            central._visible = false;
            left._visible = false;
            right._visible = false;
            lions.show(false);
            crown.show(false);
            break;
         case 1:
            central._visible = false;
            left._visible = false;
            right._visible = false;
            lions.show(false);
            crown.show(true);
            break;
         case 2:
            central.setParty(board.hw_parties_provinces_cp[party][0].capital);
            left._visible = false;
            right._visible = false;
            lions.show(true);
            crown.show(true);
            break;
         case 3:
            central._visible = false;
            left.setParty(board.hw_parties_provinces_cp[party][0].capital);
            right.setParty(board.hw_parties_provinces_cp[party][1].capital);
            lions.show(true);
            crown.show(true);
            break;
         case 4:
            central.setParty(board.hw_parties_provinces_cp[party][0].capital);
            left.setParty(board.hw_parties_provinces_cp[party][1].capital);
            right.setParty(board.hw_parties_provinces_cp[party][2].capital);
            lions.show(true);
            crown.show(true);
      }
      var _loc0_;
      if(party == board.turn_party)
      {
         if(_xscale != 100 || _yscale != 100)
         {
            _xscale += (100 - _xscale) / 2;
            _yscale += (100 - _yscale) / 2;
            _alpha += (100 - _alpha) / 2;
            if(Math.abs(100 - _xscale) < 0.8)
            {
               var _temp_2 = "_xscale";
               var _temp_1 = "_yscale";
               _alpha = _loc0_ = 100;
               set(_temp_1,_loc0_);
               set(_temp_2,_loc0_);
            }
         }
      }
      else if(_xscale != 75 || _yscale != 75)
      {
         _xscale += (75 - _xscale) / 2;
         _yscale += (75 - _yscale) / 2;
         _alpha += (75 - _alpha) / 2;
         if(board.available_parties[party] == -1)
         {
            _alpha = 30;
         }
         else if(Math.abs(75 - _xscale) < 0.8)
         {
            var _temp_3 = "_xscale";
            _yscale = _loc0_ = 75;
            set(_temp_3,_loc0_);
            _alpha = 75;
         }
      }
   }
}
