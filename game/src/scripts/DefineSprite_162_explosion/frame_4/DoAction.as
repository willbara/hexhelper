_parent.exploding.army._visible = false;
_parent.waiting.is_waiting = false;
_parent.field.doom += 20;
var i = 0;
while(i < 6)
{
   _parent.field.neighbours[i].doom += 10;
   i++;
}
