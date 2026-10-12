map_select.text = seed;
selectFields(board.hw_parties_capitals,board);
_root.ts_army_hint = false;
var i = 0;
while(i < board.hw_parties_count)
{
   board.hw_parties_capitals[i].hint._visible = true;
   board.hw_parties_capitals[i].hint.play();
   board.hw_parties_capitals[i].swapDepths(board.hw_top_field_depth - (i + 1));
   i++;
}
stop();
