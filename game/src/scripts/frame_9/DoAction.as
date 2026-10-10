_global.playSound = function(snd, volume, channel, loop)
{
   var _loc3_ = !loop ? 1 : 999999999;
   var _loc2_ = new Sound(_root[channel]);
   _loc2_.attachSound(snd);
   _loc2_.setVolume(volume);
   _loc2_.start(0,_loc3_);
};
_global.continueSound = function(sound, loop)
{
   var _loc2_ = !loop ? 1 : 999999999;
   if(!sound.position || sound.position == sound.duration)
   {
      sound.start(0,_loc2_);
   }
};
_global.createSound = function(snd, volume, channel)
{
   var _loc2_ = new Sound(_root[channel]);
   _loc2_.attachSound(snd);
   _loc2_.setVolume(volume);
   return _loc2_;
};
var _mochiads_game_id = "e69338cbfae04679";
stop();
