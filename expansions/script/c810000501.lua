-- Relic - Lacrimas tear
local s,id=GetID()

function s.initial_effect(c)
	--Activate
	local e1=Effect.CreateEffect(c)
	e1:SetCategory(CATEGORY_DRAW)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
	e1:SetCode(EVENT_FREE_CHAIN)
	e1:SetOperation(s.stop)
	c:RegisterEffect(e1,0)
	
	-- create Tract at the start of main 1
	local e4=Effect.CreateEffect(c)
	e4:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e4:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e4:SetCode(EVENT_PHASE_START|PHASE_MAIN1)
	e4:SetRange(0xff)
	e4:SetOperation(s.startr)
	Duel.RegisterEffect(e4,0)

	--protection
	local e9=Effect.CreateEffect(c)
	e9:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e9:SetType(EFFECT_TYPE_SINGLE)
	e9:SetCode(EFFECT_CANNOT_TO_GRAVE)
	c:RegisterEffect(e9,0)
	local e10=e9:Clone()
	e10:SetCode(EFFECT_CANNOT_TO_HAND)
	c:RegisterEffect(e10)
	local e11=e9:Clone()
	e11:SetCode(EFFECT_CANNOT_TO_DECK)
	c:RegisterEffect(e11)
	local e12=e9:Clone()
	e12:SetCode(EFFECT_CANNOT_BE_EFFECT_TARGET)
	c:RegisterEffect(e12)

end

-- Activation
function s.stop(e)
	local c=e:GetHandler()
	local tp=c:GetOwner()
	Duel.Remove(c,POS_FACEUP,REASON_RULE)
	Duel.Hint(HINT_CARD,0,id)
	
	--add engraver
	local add=Duel.CreateToken(0,60764609)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add lacrima main deck
	local add=Duel.CreateToken(0,28803166)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add rextremende
	local add=Duel.CreateToken(0,11464648)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add desirae
	local add=Duel.CreateToken(0,82135803)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add ED Lacrima
	local add=Duel.CreateToken(0,46640168)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add Agnumday
	local add=Duel.CreateToken(0,32991300)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add sequence
	local add=Duel.CreateToken(0,49867899)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add requiem
	local add=Duel.CreateToken(0,02463794)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add Tract
	local add=Duel.CreateToken(0,98567237)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add sanct
	local add=Duel.CreateToken(0,35552985)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add Kyrie
	local add=Duel.CreateToken(0,26434972)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add Moon
	local add=Duel.CreateToken(0,71818935)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)
	
end

function s.startr(e)
	
	local tract=Duel.CreateToken(0,98567237)
	Duel.MoveToField(tract,0,0,LOCATION_MZONE,POS_FACEUP_ATTACK,true)
	Duel.SendtoHand(tract,nil,REASON_EFFECT)
	
end