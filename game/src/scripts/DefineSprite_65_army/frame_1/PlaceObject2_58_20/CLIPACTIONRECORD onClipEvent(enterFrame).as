onClipEvent(enterFrame){
   with(_parent)
   {
      if(field.capital < 0)
      {
         hint._visible = false;
      }
      if(_x != field._x || _y != field._y)
      {
         _x -= (_x - field._x) / 2;
         _y -= (_y - field._y) / 2;
         if(Math.abs(_x - field._x) <= 1 && Math.abs(_y - field._y) <= 1)
         {
            _x = field._x;
            _y = field._y;
         }
         if(!played)
         {
            continueSound(move_sound);
            played = true;
         }
      }
      else
      {
         played = false;
         if(remove || remove_time == 0)
         {
            waiting.is_waiting = false;
            deleteArmy(this._parent);
         }
         else if(exploding && !exploded)
         {
            fireExplosion(this._parent);
         }
         if(!is_waiting)
         {
            count_d = count;
            morale_d = morale;
         }
      }
      if(remove_time)
      {
         remove_time--;
      }
      army.gotoAndStop(field.type);
      army.gotoAndStop(army._currentframe + Math.floor(count_d / 40));
      if(blink)
      {
         if(blink / bd == Math.floor(blink / bd))
         {
            _alpha = _alpha != 100 ? 100 : 50;
         }
         blink--;
      }
   }
}
