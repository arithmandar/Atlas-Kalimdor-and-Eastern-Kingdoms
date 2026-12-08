--[[

	Atlas, a World of Warcraft instance map browser
	Copyright 2011 ~ 2026 - Arith Hsu, Atlas Team

	This file is part of Atlas.

	Atlas is free software; you can redistribute it and/or modify
	it under the terms of the GNU General Public License as published by
	the Free Software Foundation; either version 2 of the License, or
	(at your option) any later version.

	Atlas is distributed in the hope that it will be useful,
	but WITHOUT ANY WARRANTY; without even the implied warranty of
	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
	GNU General Public License for more details.

	You should have received a copy of the GNU General Public License
	along with Atlas; if not, write to the Free Software
	Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA

--]]
-----------------------------------------------------------------------
-- Upvalued Lua API.
-----------------------------------------------------------------------
-- Functions
local _G = getfenv(0)
-- Libraries
-- ----------------------------------------------------------------------------
-- AddOn namespace.
-- ----------------------------------------------------------------------------
local _, private = ...
local LibStub = _G.LibStub
---@type AtlasAddon
local Atlas = LibStub("AceAddon-3.0"):GetAddon("Atlas")

local Client = Atlas.Client

if not Client.isForever then
	return
end

local BZ = Atlas_GetLocaleLibBabble("LibBabble-SubZone-3.0")
local L = LibStub("AceLocale-3.0"):GetLocale(private.addon_name)
local ALC = LibStub("AceLocale-3.0"):GetLocale("Atlas")

local faction = UnitFactionGroup("player")
local isAlliance = (faction == "Alliance")

---@type AtlasDataModule
local addon = Atlas:GetModule(private.module_name)

local db = {}
addon.db = db

local constants = Atlas.constants
local labelcolors = constants.colors.labels
local BLUE = labelcolors.BLUE
local GREN = labelcolors.GREN
local GREY = labelcolors.GREY
local LBLU = labelcolors.LBLU
local _RED = labelcolors._RED
local ORNG = labelcolors.ORNG
local PINK = labelcolors.PINK
local PURP = labelcolors.PURP
local WHIT = labelcolors.WHIT
local YLOW = labelcolors.YLOW
local INDENT = labelcolors.INDENT

-- local helper functions
local function getBossName(bossname, encounterID, creatureIndex)
	return Atlas:GetBossName(bossname, encounterID, creatureIndex, private.module_name)
end

local function getCreatureName(creatureName, creatureID)
	return Atlas:GetCreatureName(creatureName, creatureID)
end

local function getQuestTitlebyID(title, id)
	return Atlas:GetQuestTitlebyID(title, id)
end

local function getItemTitlebyID(title, id)
	return Atlas:GetItemTitlebyID(title, id)
end

local function getFactionName(factionName, factionID)
	return Atlas:GetFactionName(factionName, factionID)
end

-- local constants for easier access
local SLASH = ALC["Slash"]
local COLON = ALC["Colon"]
local COMMA = ALC["Comma"]
local L_PAREN = ALC["L-Parenthesis"]
local R_PAREN = ALC["R-Parenthesis"]
local ENTRANCE = ALC["Entrance"]
local WANDERS = ALC["Wanders"]
local UPPER = ALC["Upper"]
local CONNECTION = ALC["Connection"]
local RARE = ALC["Rare"]
local RANDOM = ALC["Random"]
local SUMMON = ALC["Summon"]
local VARIES = ALC["Varies"]
local HYPHEN = ALC["Hyphen"]
local OPTIONAL = ALC["Optional"]
local ITEM = ALC["Item: "]
local QUESTS_COLON = QUESTS_LABEL..COLON

