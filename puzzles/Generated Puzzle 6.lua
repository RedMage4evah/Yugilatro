--Created using senpaizuri's Puzzle Maker (updated by Naim & Larry126)
--Partially rewritten by edo9300
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_SIMPLE_AI,5)
Debug.SetPlayerInfo(0,8000,0,0)
Debug.SetPlayerInfo(1,3000,0,0)

--Main Deck (yours)
Debug.AddCard(34447918,0,0,LOCATION_DECK,0,POS_FACEDOWN)
Debug.AddCard(34447918,0,0,LOCATION_DECK,0,POS_FACEDOWN)
Debug.AddCard(32909498,0,0,LOCATION_DECK,0,POS_FACEDOWN)
Debug.AddCard(31149212,0,0,LOCATION_DECK,0,POS_FACEDOWN)

--Extra Deck (yours)
Debug.AddCard(73542331,0,0,LOCATION_EXTRA,0,POS_FACEDOWN)
Debug.AddCard(48626373,0,0,LOCATION_EXTRA,0,POS_FACEDOWN)

--Hand (yours)
Debug.AddCard(24224830,0,0,LOCATION_HAND,0,POS_FACEDOWN)
Debug.AddCard(68304193,0,0,LOCATION_HAND,0,POS_FACEDOWN)

--Main Deck (opponent's)
Debug.AddCard(97268402,1,1,LOCATION_DECK,0,POS_FACEDOWN)
Debug.AddCard(97268402,1,1,LOCATION_DECK,0,POS_FACEDOWN)
Debug.AddCard(97268402,1,1,LOCATION_DECK,0,POS_FACEDOWN)

--Hand (opponent's)
Debug.AddCard(23434538,1,1,LOCATION_HAND,0,POS_FACEDOWN)

Debug.ReloadFieldEnd()
aux.BeginPuzzle()