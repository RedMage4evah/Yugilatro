--Created using senpaizuri's Puzzle Maker (updated by Naim & Larry126)
--Partially rewritten by edo9300
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_SIMPLE_AI,5)
Debug.SetPlayerInfo(0,8000,0,0)
Debug.SetPlayerInfo(1,8000,0,0)

--Main Deck (yours)
Debug.AddCard(50690129,0,0,LOCATION_DECK,0,POS_FACEDOWN)
Debug.AddCard(50690129,0,0,LOCATION_DECK,0,POS_FACEDOWN)
Debug.AddCard(50690129,0,0,LOCATION_DECK,0,POS_FACEDOWN)
Debug.AddCard(91152256,0,0,LOCATION_DECK,0,POS_FACEDOWN)

--Extra Deck (yours)
Debug.AddCard(86066372,0,0,LOCATION_EXTRA,0,POS_FACEDOWN)
Debug.AddCard(88093706,0,0,LOCATION_EXTRA,0,POS_FACEDOWN)

--Hand (yours)
Debug.AddCard(16188701,0,0,LOCATION_HAND,0,POS_FACEDOWN)
Debug.AddCard(32807846,0,0,LOCATION_HAND,0,POS_FACEDOWN)

--Monster Zones (yours)
Debug.AddCard(46947713,0,0,LOCATION_MZONE,5,POS_FACEUP_ATTACK,true)

--Hand (opponent's)
Debug.AddCard(14558128,1,1,LOCATION_HAND,0,POS_FACEDOWN)

Debug.ReloadFieldEnd()
aux.BeginPuzzle()