db.AtlasMaps = {
	--************************************************
	-- Eastern Kingdoms Instances (Classic)
	--************************************************
	CL_BlackrockMountainEnt = {
		ZoneName = { BZ["Blackrock Mountain"]..L_PAREN..ENTRANCE..R_PAREN },
		Location = { BZ["Searing Gorge"]..SLASH..BZ["Burning Steppes"] },
		LevelRange = "52-60",
		PlayerLimit = { 5, 10, 25, 40 },
		Acronym = L["BRM"],
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..BZ["Searing Gorge"] },
		{ BLUE.." B) "..BZ["Burning Steppes"] },
		{ BLUE.." C) "..BZ["Blackrock Depths"]..L_PAREN..L["BRD"]..R_PAREN },
		{ BLUE..INDENT..BZ["Molten Core"]..L_PAREN..L["MC"]..R_PAREN },
		{ BLUE.." D) "..BZ["Blackrock Spire"]..L_PAREN..L["Lower"]..COMMA..L["LBRS"]..R_PAREN },
		{ BLUE..INDENT..BZ["Blackrock Spire"]..L_PAREN..L["Upper"]..COMMA..L["UBRS"]..R_PAREN },
		{ BLUE..INDENT..BZ["Blackwing Lair"]..L_PAREN..L["BWL"]..R_PAREN },
		{ BLUE..INDENT..L["Bodley"]..L_PAREN..ALC["Ghost"]..R_PAREN },
		{ WHIT.." 1) "..L["Overmaster Pyron"]..L_PAREN..WANDERS..R_PAREN },
		{ WHIT.." 2) "..L["Lothos Riftwaker"] },
		{ WHIT.." 3) "..L["Franclorn Forgewright"]..L_PAREN..ALC["Ghost"]..R_PAREN },
		{ WHIT.." 4) "..ALC["Meeting Stone"]..L_PAREN..L["BRD"]..R_PAREN },
		{ WHIT.." 5) "..L["Orb of Command"] },
		{ WHIT.." 6) "..ALC["Meeting Stone"]..L_PAREN..L["LBRS"]..COMMA..L["UBRS"]..R_PAREN },
		{ WHIT.." 7) "..L["Scarshield Quartermaster <Scarshield Legion>"] },
	},
	CL_BlackrockDepths = {
		ZoneName = { BZ["Blackrock Mountain"]..COLON..BZ["Blackrock Depths"] },
		Location = { BZ["Searing Gorge"]..SLASH..BZ["Burning Steppes"] },
		LevelRange = "52-60",
		PlayerLimit = { 5 },
		Acronym = L["BRD"],
		DungeonID = 29,
		WorldMapID = 230,
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Lord Roccor", 9025)..L_PAREN..WANDERS..R_PAREN, 9025 },
		{ WHIT.." 2) "..getCreatureName("Kharan Mighthammer", 9021), 10002 },
		{ WHIT.." 3) "..getCreatureName("Commander Gor'shak", 9020), 10003 },
		{ WHIT.." 4) "..getItemTitlebyID("Marshal Windsor", 11464), 10004 },
		{ WHIT.." 5) "..getCreatureName("High Interrogator Gerstahn", 9018), 9018 },
		{ WHIT.." 6) "..L["Ring of Law"], 83540 },
		{ WHIT..INDENT..getCreatureName("Anub'shiah", 9031)..L_PAREN..RANDOM..R_PAREN },
		{ WHIT..INDENT..getCreatureName("Eviscerator", 9029)..L_PAREN..RANDOM..R_PAREN },
		{ WHIT..INDENT..getCreatureName("Gorosh the Dervish", 9027)..L_PAREN..RANDOM..R_PAREN },
		{ WHIT..INDENT..getCreatureName("Grizzle", 9028)..L_PAREN..RANDOM..R_PAREN },
		{ WHIT..INDENT..getCreatureName("Hedrum the Creeper", 9032)..L_PAREN..RANDOM..R_PAREN },
		{ WHIT..INDENT..getCreatureName("Ok'thor the Breaker", 9030)..L_PAREN..RANDOM..R_PAREN },
		{ WHIT..INDENT..getCreatureName("Theldren", 16059)..L_PAREN..SUMMON..R_PAREN },
		{ WHIT..INDENT..getCreatureName("Lefty", 16049) },
		{ WHIT..INDENT..getCreatureName("Malgen Longspear", 16095) },
		{ WHIT..INDENT..getCreatureName("Gnashjaw", 16095) },
		{ WHIT..INDENT..getCreatureName("Rotfang", 16050) },
		{ WHIT..INDENT..getCreatureName("Va'jashni", 16055) },
		{ WHIT..INDENT..getCreatureName("Houndmaster Grebmar", 9319), 9319 },
		{ WHIT..INDENT..getCreatureName(L["Elder Morndeep"], 15549)..L_PAREN..ALC["Lunar Festival"]..R_PAREN },
		{ WHIT..INDENT..getCreatureName("High Justice Grimstone", 10096), 10096 },
		{ WHIT.." 7) "..getCreatureName("Pyromancer Loregrain", 9024), 9024 },
		{ WHIT..INDENT..L["Monument of Franclorn Forgewright"] },
		{ WHIT.." 8) "..getCreatureName("Warder Stilgiss", 9041), 9041 },
		{ WHIT..INDENT..L["The Vault"] },
		{ WHIT..INDENT..getCreatureName("Verek", 9042) },
		{ WHIT..INDENT..getCreatureName(L["Watchman Doomgrip"], 9476) },
		{ WHIT.." 9) "..getCreatureName("Fineous Darkvire", 9056)..L_PAREN..WANDERS..R_PAREN, 9056 },
		{ WHIT.."10) "..getCreatureName("Lord Incendius", 9017), 9017 },
		{ WHIT..INDENT..getCreatureName(L["The Black Anvil"], 67326)  },
		{ WHIT.."11) "..getCreatureName("Bael'Gar", 9016), 9016 },
		{ WHIT.."12) "..L["The Shadowforge Lock"], 10005 },
		{ WHIT.."13) "..getCreatureName("General Angerforge", 9033), 9033 },
		{ WHIT.."14) "..getCreatureName("Golem Lord Argelmach", 8983), 8983 },
		{ WHIT..INDENT..getItemTitlebyID(L["Schematic: Field Repair Bot 74A"], 18235) },
		{ WHIT..INDENT..ALC["Blacksmithing Plans"] },
		{ WHIT.."15) "..getCreatureName("Hurley Blackbreath", 9537), 9537 },
		{ WHIT..INDENT..getCreatureName("Lokhtos Darkbargainer", 12944) },
		{ WHIT..INDENT..getCreatureName("Mistress Nagmara", 9500) },
		{ WHIT..INDENT..getCreatureName("Phalanx", 9502), 9502 },
		{ WHIT..INDENT..getCreatureName("Plugger Spazzring", 9499), 9499 },
		{ WHIT..INDENT..getCreatureName("Private Rocknot", 9503) },
		{ WHIT..INDENT..getCreatureName("Ribbly Screwspigot", 9543), 9543 },
		{ WHIT.."16) "..getCreatureName("Ambassador Flamelash", 9156), 9156 },
		{ WHIT.."17) "..getCreatureName("Panzor the Invincible", 8923)..L_PAREN..RARE..COMMA..WANDERS..R_PAREN, 10006 },
		{ WHIT..INDENT..ALC["Blacksmithing Plans"] },
		{ WHIT.."18) "..L["Summoner's Tomb"], 10007 },
		{ WHIT.."19) "..L["The Lyceum"], 10008 },
		{ WHIT.."20) "..getCreatureName("Magmus", 9938), 9938 },
		{ WHIT.."21) "..getCreatureName("Emperor Dagran Thaurissan", 9019), 9019 },
		{ WHIT..INDENT..getCreatureName("Princess Moira Bronzebeard", 8929) },
		{ WHIT.."22) "..L["The Black Forge"], 10009 },
		{ WHIT.."23) "..BZ["The Molten Core"], 10010 },
		{ WHIT..INDENT..L["Core Fragment"] },
		{ WHIT.."24) "..getCreatureName("Overmaster Pyron", 9026), 10011 },
		{ WHIT.."25) "..ALC["Blacksmithing Plans"], 10012 },
	},
	CL_BlackrockSpireLower = {
		ZoneName = { BZ["Blackrock Mountain"]..COLON..BZ["Lower Blackrock Spire"] },
		Location = { BZ["Searing Gorge"]..SLASH..BZ["Burning Steppes"] },
		LevelRange = "52-60",
		PlayerLimit = { 10 },
		DungeonID = 31,
		Acronym = L["LBRS"],
		WorldMapID = 229,
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ BLUE.." B) "..BZ["Blackrock Spire"]..L_PAREN..UPPER..R_PAREN },
		{ BLUE.." C-F) "..CONNECTION },
		{ WHIT.." 1) "..getCreatureName("Vaelan", 10296), 10296 },
		{ WHIT.." 2) "..getCreatureName("Warosh", 10799), 10799 },
		{ WHIT..INDENT..L["Elder Stonefort"]..L_PAREN..ALC["Lunar Festival"]..R_PAREN, 10012 },
		{ WHIT.." 3) "..L["Roughshod Pike"] },
		{ WHIT.." 4) "..getCreatureName("Spirestone Butcher", 9219)..L_PAREN..RARE..R_PAREN, 9219 },
		{ WHIT.." 5) "..getCreatureName("Highlord Omokk", 9196), 9196 }, -- 267
		{ WHIT.." 6) "..getCreatureName("Spirestone Battle Lord", 9218)..L_PAREN..RARE..R_PAREN, 9218 },
		{ WHIT..INDENT..getCreatureName("Spirestone Lord Magus", 9217)..L_PAREN..RARE..R_PAREN, 9217 },
		{ WHIT.." 7) "..getCreatureName("Shadow Hunter Vosh'gajin", 9236), 9236 }, -- 268
		{ WHIT..INDENT..L["Fifth Mosh'aru Tablet"] },
		{ WHIT.." 8) "..getCreatureName("Bijou", 10257), 10257 },
		{ WHIT.." 9) "..getCreatureName("War Master Voone", 9237), 9237 }, -- 269
		{ WHIT..INDENT..L["Sixth Mosh'aru Tablet"] },
		{ WHIT..INDENT..getCreatureName("Mor Grayhoof", 16080)..L_PAREN..SUMMON..R_PAREN },
		{ WHIT.."10) "..L["Bijou's Belongings"] },
		{ WHIT.."11) "..L["Human Remains"] },
		{ WHIT..INDENT..L["Unfired Plate Gauntlets"]..L_PAREN..ALC["Lower"]..R_PAREN },
		{ WHIT.."12) "..getCreatureName("Bannok Grimaxe", 9596)..L_PAREN..RARE..R_PAREN, 9596 },
		{ WHIT.."13) "..getCreatureName("Mother Smolderweb", 10596), 10596 }, -- 270
		{ WHIT.."14) "..getCreatureName("Crystal Fang", 10376)..L_PAREN..RARE..R_PAREN, 10376 },
		{ WHIT.."15) "..L["Urok's Tribute Pile"]..L_PAREN..SUMMON..R_PAREN, 392 },
		{ WHIT..INDENT..getCreatureName("Urok Doomhowl", 10584)..L_PAREN..SUMMON..R_PAREN }, -- 271
		{ WHIT.."16) "..getCreatureName("Quartermaster Zigris", 9736), 9736 }, -- 272
		{ WHIT.."17) "..getCreatureName("Halycon", 10220), 10220 }, -- 274
		{ WHIT..INDENT..getCreatureName("Gizrul the Slavener", 10268) }, -- 273
		{ WHIT.."18) "..getCreatureName("Ghok Bashguud", 9718)..L_PAREN..RARE..R_PAREN, 9718 },
		{ WHIT.."19) "..getCreatureName("Overlord Wyrmthalak", 9568), 9568 }, -- 275
		{ GREN.." 1) "..getCreatureName("Burning Felguard", 10263)..L_PAREN..RARE..COMMA..SUMMON..R_PAREN, 10263 },
	},
	CL_BlackrockSpireUpper = {
		ZoneName = { BZ["Blackrock Mountain"]..COLON..BZ["Upper Blackrock Spire"] },
		Location = { BZ["Searing Gorge"]..SLASH..BZ["Burning Steppes"] },
		DungeonID = 43,
		LevelRange = "56-60",
		PlayerLimit = { 10 },
		Acronym = L["UBRS"],
		WorldMapID = 229,
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE },
		{ BLUE.." B) "..BZ["Blackrock Spire"]..L_PAREN..ALC["Lower"]..R_PAREN },
		{ BLUE.. "C-E) "..CONNECTION },
		{ WHIT.." 1) "..getCreatureName("Pyroguard Emberseer", 9816), 9816 }, -- 3062
		{ WHIT.." 2) "..getCreatureName("Solakar Flamewreath", 10264), 10264 },
		{ WHIT..INDENT..L["Father Flame"] },
		{ WHIT.." 3) "..L["Darkstone Tablet"] },
		{ WHIT..INDENT..L["Doomrigger's Coffer"] },
		{ WHIT.." 4) "..getCreatureName("Jed Runewatcher", 10509)..L_PAREN..RARE..R_PAREN, 10509 },
		{ WHIT.." 5) "..getCreatureName("Goraluk Anvilcrack", 10899), 10899 },
		{ WHIT.." 6) "..getCreatureName("Warchief Rend Blackhand", 10429), 10429  }, -- 3063
		{ WHIT..INDENT..getCreatureName("Gyth", 10339) },
		{ WHIT.." 7) "..getCreatureName("Awbee", 10740), 10740 },
		{ WHIT.." 8) "..getCreatureName("The Beast", 10430), 10430 }, -- 3068,
		{ WHIT..INDENT..getCreatureName("Lord Valthalak", 16042)..L_PAREN..SUMMON..R_PAREN, 16042 }, -- 3070
		{ WHIT..INDENT..L["Finkle Einhorn"] },
		{ WHIT.." 9) "..getCreatureName("General Drakkisath", 10363), 10363 }, -- 3069
		{ WHIT..INDENT..L["Drakkisath's Brand"] },
		{ WHIT.."10) "..BZ["Blackwing Lair"] },
	},
	CL_BlackwingLair = {
		ZoneName = { BZ["Blackrock Mountain"]..COLON..BZ["Blackwing Lair"] },
		Location = { BZ["Searing Gorge"]..SLASH..BZ["Burning Steppes"] },
		LevelRange = "60",
		DungeonID = 49,
		PlayerLimit = { 40 },
		WorldMapID = 469,
		Acronym = L["BWL"],
		Module = "Atlas_ClassicWoW",
		{ ORNG..ALC["Attunement Required"] },
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ BLUE.." B-C) "..CONNECTION, 10002 },
		{ WHIT.." 1) "..getCreatureName("Razorgore the Untamed", 12435), 12435 }, -- 610
		{ WHIT.." 2) "..getCreatureName("Vaelastrasz the Corrupt", 13020), 13020 }, -- 611
		{ WHIT.." 3) "..getCreatureName("Broodlord Lashlayer", 12017), 12017 }, -- 612
		{ WHIT.." 4) "..getCreatureName("Firemaw", 11983), 11983 }, -- 613
		{ WHIT.." 5) "..getCreatureName("Ebonroc", 14601), 14601 }, -- 614
		{ WHIT.." 6) "..getCreatureName("Flamegor", 11981), 11981 }, -- 615
		{ WHIT.." 7) "..getCreatureName("Chromaggus", 14020), 14020 }, -- 616
		{ WHIT.." 8) "..getCreatureName("Nefarian", 11583), 11583 }, -- 617
		{ WHIT.." 9) "..getCreatureName("Master Elemental Shaper Krixix", 14401), 14401 },
	},
	CF_CityofDalaranA = {
		ZoneName = { BZ["City of Dalaran"]..ALC["MapA"] },
		Location = { BZ["Alterac Mountains"] },
		LevelRange = "28-33",
		PlayerLimit = { 5 },
		DungeonID = 3271,
		Acronym = L["CoD"],
		WorldMapID = 2959,
		Module = "Atlas_ClassicWoW",
		NextMap = "CF_CityofDalaranB",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Atrexis the Grave Knight", 247126), 247126 },
		{ WHIT.." 2) "..getCreatureName("Lyn the Ignored", 247032), 247032 },
	},
	CF_CityofDalaranB = {
		ZoneName = { BZ["City of Dalaran"]..ALC["MapB"] },
		Location = { BZ["Alterac Mountains"] },
		LevelRange = "28-33",
		PlayerLimit = { 5 },
		DungeonID = 3271,
		Acronym = L["CoD"],
		WorldMapID = 2959,
		Module = "Atlas_ClassicWoW",
		PrevMap = "CF_CityofDalaranA",
		{ WHIT.." 3) "..getCreatureName("Arcane Anomaly", 245999), 245999 },
		{ WHIT.." 4) "..getCreatureName("Arcanic Enigma", 246016), 246016 },
		{ WHIT.." 5) "..getCreatureName("Unstable Sentinel", 246017), 246017 },
		{ WHIT.." 6) "..getCreatureName("Mana Devourer", 246008), 246008 },
		{ WHIT.." 7) "..getCreatureName("Fel Ancient", 246003), 246003 },
		{ WHIT.." 8) "..getCreatureName("Shade of the Archmage", 246020), 246020 },
	},
	CF_DrownedCity = {
		ZoneName = { BZ["The Drowned City"] },
		Location = { BZ["Stranglethorn Vale"] },
		LevelRange = "35-40",
		PlayerLimit = { 5 },
		DungeonID = 3270,
		Acronym = L["DC"],
		WorldMapID = 2970,
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ BLUE.." B) "..CONNECTION, 10002 },
		{ WHIT.." 1) "..getCreatureName("Zul'Alai", 258905), 258905 },
		{ WHIT.." 2) "..getCreatureName("Var'Taka", 258924), 258924 },
		{ WHIT.." 3) "..getCreatureName("Captain Dreadrise", 260042), 260042 },
		{ WHIT.." 4) "..getCreatureName("Deathless Marrow", 260202), 260202 },
		{ WHIT.." 5) "..getCreatureName("Min'loth the Serpent", 260243), 260243 },
		{ WHIT.." 6) "..getCreatureName("Primeval Elemental", 263886), 263886 },
	},
	CL_GnomereganEnt = {
		ZoneName = { BZ["Gnomeregan"]..L_PAREN..ENTRANCE..R_PAREN },
		Location = { BZ["Dun Morogh"] },
		LevelRange = "26-36",
		PlayerLimit = { 5 },
		DungeonID = 13,
		Acronym = L["Gnome"],
		WorldMapID = 90,
		Module = "Atlas_ClassicWoW",
		NextMap = "CF_Gnomeregan",
		{ BLUE.."A) "..ENTRANCE },
		{ BLUE..INDENT..ALC["Meeting Stone"] },
		{ BLUE.."B) "..BZ["Gnomeregan"]..L_PAREN..ALC["Front"]..R_PAREN },
		{ BLUE.."C) "..BZ["Gnomeregan"]..L_PAREN..ALC["Back"]..R_PAREN },
		{ WHIT.."1) "..ALC["Elevator"] },
		{ WHIT.."2) "..L["Transpolyporter"] },
		{ WHIT..INDENT..getCreatureName("Sprok <Away Team>", 8320), 8320 },
		{ WHIT.."3) "..L["Matrix Punchograph 3005-A"], 7919 },
		{ WHIT..INDENT..getCreatureName("Namdo Bizzfizzle <Engineering Supplies>", 2683), 2683 },
		{ WHIT.."4) "..getCreatureName("Techbot", 6231), 6231 },
	},
	CF_Gnomeregan = {
		ZoneName = { BZ["Gnomeregan"] },
		Location = { BZ["Dun Morogh"] },
		LevelRange = "26-36",
		PlayerLimit = { 5 },
		DungeonID = 13,
		Acronym = L["Gnome"],
		WorldMapID = 90,
		Module = "Atlas_ClassicWoW",
		PrevMap = "CL_GnomereganEnt",
		{ BLUE.." A) "..ENTRANCE..L_PAREN..ALC["Front"]..R_PAREN, 10001 },
		{ BLUE.." B) "..ENTRANCE..L_PAREN..ALC["Back"]..R_PAREN, 10002 },
		{ WHIT.." 1) "..L["Blastmaster Emi Shortfuse"], 10003 },
		{ WHIT..INDENT..getCreatureName("Grubbis", 7361), 7361 }, -- 2768
		{ WHIT..INDENT..getCreatureName("Chomper", 6215), 6215 },
		{ WHIT.." 2) "..BZ["The Clean Zone"], 10005 },
		{ WHIT..INDENT..getCreatureName("Tink Sprocketwhistle <Engineering Supplies>", 9676), 9676 },
		{ WHIT..INDENT..L["The Sparklematic 5200"] },
		{ WHIT..INDENT..L["Mail Box"] },
		{ WHIT.." 3) "..getCreatureName("Kernobee", 7850), 7850 },
		{ WHIT..INDENT..L["Alarm-a-bomb 2600"] },
		{ WHIT..INDENT..L["Matrix Punchograph 3005-B"] },
		{ WHIT.." 4) "..getCreatureName("Viscous Fallout", 7079)..L_PAREN..WANDERS..R_PAREN, 7079 }, -- 2769
		{ WHIT.." 5) "..getCreatureName("Electrocutioner 6000", 6235), 6235 }, -- 2770
		{ WHIT..INDENT..L["Matrix Punchograph 3005-C"] },
		{ WHIT.." 6) "..getCreatureName("Crowd Pummeler 9-60", 6229), 6229 }, -- 2771
		{ WHIT..INDENT..L["Matrix Punchograph 3005-D"] },
		{ WHIT.." 7) "..getCreatureName("Dark Iron Ambassador", 6228), 6228 },
		{ WHIT.." 8) "..getCreatureName("Mekgineer Thermaplugg", 7800), 7800 }, -- 2772
	},
	CF_HallofThanes = {
		ZoneName = { BZ["Hall of Thanes"] },
		Location = { BZ["Ironforge"]..COMMA..BZ["Dun Morogh"] },
		LevelRange = "13-18",
		MinLevel = 13,
		MaxLevel = 18,
		PlayerLimit = { 5 },
		DungeonID = 3273,
		Acronym = L["HoT"],
		WorldMapID = 3065,
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Faldrim Anvilmar", 261306), 3493 }, -- 261306
		{ WHIT.." 2) "..getCreatureName("Plunder", 261311), 3494 }, -- 261311
		{ WHIT.." 3) "..getCreatureName("Magmatus", 261316), 3495 }, -- 261316
		{ WHIT.." 4) "..getCreatureName("Durgen Dirgehammer", 261319), 3496 }, -- 261319
		{ GREN.." 1') "..getCreatureName("Ghostly Attendant", 265002), 10002 }, -- 265002
		{ INDENT..WHIT..QUESTS_COLON..getQuestTitlebyID(L["An Ancient Grudge"], 96395) },
		{ GREN.." 2') "..ITEM..getItemTitlebyID(L["Treaty of Understanding"], 281030), 281030 }, -- itemID: 281030
		{ INDENT..WHIT..QUESTS_COLON..getQuestTitlebyID(L["The Treaty of Understanding"], 98423) },
	},
	CF_KroldokStronghold = {
		ZoneName = { BZ["Krol'dok Stronghold"] },
		Location = { BZ["Riverglades"] },
		LevelRange = "40-45",
		PlayerLimit = { 5 },
		DungeonID = 3275,
		WorldMapID = 3039,
		Acronym = L["KS"],
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Slavecrusher Grox", 258966), 258966 },
		{ WHIT.." 2) "..getCreatureName("Twilight Commander Zarmok", 258972), 258972 },
		{ WHIT.." 3) "..getCreatureName("War Handler Ashka", 259281), 259281 },
		{ WHIT.." 4) "..getCreatureName("Nar'gurk", 258964), 258964 },
		{ WHIT.." 5) "..getCreatureName("Overlord Mugg", 258968), 258968 },
		{ ORNG.." 1) "..getCreatureName("Zalfan Moonshadow", 268423), 268423 },
		{ ORNG.." 2) "..getCreatureName("Bossman Toof", 264773), 264773 },
		{ ORNG.." 3) "..getCreatureName("Tunk ", 259256), 259256 },
	},
	CF_MoltenCore = {
		ZoneName = { BZ["Blackrock Mountain"]..COLON..BZ["The Molten Core"] },
		Location = { BZ["Searing Gorge"]..SLASH..BZ["Burning Steppes"] },
		DungeonID = 47,
		LevelRange = "60",
		Acronym = L["MC"],
		PlayerLimit = { 40 },
		WorldMapID = 409,
		Module = "Atlas_ClassicWoW",
		{ ORNG..ALC["Attunement Required"] },
		{ ORNG..REPUTATION..COLON..getFactionName("Hydraxian Waterlords", 749) },
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Lucifron", 12118), 12118 }, -- 663
		{ WHIT.." 2) "..getCreatureName("Magmadar", 11982), 11982 }, -- 664
		{ WHIT.." 3) "..getCreatureName("Gehennas", 12259), 12259 }, -- 665
		{ WHIT.." 4) "..getCreatureName("Garr", 12057), 12057 }, -- 666
		{ WHIT.." 5) "..getCreatureName("Shazzrah", 12264), 12264 }, -- 667
		{ WHIT.." 6) "..getCreatureName("Baron Geddon", 12056), 12056 }, -- 668
		{ WHIT.." 7) "..getCreatureName("Golemagg the Incinerator", 11988), 11988 }, -- 670
		{ WHIT.." 8) "..getCreatureName("Sulfuron Harbinger", 12098), 12098 }, -- 669
		{ WHIT.." 9) "..getCreatureName("Majordomo Executus", 12018), 12018 }, -- 671
		{ WHIT.."10) "..getCreatureName("Ragnaros", 11502), 11502 }, -- 672
	},
	CF_RuinsofLordaeron = {
		ZoneName = { BZ["Ruins of Lordaeron"] },
		Location = { BZ["Tirisfal Glades"] },
		LevelRange = "15-20",
		MinLevel = 15,
		MaxLevel = 20,
		PlayerLimit = { 5 },
		DungeonID = 3272,
		WorldMapID = 2999,
		Acronym = L["RoL"],
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("The Baron", 250660), 10002 },
		{ WHIT.." 2) "..getCreatureName("Witherfang", 250483), 10003 },
		{ WHIT.." 3) "..getCreatureName("The Abandoned", 250631), 10004 },
		{ WHIT.." 4) "..getCreatureName("Bjork", 256097), 10005 },
		{ WHIT.." 5) "..getCreatureName("Rath'mael", 250657), 10006 },
		{ WHIT.." 6) "..getCreatureName("Viktor the Vile", 256035), 10007 },
		{ WHIT.." 7) "..getCreatureName("Lordaeron Captain", 255699)..L_PAREN..RARE..R_PAREN, 10008 },
		{ GREN.." 1') "..getCreatureName("Captain Truman", 265701), 10009 },
		{ INDENT..WHIT..QUESTS_COLON..getQuestTitlebyID(L["Abominable Creatures"], 95250) }
	},
	CL_ScarletMonasteryEnt = {
		ZoneName = { BZ["Scarlet Monastery"]..L_PAREN..ENTRANCE..R_PAREN },
		Location = { BZ["Tirisfal Glades"] },
		LevelRange = "26-45",
		PlayerLimit = { 5 },
		DungeonID = 17,
		WorldMapID = 189,
		Acronym = L["SM"],
		Module = "Atlas_ClassicWoW",
		PrevMap = "CL_ScarletMonastery",
		NextMap = "CL_ScarletHalls",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ BLUE.." B) "..ALC["Graveyard"] },
		{ BLUE.." C) "..L["Cathedral"] },
		{ BLUE.." D) "..L["Armory"] },
		{ BLUE.." E) "..L["Library"] },
	},
	CL_SMLibrary = {
		ZoneName = { BZ["Scarlet Monastery"]..COLON..L["Library"] },
		Location = { BZ["Tirisfal Glades"] },
		LevelRange = "26-45",
		PlayerLimit = { 5 },
		DungeonID = 17,
		WorldMapID = 189,
		Acronym = L["Lib"],
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE },
		{ WHIT.." 1) "..getCreatureName("Houndmaster Loksey", 3974), 3974 }, -- 446
		{ WHIT.." 2) "..getCreatureName("Arcanist Doan", 6487), 6487 }, -- 447
	},
	CL_SMArmory = {
		ZoneName = { BZ["Scarlet Monastery"]..COLON..L["Armory"] },
		Location = { BZ["Tirisfal Glades"] },
		LevelRange = "26-45",
		PlayerLimit = { 5 },
		DungeonID = 17,
		WorldMapID = 189,
		Acronym = L["Armory"],
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE },
		{ WHIT.." 1) "..getCreatureName("Herod", 3975), 3975 }, -- 448
	},
	CL_SMCathedral = {
		ZoneName = { BZ["Scarlet Monastery"]..COLON..L["Cathedral"] },
		Location = { BZ["Tirisfal Glades"] },
		LevelRange = "26-45",
		PlayerLimit = { 5 },
		DungeonID = 17,
		WorldMapID = 189,
		Acronym = L["Cath"],
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE },
		{ WHIT.." 1) "..getCreatureName("High Inquisitor Fairbanks", 4542), 4542 }, -- 449
		{ WHIT.." 2) "..getCreatureName("Scarlet Commander Mograine", 3976), 3976 },
		{ WHIT.." 3) "..getCreatureName("High Inquisitor Whitemane", 3977), 3977 }, -- 450
	},
	CL_SMGraveyard = {
		ZoneName = { BZ["Scarlet Monastery"]..COLON..ALC["Graveyard"] },
		Location = { BZ["Tirisfal Glades"] },
		LevelRange = "29-48",
		PlayerLimit = { 5 },
		DungeonID = 17,
		Acronym = L["GY"],
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE },
		{ WHIT.." 1) "..getCreatureName("Interrogator Vishas", 3983), 3983 }, -- 444
		{ WHIT..INDENT..getCreatureName("Vorrel Sengutz", 3981), 3981 },
		{ WHIT.." 2) "..getCreatureName("Ironspine", 6489)..L_PAREN..RARE..R_PAREN, 6489 },
		{ WHIT.." 3) "..getCreatureName("Azshir the Sleepless", 6490)..L_PAREN..RARE..R_PAREN, 6490 },
		{ WHIT.." 4) "..getCreatureName("Fallen Champion", 6488)..L_PAREN..RARE..R_PAREN, 6488 },
		{ WHIT.." 5) "..getCreatureName("Bloodmage Thalnos", 4543), 4543 }, -- 2779
	},
	CL_Scholomance = {
		ZoneName = { BZ["Scholomance"] },
		Location = { BZ["Western Plaguelands"] },
		DungeonID = 2,
		LevelRange = "55-60",
		PlayerLimit = { 5 },
		Acronym = L["Scholo"],
		WorldMapID = 289,
		Module = "Atlas_ClassicWoW",
		{ ORNG..ALC["Key"]..COLON..getItemTitlebyID(L["Blood of Innocents"], 13523)..L_PAREN..getCreatureName("Kirtonos the Herald", 10506)..R_PAREN },
		{ ORNG..ALC["Key"]..COLON..L["Divination Scryer"]..L_PAREN..getCreatureName("Death Knight Darkreaver", 14516)..R_PAREN },
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ BLUE.." B-C) "..ALC["Stairs"] },
		{ WHIT.." 1) "..getCreatureName("Blood Steward of Kirtonos", 14861) },
		{ WHIT..INDENT..L["The Deed to Southshore"] },
		{ WHIT.." 2) "..getCreatureName("Kirtonos the Herald", 10506)..L_PAREN..SUMMON..R_PAREN },
		{ WHIT.." 3) "..getCreatureName("Jandice Barov", 10503) }, -- 2804
		{ WHIT.." 4) "..L["The Deed to Tarren Mill"] },
		{ WHIT.." 5) "..getCreatureName("Rattlegore", 11622)..L_PAREN..ALC["Lower"]..R_PAREN }, -- 2811
		{ WHIT..INDENT..getCreatureName("Death Knight Darkreaver", 14516)..L_PAREN..SUMMON..R_PAREN },
		{ WHIT.." 6) "..getCreatureName("Marduk Blackpool", 10433) }, -- 2809
		{ WHIT..INDENT..getCreatureName("Vectus", 10432) }, -- 2813
		{ WHIT.." 7) "..getCreatureName("Ras Frostwhisper", 10508) },
		{ WHIT..INDENT..L["The Deed to Brill"] },
		{ WHIT..INDENT..getCreatureName("Kormok", 16118)..L_PAREN..SUMMON..R_PAREN }, -- 3055
		{ WHIT.." 8) "..getCreatureName("Instructor Malicia", 10505) }, -- 2803
		{ WHIT.." 9) "..getCreatureName("Doctor Theolen Krastinov", 11261) }, -- 2802
		{ WHIT.."10) "..getCreatureName("Lorekeeper Polkelt", 10901) }, -- 2808
		{ WHIT.."11) "..getCreatureName("The Ravenian", 10507) }, -- 2812
		{ WHIT.."12) "..getCreatureName("Lord Alexei Barov", 10504) }, -- 2807
		{ WHIT..INDENT..L["The Deed to Caer Darrow"] },
		{ WHIT.."13) "..getCreatureName("Lady Illucia Barov", 10502) }, -- 2806
		{ WHIT.."14) "..getCreatureName("Darkmaster Gandling", 1853) }, -- 2801
		{ GREN.." 1') "..L["Torch Lever"] },
		{ GREN.." 2') "..L["Secret Chest"] },
		{ GREN.." 3') "..L["Alchemy Lab"] },
	},
	CL_ShadowfangKeep = {
		ZoneName = { BZ["Shadowfang Keep"] },
		Location = { BZ["Silverpine Forest"] },
		DungeonID = 7,
		LevelRange = "22-30",
		PlayerLimit = { 5 },
		Acronym = L["SFK"],
		WorldMapID = 33,
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ BLUE.." B-C) "..L["Walkway"] },
		{ BLUE..INDENT..getCreatureName("Deathsworn Captain", 3872)..L_PAREN..RARE..R_PAREN },
		{ WHIT.." 1) "..getCreatureName("Deathstalker Adamant", 3849) },
		{ WHIT..INDENT..getCreatureName("Sorcerer Ashcrombe", 3850) },
		{ WHIT..INDENT..getCreatureName("Rethilgore", 3914)..L_PAREN..RANDOM..COMMA..SUMMON..R_PAREN }, -- 2748
		{ WHIT.." 2) "..getCreatureName("Razorclaw the Butcher", 3886)..L_PAREN..RANDOM..COMMA..SUMMON..R_PAREN }, -- 2749
		{ WHIT.." 3) "..getCreatureName("Baron Silverlaine", 3887), 3887 }, -- 2750
		{ WHIT.." 4) "..getCreatureName("Commander Springvale", 4278), 4278 }, -- 2751
		{ WHIT.." 5) "..getCreatureName("Odo the Blindwatcher", 4279)..L_PAREN..RANDOM..COMMA..SUMMON..R_PAREN }, -- 2752
		{ WHIT.." 6) "..getCreatureName("Fenrus the Devourer", 4274) }, -- 2753
		{ WHIT.." 7) "..getCreatureName("Wolf Master Nandos", 3927)..L_PAREN..RANDOM..COMMA..SUMMON..R_PAREN }, -- 2754
		{ WHIT.." 8) "..getCreatureName("Archmage Arugal", 4275) }, -- 2755
		{ WHIT.." 9) "..getCreatureName("Fel Steed", 3864) },
		{ WHIT..INDENT..L["Jordan's Hammer"] },
	},
	CL_Stratholme = {
		ZoneName = { BZ["Stratholme"] },
		Location = { BZ["Eastern Plaguelands"] },
		Acronym = L["Strat"],
		DungeonID = 39,
		WorldMapID = 329,
		LevelRange = "48-58",
		PlayerLimit = { 5 },
		Module = "Atlas_ClassicWoW",
		{ ORNG..ALC["Key"]..COLON..L["Various Postbox Keys"]..L_PAREN..getCreatureName("Postmaster Malown", 11143)..R_PAREN },
		{ BLUE.." A) "..ENTRANCE..L_PAREN..L["Main Gate"]..R_PAREN },
		{ BLUE.." B) "..ENTRANCE..L_PAREN..L["Service Entrance"]..R_PAREN },
		{ WHIT.." 1) "..getCreatureName("Skul", 10393)..L_PAREN..RARE..R_PAREN }, -- 2799
		{ WHIT..INDENT..getCreatureName("Stratholme Courier", 11082), 10002 },
		{ WHIT..INDENT..L["Fras Siabi"] },
		{ WHIT.." 2) "..getCreatureName("Atiesh", 16387)..L_PAREN..SUMMON..R_PAREN },
		{ WHIT.." 3) "..getCreatureName("Hearthsinger Forresten", 10558)..L_PAREN..VARIES..R_PAREN, 10558 , 443 }, -- 473
		{ WHIT.." 4) "..getCreatureName("The Unforgiven", 10516), 10516 }, -- 472
		{ WHIT.." 5) "..L["Elder Farwhisper"]..L_PAREN..ALC["Lunar Festival"]..R_PAREN, 10007 },
		{ WHIT.." 6) "..getCreatureName("Timmy the Cruel", 10808), 10808 }, -- 474
		{ WHIT.." 7) "..getCreatureName("Malor the Zealous", 11032), 11032 }, -- 476
		{ WHIT..INDENT..L["Medallion of Faith"] },
		{ WHIT.." 8) "..getCreatureName("Crimson Hammersmith", 11120)..L_PAREN..SUMMON..R_PAREN }, -- 2796
		{ WHIT..INDENT..ALC["Blacksmithing Plans"] },
		{ WHIT.." 9) "..getCreatureName("Cannon Master Willey", 10997) }, -- 475
		{ WHIT.."10) "..getCreatureName("Archivist Galford", 10811) }, -- 477
		{ WHIT.."11) "..getCreatureName("Grand Crusader Dathrohan", 10812) },
		{ WHIT..INDENT..getCreatureName("Balnazzar", 10813), 10813 }, -- 478
		{ WHIT..INDENT..getCreatureName("Sothos", 16102)..L_PAREN..SUMMON..R_PAREN },
		{ WHIT..INDENT..getCreatureName("Jarien", 16101)..L_PAREN..SUMMON..R_PAREN },
		{ WHIT.."12) "..getCreatureName("Magistrate Barthilas", 10435)..L_PAREN..VARIES..R_PAREN, 10435 }, -- 482
		{ WHIT.."13) "..getCreatureName("Aurius", 10917) },
		{ WHIT.."14) "..getCreatureName("Stonespine", 10809)..L_PAREN..RARE..R_PAREN }, -- 2800
		{ WHIT.."15) "..getCreatureName("Baroness Anastari", 10436), 10436 }, -- 479
		{ WHIT..INDENT..getCreatureName("Black Guard Swordsmith", 11121)..L_PAREN..SUMMON..R_PAREN }, -- 2795
		{ WHIT..INDENT..ALC["Blacksmithing Plans"] },
		{ WHIT.."16) "..getCreatureName("Nerub'enkan", 10437), 10437 }, -- 480
		{ WHIT.."17) "..getCreatureName("Maleki the Pallid", 10438), 10438 }, -- 481
		{ WHIT.."18) "..getCreatureName("Ramstein the Gorger", 10439), 10439 }, -- 483
		{ WHIT.."19) "..getCreatureName("Baron Rivendare", 10440) }, -- 484
		{ WHIT..INDENT..getCreatureName("Ysida Harmon", 16031) },
		{ GREN.." 1') "..L["Crusaders' Square Postbox"] },
		{ GREN.." 2') "..L["Market Row Postbox"] },
		{ GREN.." 3') "..L["Festival Lane Postbox"] },
		{ GREN.." 4') "..L["Elders' Square Postbox"] },
		{ GREN.." 5') "..L["King's Square Postbox"] },
		{ GREN.." 6') "..L["Fras Siabi's Postbox"] },
		{ GREN..L["3rd Box Opened: Postmaster Malown"] }, -- 2798
	},
	CL_TheDeadminesEnt = {
		ZoneName = { BZ["The Deadmines"]..L_PAREN..ENTRANCE..R_PAREN },
		Location = { BZ["Westfall"] },
		DungeonID = 5,
		LevelRange = "15-25",
		PlayerLimit = { 5 },
		Acronym = L["VC"],
		WorldMapID = 291,
		Module = "Atlas_ClassicWoW",
		NextMap = "CL_TheDeadmines",
		{ BLUE.."A) "..ENTRANCE },
		{ BLUE.."B) "..BZ["The Deadmines"] },
		{ WHIT.."1) "..getCreatureName("Marisa du'Paige", 599)..L_PAREN..VARIES..R_PAREN },
		{ WHIT.."2) "..getCreatureName("Brainwashed Noble", 596)..L_PAREN..RARE..R_PAREN },
		{ WHIT.."3) "..getCreatureName("Foreman Thistlenettle", 626) },
	},
	CL_TheDeadmines = {
		ZoneName = { BZ["The Deadmines"] },
		Location = { BZ["Westfall"] },
		DungeonID = 5,
		LevelRange = "15-25",
		PlayerLimit = { 5 },
		Acronym = L["VC"],
		WorldMapID = 36,
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE },
		{ BLUE.." B) "..ALC["Exit"] },
		{ WHIT.." 1) "..getCreatureName("Rhahk'Zor", 644) }, --2741
		{ WHIT.." 2) "..getCreatureName("Miner Johnson", 3586)..L_PAREN..RARE..R_PAREN },
		{ WHIT.." 3) "..getCreatureName("Sneed", 643) }, --2742
		{ WHIT..INDENT..getCreatureName("Sneed's Shredder", 642) },
		{ WHIT.." 4) "..getCreatureName("Gilnid", 1763) }, -- 2743
		{ WHIT.." 5) "..L["Defias Gunpowder"] },
		{ WHIT.." 6) "..getCreatureName("Captain Greenskin", 647) }, -- 2744
		{ WHIT..INDENT..getCreatureName("Mr. Smite", 646) }, -- 2745
		{ WHIT..INDENT..getCreatureName("Cookie", 645) }, -- 2746
		{ WHIT..INDENT..getCreatureName("Edwin VanCleef", 639) }, --2747
	},
	CF_TheStockade = {
		ZoneName = { BZ["Stormwind Stockades"] },
		Location = { BZ["Stormwind City"] },
		DungeonID = 11,
		LevelRange = "22-32",
		PlayerLimit = { 5 },
		Acronym = L["Stocks"],
		WorldMapID = 225,
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Targorr the Dread", 1696)..L_PAREN..VARIES..R_PAREN, 10002 }, -- 2756
		{ WHIT.." 2) "..getCreatureName("Kam Deepfury", 1666), 10003 }, -- 2757
		{ WHIT.." 3) "..getCreatureName("Hamhock", 1717), 10004 }, -- 2758
		{ WHIT.." 4) "..getCreatureName("Bazil Thredd", 1716), 10005 }, -- 2760
		{ WHIT.." 5) "..getCreatureName("Dextren Ward", 1663), 10006 }, -- 2759
		{ WHIT.." 6) "..getCreatureName("Bruegal Ironknuckle", 1720)..L_PAREN..RARE..R_PAREN, 10007 },
	},
	CL_TheSunkenTempleEnt = {
		ZoneName = { BZ["Sunken Temple"]..L_PAREN..ENTRANCE..R_PAREN },
		Location = { BZ["Swamp of Sorrows"] },
		DungeonID = 27,
		LevelRange = "50-60",
		PlayerLimit = { 5 },
		Acronym = L["ST"],
		WorldMapID = 109,
		Module = "Atlas_ClassicWoW",
		NextMap = "CL_TheSunkenTemple",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ GREN..INDENT..ALC["Meeting Stone"] },
		{ GREN..INDENT..getCreatureName("Jade", 1063)..L_PAREN..RARE..R_PAREN },
		{ BLUE.." B) "..BZ["Sunken Temple"], 10002 },
		{ WHIT.." 1) "..getCreatureName("Kazkaz the Unholy", 5401)..L_PAREN..UPPER..R_PAREN, 10003 },
		{ WHIT.." 2) "..getCreatureName("Zekkis", 5400)..L_PAREN..RARE..COMMA..ALC["Lower"]..R_PAREN, 10004 },
	},
	CL_TheSunkenTemple = {
		ZoneName = { BZ["Sunken Temple"] },
		Location = { BZ["Swamp of Sorrows"] },
		DungeonID = 27,
		LevelRange = "50-60",
		PlayerLimit = { 5 },
		Acronym = L["ST"],
		WorldMapID = 109,
		Module = "Atlas_ClassicWoW",
		PrevMap = "CL_TheSunkenTempleEnt",
		{ ORNG..ALC["AKA"]..COLON..BZ["The Temple of Atal'Hakkar"] },
		{ BLUE.." A) "..ENTRANCE },
		{ BLUE.." B) "..ALC["Stairs"] },
		{ BLUE.." C) "..L["Troll Minibosses"]..L_PAREN..UPPER..R_PAREN },
		{ WHIT.." 1) "..L["Altar of Hakkar"] },
		{ WHIT..INDENT..getCreatureName("Atal'alarion", 8580) }, -- 2952
		{ WHIT.." 2) "..getCreatureName("Dreamscythe", 5721), 2955 }, -- 2955
		{ WHIT..INDENT..getCreatureName("Weaver", 5720) }, -- 2955
		{ WHIT.." 3) "..getCreatureName("Avatar of Hakkar", 8443), 8443 }, -- 2956
		{ WHIT.." 4) "..getCreatureName("Jammal'an the Prophet", 5710), 5710 }, -- 2957
		{ WHIT..INDENT..getCreatureName("Ogom the Wretched", 5711) },
		{ WHIT.." 5) "..getCreatureName("Morphaz", 5719)..L_PAREN..WANDERS..R_PAREN, 459 }, -- 2958
		{ WHIT..INDENT..getCreatureName("Hazzas", 5722) }, -- 2958
		{ WHIT.." 6) "..getCreatureName("Shade of Eranikus", 5709), 5709 }, -- 2959
		{ WHIT..INDENT..L["Essence Font"] },
		{ WHIT.." 7) "..getCreatureName("Spawn of Hakkar", 5708)..L_PAREN..RARE..R_PAREN },
		{ WHIT.." 8) "..getCreatureName("Elder Starsong", 15593)..L_PAREN..ALC["Lunar Festival"]..R_PAREN, 10003 },
		{ GREN.."1'-6') "..L["Statue Activation Order"] },
	},
	CL_UldamanEnt = {
		ZoneName = { BZ["Uldaman"]..L_PAREN..ENTRANCE..R_PAREN },
		Location = { BZ["Badlands"] },
		DungeonID = 21,
		LevelRange = "38-53",
		PlayerLimit = { 5 },
		Acronym = L["Ulda"],
		WorldMapID = 70,
		Module = "Atlas_ClassicWoW",
		NextMap = "CF_Uldaman",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ BLUE.." B) "..BZ["Uldaman"], 10002 },
		{ WHIT.." 1) "..getCreatureName("Hammertoe Grez", 2909), 10003 },
		{ WHIT.." 2) "..getCreatureName("Magregan Deepshadow", 2932)..L_PAREN..WANDERS..R_PAREN, 10004 },
		{ WHIT.." 3) "..L["Tablet of Ryun'Eh"], 10005 },
		{ WHIT.." 4) "..L["Krom Stoutarm's Chest"], 10006 },
		{ WHIT.." 5) "..L["Garrett Family Chest"], 10007 },
		{ GREN.." 1') "..getCreatureName("Digmaster Shovelphlange", 7057)..L_PAREN..RARE..R_PAREN, 10008 },
	},
	CF_Uldaman = {
		ZoneName = { BZ["Uldaman"] },
		Location = { BZ["Badlands"] },
		DungeonID = 21,
		LevelRange = "38-53",
		PlayerLimit = { 5 },
		Acronym = L["Ulda"],
		WorldMapID = 70,
		Module = "Atlas_ClassicWoW",
		PrevMap = "CL_UldamanEnt",
		{ BLUE.." A) "..ENTRANCE..L_PAREN..ALC["Front"]..R_PAREN, 10001 },
		{ BLUE.." B) "..ENTRANCE..L_PAREN..ALC["Back"]..R_PAREN, 10002 },
		{ WHIT.." 1) "..getCreatureName("Baelog", 6906), 10003 },
		{ WHIT..INDENT..getCreatureName("Eric \"The Swift\"", 6907) },
		{ WHIT..INDENT..getCreatureName("Olaf", 6908) },
		{ WHIT..INDENT..L["Baelog's Chest"] },
		{ WHIT..INDENT..L["Conspicuous Urn"] },
		{ WHIT.." 2) "..getCreatureName("Remains of a Paladin", 6912), 10004 },
		{ isAlliance and
			INDENT..QUESTS_COLON..getQuestTitlebyID("Find the Gems", 2201)
			or
			INDENT..QUESTS_COLON..getQuestTitlebyID("Translating the Journal", 2318)
		},
		{ WHIT.." 3) "..getCreatureName("Revelosh", 6910), 10005 }, -- 547
		{ WHIT.." 4) "..getCreatureName("Ironaya", 7228), 10006 },
		{ WHIT.." 5) "..getCreatureName("Obsidian Sentinel", 7023), 10007 },
		{ WHIT.." 6) "..getCreatureName("Annora <Master Enchanter>", 11073), 10008 },
		{ WHIT.." 7) "..getCreatureName("Ancient Stone Keeper", 7206), 10009 },
		{ WHIT.." 8) "..getCreatureName("Galgann Firehammer", 7291), 10010 },
		{ WHIT..INDENT..getItemTitlebyID(L["Tablet of Will"], 5824) },
		{ WHIT..INDENT..L["Shadowforge Cache"] },
		{ WHIT.." 9) "..getCreatureName("Grimlok", 4854), 10011 },
		{ WHIT.."10) "..getCreatureName("Archaedas", 2748), 10012 },
		{ WHIT.."11) "..L["The Discs of Norgannon"], 10013 },
		{ WHIT..INDENT..L["Ancient Treasure"] },

	},
	CF_ExcavationSiteWetlands = {
		ZoneName = { BZ["Excavation Site: Wetlands"] },
		Location = { BZ["Wetlands"] },
		DungeonID = 3274,
		LevelRange = "26-31",
		PlayerLimit = { 5 },
		Acronym = L["ES"],
		WorldMapID = 2998,
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Saltspine", 260322), 260322 },
		{ WHIT.." 2) "..getCreatureName("Shadetooth", 260325), 260325 },
		{ WHIT.." 3) "..getCreatureName("Relic Guardian", 260326), 260326 },
		{ WHIT.." 4) "..getCreatureName("Highland Horror", 260808), 260808 },
	},
	CL_ZulGurub = {
		ZoneName = { BZ["Zul'Gurub"] },
		Location = { BZ["Stranglethorn Vale"] },
		Acronym = L["ZG"],
		DungeonID = 41,
		WorldMapID = 309,
		LevelRange = "56-60",
		PlayerLimit = { 20 },
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("High Priestess Jeklik", 14517)..L_PAREN..L["Bat"]..R_PAREN, 10002 }, -- 785
		{ WHIT.." 2) "..getCreatureName("High Priest Venoxis", 14507)..L_PAREN..L["Snake"]..R_PAREN, 10003 }, -- 784
		{ WHIT.." 3) "..getCreatureName("Zanza the Restless", 15042), 10004 },
		{ WHIT.." 4) "..getCreatureName("High Priestess Mar'li", 14510)..L_PAREN..L["Spider"]..R_PAREN }, -- 786
		{ WHIT.." 5) "..getCreatureName("Bloodlord Mandokir", 11382)..L_PAREN..L["Raptor"]..COMMA..OPTIONAL..R_PAREN, 10006 }, --787
		{ WHIT..INDENT..getCreatureName("Ohgan", 14988) },
		{ WHIT.." 6) "..L["Edge of Madness"]..L_PAREN..OPTIONAL..R_PAREN, 100007 }, -- 788
		{ WHIT..INDENT..getCreatureName("Gri'lek", 15082)..L_PAREN..RANDOM..R_PAREN },
		{ WHIT..INDENT..getCreatureName("Hazza'rah", 15083)..L_PAREN..RANDOM..R_PAREN },
		{ WHIT..INDENT..getCreatureName("Renataki", 15084)..L_PAREN..RANDOM..R_PAREN },
		{ WHIT..INDENT..getCreatureName("Wushoolay", 15085)..L_PAREN..RANDOM..R_PAREN },
		{ WHIT.." 7) "..getCreatureName("Gahz'ranka", 15114)..L_PAREN..ALC["Optional"]..COMMA..SUMMON..R_PAREN, 10008 }, -- 790
		{ WHIT.." 8) "..getCreatureName("High Priest Thekal", 14509)..L_PAREN..L["Tiger"]..R_PAREN, 10009 }, -- 789
		{ WHIT..INDENT..getCreatureName("Zealot Zath", 11348) },
		{ WHIT..INDENT..getCreatureName("Zealot Lor'Khan", 11347) },
		{ WHIT.." 9) "..getCreatureName("High Priestess Arlokk", 14515)..L_PAREN..L["Panther"]..R_PAREN, 10010 }, -- 791
		{ WHIT.."10) "..getCreatureName("Jin'do the Hexxer", 11380)..L_PAREN..L["Undead"]..COMMA..OPTIONAL..R_PAREN, 10011 }, -- 792
		{ WHIT.."11) "..getCreatureName("Hakkar", 14834), 10012 }, -- 793
		{ GREN.." 1') "..L["Muddy Churning Waters"], 10013 },
	},
	--[[ Naxxramas
	CL_Naxxramas = {
		ZoneName = { BZ["Naxxramas"], 3456 },
		Location = { BZ["Eastern Plaguelands"], 139 },
		LevelRange = "60+",
		PlayerLimit = { 40 },
		Module = "Atlas_ClassicWoW",
		{ BLUE.."A) "..ENTRANCE },
		{ BLUE..INDENT..getBossName("Archmage Tarsis Kir-Moldir"), 16381 },
		{ BLUE..INDENT..getBossName("Mr. Bigglesworth")..L_PAREN..WANDERS..R_PAREN, 16998 },
		{ WHIT..L["Abomination Wing"] },
		{ WHIT..INDENT.."1) "..getBossName("Patchwerk"), 16028 },
		{ WHIT..INDENT.."2) "..getBossName("Grobbulus"), 15931 },
		{ WHIT..INDENT.."3) "..getBossName("Gluth"), 15932 },
		{ WHIT..INDENT.."4) "..getBossName("Thaddius"), 15928 },
		{ ORNG..L["Spider Wing"] },
		{ ORNG..INDENT.."1) "..getBossName("Anub'Rekhan"), 15956 },
		{ ORNG..INDENT.."2) "..getBossName("Grand Widow Faerlina"), 15953 },
		{ ORNG..INDENT.."3) "..getBossName("Maexxna"), 15952 },
		{ _RED..L["Deathknight Wing"] },
		{ _RED..INDENT.."1) "..getBossName("Instructor Razuvious"), 16061 },
		{ _RED..INDENT.."2) "..getBossName("Gothik the Harvester"), 16060 },
		{ _RED..INDENT.."3) "..getBossName("The Four Horsemen") },
		{ _RED..INDENT..INDENT..getBossName("Thane Korth'azz"), 16064 },
		{ _RED..INDENT..INDENT..getBossName("Lady Blaumeux"), 16065 },
		{ _RED..INDENT..INDENT..getBossName("Highlord Mograine <The Ashbringer>"), 16062 },
		{ _RED..INDENT..INDENT..getBossName("Sir Zeliek"), 16063 },
		{ _RED..INDENT..INDENT..L["Four Horsemen Chest"], 181366 },
		{ PURP..L["Plague Wing"] },
		{ PURP..INDENT.."1) "..getBossName("Noth the Plaguebringer"), 15954 },
		{ PURP..INDENT.."2) "..getBossName("Heigan the Unclean"), 15936 },
		{ PURP..INDENT.."3) "..getBossName("Loatheb"), 16011 },
		{ GREN..L["Frostwyrm Lair"] },
		{ GREN..INDENT.."1) "..getBossName("Sapphiron"), 15989 },
		{ GREN..INDENT.."2) "..getBossName("Kel'Thuzad"), 15990 },
	},]]

	--************************************************
	-- Kalimdor Instances (Classic)
	--************************************************
	CF_AlcazPrison = {
		ZoneName = { BZ["Alcaz Prison"] },
		Location = { BZ["Alcaz Island"]..COMMA..BZ["Dustwallow Marsh"] },
		DungeonID = 3269,
		MapID = 2994,
		LevelRange = "48-53",
		PlayerLimit = { 5 },
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Overseer Wrex", 255391), 255391 },
		{ WHIT.." 2) "..getCreatureName("The Questioner", 256236), 256236 },
		{ WHIT.." 3) "..getCreatureName("Tidemistress Ca'zass", 255997), 255997 },
		{ WHIT.." 4) "..getCreatureName("Katerina the Cleaner", 257016), 257016 },
		{ WHIT.." 5) "..getCreatureName("Blazeroar", 255702), 255702 },
	},
	CL_BlackfathomDeepsEnt = {
		ZoneName = { BZ["Blackfathom Deeps"]..L_PAREN..ENTRANCE..R_PAREN },
		Location = { BZ["Ashenvale"] },
		DungeonID = 9,
		LevelRange = "22-32",
		PlayerLimit = { 5 },
		Acronym = L["BFD"],
		WorldMapID = 48,
		Module = "Atlas_ClassicWoW",
		NextMap = "CL_BlackfathomDeepsA",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ BLUE.." B) "..BZ["Blackfathom Deeps"], 10002 },
	},
	CL_BlackfathomDeepsA = {
		ZoneName = { BZ["Blackfathom Deeps"]..ALC["MapA"] },
		Location = { BZ["Ashenvale"] },
		DungeonID = 9,
		LevelRange = "22-32",
		PlayerLimit = { 5 },
		Acronym = L["BFD"],
		WorldMapID = 48,
		Module = "Atlas_ClassicWoW",
		PrevMap = "CL_BlackfathomDeepsEnt",
		NextMap = "CL_BlackfathomDeepsB",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Ghamoo-ra", 4887), 10002 }, -- 2761
		{ WHIT.." 2) "..L["Lorgalis Manuscript"], 10003 },
		{ WHIT.." 3) "..getCreatureName("Lady Sarevess", 4831), 10004 }, -- 2762
		{ WHIT.." 4) "..L["Argent Guard Thaelrid"], 10005 },
		{ WHIT.." 5) "..getCreatureName("Gelihast", 6243), 10006 }, -- 2763
		{ WHIT.." 6) "..getCreatureName("Lorgus Jett", 12902)..L_PAREN..VARIES..R_PAREN, 10007 }, -- 2764
	},
	CL_BlackfathomDeepsB = {
		ZoneName = { BZ["Blackfathom Deeps"]..ALC["MapB"] },
		Location = { BZ["Ashenvale"] },
		DungeonID = 9,
		LevelRange = "22-32",
		PlayerLimit = { 5 },
		Acronym = L["BFD"],
		WorldMapID = 48,
		Module = "Atlas_ClassicWoW",
		PrevMap = "CL_BlackfathomDeepsA",
		NextMap = "CL_BlackfathomDeepsC",
		{ WHIT.." 6) "..getCreatureName("Lorgus Jett", 12902)..L_PAREN..VARIES..R_PAREN, 10007 }, -- 2764
		{ WHIT.." 7) "..getCreatureName("Baron Aquanis", 12876)..L_PAREN..SUMMON..R_PAREN },
		{ WHIT..INDENT..L["Fathom Core"] },
		{ WHIT.." 8) "..getCreatureName("Twilight Lord Kelris", 4832), 10009 }, -- 2766
		{ WHIT.."10) "..getCreatureName("Aku'mai", 4829), 10010 }, -- 2767
	},
	CL_BlackfathomDeepsC = {
		ZoneName = { BZ["Blackfathom Deeps"]..ALC["MapC"] },
		Location = { BZ["Ashenvale"] },
		DungeonID = 9,
		LevelRange = "22-32",
		PlayerLimit = { 5 },
		Acronym = L["BFD"],
		WorldMapID = 48,
		Module = "Atlas_ClassicWoW",
		PrevMap = "CL_BlackfathomDeepsB",
		{ WHIT.." 9) "..getCreatureName("Old Serra'kis", 4830), 10011 }, -- 2765
	},
	CL_DireMaulEnt = {
		ZoneName = { BZ["Dire Maul"]..L_PAREN..ENTRANCE..R_PAREN },
		Location = { BZ["Feralas"] },
		LevelRange = "44-54",
		DungeonID = 33,
		PlayerLimit = { 5 },
		Acronym = L["DM"],
		WorldMapID = 429,
		Module = "Atlas_ClassicWoW",
		NextMap = "CL_DireMaulEast",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ BLUE.." B) "..BZ["Dire Maul"]..L_PAREN..ALC["East"]..R_PAREN, 10002 },
		{ BLUE.." C) "..BZ["Dire Maul"]..L_PAREN..ALC["North"]..R_PAREN, 10003 },
		{ BLUE.." D) "..BZ["Dire Maul"]..L_PAREN..ALC["West"]..R_PAREN, 10004 },
		{ GREN.." 1') "..L["Dire Pool"], 10005 },
		{ GREN.." 2') "..L["Dire Maul Arena"], 10006 },
		{ GREN..INDENT..getCreatureName("Elder Mistwalker", 15587)..L_PAREN..ALC["Lunar Festival"]..R_PAREN },
	},
	CL_DireMaulEast = {
		ZoneName = { BZ["Dire Maul"]..L_PAREN..ALC["East"]..R_PAREN },
		Location = { BZ["Feralas"] },
		DungeonID = 33,
		LevelRange = "44-54",
		PlayerLimit = { 5 },
		Acronym = L["DM"],
		WorldMapID = 429,
		DungeonLevel = 6,
		Module = "Atlas_ClassicWoW",
		PrevMap = "CL_DireMaulEnt",
		NextMap = "CL_DireMaulNorth",
		{ BLUE.." A-C) "..ENTRANCE },
		{ BLUE.." D) "..ALC["Exit"] },
		{ WHIT.." 1) "..getCreatureName("Pusillin", 14354)..L_PAREN..L["Chase Begins"]..R_PAREN }, -- 2792
		{ WHIT.." 2) "..getCreatureName("Pusillin", 14354)..L_PAREN..L["Chase Ends"]..R_PAREN }, -- 2792
		{ WHIT.." 3) "..getCreatureName("Zevrim Thornhoof", 11490)..L_PAREN..UPPER..R_PAREN, 402 }, -- 343
		{ WHIT..INDENT..getCreatureName("Hydrospawn", 13280), 403 }, -- 344
		{ WHIT..INDENT..getCreatureName("Lethtendris", 14327), 404 }, -- 345
		{ WHIT..INDENT..getCreatureName("Pimgib", 14349) },
		{ WHIT.." 4) "..getCreatureName("Old Ironbark", 11491)..SLASH..getCreatureName("Ironbark the Redeemed", 14241) },
		{ WHIT.." 5) "..getCreatureName("Alzzin the Wildshaper", 11492), 405 }, -- 346
		{ WHIT..INDENT..getCreatureName("Isalien", 16097)..L_PAREN..SUMMON..R_PAREN },
	},
	CL_DireMaulNorth = {
		ZoneName = { BZ["Dire Maul"]..L_PAREN..ALC["North"]..R_PAREN },
		Location = { BZ["Feralas"] },
		DungeonID = 37,
		LevelRange = "44-54",
		PlayerLimit = { 5 },
		Acronym = L["DM"],
		WorldMapID = 429,
		DungeonLevel = 1,
		Module = "Atlas_ClassicWoW",
		PrevMap = "CL_DireMaulEast",
		NextMap = "CL_DireMaulWest",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Guard Mol'dar", 14326), 411 }, -- 362
		{ WHIT.." 2) "..getCreatureName("Stomper Kreeg", 14322), 412 }, -- 363
		{ WHIT.." 3) "..getCreatureName("Guard Fengus", 14321), 413 }, -- 364
		{ WHIT.." 4) "..getCreatureName("Knot Thimblejack", 14338) },
		{ WHIT..INDENT..getCreatureName("Guard Slip'kik", 14323), 414 }, -- 365
		{ WHIT.." 5) "..getCreatureName("Captain Kromcrush", 14325), 415 },	-- 366
		{ WHIT.." 6) "..getCreatureName("King Gordok", 11501), 417 }, -- 368
		{ WHIT..INDENT..getCreatureName("Cho'Rush the Observer", 14324), 416 }, -- 367
	},
	CL_DireMaulWest = {
		ZoneName = { BZ["Dire Maul"]..L_PAREN..ALC["West"]..R_PAREN },
		Location = { BZ["Feralas"] },
		DungeonID = 35,
		LevelRange = "44-54",
		PlayerLimit = { 5 },
		Acronym = L["DM"],
		WorldMapID = 429,
		DungeonLevel = 4,
		Module = "Atlas_ClassicWoW",
		PrevMap = "CL_DireMaulNorth",
		{ ORNG..ALC["Key"]..COLON..getItemTitlebyID("J'eevee's Jar", 18663)..L_PAREN..getCreatureName("Lord Hel'nurath", 14506)..R_PAREN }, -- 2793
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ BLUE.." B) "..L["Pylons"], 10002 },
		{ WHIT.." 1) "..L["Shen'dralar Ancient"], 10006 },
		{ WHIT.." 2) "..getCreatureName("Tendris Warpwood", 11489), 406 }, -- 350
		{ WHIT..INDENT..L["Ancient Equine Spirit"], 10005 },
		{ WHIT.." 3) "..getCreatureName("Illyanna Ravenoak", 11488), 407 }, -- 347
		{ WHIT..INDENT..L["Ferra"] },
		{ WHIT.." 4) "..getCreatureName("Magister Kalendris", 11487), 408 }, -- 348
		{ WHIT.." 5) "..getCreatureName("Tsu'zee", 11467)..L_PAREN..RARE..R_PAREN, 10008 }, -- 2794
		{ WHIT.." 6) "..getCreatureName("Immol'thar", 11496), 409 }, -- 349
		{ WHIT..INDENT..getCreatureName("Lord Hel'nurath", 14506)..L_PAREN..SUMMON..R_PAREN }, -- 2793
		{ WHIT.." 7) "..getCreatureName("Prince Tortheldrin", 11486), 410 }, -- 361
		{ GREN.." 1') "..L["Library"] },
		{ GREN..INDENT..getCreatureName("Falrin Treeshaper", 16032) },
		{ GREN..INDENT..getCreatureName("Lorekeeper Lydros", 14368) },
		{ GREN..INDENT..getCreatureName("Lorekeeper Javon", 14381) },
		{ GREN..INDENT..getCreatureName("Lorekeeper Kildrath", 14383) },
		{ GREN..INDENT..getCreatureName("Lorekeeper Mykos", 14382) },
		{ GREN..INDENT..getCreatureName("Shen'dralar Provisioner", 14371) },
		{ GREN..INDENT..L["Skeletal Remains of Kariel Winthalus"] },
	},
	CL_MaraudonEnt = {
		ZoneName = { BZ["Maraudon"]..L_PAREN..ENTRANCE..R_PAREN },
		Location = { BZ["Desolace"] },
		DungeonID = 25,
		LevelRange = "42-52",
		PlayerLimit = { 5 },
		Acronym = L["Mara"],
		WorldMapID = 280,
		Module = "Atlas_ClassicWoW",
		NextMap = "CF_MaraudonA",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT..INDENT..L["The Nameless Prophet"]..L_PAREN..ALC["Lower"]..R_PAREN },
		{ BLUE.." B) "..BZ["Maraudon"]..L_PAREN..ALC["Purple"]..R_PAREN, 10002 },
		{ BLUE.." C) "..BZ["Maraudon"]..L_PAREN..ALC["Orange"]..R_PAREN, 10003 },
		{ BLUE.." D) "..BZ["Maraudon"]..L_PAREN..ALC["Portal"]..COMMA..ALC["Lower"]..R_PAREN, 10004 },
		{ WHIT.."1) "..getCreatureName("Kolk <The First Kahn>", 13742), 10005 };
		{ WHIT.."2) "..getCreatureName("Gelk <The Second Kahn>", 13741), 10006 };
		{ WHIT.."3) "..getCreatureName("Magra <The Third Kahn>", 13740) };
		{ WHIT.."4) "..getCreatureName("Cavindra", 13697), 10008 };
	},
	CF_MaraudonA = {
		ZoneName = { BZ["Maraudon"]..ALC["MapA"] },
		Location = { BZ["Desolace"] },
		DungeonID = 25,
		LevelRange = "42-52",
		PlayerLimit = { 5 },
		Acronym = L["Mara"],
		WorldMapID = 349,
		Module = "Atlas_ClassicWoW",
		PrevMap = "CL_MaraudonEnt",
		NextMap = "CF_MaraudonB",
		{ BLUE.." A) "..ENTRANCE..L_PAREN..ALC["Orange"]..R_PAREN, 10001 },
		{ BLUE.." B) "..ENTRANCE..L_PAREN..ALC["Purple"]..R_PAREN, 10002 },
		{ WHIT.." 1) "..getCreatureName("Veng (The Fifth Khan)", 13738), 10003 },
		{ WHIT.." 2) "..getCreatureName("Noxxion", 13282), 10004 }, -- 422
		{ WHIT.." 3) "..getCreatureName("Razorlash", 12258), 10005 }, -- 423
		{ WHIT.." 4) "..getCreatureName("Maraudos (The Fourth Khan)", 13739), 10006 },
		{ WHIT.." 5) "..getCreatureName("Lord Vyletongue", 12236), 10007 }, -- 424
		{ WHIT.." 6) "..getCreatureName("Meshlok the Harvester", 12237)..L_PAREN..RARE..COMMA..WANDERS..R_PAREN, 10008 },
		{ WHIT.." 7) "..getCreatureName("Celebras the Cursed", 12225), 10009 }, -- 425
	},
	CF_MaraudonB = {
		ZoneName = { BZ["Maraudon"]..ALC["MapB"] },
		Location = { BZ["Desolace"] },
		DungeonID = 25,
		LevelRange = "42-52",
		PlayerLimit = { 5 },
		Acronym = L["Mara"],
		WorldMapID = 349,
		Module = "Atlas_ClassicWoW",
		PrevMap = "CF_MaraudonA",
		{ BLUE.." C) "..ENTRANCE..L_PAREN..ALC["Portal"]..R_PAREN, 10001 },
		{ WHIT.." 8) "..getCreatureName("Landslide", 12203), 10011 }, -- 426
		{ WHIT.." 9) "..getCreatureName("Tinkerer Gizlock", 13601), 10012 }, -- 427
		{ WHIT.."10) "..getCreatureName("Rotgrip", 13596), 10013 }, -- 428
		{ WHIT.."11) "..getCreatureName("Princess Theradras", 12201), 10014 }, -- 429
		{ WHIT.."12) "..getCreatureName("Elder Splitrock", 15556)..L_PAREN..ALC["Lunar Festival"]..R_PAREN, 10015 },
	},
	CL_OnyxiasLair = {
		ZoneName = { BZ["Onyxia's Lair"] },
		Acronym = L["Ony"],
		Location = { BZ["Dustwallow Marsh"] },
		DungeonID = 45,
		WorldMapID = 249,
		LevelRange = "60",
		PlayerLimit = { 40 },
		Module = "Atlas_ClassicWoW",
		{ ORNG..ALC["Attunement Required"] },
		{ ORNG..ALC["Key"]..COLON..L["Drakefire Amulet"] },
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..L["Onyxian Warders"], 10002 },
		{ WHIT.." 2) "..L["Whelp Eggs"], 10003 },
		{ WHIT.." 3) "..getCreatureName("Onyxia", 10184), 10184 }, -- 1084
	},
	--[[
	CL_TheRuinsofAhnQiraj = {
		ZoneName = { BZ["Ahn'Qiraj"]..COLON..BZ["Ruins of Ahn'Qiraj"] },
		Location = { BZ["Silithus"] },
		DungeonID = 160,
		Acronym = L["AQ20"],
		LevelRange = "60",
		PlayerLimit = { 20 },
		WorldMapID = 247,
		JournalInstanceID = 743,
		Module = "Atlas_ClassicWoW",
		{ ORNG..REPUTATION..COLON..BF["Cenarion Circle"] },
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getBossName("Kurinnaxx", 1537), 1537 },
		{ GREN..INDENT..getBossName("Lieutenant General Andorov") },
		{ GREN..INDENT..L["Four Kaldorei Elites"] },
		{ WHIT.." 2) "..getBossName("General Rajaxx", 1538), 1538 },
		{ WHIT..INDENT..L["Captain Qeez"] },
		{ WHIT..INDENT..L["Captain Tuubid"] },
		{ WHIT..INDENT..L["Captain Drenn"] },
		{ WHIT..INDENT..L["Captain Xurrem"] },
		{ WHIT..INDENT..L["Major Yeggeth"] },
		{ WHIT..INDENT..L["Major Pakkon"] },
		{ WHIT..INDENT..L["Colonel Zerran"] },
		{ WHIT.." 3) "..getBossName("Moam", 1539)..L_PAREN..ALC["Optional"]..R_PAREN, 1539 },
		{ WHIT.." 4) "..getBossName("Buru the Gorger", 1540)..L_PAREN..ALC["Optional"]..R_PAREN, 1540 },
		{ WHIT.." 5) "..getBossName("Ayamiss the Hunter", 1541)..L_PAREN..ALC["Optional"]..R_PAREN, 1541 },
		{ WHIT.." 6) "..getBossName("Ossirian the Unscarred", 1542), 1542 },
		{ GREN.." 1') "..L["Safe Room"], 10008 },
	},
	CL_TheTempleofAhnQiraj = {
		ZoneName = { BZ["Ahn'Qiraj"]..COLON..BZ["Temple of Ahn'Qiraj"] },
		Location = { BZ["Silithus"] },
		DungeonID = 161,
		Acronym = L["AQ40"],
		LevelRange = "60",
		PlayerLimit = { 40 },
		WorldMapID = 319,
		JournalInstanceID = 744,
		Module = "Atlas_ClassicWoW",
		{ ORNG..REPUTATION..COLON..BF["Brood of Nozdormu"] },
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ BLUE.." B-D) "..CONNECTION, 10002 },
		{ WHIT.." 1) "..getBossName("The Prophet Skeram", 1543)..L_PAREN..ALC["Outside"]..R_PAREN, 1543 },
		{ WHIT.." 2) "..L["The Bug Family"]..L_PAREN..ALC["Optional"]..R_PAREN, 10004 },
		{ WHIT..INDENT..getBossName("Vem") },
		{ WHIT..INDENT..getBossName("Lord Kri") },
		{ WHIT..INDENT..getBossName("Princess Yauj") },
		{ WHIT.." 3) "..getBossName("Battleguard Sartura", 1544), 1544 },
		{ WHIT.." 4) "..getBossName("Fankriss the Unyielding", 1545), 1545 },
		{ WHIT.." 5) "..getBossName("Viscidus", 1548)..L_PAREN..ALC["Optional"]..R_PAREN, 1548 },
		{ WHIT.." 6) "..getBossName("Princess Huhuran", 1546), 1546 },
		{ WHIT.." 7) "..getBossName("The Twin Emperors", 1549), 1549 },
		{ WHIT..INDENT..getBossName("Emperor Vek'lor") },
		{ WHIT..INDENT..getBossName("Emperor Vek'nilash") },
		{ GREN..INDENT..ALC["Teleporter destination"] },
		{ WHIT.." 8) "..getBossName("Ouro", 1550)..L_PAREN..ALC["Optional"]..R_PAREN, 1550 },
		{ WHIT.." 9) "..getBossName("C'Thun", 1551), 1551 },
		{ GREN.." 1') "..L["Andorgos <Brood of Malygos>"]..L_PAREN..ALC["Teleporter"]..R_PAREN, 10012 },
		{ GREN..INDENT..L["Vethsera <Brood of Ysera>"] },
		{ GREN..INDENT..L["Kandrostrasz <Brood of Alexstrasza>"] },
		{ GREN.." 2') "..L["Arygos"], 10013 },
		{ GREN..INDENT..L["Caelestrasz"] },
		{ GREN..INDENT..L["Merithra of the Dream"] },
		{ GREN..INDENT..ALC["Teleporter destination"] },
		--getBossName("Silithid Royalty", 1547)
	},
]]
	CF_RagefireChasm = {
		ZoneName = { BZ["Ragefire Chasm"] },
		Location = { BZ["Orgrimmar"] },
		DungeonID = 3,
		LevelRange = "15-25", -- checked from wowhead
		PlayerLimit = { 5 },
		Acronym = L["RFC"],
		WorldMapID = 389,
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Oggleflint", 11517), 10002 }, -- 2732
		{ WHIT.." 2) "..getCreatureName("Taragaman the Hungerer", 11520), 10003 }, -- 2733
		{ WHIT.." 3) "..getCreatureName("Jergosh the Invoker", 11518), 10004 }, -- 2734
		{ WHIT.." 4) "..getCreatureName("Bazzalan", 11519), 10005 }, -- 2735
	},
	CF_RazorfenDowns = {
		ZoneName = { BZ["Razorfen Downs"] },
		Location = { BZ["The Barrens"] },
		DungeonID = 19,
		LevelRange = "33-47",
		PlayerLimit = { 5 },
		Acronym = L["RFD"],
		WorldMapID = 129,
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Tuten'kash", 7355), 10002 }, -- 2780
		{ WHIT.." 2) "..getCreatureName("Henry Stern", 8696), 10003 },
		{ WHIT..INDENT..getCreatureName("Belnistrasz", 8516) },
		{ WHIT.." 3) "..getCreatureName("Mordresh Fire Eye", 7357), 10004 }, -- 2782
		{ WHIT.." 4) "..getCreatureName("Glutton", 8567), 10005 }, -- 2784
		{ WHIT.." 5) "..getCreatureName("Ragglesnout", 7354)..L_PAREN..RARE..COMMA..VARIES..R_PAREN, 10006 }, -- 2783
		{ WHIT.." 6) "..getCreatureName("Amnennar the Coldbringer", 7358), 10007 }, -- 2785
		{ WHIT.." 7) "..getCreatureName("Plaguemaw the Rotting", 7356), 10008 }, -- 2781
	},
	CF_RazorfenKraul = {
		ZoneName = { BZ["Razorfen Kraul"] },
		Location = { BZ["The Barrens"] },
		DungeonID = 15,
		LevelRange = "32-42",
		PlayerLimit = { 5 },
		Acronym = L["RFK"],
		WorldMapID = 47,
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Roogug", 6168), 10002 }, -- 2773
		{ WHIT.." 2) "..getCreatureName("Aggem Thorncurse", 4424), 10003 }, -- 2774
		{ WHIT.." 3) "..getCreatureName("Death Speaker Jargba", 4428), 10004 }, -- 2775
		{ WHIT.." 4) "..getCreatureName("Overlord Ramtusk", 4420), 10005 }, -- 2776
		{ WHIT.." 5) "..getCreatureName("Agathelos the Raging", 4422), 10006 }, -- 2777
		{ WHIT.." 6) "..getCreatureName("Blind Hunter", 4425)..L_PAREN..RARE..R_PAREN, 10007 },
		{ WHIT.." 7) "..getCreatureName("Charlga Razorflank", 4421), 10008 }, -- 2778
		{ WHIT.." 8) "..getCreatureName("Willix the Importer", 4508), 10009 },
		{ WHIT..INDENT..getCreatureName("Heralath Fallowbrook", 4510) },
		{ WHIT.." 9) "..getCreatureName("Earthcaller Halmgar", 4842)..L_PAREN..RARE..R_PAREN, 10010 },
	},
	CF_WailingCavernsEnt = {
		ZoneName = { BZ["Wailing Caverns"]..L_PAREN..ENTRANCE..R_PAREN },
		Location = { BZ["The Barrens"] },
		DungeonID = 1,
		LevelRange = "17-27",
		PlayerLimit = { 5 },
		Acronym = L["WC"],
		WorldMapID = 43,
		Module = "Atlas_ClassicWoW",
		NextMap = "CF_WailingCaverns",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ BLUE.." B) "..BZ["Wailing Caverns"], 10002 },
		{ WHIT.." 1) "..getCreatureName("Mad Magglish", 3655)..L_PAREN..VARIES..R_PAREN, 10003 },
		{ WHIT.." 2) "..getCreatureName("Trigore the Lasher", 3652)..L_PAREN..RARE..R_PAREN, 10004 },
		{ WHIT.." 3) "..getCreatureName("Boahn", 3672)..L_PAREN..RARE..R_PAREN, 10005 },
	},
	CF_WailingCaverns = {
		ZoneName = { BZ["Wailing Caverns"] },
		Location = { BZ["The Barrens"] },
		DungeonID = 1,
		LevelRange = "17-27",
		PlayerLimit = { 5 },
		Acronym = L["WC"],
		WorldMapID = 43,
		Module = "Atlas_ClassicWoW",
		PrevMap = "CF_WailingCavernsEnt",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Disciple of Naralex", 3678), 10002 },
		{ WHIT.." 2) "..getCreatureName("Lord Cobrahn", 3669), 10003 }, -- 586
		{ WHIT.." 3) "..getCreatureName("Lady Anacondra", 3671), 10004 }, -- 585
		{ WHIT.." 4) "..getCreatureName("Mutanus the Devourer", 3654), 10005 }, -- 592
		{ WHIT.." 5) "..getCreatureName("Kresh", 3653)..L_PAREN..VARIES..R_PAREN, 10006 }, -- 587
		{ WHIT.." 6) "..getCreatureName("Lord Pythas", 3670), 10007 }, -- 588
		{ WHIT.." 7) "..getCreatureName("Skum", 3674), 10008 }, -- 589
		{ WHIT.." 8) "..getCreatureName("Lord Serpentis", 3673)..L_PAREN..UPPER..R_PAREN, 10009 }, -- 590
		{ WHIT.." 9) "..getCreatureName("Verdan the Everliving", 5775)..L_PAREN..UPPER..R_PAREN, 10010 }, -- 591
		{ WHIT..INDENT..getCreatureName("Naralex", 3679) },
		{ WHIT.."10) "..getCreatureName("Deviate Faerie Dragon", 5912)..L_PAREN..RARE..COMMA..VARIES..R_PAREN, 10011 },
	},
	CL_ZulFarrak = {
		ZoneName = { BZ["Zul'Farrak"] },
		Location = { BZ["Tanaris"] },
		DungeonID = 23,
		LevelRange = "46-56",
		PlayerLimit = { 5 },
		Acronym = L["ZF"],
		WorldMapID = 209,
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Antu'sul", 8127), 484 }, -- 595
		{ WHIT.." 2) "..getCreatureName("Theka the Martyr", 7272), 485 }, -- 596
		{ WHIT.." 3) "..getCreatureName("Witch Doctor Zum'rah", 7271), 486 }, -- 597
		{ WHIT..INDENT..getCreatureName("Zul'Farrak Dead Hero", 7276) },
		{ WHIT.." 4) "..getCreatureName("Nekrum Gutchewer", 7796) }, -- 598
		{ WHIT..INDENT..getCreatureName("Shadowpriest Sezz'ziz", 7275) }, -- 599
		{ WHIT..INDENT..getCreatureName("Dustwraith", 10081)..L_PAREN..RARE..COMMA..VARIES..R_PAREN, 10003 },
		{ WHIT.." 5) "..getCreatureName("Sergeant Bly", 7604) },
		{ WHIT..INDENT..getCreatureName("Weegli Blastfuse", 7607) },
		{ WHIT..INDENT..getCreatureName("Murta Grimgut", 7608) },
		{ WHIT..INDENT..getCreatureName("Raven", 7605) },
		{ WHIT..INDENT..getCreatureName("Oro Eyegouge", 7606) },
		{ WHIT..INDENT..getCreatureName("Sandfury Executioner", 7274) },
		{ WHIT.." 6) "..getCreatureName("Hydromancer Velratha", 7795), 482 }, -- 593
		{ WHIT..INDENT..getCreatureName("Gahz'rilla", 7273)..L_PAREN..SUMMON..R_PAREN, 483 }, -- 594
		{ WHIT..INDENT..getCreatureName("Elder Wildmane", 15578)..L_PAREN..ALC["Lunar Festival"]..R_PAREN, 10005 },
		{ WHIT.." 7) "..getCreatureName("Chief Ukorz Sandscalp", 7267), 489 }, -- 600
		{ WHIT..INDENT..getCreatureName("Ruuzlu", 7797) },
		{ WHIT.." 8) "..getCreatureName("Zerillis", 10082)..L_PAREN..RARE..COMMA..WANDERS..R_PAREN, 10004 },
		{ WHIT.." 9) "..getCreatureName("Sandarr Dunereaver", 10080)..L_PAREN..RARE..R_PAREN, 10002 },
	},
}


