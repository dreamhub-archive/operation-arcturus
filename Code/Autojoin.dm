/*
 The autojoining segments are from From Lummox JR's Autojoin library.
 Used to make the ground look more realistic after various explosions and sappings.

 Also included is the handling for gravity.  If you blow up a cave, the ceiling may
 or may not partially collapse.

*/
world/map_format = TOPDOWN_MAP
atom/movable
 var/joinflag = 0
 var/autojoining
 var/autojointype
 New()
  for(var/atom/movable/A in range(1, loc))
   if(A.autojoining)
    A.AutoJoin()
 Del()
  var/oldloc = loc
  loc = null
  Moved(oldloc)
  ..()

 Move()
  var/atom/oldloc = loc
  . = ..()
  if(.)
   Moved(oldloc)

 proc/Moved(atom/oldloc)
  if(autojoining)
   if(loc)
    for(var/atom/movable/A in range(1, loc))
     if(A.type==type || (autojointype && istype(A, autojointype)))
      A.AutoJoin()
   if(oldloc)
    for(var/atom/movable/A in range(1, oldloc))
     if(A.type==type || (autojointype && istype(A, autojointype)))
      A.AutoJoin()

 proc/AutoJoin()
  MatchThing(NORTH, 1)
  MatchThing(EAST, 4)
  MatchThing(SOUTH, 16)
  MatchThing(WEST, 64)
  MatchThing(NORTHEAST, 2, 5)
  MatchThing(SOUTHEAST, 8, 20)
  MatchThing(SOUTHWEST, 32, 80)
  MatchThing(NORTHWEST, 128, 65)
  icon_state = "[joinflag]"
 proc/MatchThing(direction, flag, mask=0)
  if((joinflag & mask) == mask)
   var/turf/T=get_step(src, direction)
   if(T)
    for(var/atom/movable/A in T)
     if(A.type==type || (autojointype && istype(A, autojointype)))
      joinflag |= flag
      return
  joinflag &= ~flag
obj/stage/dirt
 icon='Soil.dmi'
 density=1
 autojoining=1
 autojointype=/obj/stage/dirt
 New()
  for(var/obj/stage/dirt/O in range(1,src))
   if(O.autojoining) O.AutoJoin()
 Del()
  ..()
  for(var/obj/grass/O in src.loc)
   for(var/obj/grass/G in range(1,src))
    if(G.loc==locate(src.x,src.y+1,src.z))
     del(G)
   del(O)
 proc/Disintegrate()
  density=0
  flick("crumble",src)
  spawn(4)
   for(var/obj/items/o in src.loc)o.Fall()
   src.density=0
   for(var/mob/m in src.loc)m.Gravity()
   for(var/obj/grass/g in src.loc)
    for(var/obj/grass/g2 in locate(src.x,src.y+1,src.z))
     del(g2)
    del(g)
   for(var/obj/stage/Pillar/o in range(1,src))
    if(get_dir(src,o)==NORTH)o.Fall()
   del(src)
obj/stage/Building
 icon = 'Building.dmi'
 icon_state = "brick"
 density = 1