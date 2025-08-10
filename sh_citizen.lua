
FACTION.name = "Citizen"
FACTION.description = "A regular human citizen enslaved by the Universal Union."
FACTION.color = Color(150, 125, 100, 255)
FACTION.isDefault = true

FACTION.models = {
    "models/player/zelpa/male_01.mdl",
    "models/player/zelpa/male_02.mdl",
    "models/player/zelpa/male_03.mdl",
    "models/player/zelpa/male_04.mdl",
    "models/player/zelpa/male_05.mdl",
    "models/player/zelpa/male_06.mdl",
    "models/player/zelpa/male_07.mdl",
    "models/player/zelpa/male_08.mdl",
    "models/player/zelpa/male_09.mdl",
    "models/player/zelpa/male_10.mdl",
    "models/player/zelpa/male_11.mdl",
    "models/player/zelpa/female_01.mdl",
    "models/player/zelpa/female_01_b.mdl",
    "models/player/zelpa/female_02.mdl",
    "models/player/zelpa/female_02_b.mdl",
    "models/player/zelpa/female_03.mdl",
    "models/player/zelpa/female_03_b.mdl",
    "models/player/zelpa/female_04.mdl",
    "models/player/zelpa/female_04_b.mdl",
    "models/player/zelpa/female_06.mdl",
    "models/player/zelpa/female_06_b.mdl",
    "models/player/zelpa/female_07.mdl",
    "models/player/zelpa/female_07_b.mdl"
}

function FACTION:OnCharacterCreated(client, character)
	local id = Schema:ZeroNumber(math.random(1, 99999), 5)
	local inventory = character:GetInventory()
	character:SetData("cid", id)
	inventory:Add("suitcase", 1)
	inventory:Add("cid", 1, {
		name = character:GetName(),
		id = id
	})
end

FACTION_CITIZEN = FACTION.index