-- Atlas Map NPC Description Data
db.AtlasMaps_NPC_DB = {
	--************************************************
	-- Eastern Kingdoms Instances (Classic)
	--************************************************
	CL_BlackrockDepths = {
		{ "A", 10001, 120, 415 },
		{ "1", 9025, 247, 361 },
		{ "2", 10002, 263, 411 },
		{ "3", 10003, 270, 440 },
		{ "4", 10004, 272, 472 },
		{ "5", 9018, 194, 484 },
		{ "6", 83540, 209, 361 },
		{ "7", 9024, 239, 385 },
		{ "8", 9041, 278, 274 },
		{ "9", 9056, 283, 217 },
		{ "10", 9017, 239, 244 },
		{ "11", 9016, 46, 314 },
		{ "12", 10005, 159, 363 },
		{ "13", 9033, 120, 328 },
		{ "14", 8983, 111, 251 },
		{ "15", 9537, 203, 257 },
		{ "16", 9156, 226, 196 },
		{ "17", 10006, 196, 145 },
		{ "18", 10007, 223, 93 },
		{ "19", 10008, 298, 49 },
		{ "20", 9938, 381, 49 },
		{ "21", 9019, 446, 50 },
		{ "22", 10009, 312, 107 },
		{ "23", 10010, 334, 163 },
		{ "24", 10011, 103, 443 },
		{ "25", 10012, 99, 288 },
	},
	CF_DrownedCity = {
		{ "A", 10001, 435, 242 }, -- blue
		{ "B", 10002, 291, 368 }, -- blue
		{ "1", 258905, 344, 265 }, -- white
		{ "2", 258924, 240, 313 }, -- white
		{ "3", 260042, 267, 187 }, -- white
		{ "4", 260202, 145, 252 }, -- white
		{ "5", 260243, 57, 253 }, -- white
	},
	CF_Gnomeregan = {
		{ "A", 10001, 354, 52 },
		{ "B", 10002, 439, 302 },
		{ "1", 10003, 491, 221 },
		{ "2", 10005, 314, 225 },
		{ "3", 7850, 357, 244 },
		{ "4", 7079, 363, 176 },
		{ "5", 6235, 146, 244 },
		{ "6", 6229, 228, 396 },
		{ "7", 6228, 34, 302 },
		{ "8", 7800, 54, 229 },
	},
	CL_UldamanEnt = {
		{ "A", 10001, 497, 171 },
		{ "B", 10002, 150, 112 },
		{ "1", 10003, 256, 116 },
		{ "2", 10004, 286, 244 },
		{ "3", 10005, 296, 327 },
		{ "4", 10006, 135, 441 },
		{ "5", 10007, 95, 322 },
		{ "1'", 10008, 292, 307 },
		{ "1'", 10008, 101, 301 },
	},
	CF_Uldaman = {
		{ "A", 10001, 392, 372 }, -- blue
		{ "B", 10002, 102, 359 }, -- blue
		{ "1", 10003, 318, 464 }, -- white
		{ "2", 10004, 272, 323 }, -- white
		{ "3", 10005, 274, 371 }, -- white
		{ "4", 10006, 150, 377 }, -- white
		{ "5", 10007, 87, 322 }, -- white
		{ "6", 10008, 234, 315 }, -- white
		{ "7", 10009, 231, 223 }, -- white
		{ "8", 10010, 66, 175 }, -- white
		{ "9", 10011, 41, 109 }, -- white
		{ "10", 10012, 183, 88 }, -- white
		{ "11", 10013, 164, 46 }, -- white
	},
	CL_ZulGurub = {
		{ "A", 10001, 82, 251 },
		{ "1", 10002, 194, 409 },
		{ "2", 10003, 314, 290 },
		{ "3", 10014, 368, 299 },
		{ "4", 10015, 291, 443 },
		{ "5", 10016, 431, 384 },
		{ "6", 10007, 411, 236 },
		{ "7", 10008, 374, 150 },
		{ "8", 10009, 422, 152 },
		{ "9", 10010, 276, 58 },
		{ "10", 10011, 105, 85 },
		{ "11", 10012, 286, 190 },
		{ "1'", 10013, 206, 226 },
		{ "1'", 10013, 171, 191 },
		{ "1'", 10013, 321, 234 },
		{ "1'", 10013, 346, 148 },
		{ "1'", 10013, 299, 126 },
	},
	CF_CityofDalaranA = {
		{ "A", 10001, 23, 410 },
		{ "1", 247126, 372, 310 },
		{ "2", 247032, 440, 56 },
	},
	CF_CityofDalaranB = {
		{ "3", 245999, 357, 379 },
		{ "4", 246016, 379, 202 },
		{ "5", 246017, 317, 187 },
		{ "6", 246008, 281, 357 },
		{ "7", 246003, 300, 262 },
		{ "8", 246020, 259, 132 },
	},
	CF_HallofThanes = {
		{ "A", 10001, 251, 478 },
		{ 1, 3493, 252, 382 },
		{ 2, 3494, 252, 318 },
		{ 3, 3495, 318, 309 },
		{ 4, 3496, 252, 198 },
		{ "1'", 10002, 188, 378 },
		{ "2'", 281030, 270, 182 },
	},
	CF_KroldokStronghold = {
		{ "A", 10001, 68, 380 }, -- blue
		{ "1", 258966, 161, 331 }, -- white
		{ "2", 258972, 205, 347 }, -- white
		{ "3", 259281, 379, 240 }, -- white
		{ "4", 258964, 194, 240 }, -- white
		{ "5", 258968, 424, 87 }, -- white
		{ "1", 268423, 251, 215 }, -- orange
		{ "2", 264773, 372, 197 }, -- orange
		{ "3", 259256, 428, 227 }, -- orange
	},
	CF_MoltenCore = {
		{ "A", 10001, 93, 142 }, -- blue
		{ "1", 12118, 353, 214 }, -- white
		{ "2", 11982, 384, 133 }, -- white
		{ "3", 12259, 135, 261 }, -- white
		{ "4", 12057, 120, 364 }, -- white
		{ "5", 12264, 272, 409 }, -- white
		{ "6", 12056, 301, 367 }, -- white
		{ "7", 11988, 369, 313 }, -- white
		{ "8", 12098, 457, 412 }, -- white
		{ "9", 12018, 456, 324 }, -- white
		{ "10", 11502, 281, 289 }, -- white
	},
	CF_RuinsofLordaeron = {
		{ "A", 10001, 324, 87 },
		{ 1, 10002, 305, 330 },
		{ 2, 10003, 377, 187 },
		{ 3, 10004, 154, 271 },
		{ 4, 10005, 136, 211 },
		{ 5, 10006, 194, 321 },
		{ 6, 10007, 119, 325 },
		{ 7, 10008, 129, 123 },
		{ "1'", 10009, 334, 132 },
	},
	CF_ExcavationSiteWetlands = {
		{ "A", 10001, 473, 202 },
		{ "1", 260322, 278, 256 },
		{ "2", 260325, 239, 271 },
		{ "3", 260326, 77, 241 },
		{ "4", 260808, 197, 340 },
	},
	CF_TheStockade = {
		{ "A", 10001, 251, 334 }, -- blue
		{ "1", 10002, 252, 145 }, -- white
		{ "1", 10002, 146, 205 }, -- white
		{ "1", 10002, 205, 231 }, -- white
		{ "1", 10002, 298, 269 }, -- white
		{ "2", 10003, 369, 161 }, -- white
		{ "3", 10004, 424, 233 }, -- white
		{ "4", 10005, 477, 259 }, -- white
		{ "5", 10006, 77, 154 }, -- white
		{ "6", 1007, 119, 223 }, -- white
	},
	--************************************************
	-- Kalimdor Instances (Classic)
	--************************************************
	CF_AlcazPrison = {
		{ "A", 10001, 208, 128 }, -- blue
		{ "1", 255391, 364, 230 }, -- white
		{ "2", 256236, 146, 169 }, -- white
		{ "3", 255997, 206, 369 }, -- white
		{ "4", 257016, 227, 368 }, -- white
		{ "5", 255702, 375, 370 }, -- white
	},
	CL_BlackfathomDeepsEnt = {
		{ "A", 10001, 183, 382 },
		{ "B", 10002, 356, 209 },
	},
	CL_BlackfathomDeepsA = {
		{ "A", 10001, 295, 60 },
		{ "1", 10002, 208, 313 },
		{ "2", 10003, 208, 207 },
		{ "3", 10004, 37, 207 },
		{ "4", 10005, 106, 387 },
		{ "5", 10006, 373, 295 },
		{ "6", 10007, 430, 339 },
		{ "6", 10007, 473, 356 },
	},
	CL_BlackfathomDeepsB = {
		{ "6", 10007, 55, 190 },
		{ "6", 10007, 29, 310 },
		{ "6", 10007, 129, 76 },
		{ "6", 10007, 88, 58 },
		{ "7", 10008, 100, 351 },
		{ "8", 10009, 189, 369 },
		{ "10", 10010, 447, 393 },
	},
	CL_BlackfathomDeepsC = {
		{ "9", 10011, 440, 241 },
	},
	CL_MaraudonEnt = {
		{ "A", 10001, 91, 280 },
		{ "B", 10002, 205, 61 },
		{ "C", 10003, 414, 363 },
		{ "D", 10004, 132, 236 },
		{ "1", 10005, 164, 218 },
		{ "2", 10006, 134, 138 },
		{ "3", 10007, 398, 232 },
		{ "4", 10008, 248, 328 },
	},
	CF_MaraudonA = {
		{ "A", 10001, 318, 140 }, -- blue
		{ "B", 10002, 404, 279 }, -- blue
		{ "1", 10003, 234, 115 }, -- white
		{ "2", 10004, 188, 86 }, -- white
		{ "3", 10005, 85, 161 }, -- white
		{ "4", 10006, 264, 236 }, -- white
		{ "5", 10007, 199, 288 }, -- white
		{ "6", 10008, 127, 264 }, -- white
		{ "7", 10009, 47, 309 }, -- white
	},
	CF_MaraudonB = {
		{ "C", 10001, 184, 154 }, -- blue
		{ "8", 10011, 301, 197 }, -- white
		{ "9", 10012, 390, 305 }, -- white
		{ "10", 10013, 249, 370 }, -- white
		{ "11", 10014, 156, 387 }, -- white
		{ "12", 10015, 399, 476 }, -- white
	},
	CL_OnyxiasLair = {
		{ "A", 10001, 91, 68 },
		{ "1", 10002, 263, 383 },
		{ "1", 10002, 162, 206 },
		{ "1", 10002, 221, 339 },
		{ "1", 10002, 193, 299 },
		{ "2", 10003, 452, 201 },
		{ "2", 10003, 266, 201 },
		{ "2", 10003, 422, 281 },
		{ "2", 10003, 296, 281 },
		{ "3", 10184, 359, 141 },
	},
	CF_RagefireChasm = {
		{ "A", 10001, 337, 26 },
		{ "1", 10002, 362, 272 },
		{ "2", 10003, 175, 299 },
		{ "3", 10004, 130, 437 },
		{ "4", 10005, 185, 463 },
	},
	CF_RazorfenDowns = {
		{ "A", 10001, 24, 148 }, -- blue
		{ "1", 10002, 265, 211 }, -- white
		{ "2", 10003, 390, 169 }, -- white
		{ "3", 10004, 443, 271 }, -- white
		{ "4", 10005, 104, 366 }, -- white
		{ "5", 10006, 113, 296 }, -- white
		{ "5", 10007, 205, 383 }, -- white
		{ "6", 10008, 163, 337 }, -- white
	},
	CF_RazorfenKraul = {
		{ "A", 10001, 358, 370 }, -- blue
		{ "1", 10002, 360, 234 }, -- white
		{ "2", 10003, 448, 265 }, -- white
		{ "3", 10004, 478, 218 }, -- white
		{ "4", 10005, 305, 163 }, -- white
		{ "5", 10006, 37, 323 }, -- white
		{ "6", 10007, 42, 164 }, -- white
		{ "7", 10008, 128, 171 }, -- white
		{ "8", 10009, 191, 169 }, -- white
		{ "9", 10010, 260, 230 }, -- white
	},
	CF_WailingCavernsEnt = {
		{ "A", 10001, 47, 406 }, -- blue
		{ "B", 10002, 264, 340 }, -- blue
		{ "1", 10003, 113, 366 }, -- white
		{ "1", 10003, 155, 289 }, -- white
		{ "1", 10003, 26, 209 }, -- white
		{ "2", 10004, 290, 234 }, -- white
		{ "3", 10005, 274, 304 }, -- white
	},
	CF_WailingCaverns = {
		{ "A", 10001, 229, 286 }, -- blue
		{ "1", 10002, 227, 257 }, -- white
		{ "2", 10003, 69, 274 }, -- white
		{ "3", 10004, 194, 179 }, -- white
		{ "4", 10005, 161, 127 }, -- white
		{ "5", 10006, 232, 217 }, -- white
		{ "6", 10007, 429, 174 }, -- white
		{ "7", 10008, 466, 346 }, -- white
		{ "8", 10009, 310, 258 }, -- white
		{ "9", 10010, 282, 242 }, -- white
		{ "10", 10011, 317, 213 }, -- white
	},
}

