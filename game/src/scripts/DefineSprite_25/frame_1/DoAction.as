function controlProgress(prg)
{
   if(prg <= gauge._currentframe)
   {
      gauge.stop();
      gauge_shadow.stop();
   }
   else
   {
      gauge.play();
      gauge_shadow.play();
   }
   if(prg - gauge._currentframe >= 5)
   {
      gauge.gotoAndPlay(gauge._currentframe + 5);
      gauge_shadow.gotoAndPlay(gauge._currentframe);
   }
   if(gauge._currentframe == 100)
   {
      this.gotoAndPlay("load_finish");
      return false;
   }
   return true;
}
