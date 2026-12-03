--[[
---------------------------------------------------
LUXART VEHICLE CONTROL V3 (FOR FIVEM)
---------------------------------------------------
Coded by Lt.Caine
ELS Clicks by Faction
Additions by TrevorBarns
---------------------------------------------------
FILE: SIRENS.lua
PURPOSE: Associate specific sirens with specific
vehicles. Siren assignments.
---------------------------------------------------
Del Perro Sands tone list.

Tones 1 to 14 are the game's own. Tones 15 and up come from the
Server-Sided-Sounds-and-Sirens resource by OISS, which has to be
started before this one. Each department has one modern set: a horn
and five siren tones. The first tone in a vehicle's list is its horn.

Adding a set: request its bank, add its six tones to the end of
SIRENS, and use the new numbers in SIREN_ASSIGNMENTS. Never renumber
tones that are already there: saved choices point at these numbers.
]]

-- The game only plays a bank that has been asked for.
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_LSPD_NEW', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_BCSO_NEW', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_SAHP_NEW', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_SAHP_BIKE', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_FIB_NEW', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_NOOSE_NEW', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_DPPD_NEW', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_LSFD_NEW', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_SAMS_NEW', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_LSSD_NEW', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_RHPD_NEW', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_LSIA_NEW', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_LSPP_NEW', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_LSCOFD_NEW', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_BCFD_NEW', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_SANFIRE_NEW', false)
RequestScriptAudioBank('DLC_SERVERSIDEAUDIO\\OISS_SSA_VEHAUD_USFS_NEW', false)