--[[
	AssocDefaults{}

	Default map to be auto-selected when no SubZone data is available.

	For example, "Dire Maul" has a subzone called "Warpwood Quarter" located in East Dirl Maul, however, there are also
	some areas which have not been named with any subzone, and we would like to pick a proper default map in this condition.

	Define this table entries only when the instance has multiple maps.

	Table index is zone name, it need to be localized value, but we will handle the localization with BabbleSubZone library.
	The table value is map's key-name.
]]
db.AssocDefaults = {
	[BZ["Blackrock Mountain"]]  = "CL_BlackrockMountainEnt",
	[BZ["Blackrock Spire"]]     = "CL_BlackrockSpireLower",
	[BZ["Hall of Blackhand"]]   = "CL_BlackrockSpireLower",
	[BZ["Dire Maul"]]           = "CL_DireMaulNorth",
	[BZ["The Deadmines"]]       = "CL_TheDeadmines",
	[BZ["The Wailing Caverns"]] = "CF_WailingCavernsEnt",
	[BZ["Sunken Temple"]]       = "CL_TheSunkenTemple",
	[BZ["Ironforge"]]           = "CF_HallofThanes",
	[BZ["Hall of Thanes"]]      = "CF_HallofThanes",
	[BZ["The Drowned City"]]    = "CF_DrownedCity",
	[BZ["Krol'dok Stronghold"]] = "CF_KroldokStronghold",
	[BZ["Alcaz Prison"]]        = "CF_AlcazPrison",
}

