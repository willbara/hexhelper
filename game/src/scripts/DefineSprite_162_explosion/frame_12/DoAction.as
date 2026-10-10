if(_global.expl_sound_cnt > 0)
{
   _global.expl_sound_cnt--;
}
_parent.waiting = null;
deleteArmy(_parent.exploding);
_parent.exploding = null;
_parent.exploded = false;
removeMovieClip(this);