SIRENS = {
	-- The game's own tones.
	--[[1]]	  { Name = 'Airhorn', 		String = 'SIRENS_AIRHORN', 								Ref = 0 },
	--[[2]]	  { Name = 'Wail', 			String = 'VEHICLES_HORNS_SIREN_1', 						Ref = 0 },
	--[[3]]	  { Name = 'Yelp', 			String = 'VEHICLES_HORNS_SIREN_2', 						Ref = 0 },
	--[[4]]	  { Name = 'Priority', 		String = 'VEHICLES_HORNS_POLICE_WARNING', 				Ref = 0 },
	--[[5]]	  { Name = 'CustomA', 		String = 'RESIDENT_VEHICLES_SIREN_WAIL_01', 			Ref = 0 },
	--[[6]]	  { Name = 'CustomB', 		String = 'RESIDENT_VEHICLES_SIREN_WAIL_02', 			Ref = 0 },
	--[[7]]	  { Name = 'CustomC', 		String = 'RESIDENT_VEHICLES_SIREN_WAIL_03', 			Ref = 0 },
	--[[8]]	  { Name = 'CustomD', 		String = 'RESIDENT_VEHICLES_SIREN_QUICK_01', 			Ref = 0 },
	--[[9]]	  { Name = 'CustomE',		String = 'RESIDENT_VEHICLES_SIREN_QUICK_02',			Ref = 0 },
	--[[10]]  { Name = 'CustomF',		String = 'RESIDENT_VEHICLES_SIREN_QUICK_03', 			Ref = 0 },
	--[[11]]  { Name = 'Powercall', 	String = 'VEHICLES_HORNS_AMBULANCE_WARNING', 			Ref = 0 },
	--[[12]]  { Name = 'Fire Horn', 	String = 'VEHICLES_HORNS_FIRETRUCK_WARNING', 			Ref = 0 },
	--[[13]]  { Name = 'Fire Yelp', 	String = 'RESIDENT_VEHICLES_SIREN_FIRETRUCK_WAIL_01', 	Ref = 0 },
	--[[14]]  { Name = 'Fire Wail', 	String = 'RESIDENT_VEHICLES_SIREN_FIRETRUCK_QUICK_01', 	Ref = 0 },

	-- LSPD
	--[[15]]  { Name = 'LSPD Horn', 	String = 'oiss_ssa_vehaud_lspd_new_horn', 			Ref = 'oiss_ssa_vehaud_lspd_new_soundset' },
	--[[16]]  { Name = 'LSPD 1', 		String = 'oiss_ssa_vehaud_lspd_new_siren_adam', 	Ref = 'oiss_ssa_vehaud_lspd_new_soundset' },
	--[[17]]  { Name = 'LSPD 2', 		String = 'oiss_ssa_vehaud_lspd_new_siren_boy', 		Ref = 'oiss_ssa_vehaud_lspd_new_soundset' },
	--[[18]]  { Name = 'LSPD 3', 		String = 'oiss_ssa_vehaud_lspd_new_siren_charles', 	Ref = 'oiss_ssa_vehaud_lspd_new_soundset' },
	--[[19]]  { Name = 'LSPD 4', 		String = 'oiss_ssa_vehaud_lspd_new_siren_david', 	Ref = 'oiss_ssa_vehaud_lspd_new_soundset' },
	--[[20]]  { Name = 'LSPD 5', 		String = 'oiss_ssa_vehaud_lspd_new_siren_edward', 	Ref = 'oiss_ssa_vehaud_lspd_new_soundset' },

	-- BCSO
	--[[21]]  { Name = 'BCSO Horn', 	String = 'oiss_ssa_vehaud_bcso_new_horn', 			Ref = 'oiss_ssa_vehaud_bcso_new_soundset' },
	--[[22]]  { Name = 'BCSO 1', 		String = 'oiss_ssa_vehaud_bcso_new_siren_adam', 	Ref = 'oiss_ssa_vehaud_bcso_new_soundset' },
	--[[23]]  { Name = 'BCSO 2', 		String = 'oiss_ssa_vehaud_bcso_new_siren_boy', 		Ref = 'oiss_ssa_vehaud_bcso_new_soundset' },
	--[[24]]  { Name = 'BCSO 3', 		String = 'oiss_ssa_vehaud_bcso_new_siren_charles', 	Ref = 'oiss_ssa_vehaud_bcso_new_soundset' },
	--[[25]]  { Name = 'BCSO 4', 		String = 'oiss_ssa_vehaud_bcso_new_siren_david', 	Ref = 'oiss_ssa_vehaud_bcso_new_soundset' },
	--[[26]]  { Name = 'BCSO 5', 		String = 'oiss_ssa_vehaud_bcso_new_siren_edward', 	Ref = 'oiss_ssa_vehaud_bcso_new_soundset' },

	-- State troopers
	--[[27]]  { Name = 'SAHP Horn', 	String = 'oiss_ssa_vehaud_sahp_new_horn', 			Ref = 'oiss_ssa_vehaud_sahp_new_soundset' },
	--[[28]]  { Name = 'SAHP 1', 		String = 'oiss_ssa_vehaud_sahp_new_siren_adam', 	Ref = 'oiss_ssa_vehaud_sahp_new_soundset' },
	--[[29]]  { Name = 'SAHP 2', 		String = 'oiss_ssa_vehaud_sahp_new_siren_boy', 		Ref = 'oiss_ssa_vehaud_sahp_new_soundset' },
	--[[30]]  { Name = 'SAHP 3', 		String = 'oiss_ssa_vehaud_sahp_new_siren_charles', 	Ref = 'oiss_ssa_vehaud_sahp_new_soundset' },
	--[[31]]  { Name = 'SAHP 4', 		String = 'oiss_ssa_vehaud_sahp_new_siren_david', 	Ref = 'oiss_ssa_vehaud_sahp_new_soundset' },
	--[[32]]  { Name = 'SAHP 5', 		String = 'oiss_ssa_vehaud_sahp_new_siren_edward', 	Ref = 'oiss_ssa_vehaud_sahp_new_soundset' },

	-- State trooper motorcycles
	--[[33]]  { Name = 'Bike Horn', 	String = 'oiss_ssa_vehaud_sahp_bike_horn', 			Ref = 'oiss_ssa_vehaud_sahp_bike_soundset' },
	--[[34]]  { Name = 'Bike 1', 		String = 'oiss_ssa_vehaud_sahp_bike_siren_adam', 	Ref = 'oiss_ssa_vehaud_sahp_bike_soundset' },
	--[[35]]  { Name = 'Bike 2', 		String = 'oiss_ssa_vehaud_sahp_bike_siren_boy', 	Ref = 'oiss_ssa_vehaud_sahp_bike_soundset' },
	--[[36]]  { Name = 'Bike 3', 		String = 'oiss_ssa_vehaud_sahp_bike_siren_charles', Ref = 'oiss_ssa_vehaud_sahp_bike_soundset' },
	--[[37]]  { Name = 'Bike 4', 		String = 'oiss_ssa_vehaud_sahp_bike_siren_david', 	Ref = 'oiss_ssa_vehaud_sahp_bike_soundset' },
	--[[38]]  { Name = 'Bike 5', 		String = 'oiss_ssa_vehaud_sahp_bike_siren_edward', 	Ref = 'oiss_ssa_vehaud_sahp_bike_soundset' },

	-- FIB
	--[[39]]  { Name = 'FIB Horn', 		String = 'oiss_ssa_vehaud_fib_new_horn', 			Ref = 'oiss_ssa_vehaud_fib_new_soundset' },
	--[[40]]  { Name = 'FIB 1', 		String = 'oiss_ssa_vehaud_fib_new_siren_adam', 		Ref = 'oiss_ssa_vehaud_fib_new_soundset' },
	--[[41]]  { Name = 'FIB 2', 		String = 'oiss_ssa_vehaud_fib_new_siren_boy', 		Ref = 'oiss_ssa_vehaud_fib_new_soundset' },
	--[[42]]  { Name = 'FIB 3', 		String = 'oiss_ssa_vehaud_fib_new_siren_charles', 	Ref = 'oiss_ssa_vehaud_fib_new_soundset' },
	--[[43]]  { Name = 'FIB 4', 		String = 'oiss_ssa_vehaud_fib_new_siren_david', 	Ref = 'oiss_ssa_vehaud_fib_new_soundset' },
	--[[44]]  { Name = 'FIB 5', 		String = 'oiss_ssa_vehaud_fib_new_siren_edward', 	Ref = 'oiss_ssa_vehaud_fib_new_soundset' },

	-- NOOSE
	--[[45]]  { Name = 'NOOSE Horn', 	String = 'oiss_ssa_vehaud_noose_new_horn', 			Ref = 'oiss_ssa_vehaud_noose_new_soundset' },
	--[[46]]  { Name = 'NOOSE 1', 		String = 'oiss_ssa_vehaud_noose_new_siren_adam', 	Ref = 'oiss_ssa_vehaud_noose_new_soundset' },
	--[[47]]  { Name = 'NOOSE 2', 		String = 'oiss_ssa_vehaud_noose_new_siren_boy', 	Ref = 'oiss_ssa_vehaud_noose_new_soundset' },
	--[[48]]  { Name = 'NOOSE 3', 		String = 'oiss_ssa_vehaud_noose_new_siren_charles', Ref = 'oiss_ssa_vehaud_noose_new_soundset' },
	--[[49]]  { Name = 'NOOSE 4', 		String = 'oiss_ssa_vehaud_noose_new_siren_david', 	Ref = 'oiss_ssa_vehaud_noose_new_soundset' },
	--[[50]]  { Name = 'NOOSE 5', 		String = 'oiss_ssa_vehaud_noose_new_siren_edward', 	Ref = 'oiss_ssa_vehaud_noose_new_soundset' },

	-- Del Perro police
	--[[51]]  { Name = 'DPPD Horn', 	String = 'oiss_ssa_vehaud_dppd_new_horn', 			Ref = 'oiss_ssa_vehaud_dppd_new_soundset' },
	--[[52]]  { Name = 'DPPD 1', 		String = 'oiss_ssa_vehaud_dppd_new_siren_adam', 	Ref = 'oiss_ssa_vehaud_dppd_new_soundset' },
	--[[53]]  { Name = 'DPPD 2', 		String = 'oiss_ssa_vehaud_dppd_new_siren_boy', 		Ref = 'oiss_ssa_vehaud_dppd_new_soundset' },
	--[[54]]  { Name = 'DPPD 3', 		String = 'oiss_ssa_vehaud_dppd_new_siren_charles', 	Ref = 'oiss_ssa_vehaud_dppd_new_soundset' },
	--[[55]]  { Name = 'DPPD 4', 		String = 'oiss_ssa_vehaud_dppd_new_siren_david', 	Ref = 'oiss_ssa_vehaud_dppd_new_soundset' },
	--[[56]]  { Name = 'DPPD 5', 		String = 'oiss_ssa_vehaud_dppd_new_siren_edward', 	Ref = 'oiss_ssa_vehaud_dppd_new_soundset' },

	-- Fire
	--[[57]]  { Name = 'LSFD Horn', 	String = 'oiss_ssa_vehaud_lsfd_new_horn', 			Ref = 'oiss_ssa_vehaud_lsfd_new_soundset' },
	--[[58]]  { Name = 'LSFD 1', 		String = 'oiss_ssa_vehaud_lsfd_new_siren_adam', 	Ref = 'oiss_ssa_vehaud_lsfd_new_soundset' },
	--[[59]]  { Name = 'LSFD 2', 		String = 'oiss_ssa_vehaud_lsfd_new_siren_boy', 		Ref = 'oiss_ssa_vehaud_lsfd_new_soundset' },
	--[[60]]  { Name = 'LSFD 3', 		String = 'oiss_ssa_vehaud_lsfd_new_siren_charles', 	Ref = 'oiss_ssa_vehaud_lsfd_new_soundset' },
	--[[61]]  { Name = 'LSFD 4', 		String = 'oiss_ssa_vehaud_lsfd_new_siren_david', 	Ref = 'oiss_ssa_vehaud_lsfd_new_soundset' },
	--[[62]]  { Name = 'LSFD 5', 		String = 'oiss_ssa_vehaud_lsfd_new_siren_edward', 	Ref = 'oiss_ssa_vehaud_lsfd_new_soundset' },

	-- Medical
	--[[63]]  { Name = 'SAMS Horn', 	String = 'oiss_ssa_vehaud_sams_new_horn', 			Ref = 'oiss_ssa_vehaud_sams_new_soundset' },
	--[[64]]  { Name = 'SAMS 1', 		String = 'oiss_ssa_vehaud_sams_new_siren_adam', 	Ref = 'oiss_ssa_vehaud_sams_new_soundset' },
	--[[65]]  { Name = 'SAMS 2', 		String = 'oiss_ssa_vehaud_sams_new_siren_boy', 		Ref = 'oiss_ssa_vehaud_sams_new_soundset' },
	--[[66]]  { Name = 'SAMS 3', 		String = 'oiss_ssa_vehaud_sams_new_siren_charles', 	Ref = 'oiss_ssa_vehaud_sams_new_soundset' },
	--[[67]]  { Name = 'SAMS 4', 		String = 'oiss_ssa_vehaud_sams_new_siren_david', 	Ref = 'oiss_ssa_vehaud_sams_new_soundset' },
	--[[68]]  { Name = 'SAMS 5', 		String = 'oiss_ssa_vehaud_sams_new_siren_edward', 	Ref = 'oiss_ssa_vehaud_sams_new_soundset' },

	-- The sets below are not given to any vehicle yet. They are here to be chosen.

	-- Los Santos sheriff
	--[[69]]  { Name = 'LSSD Horn', 	String = 'oiss_ssa_vehaud_lssd_new_horn', 			Ref = 'oiss_ssa_vehaud_lssd_new_soundset' },
	--[[70]]  { Name = 'LSSD 1', 		String = 'oiss_ssa_vehaud_lssd_new_siren_adam', 	Ref = 'oiss_ssa_vehaud_lssd_new_soundset' },
	--[[71]]  { Name = 'LSSD 2', 		String = 'oiss_ssa_vehaud_lssd_new_siren_boy', 		Ref = 'oiss_ssa_vehaud_lssd_new_soundset' },
	--[[72]]  { Name = 'LSSD 3', 		String = 'oiss_ssa_vehaud_lssd_new_siren_charles', 	Ref = 'oiss_ssa_vehaud_lssd_new_soundset' },
	--[[73]]  { Name = 'LSSD 4', 		String = 'oiss_ssa_vehaud_lssd_new_siren_david', 	Ref = 'oiss_ssa_vehaud_lssd_new_soundset' },
	--[[74]]  { Name = 'LSSD 5', 		String = 'oiss_ssa_vehaud_lssd_new_siren_edward', 	Ref = 'oiss_ssa_vehaud_lssd_new_soundset' },

	-- Rockford Hills police
	--[[75]]  { Name = 'RHPD Horn', 	String = 'oiss_ssa_vehaud_rhpd_new_horn', 			Ref = 'oiss_ssa_vehaud_rhpd_new_soundset' },
	--[[76]]  { Name = 'RHPD 1', 		String = 'oiss_ssa_vehaud_rhpd_new_siren_adam', 	Ref = 'oiss_ssa_vehaud_rhpd_new_soundset' },
	--[[77]]  { Name = 'RHPD 2', 		String = 'oiss_ssa_vehaud_rhpd_new_siren_boy', 		Ref = 'oiss_ssa_vehaud_rhpd_new_soundset' },
	--[[78]]  { Name = 'RHPD 3', 		String = 'oiss_ssa_vehaud_rhpd_new_siren_charles', 	Ref = 'oiss_ssa_vehaud_rhpd_new_soundset' },
	--[[79]]  { Name = 'RHPD 4', 		String = 'oiss_ssa_vehaud_rhpd_new_siren_david', 	Ref = 'oiss_ssa_vehaud_rhpd_new_soundset' },
	--[[80]]  { Name = 'RHPD 5', 		String = 'oiss_ssa_vehaud_rhpd_new_siren_edward', 	Ref = 'oiss_ssa_vehaud_rhpd_new_soundset' },

	-- Airport police
	--[[81]]  { Name = 'LSIA Horn', 	String = 'oiss_ssa_vehaud_lsia_new_horn', 			Ref = 'oiss_ssa_vehaud_lsia_new_soundset' },
	--[[82]]  { Name = 'LSIA 1', 		String = 'oiss_ssa_vehaud_lsia_new_siren_adam', 	Ref = 'oiss_ssa_vehaud_lsia_new_soundset' },
	--[[83]]  { Name = 'LSIA 2', 		String = 'oiss_ssa_vehaud_lsia_new_siren_boy', 		Ref = 'oiss_ssa_vehaud_lsia_new_soundset' },
	--[[84]]  { Name = 'LSIA 3', 		String = 'oiss_ssa_vehaud_lsia_new_siren_charles', 	Ref = 'oiss_ssa_vehaud_lsia_new_soundset' },
	--[[85]]  { Name = 'LSIA 4', 		String = 'oiss_ssa_vehaud_lsia_new_siren_david', 	Ref = 'oiss_ssa_vehaud_lsia_new_soundset' },
	--[[86]]  { Name = 'LSIA 5', 		String = 'oiss_ssa_vehaud_lsia_new_siren_edward', 	Ref = 'oiss_ssa_vehaud_lsia_new_soundset' },

	-- Port police
	--[[87]]  { Name = 'LSPP Horn', 	String = 'oiss_ssa_vehaud_lspp_new_horn', 			Ref = 'oiss_ssa_vehaud_lspp_new_soundset' },
	--[[88]]  { Name = 'LSPP 1', 		String = 'oiss_ssa_vehaud_lspp_new_siren_adam', 	Ref = 'oiss_ssa_vehaud_lspp_new_soundset' },
	--[[89]]  { Name = 'LSPP 2', 		String = 'oiss_ssa_vehaud_lspp_new_siren_boy', 		Ref = 'oiss_ssa_vehaud_lspp_new_soundset' },
	--[[90]]  { Name = 'LSPP 3', 		String = 'oiss_ssa_vehaud_lspp_new_siren_charles', 	Ref = 'oiss_ssa_vehaud_lspp_new_soundset' },
	--[[91]]  { Name = 'LSPP 4', 		String = 'oiss_ssa_vehaud_lspp_new_siren_david', 	Ref = 'oiss_ssa_vehaud_lspp_new_soundset' },
	--[[92]]  { Name = 'LSPP 5', 		String = 'oiss_ssa_vehaud_lspp_new_siren_edward', 	Ref = 'oiss_ssa_vehaud_lspp_new_soundset' },

	-- County fire
	--[[93]]  { Name = 'LSCoFD Horn', 	String = 'oiss_ssa_vehaud_lscofd_new_horn', 		Ref = 'oiss_ssa_vehaud_lscofd_new_soundset' },
	--[[94]]  { Name = 'LSCoFD 1', 		String = 'oiss_ssa_vehaud_lscofd_new_siren_adam', 	Ref = 'oiss_ssa_vehaud_lscofd_new_soundset' },
	--[[95]]  { Name = 'LSCoFD 2', 		String = 'oiss_ssa_vehaud_lscofd_new_siren_boy', 	Ref = 'oiss_ssa_vehaud_lscofd_new_soundset' },
	--[[96]]  { Name = 'LSCoFD 3', 		String = 'oiss_ssa_vehaud_lscofd_new_siren_charles', Ref = 'oiss_ssa_vehaud_lscofd_new_soundset' },
	--[[97]]  { Name = 'LSCoFD 4', 		String = 'oiss_ssa_vehaud_lscofd_new_siren_david', 	Ref = 'oiss_ssa_vehaud_lscofd_new_soundset' },
	--[[98]]  { Name = 'LSCoFD 5', 		String = 'oiss_ssa_vehaud_lscofd_new_siren_edward', Ref = 'oiss_ssa_vehaud_lscofd_new_soundset' },

	-- Blaine County fire
	--[[99]]  { Name = 'BCFD Horn', 	String = 'oiss_ssa_vehaud_bcfd_new_horn', 			Ref = 'oiss_ssa_vehaud_bcfd_new_soundset' },
	--[[100]] { Name = 'BCFD 1', 		String = 'oiss_ssa_vehaud_bcfd_new_siren_adam', 	Ref = 'oiss_ssa_vehaud_bcfd_new_soundset' },
	--[[101]] { Name = 'BCFD 2', 		String = 'oiss_ssa_vehaud_bcfd_new_siren_boy', 		Ref = 'oiss_ssa_vehaud_bcfd_new_soundset' },
	--[[102]] { Name = 'BCFD 3', 		String = 'oiss_ssa_vehaud_bcfd_new_siren_charles', 	Ref = 'oiss_ssa_vehaud_bcfd_new_soundset' },
	--[[103]] { Name = 'BCFD 4', 		String = 'oiss_ssa_vehaud_bcfd_new_siren_david', 	Ref = 'oiss_ssa_vehaud_bcfd_new_soundset' },
	--[[104]] { Name = 'BCFD 5', 		String = 'oiss_ssa_vehaud_bcfd_new_siren_edward', 	Ref = 'oiss_ssa_vehaud_bcfd_new_soundset' },

	-- State fire
	--[[105]] { Name = 'SanFire Horn', 	String = 'oiss_ssa_vehaud_sanfire_new_horn', 		Ref = 'oiss_ssa_vehaud_sanfire_new_soundset' },
	--[[106]] { Name = 'SanFire 1', 	String = 'oiss_ssa_vehaud_sanfire_new_siren_adam', 	Ref = 'oiss_ssa_vehaud_sanfire_new_soundset' },
	--[[107]] { Name = 'SanFire 2', 	String = 'oiss_ssa_vehaud_sanfire_new_siren_boy', 	Ref = 'oiss_ssa_vehaud_sanfire_new_soundset' },
	--[[108]] { Name = 'SanFire 3', 	String = 'oiss_ssa_vehaud_sanfire_new_siren_charles', Ref = 'oiss_ssa_vehaud_sanfire_new_soundset' },
	--[[109]] { Name = 'SanFire 4', 	String = 'oiss_ssa_vehaud_sanfire_new_siren_david', Ref = 'oiss_ssa_vehaud_sanfire_new_soundset' },
	--[[110]] { Name = 'SanFire 5', 	String = 'oiss_ssa_vehaud_sanfire_new_siren_edward', Ref = 'oiss_ssa_vehaud_sanfire_new_soundset' },

	-- Forest service
	--[[111]] { Name = 'USFS Horn', 	String = 'oiss_ssa_vehaud_usfs_new_horn', 			Ref = 'oiss_ssa_vehaud_usfs_new_soundset' },
	--[[112]] { Name = 'USFS 1', 		String = 'oiss_ssa_vehaud_usfs_new_siren_adam', 	Ref = 'oiss_ssa_vehaud_usfs_new_soundset' },
	--[[113]] { Name = 'USFS 2', 		String = 'oiss_ssa_vehaud_usfs_new_siren_boy', 		Ref = 'oiss_ssa_vehaud_usfs_new_soundset' },
	--[[114]] { Name = 'USFS 3', 		String = 'oiss_ssa_vehaud_usfs_new_siren_charles', 	Ref = 'oiss_ssa_vehaud_usfs_new_soundset' },
	--[[115]] { Name = 'USFS 4', 		String = 'oiss_ssa_vehaud_usfs_new_siren_david', 	Ref = 'oiss_ssa_vehaud_usfs_new_soundset' },
	--[[116]] { Name = 'USFS 5', 		String = 'oiss_ssa_vehaud_usfs_new_siren_edward', 	Ref = 'oiss_ssa_vehaud_usfs_new_soundset' },
}

