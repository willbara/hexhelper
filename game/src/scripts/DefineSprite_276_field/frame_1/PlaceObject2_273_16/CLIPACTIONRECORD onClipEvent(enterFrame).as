onClipEvent(enterFrame){
   dif = Math.abs(_parent._x - _parent._parent._xmouse) + Math.abs(_parent._y - _parent._parent._ymouse);
   _alpha = 125 / dif * 100 - 20;
   _parent.army.info._alpha += dif >= 100 ? (- _parent.army.info._alpha) / 2 : (100 - _parent.army.info._alpha) / 2;
   with(_parent)
   {
      if(over)
      {
         if(type == "land")
         {
            var doom_vol = doom >= 100 ? 100 : doom;
            _root.s_happy.setVolume(_root.s_happy.getVolume() + (100 - doom_vol - _root.s_happy.getVolume()) / 20);
            _root.s_doom.setVolume(_root.s_doom.getVolume() + (doom_vol - _root.s_doom.getVolume()) / 20);
         }
      }
   }
}