--[[
	SubZoneData{}

	Define SubZone data for default map to be selected for instance which has multiple maps.
	Subzone data should be able to be pulled out from WMOAreaTable for indoor areas, or from AreaTable for outdoor areas.

	Array Syntax:
	["localized zone name"] = {
		["atlas map name"] = {
			["localized subzone name 1"],
			["localized subzone name 2"],
		},
	},
]]
db.SubZoneData = {
	-- Blackrock Spire
	[BZ["Hall of Blackhand"]] = {
		-- Lower Blackrock Spire
		["CL_BlackrockSpireLower"] = {
			BZ["Hordemar City"],
			BZ["Mok'Doom"],
			BZ["Tazz'Alor"],
			BZ["Skitterweb Tunnels"],
			BZ["The Storehouse"],
			BZ["Halycon's Lair"],
			BZ["Chamber of Battle"],
		},
	},
	-- Dire Maul
	[BZ["Dire Maul"]] = {
		-- Dire Maul, Entrance
		["CL_DireMaulEnt"] = {
			BZ["Broken Commons"],
			-- Comment out below as they are currently redundant due to the Zone is Feralas
			--BZ["Eldreth Row"],
			--BZ["The Maul"],
		},
		-- Dire Maul, North
		["CL_DireMaulNorth"] = {
			BZ["Halls of Destruction"],
			BZ["Gordok's Seat"],
		},
		-- Dire Maul, East
		["CL_DireMaulEast"] = {
			BZ["Warpwood Quarter"],
			BZ["The Hidden Reach"],
			BZ["The Conservatory"],
			BZ["The Shrine of Eldretharr"],
		},
		-- Dire Maul, West
		["CL_DireMaulWest"] = {
			BZ["Capital Gardens"],
			BZ["Court of the Highborne"],
			BZ["Prison of Immol'thar"],
			BZ["The Athenaeum"],
		},
	},
	-- Stratholme
	[BZ["Stratholme"]] = {
		-- Stratholme
		["CL_Stratholme"] = {
			BZ["King's Square"],
			BZ["Festival Lane"],
			BZ["Market Row"],
			BZ["Crusaders' Square"],
			BZ["The Scarlet Bastion"],
			BZ["The Hall of Lights"],
			BZ["The Hoard"],
			BZ["The Crimson Throne"],
			BZ["Elders' Square"],
			BZ["The Gauntlet"],
			BZ["Slaughter Square"],
			BZ["The Slaughter House"],
		},
	},
	-- The Deadmines
	[BZ["The Deadmines"]] = {
		["CL_TheDeadmines"] = {
			BZ["Goblin Foundry"],
			BZ["Mast Room"],
			BZ["Ironclad Cove"],
		},
	},
	-- The Stockade
	[BZ["The Stockade"]] = {
		-- The Stockade
		["CF_TheStockade"] = {
			BZ["Stormwind Stockade"],
		},
	},
	-- Wailing Caverns
	[BZ["Wailing Caverns"]] = {
		-- Wailing Caverns, Entrance
		["CF_WailingCavernsEnt"] = {
			BZ["Cavern of Mists"],
		},
		-- Wailing Caverns
		["CF_WailingCaverns"] = {
			BZ["Screaming Gully"],
			BZ["Dreamer's Rock"],
			BZ["Crag of the Everliving"],
			BZ["Pit of Fangs"],
		},
	},
	-- Hall of Thanes
}

