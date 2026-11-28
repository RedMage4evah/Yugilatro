--[[message
Tutorial: Playing around Baronne negate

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
Debug.AddCard(50690129,0,0,LOCATION_DECK,0,POS_FACEDOWN)

--Extra Deck (yours)
Debug.AddCard(86066372,0,0,LOCATION_EXTRA,0,POS_FACEDOWN)
Debug.AddCard(88093706,0,0,LOCATION_EXTRA,0,POS_FACEDOWN)

--Hand (yours)
Debug.AddCard(16188701,0,0,LOCATION_HAND,0,POS_FACEDOWN)

--GY (yours)
Debug.AddCard(41999284,0,0,LOCATION_GRAVE,0,POS_FACEUP)
Debug.AddCard(98978921,0,0,LOCATION_GRAVE,0,POS_FACEUP)

--Monster Zones (yours)
Debug.AddCard(46947713,0,0,LOCATION_MZONE,5,POS_FACEUP_ATTACK,true)

--Monster Zones (opponent's)
Debug.AddCard(84815190,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true)

Debug.ReloadFieldEnd()
Debug.ShowHint("Baronne's negate also destroys the monster, which prevents you from using Accesscode. Baronne cannot respond to Accesscode's effects however.")
aux.BeginPuzzle()