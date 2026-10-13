onClipEvent(enterFrame){
   with(_parent)
   {
      _x += d + Math.random() * 4 - 2;
      _alpha += 5;
      if(_alpha > 100)
      {
         _alpha = 100;
      }
      if(Math.abs(_x - sx) > 500)
      {
         _x = sx;
         _alpha = 0;
         foto.gotoAndStop(Math.floor(Math.random() * foto._totalframes) + 1);
      }
   }
}
