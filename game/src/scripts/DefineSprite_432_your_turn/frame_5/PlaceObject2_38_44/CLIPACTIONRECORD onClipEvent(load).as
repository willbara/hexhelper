onClipEvent(load){
   caption = "I get it";
   operation = function(button)
   {
      var _loc1_ = 0;
      while(_loc1_ < 3)
      {
         button._parent._parent["h" + _loc1_].gotoAndPlay(1);
         _loc1_ = _loc1_ + 1;
      }
      button._parent.removeMovieClip();
   };
   style = "red";
}