--[[
	OutdoorZoneToAtlas{}

	Maps to auto-select to from outdoor zones.

	Table index is sub-zone name, it need to be localized value, but we will handle
	the localization with BabbleSubZone library.
	The table value is map's key-name.

	Duplicates are commented out.
	Not for localization.
]]
db.OutdoorZoneToAtlas = {
	[BZ["Burning Steppes"]]     = "CL_BlackrockMountainEnt",
	[BZ["Searing Gorge"]]       = "CL_BlackrockMountainEnt",
	[BZ["Ashenvale"]]           = "CL_BlackfathomDeepsEnt",
	[BZ["Feralas"]]             = "CL_DireMaulEnt",
	[BZ["Dun Morogh"]]          = "CL_GnomereganEnt",
	[BZ["Desolace"]]            = "CL_MaraudonEnt",
	[BZ["Ironforge"]]           = "CF_HallofThanes",
	[BZ["Orgrimmar"]]           = "CF_RagefireChasm",
	[BZ["Thousand Needles"]]    = "CF_RazorfenDowns",
	[BZ["Southern Barrens"]]    = "CF_RazorfenKraul",
	[BZ["Silverpine Forest"]]   = "CL_ShadowfangKeep",
	[BZ["Tirisfal Glades"]]     = "CF_RuinsofLordaeron",
	[BZ["Western Plaguelands"]] = "CL_Scholomance",
	[BZ["Eastern Plaguelands"]] = "CL_Stratholme",
	[BZ["Westfall"]]            = "CL_TheDeadminesEnt",
	[BZ["Stormwind City"]]      = "CF_TheStockade",
	[BZ["Swamp of Sorrows"]]    = "CL_TheSunkenTempleEnt",
	[BZ["Badlands"]]            = "CL_UldamanEnt",
	[BZ["Northern Barrens"]]    = "CF_WailingCavernsEnt",
	[BZ["Tanaris"]]             = "CL_ZulFarrak",
	--[BZ["Ahn'Qiraj: The Fallen Kingdom"]] = "CL_TheTempleofAhnQiraj",
	--[BZ["Silithus"]] = 			"CL_TheTempleofAhnQiraj",
	[BZ["Dustwallow Marsh"]]    = "CL_OnyxiasLair",
	[BZ["Alterac Mountains"]]   = "CF_CityofDalaranA",
	[BZ["Wetlands"]]            = "CF_ExcavationSiteWetlands",
	[BZ["Riverglades"]]         = "CF_KroldokStronghold",
	[BZ["Alcaz Island"]]        = "CF_AlcazPrison",
}

