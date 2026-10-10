var CPMStarContentSpotID = "467Q54E03FBD";
System.security.allowDomain("server.cpmstar.com");
ad_loaded = false;
var loadListener = new Object();
loadListener.onLoadComplete = function(target_mc, httpStatus)
{
   _root.ad_loaded = true;
};
loadListener.onLoadError = function(target_mc, errorCode, httpStatus)
{
   _root.ad_loaded = false;
};
var mcLoader = new MovieClipLoader();
mcLoader.addListener(loadListener);
mcLoader.loadClip("http://server.cpmstar.com/adviewas2.swf?contentspotid=" + CPMStarContentSpotID,adBox);
