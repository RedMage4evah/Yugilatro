--Relic - Havnis' Chain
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
	
	-- Summon Lurrie at the start of main 1
	local e4=Effect.CreateEffect(c)
	e4:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e4:SetType(EFFECT_TYPE_IGNITION)
	e4:SetRange(0xff)
	e4:SetTarget(s.tgtg)
	e4:SetCountLimit(1,{id,1})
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
	
	--add tear kash
	local add=Duel.CreateToken(0,04928565)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add Scheiren
	local add=Duel.CreateToken(0,00572850)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add Reinoheart
	local add=Duel.CreateToken(0,73956664)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add Havnis
	local add=Duel.CreateToken(0,37961969)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add Merrli
	local add=Duel.CreateToken(0,74078255)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add Kaleido-heart
	local add=Duel.CreateToken(0,28226490)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add Kitkallos
	local add=Duel.CreateToken(0,92731385)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add Grief
	local add=Duel.CreateToken(0,33878367)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add Heartbeat
	local add=Duel.CreateToken(0,60362066)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add Scream
	local add=Duel.CreateToken(0,6767771)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add Perlereino
	local add=Duel.CreateToken(0,77103950)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add Metanoise
	local add=Duel.CreateToken(0,38436986)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add Sulliek
	local add=Duel.CreateToken(0,74920585)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add Cryme
	local add=Duel.CreateToken(0,1329620)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)
	
end

-- Send a tear to the GY (Reinoheart effect targeting)
function s.tgfilter(c)
	return c:IsSetCard(SET_TEARLAMENTS) and c:IsAbleToGrave() and not c:IsCode(id) 
end
function s.tgtg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(s.tgfilter,tp,LOCATION_DECK,0,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_TOGRAVE,nil,1,tp,LOCATION_DECK)
end


function s.startr(e,tp,eg,ep,ev,re,r,rp)
	
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TOGRAVE)
	local g=Duel.SelectMatchingCard(tp,s.tgfilter,tp,LOCATION_DECK,0,1,1,nil)
	if #g>0 then
		Duel.SendtoGrave(g,REASON_EFFECT)
	end
	
end