-- Yes, the following two tables are redundant, but they're both here in case there's ever more than one entrance map for an instance
-- Entrance maps to instance maps
db.EntToInstMatches = {
	["CL_BlackfathomDeepsEnt"]  = { "CL_BlackfathomDeepsA", "CL_BlackfathomDeepsB", "CL_BlackfathomDeepsC" },
	["CL_BlackrockMountainEnt"] = { "CL_BlackrockDepths", "CL_BlackwingLair", "CL_BlackrockSpireLower", "CL_BlackrockSpireUpper", "CF_MoltenCore" },
	["CL_DireMaulEnt"]          = { "CL_DireMaulEast", "CL_DireMaulNorth", "CL_DireMaulWest" },
	["CL_GnomereganEnt"]        = { "CF_Gnomeregan" },
	["CL_MaraudonEnt"]          = { "CF_MaraudonA", "CF_MaraudonB" },
	["CL_ScarletMonasteryEnt"]  = { "CL_SMArmory", "CL_SMCathedral", "CL_SMGraveyard", "CL_SMLibrary" },
	["CL_TheDeadminesEnt"]      = { "CL_TheDeadmines" },
	["CL_TheSunkenTempleEnt"]   = { "CL_TheSunkenTemple" },
	["CL_UldamanEnt"]           = { "CF_Uldaman" },
	["CF_WailingCavernsEnt"]    = { "CF_WailingCaverns" },
}

