Scriptname CarryWeight extends Quest

Event OnInit()
    RegisterForSingleUpdate(2.0)
EndEvent

Event OnUpdate()
    UpdateCarryWeight()
    RegisterForSingleUpdate(2.0)
EndEvent

Function UpdateCarryWeight()
    Actor player = Game.GetPlayer()
    float stamina = player.GetAV("Stamina")
    float strength = player.GetAV("HeavyArmor")
    
    float newCarryWeight = 300 + (stamina * 2) + (strength * 1.5)
    player.ForceAV("CarryWeight", newCarryWeight)
EndFunction