-- Which tones a vehicle has. The key is the vehicle's game name from its vehicles.meta, not its
-- spawn name. The first tone is the horn. A vehicle not listed here gets DEFAULT.
SIREN_ASSIGNMENTS = {
	['DEFAULT'] = { 15, 16, 17, 18, 19, 20 },

	-- LSPD
	['POLICE'] = { 15, 16, 17, 18, 19, 20 },
	['POLICE2'] = { 15, 16, 17, 18, 19, 20 },
	['POLICE3'] = { 15, 16, 17, 18, 19, 20 },
	['POLICE4'] = { 15, 16, 17, 18, 19, 20 },
	['POLICET'] = { 15, 16, 17, 18, 19, 20 },
	['GBPOLSTD'] = { 15, 16, 17, 18, 19, 20 },
	['GBPOLESP'] = { 15, 16, 17, 18, 19, 20 },
	['GBPOLEON'] = { 15, 16, 17, 18, 19, 20 },
	['GBPOLSOL'] = { 15, 16, 17, 18, 19, 20 },
	['GBPOLPRP'] = { 15, 16, 17, 18, 19, 20 },
	['POLSTANIER'] = { 15, 16, 17, 18, 19, 20 },

	-- BCSO
	['SHERIFF'] = { 21, 22, 23, 24, 25, 26 },
	['SHERIFF2'] = { 21, 22, 23, 24, 25, 26 },
	['GBPOLSCT'] = { 21, 22, 23, 24, 25, 26 },
	['GBPOLMOJAVE'] = { 21, 22, 23, 24, 25, 26 },
	['GBPOLGRES'] = { 21, 22, 23, 24, 25, 26 },
	['GBPOLBHF'] = { 21, 22, 23, 24, 25, 26 },
	['POLBSTX'] = { 21, 22, 23, 24, 25, 26 },

	-- State troopers
	['GBPOLDOMGSX'] = { 27, 28, 29, 30, 31, 32 },
	['GBPOLTURGT'] = { 27, 28, 29, 30, 31, 32 },
	['GBPOLRSX'] = { 27, 28, 29, 30, 31, 32 },
	['GBPOLS2R'] = { 27, 28, 29, 30, 31, 32 },
	['POLTAHOMAGT'] = { 27, 28, 29, 30, 31, 32 },
	['Vapid Scout'] = { 27, 28, 29, 30, 31, 32 },
	['POLICEB'] = { 33, 34, 35, 36, 37, 38 },

	-- FIB and unmarked
	['FBI'] = { 39, 40, 41, 42, 43, 44 },
	['FBI2'] = { 39, 40, 41, 42, 43, 44 },
	['GBPOLADM'] = { 39, 40, 41, 42, 43, 44 },
	['GBPOLHEDRA'] = { 39, 40, 41, 42, 43, 44 },
	['GBPOLIMP'] = { 39, 40, 41, 42, 43, 44 },
	['GBPOLTER'] = { 39, 40, 41, 42, 43, 44 },
	['GBECHEPOL'] = { 39, 40, 41, 42, 43, 44 },
	['GBPOLCLUBXR'] = { 39, 40, 41, 42, 43, 44 },

	-- NOOSE
	['RIOT'] = { 45, 46, 47, 48, 49, 50 },
	['RIOT2'] = { 45, 46, 47, 48, 49, 50 },

	-- Pursuit and specialty cars
	['POLARGENTO'] = { 51, 52, 53, 54, 55, 56 },
	['POLBANSHEES'] = { 51, 52, 53, 54, 55, 56 },
	['POLCOMETCL'] = { 51, 52, 53, 54, 55, 56 },
	['POLSTRLGHT'] = { 51, 52, 53, 54, 55, 56 },
	['POLTR3S'] = { 51, 52, 53, 54, 55, 56 },
	['GBPOLSNT'] = { 51, 52, 53, 54, 55, 56 },

	-- Fire
	['FIRETRUK'] = { 57, 58, 59, 60, 61, 62 },
	['FIREVOYAGER'] = { 57, 58, 59, 60, 61, 62 },
	['TILLER'] = { 57, 58, 59, 60, 61, 62 },
	['tillertrailer'] = { 57, 58, 59, 60, 61, 62 },
	['pbus'] = { 57, 58, 59, 60, 61, 62 },

	-- Medical
	['AMBULAN'] = { 63, 64, 65, 66, 67, 68 },
	['LGUARD'] = { 63, 64, 65, 66, 67, 68 },
	['BISONAMB'] = { 63, 64, 65, 66, 67, 68 },
	['GBEMSESP'] = { 63, 64, 65, 66, 67, 68 },
	['GBEMSSTD'] = { 63, 64, 65, 66, 67, 68 },
	['2vd_vsandking'] = { 63, 64, 65, 66, 67, 68 },
	['evajv'] = { 63, 64, 65, 66, 67, 68 },
}
