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

if not Client.isClassicEra then
	return
end

local C_Seasons = _G.C_Seasons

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
local isSoD = false;
if (C_Seasons and C_Seasons.GetActiveSeason() == 2) then
	isSoD = true;
end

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
		LevelRange = "48-60+",
		DungeonID = 29,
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
		ActivityID = { 2, 811 },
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
		ActivityID = { 2, 812 },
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
		ActivityID = { 2, 837 },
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
		ActivityID = { 114, 840 },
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
	CL_GnomereganEnt = {
		ZoneName = { BZ["Gnomeregan"]..L_PAREN..ENTRANCE..R_PAREN },
		Location = { BZ["Dun Morogh"] },
		LevelRange = "24-40",
		PlayerLimit = { isSoD and 10 or 5 },
		DungeonID = 13,
		Acronym = L["Gnome"],
		WorldMapID = 90,
		Module = "Atlas_ClassicWoW",
		NextMap = "CL_Gnomeregan",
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
	CL_Gnomeregan = {
		ZoneName = { BZ["Gnomeregan"] },
		Location = { BZ["Dun Morogh"] },
		LevelRange = "24-40",
		PlayerLimit = { isSoD and 10 or 5 },
		DungeonID = 13,
		Acronym = L["Gnome"],
		WorldMapID = 90,
		ActivityID = { 2, 803 },
		ActivityIDSoD = { 114, 1605 }, -- SoD Raid
		Module = "Atlas_ClassicWoW",
		PrevMap = "CL_GnomereganEnt",
		{ BLUE.." A) "..ENTRANCE..L_PAREN..ALC["Front"]..R_PAREN, 10001 },
		{ BLUE.." B) "..ENTRANCE..L_PAREN..ALC["Back"]..R_PAREN, 10002 },
		{ WHIT.." 1) "..L["Blastmaster Emi Shortfuse"] },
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
	CL_MoltenCore = {
		ZoneName = { BZ["Blackrock Mountain"]..COLON..BZ["The Molten Core"] },
		Location = { BZ["Searing Gorge"]..SLASH..BZ["Burning Steppes"] },
		DungeonID = 47,
		LevelRange = "60",
		Acronym = L["MC"],
		PlayerLimit = { 40 },
		WorldMapID = 409,
		ActivityID = { 114, 839 },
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
	CL_ScarletMonasteryEnt = {
		ZoneName = { BZ["Scarlet Monastery"]..L_PAREN..ENTRANCE..R_PAREN },
		Location = { BZ["Tirisfal Glades"] },
		LevelRange = "29-48",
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
		LevelRange = "29-48",
		PlayerLimit = { 5 },
		DungeonID = 17,
		WorldMapID = 189,
		ActivityID = { 2, 829 },
		Acronym = L["Lib"],
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE },
		{ WHIT.." 1) "..getCreatureName("Houndmaster Loksey", 3974), 3974 }, -- 446
		{ WHIT.." 2) "..getCreatureName("Arcanist Doan", 6487), 6487 }, -- 447
	},
	CL_SMArmory = {
		ZoneName = { BZ["Scarlet Monastery"]..COLON..L["Armory"] },
		Location = { BZ["Tirisfal Glades"] },
		LevelRange = "29-48",
		PlayerLimit = { 5 },
		DungeonID = 17,
		WorldMapID = 189,
		ActivityID = { 2, 827 },
		Acronym = L["Armory"],
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE },
		{ WHIT.." 1) "..getCreatureName("Herod", 3975), 3975 }, -- 448
	},
	CL_SMCathedral = {
		ZoneName = { BZ["Scarlet Monastery"]..COLON..L["Cathedral"] },
		Location = { BZ["Tirisfal Glades"] },
		LevelRange = "29-48",
		PlayerLimit = { 5 },
		DungeonID = 17,
		WorldMapID = 189,
		ActivityID = { 2, 828 },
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
		ActivityID = { 2, 805 },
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
		LevelRange = "56-60",
		PlayerLimit = { 5 },
		Acronym = L["Scholo"],
		WorldMapID = 289,
		ActivityID = { 2, 797 },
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
		LevelRange = "18-32",
		PlayerLimit = { 5 },
		Acronym = L["SFK"],
		WorldMapID = 33,
		ActivityID = { 2, 800 },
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
		LevelRange = "56-60",
		PlayerLimit = { 5 },
		ActivityID = { 2, 816, 1603 },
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
		-- We are missing Ezra Grimm's position, his dungeon encounter id is 2797
	},
	CL_TheDeadminesEnt = {
		ZoneName = { BZ["The Deadmines"]..L_PAREN..ENTRANCE..R_PAREN },
		Location = { BZ["Westfall"] },
		DungeonID = 5,
		LevelRange = "15-28",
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
		LevelRange = "15-28",
		PlayerLimit = { 5 },
		Acronym = L["VC"],
		WorldMapID = 36,
		ActivityID = { 2, 799 },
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
	CL_TheStockade = {
		ZoneName = { BZ["Stormwind Stockades"] },
		Location = { BZ["Stormwind City"] },
		DungeonID = 11,
		LevelRange = "22-34",
		PlayerLimit = { 5 },
		Acronym = L["Stocks"],
		WorldMapID = 225,
		ActivityID = { 2, 802 },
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
		LevelRange = "44-60",
		PlayerLimit = { isSoD and 20 or 5 },
		Acronym = L["ST"],
		WorldMapID = 109,
		JournalInstanceID = 237,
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
		LevelRange = "44-60",
		PlayerLimit = { isSoD and 20 or 5 },
		Acronym = L["ST"],
		WorldMapID = 109,
		ActivityID = { 2, 810 },
		ActivityIDSoD = { 114, 1606 },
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
		NextMap = "CL_Uldaman",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ BLUE.." B) "..BZ["Uldaman"], 10002 },
		{ WHIT.." 1) "..getCreatureName("Hammertoe Grez", 2909), 10003 },
		{ WHIT.." 2) "..getCreatureName("Magregan Deepshadow", 2932)..L_PAREN..WANDERS..R_PAREN, 10004 },
		{ WHIT.." 3) "..L["Tablet of Ryun'Eh"], 10005 },
		{ WHIT.." 4) "..L["Krom Stoutarm's Chest"], 10006 },
		{ WHIT.." 5) "..L["Garrett Family Chest"], 10007 },
		{ GREN.." 1') "..getCreatureName("Digmaster Shovelphlange", 7057)..L_PAREN..RARE..R_PAREN, 10008 },
	},
	CL_Uldaman = {
		ZoneName = { BZ["Uldaman"] },
		Location = { BZ["Badlands"] },
		DungeonID = 21,
		LevelRange = "38-53",
		PlayerLimit = { 5 },
		Acronym = L["Ulda"],
		WorldMapID = 70,
		ActivityID = { 2, 807 },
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
	CL_ZulGurub = {
		ZoneName = { BZ["Zul'Gurub"] },
		Location = { BZ["Stranglethorn Vale"] },
		Acronym = L["ZG"],
		DungeonID = 41,
		WorldMapID = 309,
		LevelRange = "56-60",
		PlayerLimit = { 20 },
		ActivityID = { 114, 836 },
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
	CL_Naxxramas = {
		ZoneName = { BZ["Naxxramas"], 3456 },
		Location = { BZ["Eastern Plaguelands"], 139 },
		LevelRange = "60+",
		DungeonID = 159, -- not accurate for Vanilla, but filling it in so that it adds a difficulty color
		WorldMapID = 533,
		PlayerLimit = { 40 },
		ActivityID = { 114, 841 },
		Module = "Atlas_ClassicWoW",
		{ BLUE.."A) "..ENTRANCE },
		{ BLUE..INDENT..getCreatureName("Archmage Tarsis Kir-Moldir", 16381), 16381 },
		{ BLUE..INDENT..getCreatureName("Mr. Bigglesworth", 16998)..L_PAREN..WANDERS..R_PAREN, 16998 },
		{ WHIT..L["Abomination Wing"] },
		{ WHIT..INDENT.."1) "..getCreatureName("Patchwerk", 16028), 16028 },
		{ WHIT..INDENT.."2) "..getCreatureName("Grobbulus", 15931), 15931 },
		{ WHIT..INDENT.."3) "..getCreatureName("Gluth", 15932), 15932 },
		{ WHIT..INDENT.."4) "..getCreatureName("Thaddius", 15928), 15928 },
		{ ORNG..L["Spider Wing"] },
		{ ORNG..INDENT.."1) "..getCreatureName("Anub'Rekhan", 15956), 15956 },
		{ ORNG..INDENT.."2) "..getCreatureName("Grand Widow Faerlina", 15953), 15953 },
		{ ORNG..INDENT.."3) "..getCreatureName("Maexxna", 15952), 15952 },
		{ _RED..L["Deathknight Wing"] },
		{ _RED..INDENT.."1) "..getCreatureName("Instructor Razuvious", 16061), 16061 },
		{ _RED..INDENT.."2) "..getCreatureName("Gothik the Harvester", 16060), 16060 },
		{ _RED..INDENT.."3) "..L["The Four Horsemen"]  },
		{ _RED..INDENT..INDENT..getCreatureName("Thane Korth'azz", 16064), 16064 },
		{ _RED..INDENT..INDENT..getCreatureName("Lady Blaumeux", 16065), 16065 },
		{ _RED..INDENT..INDENT..getCreatureName("Highlord Mograine <The Ashbringer>", 16062), 16062 },
		{ _RED..INDENT..INDENT..getCreatureName("Sir Zeliek", 16063), 16063 },
		{ _RED..INDENT..INDENT..L["Four Horsemen Chest"], 181366 },
		{ PURP..L["Plague Wing"] },
		{ PURP..INDENT.."1) "..getCreatureName("Noth the Plaguebringer", 15954), 15954 },
		{ PURP..INDENT.."2) "..getCreatureName("Heigan the Unclean", 15936), 15936 },
		{ PURP..INDENT.."3) "..getCreatureName("Loatheb", 16011), 16011 },
		{ GREN..L["Frostwyrm Lair"] },
		{ GREN..INDENT.."1) "..getCreatureName("Sapphiron", 15989), 15989 },
		{ GREN..INDENT.."2) "..getCreatureName("Kel'Thuzad", 15990), 15990 },
	},

--************************************************
-- Kalimdor Instances (Classic)
--************************************************
	CL_BlackfathomDeepsEnt = {
		ZoneName = { BZ["Blackfathom Deeps"]..L_PAREN..ENTRANCE..R_PAREN },
		Location = { BZ["Ashenvale"] },
		DungeonID = 9,
		LevelRange = "20-34",
		PlayerLimit = { isSoD and 10 or 5 },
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
		LevelRange = "20-34",
		PlayerLimit = { 5 },
		Acronym = L["BFD"],
		WorldMapID = 48,
		ActivityID = { 2, 801 },
		ActivityIDSoD = { 114, 1604 }, -- SoD Raid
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
		LevelRange = "20-34",
		PlayerLimit = { isSoD and 10 or 5 },
		Acronym = L["BFD"],
		WorldMapID = 48,
		ActivityID = { 2, 801 },
		ActivityIDSoD = { 114, 1604 }, -- SoD Raid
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
		LevelRange = "20-34",
		PlayerLimit = { isSoD and 10 or 5 },
		Acronym = L["BFD"],
		WorldMapID = 48,
		ActivityID = { 2, 801 },
		ActivityIDSoD = { 114, 1604 }, -- SoD Raid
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
		LevelRange = "54-60",
		PlayerLimit = { 5 },
		Acronym = L["DM"],
		WorldMapID = 429,
		DungeonLevel = 6,
		JournalInstanceID = 230,
		ActivityID = { 2, 813 },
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
		ActivityID = { 2, 815 },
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
		ActivityID = { 2, 814 },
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
		LevelRange = "40-58",
		PlayerLimit = { 5 },
		Acronym = L["Mara"],
		WorldMapID = 280,
		Module = "Atlas_ClassicWoW",
		NextMap = "CL_Maraudon",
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
	CL_Maraudon = {
		ZoneName = { BZ["Maraudon"] },
		Location = { BZ["Desolace"] },
		DungeonID = 25,
		LevelRange = "40-58",
		PlayerLimit = { 5 },
		Acronym = L["Mara"],
		WorldMapID = 349,
		ActivityID = { 2, 809 },
		Module = "Atlas_ClassicWoW",
		PrevMap = "CL_MaraudonEnt",
		{ BLUE.." A) "..ENTRANCE..L_PAREN..ALC["Orange"]..R_PAREN, 10001 },
		{ BLUE.." B) "..ENTRANCE..L_PAREN..ALC["Purple"]..R_PAREN, 10002 },
		{ BLUE.." C) "..ENTRANCE..L_PAREN..ALC["Portal"]..R_PAREN, 10003 },
		{ WHIT.." 1) "..getCreatureName("Veng (The Fifth Khan)", 13738), 10004 },
		{ WHIT.." 2) "..getCreatureName("Noxxion", 13282), 10005 }, -- 422
		{ WHIT.." 3) "..getCreatureName("Razorlash", 12258), 10006 }, -- 423
		{ WHIT.." 4) "..getCreatureName("Maraudos (The Fourth Khan)", 13739), 10007 },
		{ WHIT.." 5) "..getCreatureName("Lord Vyletongue", 12236), 10008 }, -- 424
		{ WHIT.." 6) "..getCreatureName("Meshlok the Harvester", 12237)..L_PAREN..RARE..COMMA..WANDERS..R_PAREN, 10009 },
		{ WHIT.." 7) "..getCreatureName("Celebras the Cursed", 12225), 10010 }, -- 425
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
		ActivityID = { 114, 838 },
		Module = "Atlas_ClassicWoW",
		{ ORNG..ALC["Attunement Required"] },
		{ ORNG..ALC["Key"]..COLON..L["Drakefire Amulet"] },
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..L["Onyxian Warders"], 10002 },
		{ WHIT.." 2) "..L["Whelp Eggs"], 10003 },
		{ WHIT.." 3) "..getCreatureName("Onyxia", 10184), 10184 }, -- 1084
	},
	CL_TheRuinsofAhnQiraj = {
		ZoneName = { BZ["Ahn'Qiraj"]..COLON..BZ["Ruins of Ahn'Qiraj"] },
		Location = { BZ["Silithus"] },
		DungeonID = 160,
		Acronym = L["AQ20"],
		LevelRange = "60",
		PlayerLimit = { isSoD and 15 or 20 },
		WorldMapID = 247,
		JournalInstanceID = 743,
		ActivityID = { 114, 842 },
		Module = "Atlas_ClassicWoW",
		{ ORNG..REPUTATION..COLON..getFactionName("Cenarion Circle", 609) },
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Kurinnaxx", 15348), 1537 },
		{ GREN..INDENT..getCreatureName("Lieutenant General Andorov", 15471) },
		{ GREN..INDENT..L["Four Kaldorei Elites"] },
		{ WHIT.." 2) "..getCreatureName("General Rajaxx", 15341), 1538 },
		{ WHIT..INDENT..getCreatureName("Captain Qeez", 15391) },
		{ WHIT..INDENT..getCreatureName("Captain Tuubid", 15392) },
		{ WHIT..INDENT..getCreatureName("Captain Drenn", 15389) },
		{ WHIT..INDENT..getCreatureName("Captain Xurrem", 15390) },
		{ WHIT..INDENT..getCreatureName("Major Yeggeth", 15386) },
		{ WHIT..INDENT..getCreatureName("Major Pakkon", 15388) },
		{ WHIT..INDENT..getCreatureName("Colonel Zerran", 15385) },
		{ WHIT.." 3) "..getCreatureName("Moam", 15340)..L_PAREN..OPTIONAL..R_PAREN, 1539 },
		{ WHIT.." 4) "..getCreatureName("Buru the Gorger", 15370)..L_PAREN..OPTIONAL..R_PAREN, 1540 },
		{ WHIT.." 5) "..getCreatureName("Ayamiss the Hunter", 15369)..L_PAREN..OPTIONAL..R_PAREN, 1541 },
		{ WHIT.." 6) "..getCreatureName("Ossirian the Unscarred", 15339), 1542 },
		{ GREN.." 1') "..L["Safe Room"], 10008 },
	},
	CL_TheTempleofAhnQiraj = {
		ZoneName = { BZ["Ahn'Qiraj"]..COLON..BZ["Temple of Ahn'Qiraj"] },
		Location = { BZ["Silithus"] },
		DungeonID = 161,
		Acronym = L["AQ40"],
		LevelRange = "60",
		PlayerLimit = { isSoD and 25 or 40 },
		WorldMapID = 319,
		JournalInstanceID = 744,
		ActivityID = { 114, 843 },
		Module = "Atlas_ClassicWoW",
		{ ORNG..REPUTATION..COLON..getFactionName("Brood of Nozdormu", 910) },
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ BLUE.." B-D) "..CONNECTION, 10002 },
		{ WHIT.." 1) "..getCreatureName("The Prophet Skeram", 15263)..L_PAREN..ALC["Outside"]..R_PAREN, 1543 },
		{ WHIT.." 2) "..L["The Bug Family"]..L_PAREN..OPTIONAL..R_PAREN, 10004 },
		{ WHIT..INDENT..getCreatureName("Vem", 15544) },
		{ WHIT..INDENT..getCreatureName("Lord Kri", 15511) },
		{ WHIT..INDENT..getCreatureName("Princess Yauj", 15543) },
		{ WHIT.." 3) "..getCreatureName("Battleguard Sartura", 15516), 1544 },
		{ WHIT.." 4) "..getCreatureName("Fankriss the Unyielding", 15510), 1545 },
		{ WHIT.." 5) "..getCreatureName("Viscidus", 15299)..L_PAREN..OPTIONAL..R_PAREN, 1548 },
		{ WHIT.." 6) "..getCreatureName("Princess Huhuran", 15509), 1546 },
		{ WHIT.." 7) "..L["The Twin Emperors"], 1549 },
		{ WHIT..INDENT..getCreatureName("Emperor Vek'lor", 15276) },
		{ WHIT..INDENT..getCreatureName("Emperor Vek'nilash", 15275) },
		{ GREN..INDENT..ALC["Teleporter destination"] },
		{ WHIT.." 8) "..getCreatureName("Ouro", 15517)..L_PAREN..OPTIONAL..R_PAREN, 1550 },
		{ WHIT.." 9) "..getCreatureName("C'Thun", 15727), 1551 },
		{ GREN.." 1') "..getCreatureName("Andorgos <Brood of Malygos>", 15502)..L_PAREN..ALC["Teleporter"]..R_PAREN, 10012 },
		{ GREN..INDENT..getCreatureName("Vethsera <Brood of Ysera>", 15504) },
		{ GREN..INDENT..getCreatureName("Kandrostrasz <Brood of Alexstrasza>", 15503) },
		{ GREN.." 2') "..getCreatureName("Arygos", 15380), 10013 },
		{ GREN..INDENT..getCreatureName("Caelestrasz", 15379) },
		{ GREN..INDENT..getCreatureName("Merithra of the Dream", 15378) },
		{ GREN..INDENT..ALC["Teleporter destination"] },
	},
	CL_RagefireChasm = {
		ZoneName = { BZ["Ragefire Chasm"] },
		Location = { BZ["Orgrimmar"] },
		DungeonID = 3,
		LevelRange = "13-22",
		PlayerLimit = { 5 },
		Acronym = L["RFC"],
		WorldMapID = 389,
		ActivityID = { 2, 798 },
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Oggleflint", 11517) }, -- 2732
		{ WHIT.." 2) "..getCreatureName("Taragaman the Hungerer", 11520) }, -- 2733
		{ WHIT.." 3) "..getCreatureName("Jergosh the Invoker", 11518) }, -- 2734
		{ WHIT.." 4) "..getCreatureName("Bazzalan", 11519) }, -- 2735
	},
	CL_RazorfenDowns = {
		ZoneName = { BZ["Razorfen Downs"] },
		Location = { BZ["The Barrens"] },
		DungeonID = 19,
		LevelRange = "33-47",
		PlayerLimit = { 5 },
		Acronym = L["RFD"],
		WorldMapID = 129,
		ActivityID = { 2, 806 },
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Tuten'kash", 7355) }, -- 2780
		{ WHIT.." 2) "..getCreatureName("Henry Stern", 8696) },
		{ WHIT..INDENT..getCreatureName("Belnistrasz", 8516) },
		{ WHIT.." 3) "..getCreatureName("Mordresh Fire Eye", 7357) }, -- 2782
		{ WHIT.." 4) "..getCreatureName("Glutton", 8567) }, -- 2784
		{ WHIT.." 5) "..getCreatureName("Ragglesnout", 7354)..L_PAREN..RARE..COMMA..VARIES..R_PAREN }, -- 2783
		{ WHIT.." 6) "..getCreatureName("Amnennar the Coldbringer", 7358) }, -- 2785
		{ WHIT.." 7) "..getCreatureName("Plaguemaw the Rotting", 7356) }, -- 2781
	},
	CL_RazorfenKraul = {
		ZoneName = { BZ["Razorfen Kraul"] },
		Location = { BZ["The Barrens"] },
		DungeonID = 15,
		LevelRange = "24-40",
		PlayerLimit = { 5 },
		Acronym = L["RFK"],
		WorldMapID = 47,
		ActivityID = { 2, 804 },
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Roogug", 6168) }, -- 2773
		{ WHIT.." 2) "..getCreatureName("Aggem Thorncurse", 4424) }, -- 2774
		{ WHIT.." 3) "..getCreatureName("Death Speaker Jargba", 4428) }, -- 2775
		{ WHIT.." 4) "..getCreatureName("Overlord Ramtusk", 4420) }, -- 2776
		{ WHIT.." 5) "..getCreatureName("Agathelos the Raging", 4422) }, -- 2777
		{ WHIT.." 6) "..getCreatureName("Blind Hunter", 4425)..L_PAREN..RARE..R_PAREN },
		{ WHIT.." 7) "..getCreatureName("Charlga Razorflank", 4421) }, -- 2778
		{ WHIT.." 8) "..getCreatureName("Willix the Importer", 4508) },
		{ WHIT..INDENT..getCreatureName("Heralath Fallowbrook", 4510) },
		{ WHIT.." 9) "..getCreatureName("Earthcaller Halmgar", 4842)..L_PAREN..RARE..R_PAREN },
	},
	CL_WailingCavernsEnt = {
		ZoneName = { BZ["Wailing Caverns"]..L_PAREN..ENTRANCE..R_PAREN },
		Location = { BZ["The Barrens"] },
		DungeonID = 1,
		LevelRange = "17-27",
		PlayerLimit = { 5 },
		Acronym = L["WC"],
		WorldMapID = 43,
		Module = "Atlas_ClassicWoW",
		NextMap = "CL_WailingCaverns",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ BLUE.." B) "..BZ["Wailing Caverns"], 10002 },
		{ WHIT.." 1) "..getCreatureName("Mad Magglish", 3655)..L_PAREN..VARIES..R_PAREN, 10003 },
		{ WHIT.." 2) "..getCreatureName("Trigore the Lasher", 3652)..L_PAREN..RARE..R_PAREN, 10004 },
		{ WHIT.." 3) "..getCreatureName("Boahn", 3672)..L_PAREN..RARE..R_PAREN, 10005 },
	},
	CL_WailingCaverns = {
		ZoneName = { BZ["Wailing Caverns"] },
		Location = { BZ["The Barrens"] },
		DungeonID = 1,
		LevelRange = "15-28",
		PlayerLimit = { 5 },
		Acronym = L["WC"],
		WorldMapID = 43,
		ActivityID = { 2, 796 },
		Module = "Atlas_ClassicWoW",
		PrevMap = "CL_WailingCavernsEnt",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Disciple of Naralex", 3678), 10002 },
		{ WHIT.." 2) "..getCreatureName("Lord Cobrahn", 3669), 10003 }, -- 586
		{ WHIT.." 3) "..getCreatureName("Lady Anacondra", 3671), 10004 }, -- 585
		{ WHIT.." 4) "..getCreatureName("Kresh", 3653)..L_PAREN..VARIES..R_PAREN, 10005 }, -- 587
		{ WHIT.." 5) "..getCreatureName("Lord Pythas", 3670), 10006 }, -- 588
		{ WHIT.." 6) "..getCreatureName("Skum", 3674), 10007 }, -- 589
		{ WHIT.." 7) "..getCreatureName("Lord Serpentis", 3673)..L_PAREN..UPPER..R_PAREN, 10008 }, -- 590
		{ WHIT.." 8) "..getCreatureName("Verdan the Everliving", 5775)..L_PAREN..UPPER..R_PAREN, 10009 }, -- 591
		{ WHIT.." 9) "..getCreatureName("Mutanus the Devourer", 3654), 10010 }, -- 592
		{ WHIT..INDENT..getCreatureName("Naralex", 3679) },
		{ WHIT.."10) "..getCreatureName("Deviate Faerie Dragon", 5912)..L_PAREN..RARE..COMMA..VARIES..R_PAREN, 10011 },
	},
	CL_ZulFarrak = {
		ZoneName = { BZ["Zul'Farrak"] },
		Location = { BZ["Tanaris"] },
		DungeonID = 23,
		LevelRange = "43-54",
		PlayerLimit = { 5 },
		Acronym = L["ZF"],
		WorldMapID = 209,
		ActivityID = { 2, 808 },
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
--************************************************
-- Season of Discovery
--************************************************
	CL_DemonFallCanyon = {
		ZoneName = { BZ["Demon Fall Canyon"] },
		Location = { BZ["Ashenvale"] },
		LevelRange = "55-60",
		PlayerLimit = { 5 },
		ActivityID = { 2, 1607 },
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE,							 10001 },
		{ BLUE.." B) "..CONNECTION,						   10002 },
		{ WHIT.." 1) "..getCreatureName("Grimroot", 226923), 226923 },
		{ WHIT.." 2) "..getCreatureName("The Destructor's Wraith", 228022), 228022 },
		{ WHIT.." 3) "..getCreatureName("Zilbagob", 226922), 226922 },
		{ WHIT.." 4) "..getCreatureName("Azgaloth", 232632), 232632 },
		{ WHIT.." 5) "..getCreatureName("Pyranis", 227140), 227140 },
		{ WHIT.." 6) "..getCreatureName("Diathorus the Seeker", 227019), 227019 },
		{ WHIT.." 7) "..getCreatureName("Hellscream's Phantom", 227028), 227028 },
	},
	CL_KarazhanCrypts = {
		ZoneName = { BZ["Karazhan Crypts"] },
		Location = { BZ["Deadwind Pass"] },
		LevelRange = "60",
		PlayerLimit = { 5 },
		ActivityID = { 2, 1693 },
		Module = "Atlas_ClassicWoW",
		{ WHIT.." 1) "..getCreatureName("The Warden", 238560), 238560 },
		{ WHIT.." 2) "..L["The Failed Apprentice"] },
		{ WHIT..INDENT..getCreatureName("Kaigy Maryla", 238233), 238233 },
		{ WHIT..INDENT..getCreatureName("Sairuh Maryla", 238213), 238213 },
		{ WHIT..INDENT..getCreatureName("Barian Maryla", 238234), 238234 },
		{ WHIT.." 3) "..L["The Opera Event"] },
		{ WHIT..INDENT..getCreatureName("The Gravekeeper", 238511), 238511 },
		{ WHIT..INDENT..getCreatureName("Edgar", 238477), 238477 },
		{ WHIT..INDENT..getCreatureName("Trizivast", 238428), 238428 },
		{ WHIT..INDENT..getCreatureName("Hans", 238422)..SLASH..getCreatureName("Greta", 238423), 20001 },
		{ WHIT..INDENT..getCreatureName("Gold Rustboot", 238419), 238419 },
		{ WHIT..INDENT..getCreatureName("Beengis", 238417), 238417 },
		{ WHIT..INDENT..getCreatureName("Geenkle", 238418), 238418 },
		{ WHIT..INDENT..getCreatureName("Jank", 238418), 238418 },
		{ WHIT..INDENT..getCreatureName("Weeshald Rustboot", 238420), 238420 },
		{ WHIT..INDENT..getCreatureName("Fimick Buzzkettle", 238421), 238421 },
--		{ WHIT..INDENT..getCreatureName("Goblin Gang", 238476), 238476 },
		{ WHIT.." 4) "..getCreatureName("Harbinger of Sin", 237964), 237964 },
		{ WHIT.." 5) "..getCreatureName("Creeping Malison", 238024), 238024 },
		{ WHIT.." 6) "..getCreatureName("Kharon", 237439)..L_PAREN..SUMMON..R_PAREN },
		{ WHIT.." 7) "..getCreatureName("Unk'omon", 238678)..L_PAREN..SUMMON..R_PAREN },
		{ WHIT.." 8) "..getCreatureName("Dark Rider", 238055)..L_PAREN..SUMMON..R_PAREN },
	},
	CL_StormCliffs = {
		ZoneName = { BZ["Storm Cliffs"] },
		Location = { BZ["Azshara"] },
		LevelRange = "60",
		PlayerLimit = { 40 },
		ActivityID = { 114, 1608 },
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Azuregos", 6109)..L_PAREN..VARIES..R_PAREN, 10002 },
	},
	CL_TaintedScar = {
		ZoneName = { BZ["The Tainted Scar"] },
		Location = { BZ["Blasted Lands"] },
		LevelRange = "60",
		PlayerLimit = { 40 },
		ActivityID = { 114, 1609 },
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Dreadlord", 8716)..SLASH..
			getCreatureName("Doomguard Commander", 12396)..SLASH..
			getCreatureName("Felguard Elite", 8717), 10002 },
		{ WHIT.." 2) "..getCreatureName("Lord Kazzak", 230302), 10003 },
	},
	CL_CrystalVale = {
		ZoneName = { BZ["The Crystal Vale"] },
		Location = { BZ["Silithus"] },
		LevelRange = "60",
		PlayerLimit = { 40 },
		ActivityID = { 114, 1611 },
		Module = "Atlas_ClassicWoW",
		{ BLUE.." A) "..ENTRANCE, 10001 },
		{ WHIT.." 1) "..getCreatureName("Prince Thunderaan", 231494), 10002 },
	},
	CL_NightmareGrove = {
		ZoneName = { BZ["Nightmare Grove"] },
		Location = { VARIES },
		LevelRange = "60",
		PlayerLimit = { 25 },
		ActivityID = { 114, 1610 },
		Module = "Atlas_ClassicWoW",
		{ WHIT.." 1) "..getCreatureName("Emeriss", 234880)..HYPHEN..BZ["Duskwood"], 10002 },
		{ WHIT.." 2) "..getCreatureName("Taerar", 235197)..HYPHEN..BZ["Ashenvale"], 10003 },
		{ WHIT.." 3) "..getCreatureName("Lethon", 235180)..HYPHEN..BZ["Feralas"], 10004 },
		{ WHIT.." 4) "..getCreatureName("Ysondre", 235232)..HYPHEN..BZ["Hinterlands"], 10005 },
	},
	CL_ScarletEnclave = {
		ZoneName = { BZ["Scarlet Enclave"] },
		Location = { BZ["Eastern Plaguelands"] },
		LevelRange = "60",
		PlayerLimit = { 40 },
		ActivityID = { 114, 1710 },
		Module = "Atlas_ClassicWoW",
		{ WHIT.." 1) "..getCreatureName("Balnazzar", 240811) },
		{ WHIT.." 2) "..getCreatureName("High Commander Beatrix", 240812) },
		{ WHIT..INDENT..getCreatureName("Cannon Mistress Lind", 242789) },
		{ WHIT..INDENT..getCreatureName("Cardinal Stiltz", 242224) },
		{ WHIT..INDENT..getCreatureName("Shield Warden Stein", 242308) },
		{ WHIT..INDENT..getCreatureName("Knight-Captain Fratley", 242790) },
		{ WHIT..INDENT..getCreatureName("Arcanist Hilda", 242792) },
		{ WHIT..INDENT..getCreatureName("Bowmaster Puck", 242788) },
		{ WHIT.." 3) "..getCreatureName("Solistrasza", 238954) },
		{ WHIT.." 4) "..getCreatureName("Mason The Echo", 241021) },
		{ WHIT.." 5) "..getCreatureName("Alexei The Beastlord", 240794) },
		{ WHIT..INDENT..getCreatureName("Sir Dornel", 241906) },
		{ WHIT.." 6) "..getCreatureName("Reborn Council", 240809) },
		{ WHIT..INDENT..getCreatureName("Herod", 240795) },
		{ WHIT..INDENT..getCreatureName("Doan", 240810) },
		{ WHIT..INDENT..getCreatureName("Vishas", 240809) },
		{ WHIT.." 7) "..getCreatureName("Lilian Voss", 243021) },
		{ WHIT..INDENT..getCreatureName("Putress", 243005) },
		{ WHIT.." 8) "..getCreatureName("Grand Crusader Caldoran", 241006) },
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
	CL_Uldaman = {
		{ "A", 10001, 423, 372 },
		{ "B", 10002, 127, 359 },
		{ "1", 10003, 357, 467 },
		{ "2", 10004, 308, 323 },
		{ "3", 10005, 311, 372 },
		{ "4", 10006, 179, 378 },
		{ "5", 10007, 113, 314 },
		{ "6", 10008, 270, 310 },
		{ "7", 10009, 264, 218 },
		{ "8", 10010, 93, 159 },
		{ "9", 10011, 67, 94 },
		{ "10", 10012, 213, 68 },
		{ "11", 10013, 193, 25 },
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
	--************************************************
	-- Kalimdor Instances (Classic)
	--************************************************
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
	CL_Maraudon = {
		{ "A", 10001, 341, 54 },
		{ "B", 10002, 406, 159 },
		{ "C", 10003, 161, 289 },
		{ "1", 10004, 278, 33 },
		{ "2", 10005, 248, 17 },
		{ "3", 10006, 169, 71 },
		{ "4", 10007, 305, 138 },
		{ "5", 10008, 257, 165 },
		{ "6", 10009, 203, 154 },
		{ "7", 10010, 145, 186 },
		{ "8", 10011, 249, 302 },
		{ "9", 10012, 299, 373 },
		{ "10", 10013, 210, 415 },
		{ "11", 10014, 153, 432 },
		{ "12", 10015, 309, 483 },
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
	CL_WailingCavernsEnt = {
		{ "A", 10001, 54, 411 },
		{ "B", 10002, 267, 346 },
		{ "1", 10003, 122, 366 },
		{ "1", 10003, 168, 292 },
		{ "1", 10003, 37, 219 },
		{ "2", 10004, 307, 240 },
		{ "3", 10005, 290, 316 },
	},
	CL_WailingCaverns = {
		{ "A", 10001, 224, 288 },
		{ "1", 10002, 234, 264 },
		{ "2", 10003, 84, 279 },
		{ "3", 10004, 200, 184 },
		{ "4", 10005, 230, 215 },
		{ "5", 10006, 427, 180 },
		{ "6", 10007, 462, 345 },
		{ "7", 10008, 311, 260 },
		{ "8", 10009, 285, 242 },
		{ "9", 10010, 164, 136 },
		{ "10", 10011, 314, 215 },
	},

--************************************************
-- Season of Discovery
--************************************************
	CL_DemonFallCanyon = {
		{ "A", 10001, 255, 200 }, -- blue
		{ "B", 10002, 42, 421 }, -- blue
		{ "1", 226923, 333, 348 }, -- white
		{ "2", 228022, 449, 315 }, -- white
		{ "3", 226922, 241, 315 }, -- white
		{ "4", 232632, 220, 339 }, -- white
		{ "7", 227028, 198, 357 }, -- white
	},
	CL_KarazhanCrypts = {},
	CL_StormCliffs = {
		{ "A", 10001, 74, 335 }, -- blue
		{ "1", 10002, 392, 356 }, -- white
		{ "1", 10002, 355, 276 }, -- white
		{ "1", 10002, 429, 251 }, -- white
		{ "1", 10002, 348, 428 }, -- white
		{ "1", 10002, 437, 409 }, -- white
	},
	CL_TaintedScar = {
		{ "A", 10001, 388, 157 }, -- blue
		{ "1", 10002, 342, 354 }, -- white
		{ "1", 10002, 193, 117 }, -- white
		{ "1", 10002, 264, 169 }, -- white
		{ "2", 10003, 221, 343 }, -- white
	},
	CL_CrystalVale = {
		{ "A", 10001, 140, 94 }, -- blue
		{ "1", 10002, 173, 150 }, -- white
	},
	CL_NightmareGrove = {
		{ "1", 10002, 131, 111 }, -- white
		{ "2", 10003, 152, 331 }, -- white
		{ "3", 10004, 409, 364 }, -- white
		{ "4", 10005, 404, 95 }, -- white
	},
	CL_ScarletEnclave = {},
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
	[BZ["Blackrock Mountain"]] =	"CL_BlackrockMountainEnt",
	[BZ["Blackrock Spire"]] =		"CL_BlackrockSpireLower",
	[BZ["Hall of Blackhand"]] =		"CL_BlackrockSpireLower",
	[BZ["Dire Maul"]] =				"CL_DireMaulNorth",
	[BZ["The Deadmines"]] = 		"CL_TheDeadmines",
	[BZ["The Wailing Caverns"]] = 	"CL_WailingCavernsEnt",
	[BZ["Sunken Temple"]] = 		"CL_TheSunkenTemple",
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
		["CL_TheStockade"] = {
			BZ["Stormwind Stockade"],
		},
	},
	-- Wailing Caverns
	[BZ["Wailing Caverns"]] = {
		-- Wailing Caverns, Entrance
		["CL_WailingCavernsEnt"] = {
			BZ["Cavern of Mists"],
		},
		-- Wailing Caverns
		["CL_WailingCaverns"] = {
			BZ["Screaming Gully"],
			BZ["Dreamer's Rock"],
			BZ["Pit of Fangs"],
			BZ["Crag of the Everliving"],
			BZ["Pit of Fangs"],
		},
	},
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
	[BZ["Burning Steppes"]] = 		"CL_BlackrockMountainEnt",
	[BZ["Searing Gorge"]] = 		"CL_BlackrockMountainEnt",
	[BZ["Ashenvale"]] = 			"CL_BlackfathomDeepsEnt",
	[BZ["Feralas"]] = 				"CL_DireMaulEnt",
	[BZ["Dun Morogh"]] = 			"CL_GnomereganEnt",
	[BZ["Desolace"]] = 				"CL_MaraudonEnt",
	[BZ["Orgrimmar"]] = 			"CL_RagefireChasm",
	[BZ["Thousand Needles"]] = 		"CL_RazorfenDowns",
	[BZ["Southern Barrens"]] = 		"CL_RazorfenKraul",
	[BZ["Silverpine Forest"]] = 	"CL_ShadowfangKeep",
	[BZ["Tirisfal Glades"]] = 		"CL_ScarletMonasteryEnt",
	[BZ["Western Plaguelands"]] = 	"CL_Scholomance",
	[BZ["Eastern Plaguelands"]] = 	"CL_Stratholme",
	[BZ["Westfall"]] = 				"CL_TheDeadminesEnt",
	[BZ["Stormwind City"]] = 		"CL_TheStockade",
	[BZ["Swamp of Sorrows"]] = 		"CL_TheSunkenTempleEnt",
	[BZ["Badlands"]] = 				"CL_UldamanEnt",
	[BZ["Northern Barrens"]] = 		"CL_WailingCavernsEnt",
	[BZ["Tanaris"]] = 				"CL_ZulFarrak",
	[BZ["Ahn'Qiraj: The Fallen Kingdom"]] = "CL_TheTempleofAhnQiraj",
	[BZ["Silithus"]] = 			"CL_TheTempleofAhnQiraj",
	[BZ["Dustwallow Marsh"]] = 		"CL_OnyxiasLair",
}

-- Yes, the following two tables are redundant, but they're both here in case there's ever more than one entrance map for an instance
-- Entrance maps to instance maps
db.EntToInstMatches = {
	["CL_BlackfathomDeepsEnt"] =	{"CL_BlackfathomDeepsA","CL_BlackfathomDeepsB","CL_BlackfathomDeepsC"},
	["CL_BlackrockMountainEnt"] =	{"CL_BlackrockDepths","CL_BlackwingLair","CL_BlackrockSpireLower","CL_BlackrockSpireUpper","CL_MoltenCore"},
	["CL_DireMaulEnt"] =			{"CL_DireMaulEast","CL_DireMaulNorth","CL_DireMaulWest"},
	["CL_GnomereganEnt"] =			{"CL_Gnomeregan"},
	["CL_MaraudonEnt"] =			{"CL_Maraudon"},
	["CL_ScarletMonasteryEnt"] = 	{"CL_SMArmory", "CL_SMCathedral", "CL_SMGraveyard", "CL_SMLibrary"},
	["CL_TheDeadminesEnt"] =		{"CL_TheDeadmines"},
	["CL_TheSunkenTempleEnt"] =		{"CL_TheSunkenTemple"},
	["CL_UldamanEnt"] =				{"CL_Uldaman"},
	["CL_WailingCavernsEnt"] =		{"CL_WailingCaverns"},
}

-- Instance maps to entrance maps
db.InstToEntMatches = {
	["CL_BlackfathomDeepsA"] =		{"CL_BlackfathomDeepsEnt"},
	["CL_BlackfathomDeepsB"] =		{"CL_BlackfathomDeepsEnt"},
	["CL_BlackfathomDeepsC"] =		{"CL_BlackfathomDeepsEnt"},
	["CL_BlackrockDepths"] =		{"CL_BlackrockMountainEnt"},
	["CL_BlackwingLair"] =			{"CL_BlackrockMountainEnt"},
	["CL_BlackrockSpireLower"] =	{"CL_BlackrockMountainEnt"},
	["CL_BlackrockSpireUpper"] =	{"CL_BlackrockMountainEnt"},
	["CL_MoltenCore"] =				{"CL_BlackrockMountainEnt"},
	["CL_DireMaulEast"] =			{"CL_DireMaulEnt"},
	["CL_DireMaulNorth"] =			{"CL_DireMaulEnt"},
	["CL_DireMaulWest"] =			{"CL_DireMaulEnt"},
	["CL_Gnomeregan"] =				{"CL_GnomereganEnt"},
	["CL_SMArmory"] =				{"CL_ScarletMonasteryEnt"},
	["CL_SMCathedral"] =			{"CL_ScarletMonasteryEnt"},
	["CL_SMGraveyard"] =			{"CL_ScarletMonasteryEnt"},
	["CL_SMLibrary"] =				{"CL_ScarletMonasteryEnt"},
	["CL_TheDeadmines"] =			{"CL_TheDeadminesEnt"},
	["CL_TheSunkenTemple"] =		{"CL_TheSunkenTempleEnt"},
	["CL_Uldaman"] =				{"CL_UldamanEnt"},
	["CL_WailingCaverns"] =			{"CL_WailingCavernsEnt"},
}

db.MapSeries = {
	["CL_BlackfathomDeepsA"] = 		{"CL_BlackfathomDeepsA","CL_BlackfathomDeepsB","CL_BlackfathomDeepsC"},
	["CL_BlackfathomDeepsB"] = 		{"CL_BlackfathomDeepsA","CL_BlackfathomDeepsB","CL_BlackfathomDeepsC"},
	["CL_BlackfathomDeepsC"] = 		{"CL_BlackfathomDeepsA","CL_BlackfathomDeepsB","CL_BlackfathomDeepsC"},
}

-- Links maps together that are part of the same instance
db.SubZoneAssoc = {
	["CL_DireMaulNorth"] =			BZ["Dire Maul"],
	["CL_DireMaulEast"] =			BZ["Dire Maul"],
	["CL_DireMaulWest"] =			BZ["Dire Maul"],
	["CL_DireMaulEnt"] =			BZ["Dire Maul"],
	["CL_BlackfathomDeepsA"] = 		BZ["Blackfathom Deeps"],
	["CL_BlackfathomDeepsB"] = 		BZ["Blackfathom Deeps"],
	["CL_BlackfathomDeepsC"] = 		BZ["Blackfathom Deeps"],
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
			"CL_TheDeadmines",
			"CL_TheDeadminesEnt",
			"CL_Gnomeregan",	
			"CL_GnomereganEnt",
			"CL_BlackrockSpireLower",
			"CL_BlackrockSpireUpper",
			"CL_MoltenCore",	
			"CL_ShadowfangKeep",
			"CL_Stratholme",	
			"CL_TheStockade",	
			"CL_TheSunkenTemple",
			"CL_TheSunkenTempleEnt",
			"CL_Uldaman",	
			"CL_UldamanEnt",	
			"CL_Scholomance",	
			"CL_ScarletMonasteryEnt",
			"CL_SMArmory",	
			"CL_SMCathedral",	
			"CL_SMGraveyard",	
			"CL_SMLibrary",	
			"CL_ZulGurub",
			"CL_Naxxramas",
		},
		[ATLAS_DDL_CONTINENT_KALIMDOR] = {
			"CL_BlackfathomDeepsA",
			"CL_BlackfathomDeepsB",
			"CL_BlackfathomDeepsC",
			"CL_BlackfathomDeepsEnt",
			"CL_DireMaulEast",	
			"CL_DireMaulEnt",	
			"CL_DireMaulNorth",
			"CL_DireMaulWest",	
			"CL_Maraudon",	
			"CL_MaraudonEnt",	
			"CL_OnyxiasLair",
			"CL_RagefireChasm",
			"CL_RazorfenDowns",
			"CL_RazorfenKraul",
			"CL_TheTempleofAhnQiraj",
			"CL_TheRuinsofAhnQiraj",
			"CL_WailingCaverns",
			"CL_WailingCavernsEnt",
			"CL_ZulFarrak",	
		},
	},
	[ATLAS_DDL_EXPANSION] = {
		[ATLAS_DDL_EXPANSION_OLD] = {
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
			"CL_Gnomeregan",
			"CL_GnomereganEnt",
			"CL_BlackrockSpireLower",
			"CL_BlackrockSpireUpper",
			"CL_Maraudon",
			"CL_MaraudonEnt",
			"CL_MoltenCore",
			"CL_OnyxiasLair",
			"CL_TheDeadmines",
			"CL_TheDeadminesEnt",
			"CL_RagefireChasm",
			"CL_RazorfenDowns",
			"CL_RazorfenKraul",
			"CL_Scholomance",
			"CL_ShadowfangKeep",
			"CL_ScarletMonasteryEnt",
			"CL_SMArmory",	
			"CL_SMCathedral",	
			"CL_SMGraveyard",	
			"CL_SMLibrary",	
			"CL_Stratholme",	
			"CL_TheStockade",
			"CL_TheSunkenTemple",
			"CL_TheSunkenTempleEnt",
			"CL_TheTempleofAhnQiraj",
			"CL_TheRuinsofAhnQiraj",
			"CL_Uldaman",
			"CL_UldamanEnt",
			"CL_WailingCaverns",
			"CL_WailingCavernsEnt",
			"CL_ZulFarrak",
			"CL_ZulGurub",
			"CL_Naxxramas",
		},
	},
	[ATLAS_DDL_LEVEL] = {
		[ATLAS_DDL_LEVEL_10TO20] = {
			"CL_RagefireChasm",
			"CL_TheDeadmines",
			"CL_TheDeadminesEnt",
			"CL_WailingCaverns",
			"CL_WailingCavernsEnt",
		},
		[ATLAS_DDL_LEVEL_20TO40] = {
			"CL_BlackfathomDeepsA",
			"CL_BlackfathomDeepsB",
			"CL_BlackfathomDeepsC",
			"CL_BlackfathomDeepsEnt",
			"CL_Gnomeregan",	
			"CL_GnomereganEnt",
			"CL_RagefireChasm",
			"CL_ShadowfangKeep",
			"CL_TheDeadmines",
			"CL_TheDeadminesEnt",
			"CL_TheStockade",	
			"CL_WailingCaverns",
			"CL_WailingCavernsEnt",
			"CL_RazorfenDowns",
			"CL_RazorfenKraul",
			"CL_ScarletMonasteryEnt",
			"CL_SMArmory",	
			"CL_SMCathedral",	
			"CL_SMGraveyard",	
			"CL_SMLibrary",	
		},
		[ATLAS_DDL_LEVEL_40TO60] = {
			"CL_RazorfenDowns",
			"CL_RazorfenKraul",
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
			"CL_Maraudon",	
			"CL_MaraudonEnt",	
			"CL_Scholomance",	
			"CL_Stratholme",	
			"CL_TheSunkenTemple",
			"CL_TheSunkenTempleEnt",
			"CL_Uldaman",	
			"CL_UldamanEnt",	
			"CL_ZulFarrak",	
		},
		[ATLAS_DDL_LEVEL_60TO70] = {
			"CL_BlackwingLair",
			"CL_MoltenCore",	
			"CL_OnyxiasLair",
			"CL_TheRuinsofAhnQiraj",
			"CL_TheTempleofAhnQiraj",
			"CL_ZulGurub",
			"CL_Naxxramas",
		},
	},
	[ATLAS_DDL_PARTYSIZE] = {
		[ATLAS_DDL_PARTYSIZE_5] = {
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
			"CL_Gnomeregan",	
			"CL_GnomereganEnt",
			"CL_Maraudon",	
			"CL_MaraudonEnt",	
			"CL_RagefireChasm",
			"CL_RazorfenDowns",
			"CL_RazorfenKraul",
			"CL_SMArmory",	
			"CL_SMCathedral",	
			"CL_SMGraveyard",	
			"CL_SMLibrary",	
			"CL_ScarletMonasteryEnt",
			"CL_Scholomance",	
			"CL_ShadowfangKeep",
			"CL_TheStockade",	
			"CL_Stratholme",	
			"CL_TheSunkenTemple",
			"CL_TheSunkenTempleEnt",
			"CL_Uldaman",	
			"CL_UldamanEnt",	
			"CL_WailingCaverns",
			"CL_WailingCavernsEnt",
			"CL_ZulFarrak",	
		},
		[ATLAS_DDL_PARTYSIZE_20TO40] = {
			"CL_BlackrockMountainEnt",
			"CL_BlackwingLair",
			"CL_MoltenCore",	
			"CL_OnyxiasLair",
			"CL_TheTempleofAhnQiraj",
			"CL_TheRuinsofAhnQiraj",
			"CL_ZulGurub",
			"CL_Naxxramas",
		},
	},
	[ATLAS_DDL_TYPE] = {
		[ATLAS_DDL_TYPE_INSTANCE] = {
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
			"CL_Gnomeregan",	
			"CL_Maraudon",	
			"CL_OnyxiasLair",
			"CL_MoltenCore",	
			"CL_RagefireChasm",
			"CL_RazorfenDowns",
			"CL_RazorfenKraul",
			"CL_SMArmory",	
			"CL_SMCathedral",	
			"CL_SMGraveyard",	
			"CL_SMLibrary",	
			"CL_Scholomance",	
			"CL_ShadowfangKeep",
			"CL_Stratholme",	
			"CL_TheStockade",	
			"CL_TheSunkenTemple",
			"CL_Uldaman",	
			"CL_WailingCaverns",
			"CL_ZulFarrak",	
			"CL_ZulGurub",
			"CL_TheTempleofAhnQiraj",
			"CL_TheRuinsofAhnQiraj",
			"CL_Naxxramas",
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
			"CL_WailingCavernsEnt",
		},
	},
}

