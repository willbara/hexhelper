function show(s)
{
   if(s)
   {
      if(hide)
      {
         gotoAndStop("show");
         play();
      }
   }
   else if(!hide)
   {
      gotoAndStop("hide");
      play();
   }
}
hide = true;
stop();
