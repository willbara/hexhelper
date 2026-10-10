bloaded = getBytesLoaded();
btotal = getBytesTotal();
if(loader.controlProgress(Math.floor(bloaded / btotal * 100)))
{
   gotoAndStop("loading_loop");
   play();
}
else
{
   stop();
}