-- Season of Discovery instances
if (isSoD) then
	-- Add Gnomeregan and BlackfathomDeeps to party size of 10
	db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_10] = {};
	tinsert(db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_10], "CL_GnomereganEnt");
	tinsert(db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_10], "CL_Gnomeregan");
	tinsert(db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_10], "CL_BlackfathomDeepsEnt");
	tinsert(db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_10], "CL_BlackfathomDeepsA");
	tinsert(db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_10], "CL_BlackfathomDeepsB");
	tinsert(db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_10], "CL_BlackfathomDeepsC");

	-- Add Sunken Temple to party size of 20
	tinsert(db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_20TO40], "CL_TheSunkenTempleEnt");
	tinsert(db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_20TO40], "CL_TheSunkenTemple");

	-- Redefine party size of 5 without the instances above
	db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_5] = {
		"CL_BlackrockMountainEnt",
		"CL_BlackrockDepths",
		"CL_BlackrockSpireLower",
		"CL_BlackrockSpireUpper",
		"CL_TheDeadmines",
		"CL_TheDeadminesEnt",
		"CL_DireMaulEast",
		"CL_DireMaulEnt",
		"CL_DireMaulNorth",
		"CL_DireMaulWest",
		"CL_Maraudon",
		"CL_MaraudonEnt",
		"CL_RagefireChasm",
		"CL_RazorfenDowns",
		"CL_RazorfenKraul",
		"CL_SMArmory",
		"CL_SMCathedral",
		"CL_SMGraveyard",
		"CL_SMLibrary",
		"CL_ScarletMonasteryEnt",
		"CL_Scholomance",
		"CL_ShadowfangKeep",
		"CL_TheStockade",
		"CL_Stratholme",
		"CL_Uldaman",
		"CL_UldamanEnt",
		"CL_WailingCaverns",
		"CL_WailingCavernsEnt",
		"CL_ZulFarrak",
	};

	-- Add new instances to the appropriate places
	tinsert(db.DropDownLayouts[ATLAS_DDL_CONTINENT][ATLAS_DDL_CONTINENT_KALIMDOR], "CL_DemonFallCanyon");
	tinsert(db.DropDownLayouts[ATLAS_DDL_EXPANSION][ATLAS_DDL_EXPANSION_OLD], "CL_DemonFallCanyon");
	tinsert(db.DropDownLayouts[ATLAS_DDL_LEVEL][ATLAS_DDL_LEVEL_40TO60], "CL_DemonFallCanyon");
	tinsert(db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_5], "CL_DemonFallCanyon");
	tinsert(db.DropDownLayouts[ATLAS_DDL_TYPE][ATLAS_DDL_TYPE_INSTANCE], "CL_DemonFallCanyon");

	tinsert(db.DropDownLayouts[ATLAS_DDL_CONTINENT][ATLAS_DDL_CONTINENT_EASTERN], "CL_KarazhanCrypts");
	tinsert(db.DropDownLayouts[ATLAS_DDL_EXPANSION][ATLAS_DDL_EXPANSION_OLD], "CL_KarazhanCrypts");
	tinsert(db.DropDownLayouts[ATLAS_DDL_LEVEL][ATLAS_DDL_LEVEL_40TO60], "CL_KarazhanCrypts");
	tinsert(db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_5], "CL_KarazhanCrypts");
	tinsert(db.DropDownLayouts[ATLAS_DDL_TYPE][ATLAS_DDL_TYPE_INSTANCE], "CL_KarazhanCrypts");

	tinsert(db.DropDownLayouts[ATLAS_DDL_CONTINENT][ATLAS_DDL_CONTINENT_KALIMDOR], "CL_StormCliffs");
	tinsert(db.DropDownLayouts[ATLAS_DDL_EXPANSION][ATLAS_DDL_EXPANSION_OLD], "CL_StormCliffs");
	tinsert(db.DropDownLayouts[ATLAS_DDL_LEVEL][ATLAS_DDL_LEVEL_60TO70], "CL_StormCliffs");
	tinsert(db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_20TO40], "CL_StormCliffs");
	tinsert(db.DropDownLayouts[ATLAS_DDL_TYPE][ATLAS_DDL_TYPE_INSTANCE], "CL_StormCliffs");

	tinsert(db.DropDownLayouts[ATLAS_DDL_CONTINENT][ATLAS_DDL_CONTINENT_EASTERN], "CL_TaintedScar");
	tinsert(db.DropDownLayouts[ATLAS_DDL_EXPANSION][ATLAS_DDL_EXPANSION_OLD], "CL_TaintedScar");
	tinsert(db.DropDownLayouts[ATLAS_DDL_LEVEL][ATLAS_DDL_LEVEL_60TO70], "CL_TaintedScar");
	tinsert(db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_20TO40], "CL_TaintedScar");
	tinsert(db.DropDownLayouts[ATLAS_DDL_TYPE][ATLAS_DDL_TYPE_INSTANCE], "CL_TaintedScar");

	tinsert(db.DropDownLayouts[ATLAS_DDL_CONTINENT][ATLAS_DDL_CONTINENT_KALIMDOR], "CL_CrystalVale");
	tinsert(db.DropDownLayouts[ATLAS_DDL_EXPANSION][ATLAS_DDL_EXPANSION_OLD], "CL_CrystalVale");
	tinsert(db.DropDownLayouts[ATLAS_DDL_LEVEL][ATLAS_DDL_LEVEL_60TO70], "CL_CrystalVale");
	tinsert(db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_20TO40], "CL_CrystalVale");
	tinsert(db.DropDownLayouts[ATLAS_DDL_TYPE][ATLAS_DDL_TYPE_INSTANCE], "CL_CrystalVale");

	-- Nightmare Grove is on both continents, so it gets added to both lists
	tinsert(db.DropDownLayouts[ATLAS_DDL_CONTINENT][ATLAS_DDL_CONTINENT_KALIMDOR], "CL_NightmareGrove");
	tinsert(db.DropDownLayouts[ATLAS_DDL_CONTINENT][ATLAS_DDL_CONTINENT_EASTERN], "CL_NightmareGrove");
	tinsert(db.DropDownLayouts[ATLAS_DDL_EXPANSION][ATLAS_DDL_EXPANSION_OLD], "CL_NightmareGrove");
	tinsert(db.DropDownLayouts[ATLAS_DDL_LEVEL][ATLAS_DDL_LEVEL_60TO70], "CL_NightmareGrove");
	tinsert(db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_20TO40], "CL_NightmareGrove");
	tinsert(db.DropDownLayouts[ATLAS_DDL_TYPE][ATLAS_DDL_TYPE_INSTANCE], "CL_NightmareGrove");

	tinsert(db.DropDownLayouts[ATLAS_DDL_CONTINENT][ATLAS_DDL_CONTINENT_EASTERN], "CL_ScarletEnclave");
	tinsert(db.DropDownLayouts[ATLAS_DDL_EXPANSION][ATLAS_DDL_EXPANSION_OLD], "CL_ScarletEnclave");
	tinsert(db.DropDownLayouts[ATLAS_DDL_LEVEL][ATLAS_DDL_LEVEL_60TO70], "CL_ScarletEnclave");
	tinsert(db.DropDownLayouts[ATLAS_DDL_PARTYSIZE][ATLAS_DDL_PARTYSIZE_20TO40], "CL_ScarletEnclave");
	tinsert(db.DropDownLayouts[ATLAS_DDL_TYPE][ATLAS_DDL_TYPE_INSTANCE], "CL_ScarletEnclave");
end
