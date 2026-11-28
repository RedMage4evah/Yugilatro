--Created using senpaizuri's Puzzle Maker (updated by Naim & Larry126)
--Partially rewritten by edo9300
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_SIMPLE_AI,5)
Debug.SetPlayerInfo(0,8000,0,0)
Debug.SetPlayerInfo(1,8000,0,0)

--Main Deck (yours)
Debug.AddCard(69540484,0,0,LOCATION_DECK,0,POS_FACEDOWN)

--Hand (yours)
Debug.AddCard(12580477,0,0,LOCATION_HAND,0,POS_FACEDOWN)
Debug.AddCard(68304193,0,0,LOCATION_HAND,0,POS_FACEDOWN)

--GY (yours)
Debug.AddCard(94392192,0,0,LOCATION_GRAVE,0,POS_FACEUP)

--Spell & Trap Zones (yours)
Debug.AddCard(10045474,0,0,LOCATION_SZONE,2,POS_FACEDOWN)
Debug.AddCard(35762283,0,0,LOCATION_SZONE,0,POS_FACEUP)
Debug.AddCard(35762283,0,0,LOCATION_SZONE,1,POS_FACEUP)
Debug.AddCard(35762283,0,0,LOCATION_SZONE,4,POS_FACEUP)

--Monster Zones (opponent's)
Debug.AddCard(84815190,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true)

Debug.ReloadFieldEnd()
aux.BeginPuzzle()