onClipEvent(load){
   caption = "help";
   operation = function(button)
   {
      wnd = button._parent.attachMovie("help","wnd",button._parent.getNextHighestDepth());
      wnd._x = 400;
      wnd._y = 300;
   };
   style = "red";
}
