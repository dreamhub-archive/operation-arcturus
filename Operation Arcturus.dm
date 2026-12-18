// Basic stuff and interface.

mob/var/Medals = 0
mob/proc/Give_Award(Medalt)
 spawn(-1)

  if(world.SetMedal("[Medalt]", src) == TRUE)
   Medals ++
//	  world.SetScore(src.key, "Medal Count"=src.Medals)
   for(var/mob/M in world)
    if(M == src)
     M<< "<b><large><i>You have been <a href=http://www.byond.com/games/Vexonater/OperationArcturus#standings>awarded</a> the medal, [Medalt]!!</b></large></i>"
    else M << "<b><large><i>[src] has been <a href=http://www.byond.com/games/Vexonater/OperationArcturus#standings>awarded</a> the medal, [Medalt]!!</b></large></i>"

obj
 powercell
  var/HP = 100
  icon = 'Power Cell.dmi'
  layer = MOB_LAYER+1
  icon_state = "b"
  pixel_y = -5
  proc
   DCheck(dmg)
    for(var/obj/powercell/o in world)
     o.HP -= dmg
     o.icon -= rgb(dmg,dmg,dmg)
    if(HP <= 0 && Gipp != -5214)
     for(var/obj/powercell/o in world)

      o.icon -= rgb(150,150,150)
     for(var/obj/powercell/o in world)

      o.icon -= rgb(150,150,150)
     GOVER()

proc/GOVER()
 if(Gipp != -5214)
  Gipp = -5214
  world << "<font size = 6 color = blue><b>Game Over!</font>"
  sleep(25)
  world<<"\red The fusion bubble has been destroyed!  Arcturus IV has been wiped out!"
  spawn(50)
   world.Reboot()


mob/verb/test()
 world<<Has_Control
 world<<can_attack
#define d #define
d weee weegee
d r return
d Alive? if(src.hp>0)

world
 mob=/mob/player
 turf=/turf/sky
 name="Operation Arcturus"
 view="13x12"
 hub = "Vexonater.OperationArcturus"
turf
 name="Background"
 underground
  icon='BG.dmi'
 sky
  icon='Sky.dmi'
 bg
  icon='Building.dmi'
  icon_state = "bg"
  infra_luminosity = 1

client/Click(obj/items/o,src,control,params)
 var/list/p=params2list(params)
 if(p["right"])
  if(o.loc==mob)
   if(mob.Weapon==o){mob.overlays-=mob.Weapon:overlai;mob.Weapon=0}
   else mob.oitems--
   mob.client.screen-=src
   o.layer=OBJ_LAYER
   o.loc=mob.loc
   o.up=1
   if(o.swib)
    o.swib=0
   if(o.hjump==1)
    mob.tmomentum-=3
    mob.ju--
   o.Fall()
mob/var/tmp/DCause=""
mob/verb/Say(t as text)
 set category = null
 world<<"[src] says, : [t]"
mob/verb/teamspeak(t as text)
 set category = null
 for(var/mob/M in world)if(M.team==src.team)
  M<<"<i><b>[src]</b> says, : [html_encode(copytext(t,1,250))]</i>"

obj
 building
  layer=MOB_LAYER+1
  icon='Pillar.dmi'
  density=1
 stage/Pillar
  dir=NORTH
  icon='Pillar.dmi'
  icon_state="wb"
  density=1
 grass
  icon='Grass.dmi'
  layer=MOB_LAYER+1
  var/Burned = 0
  proc
   Burn()
    if(src.icon_state == null && src.Burned == 0)
     Burned = 1
     flick("burn",src)
     sleep(5)
     src.invisibility=1
     for(var/obj/grass/O in range(1,src))
      if(get_dir(src,O) == SOUTH)
       if(O.icon_state == "b")
        flick("die",O)
        sleep(4)
        O.icon_state = "dead"
     del(src)

obj
 HUD
  layer=MOB_LAYER+1
  icon='HUD.dmi'
  bg
   a
    icon_state="l"
    screen_loc = "1,1"
   b
    icon_state="m"
    screen_loc = "2,1"
   c
    icon_state="m"
    screen_loc = "3,1"
   q
    icon_state="m"
    screen_loc = "4,1"
   e
    icon_state="m"
    screen_loc = "5,1"
   f
    icon_state="m"
    screen_loc = "6,1"
   g
    icon_state="m"
    screen_loc = "7,1"
   h
    icon_state="m"
    screen_loc = "8,1"
   i
    icon_state="m"
    screen_loc = "9,1"
   j
    icon_state="m"
    screen_loc = "10,1"
   k
    icon_state="m"
    screen_loc = "11,1"
   l
    icon_state="m"
    screen_loc = "12,1"
   m
    screen_loc = "13,1"
    icon_state="r"
   weap
    screen_loc = "2,1"
    icon_state="weapon"
    layer
   item1
    screen_loc = "4,1"
    icon_state="item"
   item2
    screen_loc = "5,1"
    icon_state="item"
  teamspeak
   icon_state="TeamSpeak"
   screen_loc="12,1"
   DblClick()
    if(usr.teamspeak==FALSE)
     usr.teamspeak=TRUE
     usr<<"Teamspeak toggled on."
     winset(usr,"input1","command='teamspeak'")
    else
     usr.teamspeak=FALSE
     usr<<"Teamspeak toggled off."
     winset(usr,"input1","command='say'")


