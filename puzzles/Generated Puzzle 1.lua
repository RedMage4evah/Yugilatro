--[[message
Tutorial: Playing around Nibiru

Your Starting LP: 8000
Opponent's Starting LP: 3000

Objective: Win this turn.
]]
--Created using senpaizuri's Puzzle Maker (updated by Naim & Larry126)
--Partially rewritten by edo9300
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_SIMPLE_AI,5)
Debug.SetPlayerInfo(0,8000,0,0)
Debug.SetPlayerInfo(1,3000,0,0)

--Main Deck (yours)
Debug.AddCard(39552864,0,0,LOCATION_DECK,0,POS_FACEDOWN)
Debug.AddCard(39552864,0,0,LOCATION_DECK,0,POS_FACEDOWN)
Debug.AddCard(39552864,0,0,LOCATION_DECK,0,POS_FACEDOWN)
Debug.AddCard(74093656,0,0,LOCATION_DECK,0,POS_FACEDOWN)

--Extra Deck (yours)
Debug.AddCard(84815190,0,0,LOCATION_EXTRA,0,POS_FACEDOWN)

--Hand (yours)
Debug.AddCard(64734921,0,0,LOCATION_HAND,0,POS_FACEDOWN)
Debug.AddCard(911883,0,0,LOCATION_HAND,0,POS_FACEDOWN)

--Hand (opponent's)
Debug.AddCard(27204311,1,1,LOCATION_HAND,0,POS_FACEDOWN)

Debug.ReloadFieldEnd()
Debug.ShowHint("Nibiru will trigger on the fifth summon. Count them properly to play around it!")
aux.BeginPuzzle()