-- Instance maps to entrance maps
db.InstToEntMatches = {
	["CL_BlackfathomDeepsA"]   = { "CL_BlackfathomDeepsEnt" },
	["CL_BlackfathomDeepsB"]   = { "CL_BlackfathomDeepsEnt" },
	["CL_BlackfathomDeepsC"]   = { "CL_BlackfathomDeepsEnt" },
	["CL_BlackrockDepths"]     = { "CL_BlackrockMountainEnt" },
	["CL_BlackwingLair"]       = { "CL_BlackrockMountainEnt" },
	["CL_BlackrockSpireLower"] = { "CL_BlackrockMountainEnt" },
	["CL_BlackrockSpireUpper"] = { "CL_BlackrockMountainEnt" },
	["CF_MoltenCore"]          = { "CL_BlackrockMountainEnt" },
	["CL_DireMaulEast"]        = { "CL_DireMaulEnt" },
	["CL_DireMaulNorth"]       = { "CL_DireMaulEnt" },
	["CL_DireMaulWest"]        = { "CL_DireMaulEnt" },
	["CF_Gnomeregan"]          = { "CL_GnomereganEnt" },
	["CF_MaraudonA"]           = { "CL_MaraudonEnt" },
	["CF_MaraudonB"]           = { "CL_MaraudonEnt" },
	["CL_SMArmory"]            = { "CL_ScarletMonasteryEnt" },
	["CL_SMCathedral"]         = { "CL_ScarletMonasteryEnt" },
	["CL_SMGraveyard"]         = { "CL_ScarletMonasteryEnt" },
	["CL_SMLibrary"]           = { "CL_ScarletMonasteryEnt" },
	["CL_TheDeadmines"]        = { "CL_TheDeadminesEnt" },
	["CL_TheSunkenTemple"]     = { "CL_TheSunkenTempleEnt" },
	["CF_Uldaman"]             = { "CL_UldamanEnt" },
	["CF_WailingCaverns"]      = { "CF_WailingCavernsEnt" },
}

db.MapSeries = {
	["CL_BlackfathomDeepsA"] = { "CL_BlackfathomDeepsA", "CL_BlackfathomDeepsB", "CL_BlackfathomDeepsC" },
	["CL_BlackfathomDeepsB"] = { "CL_BlackfathomDeepsA", "CL_BlackfathomDeepsB", "CL_BlackfathomDeepsC" },
	["CL_BlackfathomDeepsC"] = { "CL_BlackfathomDeepsA", "CL_BlackfathomDeepsB", "CL_BlackfathomDeepsC" },
	["CF_CityofDalaranA"]    = { "CF_CityofDalaranA", "CF_CityofDalaranB" },
	["CF_CityofDalaranB"]    = { "CF_CityofDalaranA", "CF_CityofDalaranB" },
	["CF_MaraudonA"]         = { "CF_MaraudonA", "CF_MaraudonB" },
	["CF_MaraudonB"]         = { "CF_MaraudonA", "CF_MaraudonB" },
}

-- Links maps together that are part of the same instance
db.SubZoneAssoc = {
	["CL_DireMaulNorth"]     = BZ["Dire Maul"],
	["CL_DireMaulEast"]      = BZ["Dire Maul"],
	["CL_DireMaulWest"]      = BZ["Dire Maul"],
	["CL_DireMaulEnt"]       = BZ["Dire Maul"],
	["CL_BlackfathomDeepsA"] = BZ["Blackfathom Deeps"],
	["CL_BlackfathomDeepsB"] = BZ["Blackfathom Deeps"],
	["CL_BlackfathomDeepsC"] = BZ["Blackfathom Deeps"],
}

db.DropDownLayouts_Order = {
	[ATLAS_DDL_CONTINENT] = {
		ATLAS_DDL_CONTINENT_EASTERN,
		ATLAS_DDL_CONTINENT_KALIMDOR,
	},
	[ATLAS_DDL_LEVEL] = {
		ATLAS_DDL_LEVEL_10TO20,
		ATLAS_DDL_LEVEL_20TO40,
		ATLAS_DDL_LEVEL_40TO60,
		ATLAS_DDL_LEVEL_60TO70,
	},
	[ATLAS_DDL_EXPANSION] = {
		ATLAS_DDL_EXPANSION_OLD,
	},
}

db.DropDownLayouts = {
	[ATLAS_DDL_CONTINENT] = {
		[ATLAS_DDL_CONTINENT_EASTERN] = {
			"CL_BlackrockMountainEnt",
			"CL_BlackrockDepths",
			"CL_BlackwingLair",
			"CL_BlackrockSpireLower",
			"CL_BlackrockSpireUpper",
			"CF_CityofDalaranA",
			"CF_CityofDalaranB",
			"CL_TheDeadmines",
			"CL_TheDeadminesEnt",
			"CF_DrownedCity",
			"CF_ExcavationSiteWetlands",
			"CF_Gnomeregan",
			"CL_GnomereganEnt",
			"CF_HallofThanes",
			"CF_KroldokStronghold",
			"CF_MoltenCore",
			"CF_RuinsofLordaeron",
			"CL_Scholomance",
			"CL_ScarletMonasteryEnt",
			"CL_ShadowfangKeep",
			"CL_SMArmory",
			"CL_SMCathedral",
			"CL_SMGraveyard",
			"CL_SMLibrary",
			"CL_Stratholme",
			"CF_TheStockade",
			"CL_TheSunkenTemple",
			"CL_TheSunkenTempleEnt",
			"CF_Uldaman",
			"CL_UldamanEnt",
			"CL_ZulGurub",
			--"CL_Naxxramas",
		},
		[ATLAS_DDL_CONTINENT_KALIMDOR] = {
			"CF_AlcazPrison",
			"CL_BlackfathomDeepsA",
			"CL_BlackfathomDeepsB",
			"CL_BlackfathomDeepsC",
			"CL_BlackfathomDeepsEnt",
			"CL_DireMaulEast",
			"CL_DireMaulEnt",
			"CL_DireMaulNorth",
			"CL_DireMaulWest",
			"CF_MaraudonA",
			"CF_MaraudonB",
			"CL_MaraudonEnt",
			"CL_OnyxiasLair",
			"CF_RagefireChasm",
			"CF_RazorfenDowns",
			"CF_RazorfenKraul",
			--"CL_TheTempleofAhnQiraj",
			--"CL_TheRuinsofAhnQiraj",
			"CF_WailingCaverns",
			"CF_WailingCavernsEnt",
			"CL_ZulFarrak",
		},
	},
	[ATLAS_DDL_EXPANSION] = {
		[ATLAS_DDL_EXPANSION_OLD] = {
			"CF_AlcazPrison",
			"CL_BlackfathomDeepsA",
			"CL_BlackfathomDeepsB",
			"CL_BlackfathomDeepsC",
			"CL_BlackfathomDeepsEnt",
			"CL_BlackrockMountainEnt",
			"CL_BlackrockDepths",
			"CL_BlackwingLair",
			"CL_DireMaulEast",
			"CL_DireMaulEnt",
			"CL_DireMaulNorth",
			"CL_DireMaulWest",
			"CF_DrownedCity",
			"CF_KroldokStronghold",
			"CF_Gnomeregan",
			"CL_GnomereganEnt",
			"CL_BlackrockSpireLower",
			"CL_BlackrockSpireUpper",
			"CF_MaraudonA",
			"CF_MaraudonB",
			"CL_MaraudonEnt",
			"CF_MoltenCore",
			"CL_OnyxiasLair",
			"CL_TheDeadmines",
			"CL_TheDeadminesEnt",
			"CF_RagefireChasm",
			"CF_RazorfenDowns",
			"CF_RazorfenKraul",
			"CF_RuinsofLordaeron",
			"CL_Scholomance",
			"CL_ShadowfangKeep",
			"CL_ScarletMonasteryEnt",
			"CL_SMArmory",
			"CL_SMCathedral",
			"CL_SMGraveyard",
			"CL_SMLibrary",
			"CL_Stratholme",
			"CF_TheStockade",
			"CL_TheSunkenTemple",
			"CL_TheSunkenTempleEnt",
			--"CL_TheTempleofAhnQiraj",
			--"CL_TheRuinsofAhnQiraj",
			"CF_Uldaman",
			"CL_UldamanEnt",
			"CF_WailingCaverns",
			"CF_WailingCavernsEnt",
			"CL_ZulFarrak",
			"CL_ZulGurub",
			"CF_HallofThanes",
			"CF_ExcavationSiteWetlands",
			"CF_CityofDalaranA",
			"CF_CityofDalaranB",
			--"CL_Naxxramas",
		},
	},
	[ATLAS_DDL_LEVEL] = {
		[ATLAS_DDL_LEVEL_10TO20] = {
			"CF_RagefireChasm",
			"CL_TheDeadmines",
			"CL_TheDeadminesEnt",
			"CF_WailingCaverns",
			"CF_WailingCavernsEnt",
			"CF_HallofThanes",
			"CF_RuinsofLordaeron",
		},
		[ATLAS_DDL_LEVEL_20TO40] = {
			"CL_BlackfathomDeepsA",
			"CL_BlackfathomDeepsB",
			"CL_BlackfathomDeepsC",
			"CL_BlackfathomDeepsEnt",
			"CF_DrownedCity",
			"CF_Gnomeregan",
			"CL_GnomereganEnt",
			"CF_RagefireChasm",
			"CL_ShadowfangKeep",
			"CL_TheDeadmines",
			"CL_TheDeadminesEnt",
			"CF_TheStockade",
			"CF_WailingCaverns",
			"CF_WailingCavernsEnt",
			"CF_RazorfenDowns",
			"CF_RazorfenKraul",
			"CF_RuinsofLordaeron",
			"CL_ScarletMonasteryEnt",
			"CL_SMArmory",
			"CL_SMCathedral",
			"CL_SMGraveyard",
			"CL_SMLibrary",
			"CF_ExcavationSiteWetlands",
			"CF_CityofDalaranA",
			"CF_CityofDalaranB"
		},
		[ATLAS_DDL_LEVEL_40TO60] = {
			"CF_AlcazPrison",
			"CF_DrownedCity",
			"CF_KroldokStronghold",
			"CF_RazorfenDowns",
			"CF_RazorfenKraul",
			"CL_ScarletMonasteryEnt",
			"CL_SMArmory",
			"CL_SMCathedral",
			"CL_SMGraveyard",
			"CL_SMLibrary",
			"CL_BlackrockMountainEnt",
			"CL_BlackrockDepths",
			"CL_BlackrockSpireLower",
			"CL_BlackrockSpireUpper",
			"CL_DireMaulEast",
			"CL_DireMaulEnt",
			"CL_DireMaulNorth",
			"CL_DireMaulWest",
			"CF_MaraudonA",
			"CF_MaraudonB",
			"CL_MaraudonEnt",
			"CL_Scholomance",
			"CL_Stratholme",
			"CL_TheSunkenTemple",
			"CL_TheSunkenTempleEnt",
			"CF_Uldaman",
			"CL_UldamanEnt",
			"CL_ZulFarrak",
		},
		[ATLAS_DDL_LEVEL_60TO70] = {
			"CL_BlackwingLair",
			"CF_MoltenCore",
			"CL_OnyxiasLair",
			--"CL_TheRuinsofAhnQiraj",
			--"CL_TheTempleofAhnQiraj",
			"CL_ZulGurub",
			--"CL_Naxxramas",
		},
	},
	[ATLAS_DDL_PARTYSIZE] = {
		[ATLAS_DDL_PARTYSIZE_5] = {
			"CF_AlcazPrison",
			"CL_BlackrockMountainEnt",
			"CL_BlackfathomDeepsA",
			"CL_BlackfathomDeepsB",
			"CL_BlackfathomDeepsC",
			"CL_BlackfathomDeepsEnt",
			"CL_BlackrockDepths",
			"CL_BlackrockSpireLower",
			"CL_BlackrockSpireUpper",
			"CL_TheDeadmines",
			"CL_TheDeadminesEnt",
			"CL_DireMaulEast",
			"CL_DireMaulEnt",
			"CL_DireMaulNorth",
			"CL_DireMaulWest",
			"CF_DrownedCity",
			"CF_Gnomeregan",
			"CL_GnomereganEnt",
			"CF_KroldokStronghold",
			"CF_MaraudonA",
			"CF_MaraudonB",
			"CL_MaraudonEnt",
			"CF_RagefireChasm",
			"CF_RazorfenDowns",
			"CF_RazorfenKraul",
			"CF_RuinsofLordaeron",
			"CL_SMArmory",
			"CL_SMCathedral",
			"CL_SMGraveyard",
			"CL_SMLibrary",
			"CL_ScarletMonasteryEnt",
			"CL_Scholomance",
			"CL_ShadowfangKeep",
			"CF_TheStockade",
			"CL_Stratholme",
			"CL_TheSunkenTemple",
			"CL_TheSunkenTempleEnt",
			"CF_Uldaman",
			"CL_UldamanEnt",
			"CF_WailingCaverns",
			"CF_WailingCavernsEnt",
			"CL_ZulFarrak",
			"CF_HallofThanes",
			"CF_ExcavationSiteWetlands",
			"CF_CityofDalaranA",
			"CF_CityofDalaranB"
		},
		[ATLAS_DDL_PARTYSIZE_20TO40] = {
			"CL_BlackrockMountainEnt",
			"CL_BlackwingLair",
			"CF_MoltenCore",
			"CL_OnyxiasLair",
			--"CL_TheTempleofAhnQiraj",
			--"CL_TheRuinsofAhnQiraj",
			"CL_ZulGurub",
			--"CL_Naxxramas",
		},
	},
	[ATLAS_DDL_TYPE] = {
		[ATLAS_DDL_TYPE_INSTANCE] = {
			"CF_AlcazPrison",
			"CL_BlackfathomDeepsA",
			"CL_BlackfathomDeepsB",
			"CL_BlackfathomDeepsC",
			"CL_BlackrockDepths",
			"CL_BlackwingLair",
			"CL_BlackrockSpireLower",
			"CL_BlackrockSpireUpper",
			"CL_TheDeadmines",
			"CL_DireMaulEast",
			"CL_DireMaulNorth",
			"CL_DireMaulWest",
			"CF_DrownedCity",
			"CF_Gnomeregan",
			"CF_KroldokStronghold",
			"CF_MaraudonA",
			"CF_MaraudonB",
			"CL_OnyxiasLair",
			"CF_MoltenCore",
			"CF_RagefireChasm",
			"CF_RazorfenDowns",
			"CF_RazorfenKraul",
			"CF_RuinsofLordaeron",
			"CL_SMArmory",
			"CL_SMCathedral",
			"CL_SMGraveyard",
			"CL_SMLibrary",
			"CL_Scholomance",
			"CL_ShadowfangKeep",
			"CL_Stratholme",
			"CF_TheStockade",
			"CL_TheSunkenTemple",
			"CF_Uldaman",
			"CF_WailingCaverns",
			"CL_ZulFarrak",
			"CL_ZulGurub",
			"CF_HallofThanes",
			"CF_ExcavationSiteWetlands",
			"CF_CityofDalaranA",
			"CF_CityofDalaranB",
			--"CL_TheTempleofAhnQiraj",
			--"CL_TheRuinsofAhnQiraj",
			--"CL_Naxxramas",
		},
		[ATLAS_DDL_TYPE_ENTRANCE] = {
			"CL_BlackrockMountainEnt",
			"CL_TheDeadminesEnt",
			"CL_ScarletMonasteryEnt",
			"CL_BlackfathomDeepsEnt",
			"CL_DireMaulEnt",
			"CL_GnomereganEnt",
			"CL_MaraudonEnt",
			"CL_TheSunkenTempleEnt",
			"CL_UldamanEnt",
			"CF_WailingCavernsEnt",
		},
	},
}
