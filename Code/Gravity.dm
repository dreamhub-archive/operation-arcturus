/*

 The gravity system.  A convoluted procedure I now, but basically the farther
 you fall, the faster you fall.  Also handles movement and gravity for objects.

*/

mob/var/tmp/jetpacking=0
mob
 proc
  GRemove()
   while(momentum < 0)
    momentum ++
    sleep(4+max(momentum,-3))
    if(momentum == 0 && !jetpacking)
     spawn() Gravity()
     return
mob/var/ju=5
client
 North()
  mob.q=NORTH
  if(mob.jpack == 1 && mob.Has_Control)
   mob.jetpacking++
   spawn(3)
    mob.jetpacking--
   new/obj/effect/exhaust(locate(mob.x,mob.y-1,mob.z))
   if(mob.momentum > 0)
    mob.momentum -= 3
   if(mob.momentum > -6)
    mob.momentum --
   if(mob.momentum <= 0)
    sleep(4+(max(mob.momentum,-3)))
    Tug(mob,NORTH)
   spawn()
    mob.GRemove()

  else if(mob.up==0&&mob.Has_Control)
   mob.up=1

   for(var/j=1,j<mob.ju,j++)
    var/a=0
    var/turf/T=locate(mob.x,mob.y+1,mob.z)
    for(var/obj/stage/o in T)
     if(o&&o.density==1)
      a=1
    if(a==0)
//     mob.loc=locate(mob.x,mob.y+1,mob.z)
     var/g=mob.dir
     Tug(mob,NORTH)
     mob.dir=g
     sleep(2)
   mob.Gravity()
 South()
  if(mob.Has_Control)mob.q=SOUTH
  r 0
 East()
  if(mob.Has_Control)
   mob.q=EAST
   mob.dir=EAST
   ..()
   mob.icon_state="EAST"
  if(!mob.up)mob.Gravity()
 West()
  if(mob.Has_Control)
   mob.q=WEST
   mob.dir=WEST
   ..()
   mob.icon_state="WEST"
  if(!mob.up)mob.Gravity()
 Northwest()
  r 0
//  if(mob.Has_Control==1)
//   usr.On_Fire()

  r 0
 Northeast()
  r 0
 Southeast()
  r 0
 Southwest()
  r 0
mob
 proc/Gravity()
  var/turf/T=locate(src.x,src.y-1,src.z)
  if(up==0)momentum=0
  up=1
  for(var/obj/stage/o in T)
   if(o&&o.density==1)
    up=0
    if(momentum>=tmomentum)
     var/dmg=round((momentum-tmomentum)**1.5)
     if(dmg>=1)
      src<<"You take [dmg] damage from the long fall."
      src.hp-=dmg
      src.DCause="\blue [src]\black was killed by \red <b>Gravity<b>."
      HPCheck()
    momentum=0
    up=0
  for(var/mob/M in T)
   if(M && M.density == 1)
    up = 0
    if(momentum>=tmomentum)
     var/dmg=round((momentum-tmomentum)**1.5)
     if(dmg>=1)
      src<<"You take [dmg] damage from the long fall."
      src.hp-=dmg
      src.DCause="\blue [src]\black was killed by \red <b>Gravity<b>."
      HPCheck()
    momentum=0
    up=0
  if(up==1)
   var/e=0
   var/turf/u=locate(src.x,src.y-1,src.z)
   for(var/obj/stage/o in u) if(o&&o.density==1)e=1
   for(var/mob/M in u) if(M&&M.density==1)e=1
   if(!e)
    if(momentum==0)sleep(3)
   momentum++
   var/g=src.dir
   Tug(src,SOUTH)
   src.dir=g
   sleep(4-(min(momentum,3)))
   Gravity()
  else r
obj/items/proc/Fall()
 var/turf/T=locate(src.x,src.y-1,src.z)
 for(var/obj/stage/o in T)
  if(o&&o.density==1)
   up=0
   momentum=0
  else up=1
 if(up==1)
  momentum++
  Tug(src,SOUTH)
  sleep(4-(min(momentum,3)))
  Fall()
 else r
