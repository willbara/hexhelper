turns = 0;
frame.play();
hw_init = false;
var i = 0;
while(i < hw_parties_count)
{
   unitsSpawn(i,this);
   updateBoard(this);
   if(hw_parties_control[i] == "human")
   {
      human = i;
   }
   i++;
}
human_condition = 1;
wait = 0;
turn_party = 0;
