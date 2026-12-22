// This script gives the Galvaknuckles melee to the first player, starts the tower step, and
// prints the tower order in the console for the purpose of testing tower step mechanics.
//
// The below command filters the sounds to be only those that indicate the number of
// hits for the round and the current number of back to back correct hits:
// snd_debug_alias_filter zmb_sq_leg_powerup_
//
// The below command filters the sounds to be only those that indicate a failed
// hit (immediate sound) and final hits for the round from 4th and onwards (1 second delay).
// Focus on the immediate sound on the first 3 hits of the round because the 4th hit
// and beyond play the same sound effect but delayed instead of immediately regardless of if
// the hit was correct.
// snd_debug_alias_filter zmb_sq_leg_powerdown
//
// Both filters: snd_debug_alias_filter zmb_sq_leg_power
//
// Require sv_cheats to be enabled:
// Disable spawns: ai_disableSpawn 1
// Restart tower after it turns off: level_notify server start_of_round

init()
{
	level waittill( "connected", player );
	common_scripts\utility::flag_wait( "initial_blackscreen_passed" );
	player giveweapon( "tazer_knuckles_zm" );
	player thread [[ getFunction( "maps/mp/zombies/_zm_melee_weapon", "change_melee_weapon" ) ]]( "tazer_knuckles_zm", "none" );
	level waittill( "start_of_round" );
	thread [[ getFunction( "maps/mp/zm_highrise_sq", "tower_punch_watcher" ) ]]();
	maps\mp\_utility::exploder( 902 );
	printf( "Order is: " + level.a_wind_order[0][0] + level.a_wind_order[1][0] + level.a_wind_order[2][0] + level.a_wind_order[3][0] );
}
