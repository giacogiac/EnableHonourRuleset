local underdark_spectator = "S_UND_PetrifiedDrow_Spectator_39ff8241-fadd-4fbe-ab89-fc5a8b7638a0"
local _spectator = "_39ff8241-fadd-4fbe-ab89-fc5a8b7638a0"
	<MapKey>0f0f7c6c-3f02-4fbf-901d-bf8ad41078ac</MapKey>
	<Name>S_IRN_Spectator</Name>

  	<MapKey>2c214b80-1d72-431d-bc0b-1997a646c99b</MapKey>
	<Name>S_PLA_ZhentShipment_Spectator</Name>
    
    	<MapKey>9966c0db-819a-4873-bcd6-34595713d265</MapKey>
	<Name>S_END_HighHall_Spectator_01</Name>

    	<MapKey>9089024f-e275-43a9-adec-f0923fab2f0c</MapKey>
	<Name>S_LOW_HouseOfHope_PrisonSpectator02</Name>

    	<MapKey>d92a207c-874a-4409-9cad-4abcec33efa1</MapKey>
	<Name>S_LOW_HouseOfHope_PrisonSpectator01</Name>

    new entry "LOW_Sarevok"
type "Character"
using "LOW_Sarevok"
data "DefaultBoosts" "BlockRegainHP(Undead;Construct);ProficiencyBonus(SavingThrow, Strength);ProficiencyBonus(SavingThrow, Constitution)"
data "Passives" "ExtraAttack;ImmuneToDisarm;Indomitable;Surprise_Immunity;DarknessRules;AttackOfOpportunity;LegendaryAction_LOW_BhaalsRetribution_Sarevok"


local spectator_eyebeam_interupt = "SPECTATOR_EYEBEAM_INTERRUPT_AURA"
local spectator_eyebeamnova = "LEGENDARYACTION_SPECTATOR_EYEBEAMNOVA"

Ext.Osiris.RegisterListener("LevelGameplayStarted", 2, "after", function(_, _)
    if not Osi.HasActiveStatus(underdark_spectator, spectator_eyebeam_interupt) == 0
        Osi.ApplyStatus(underdark_spectator, spectator_eyebeam_interupt, -1.0, 100)
        Osi.ApplyStatus(underdark_spectator, spectator_eyebeamnova, -1.0, 100)
    end
end)
