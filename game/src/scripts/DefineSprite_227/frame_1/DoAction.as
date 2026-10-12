var seed;
if(_root.map_number >= 0)
{
   seed = _root.map_number;
}
else
{
   seed = Math.floor(Math.random() * 999999);
}
setSeed(seed);
