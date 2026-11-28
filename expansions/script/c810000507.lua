--Relic - Gadget Cog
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
	
	--Normal Summon 1 monster
	local e4=Effect.CreateEffect(c)
	e4:SetDescription(aux.Stringid(id,1))
	e4:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e4:SetType(EFFECT_TYPE_IGNITION)
	e4:SetRange(0xff)
	e4:SetTarget(s.nstg)
	e4:SetOperation(s.nsop)
	c:RegisterEffect(e4)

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
	
	--add yellow
	local add=Duel.CreateToken(0,13839120)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add yellow
	local add=Duel.CreateToken(0,13839120)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add yellow
	local add=Duel.CreateToken(0,13839120)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add red
	local add=Duel.CreateToken(0,86445415)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add red
	local add=Duel.CreateToken(0,86445415)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add red
	local add=Duel.CreateToken(0,86445415)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add green
	local add=Duel.CreateToken(0,41172955)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add green
	local add=Duel.CreateToken(0,41172955)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add green
	local add=Duel.CreateToken(0,41172955)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)
	
end

-- add 2000 at standby
function s.heal(e)
	local c=e:GetHandler()
	local tp=c:GetOwner()
	if Duel.GetTurnPlayer()~=tp then return end
	Duel.Recover(1,2000,REASON_EFFECT)
end

-- Send a tear to the GY (Reinoheart effect targeting)
function s.tgfilter(c)
	return c:IsSetCard(SET_TEARLAMENTS) and c:IsAbleToGrave() and not c:IsCode(id) 
end
function s.tgtg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(s.tgfilter,tp,LOCATION_DECK,0,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_TOGRAVE,nil,1,tp,LOCATION_DECK)
end

-- Normal summon 1 monster (Duke of Demise code) but cant use this cards effect if its not a Gadget (Perlegia effect)
function s.nstg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(Card.IsSummonable,tp,LOCATION_HAND|LOCATION_MZONE,0,1,nil,true,nil) end
	Duel.SetOperationInfo(0,CATEGORY_SUMMON,nil,1,tp,LOCATION_HAND|LOCATION_MZONE)
end
function s.nsop(e,tp,eg,ep,ev,re,r,rp)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SUMMON)
	local sc=Duel.SelectMatchingCard(tp,Card.IsSummonable,tp,LOCATION_HAND|LOCATION_MZONE,0,1,1,nil,true,nil):GetFirst()
	if sc then
		Duel.Summon(tp,sc,true,nil)
		if not sc:ListsCode(13839120) and not sc:ListsCode(86445415) and not sc:ListsCode(41172955)  then
			--Cannot activate relic again if the summoned monster doesnt mention a colored Gadget
			local e1=Effect.CreateEffect(e:GetHandler())
			e1:SetType(EFFECT_TYPE_SINGLE)
			e1:SetProperty(EFFECT_FLAG_CLIENT_HINT)
			e1:SetCode(EFFECT_CANNOT_TRIGGER)
			e1:SetReset(RESETS_STANDARD_PHASE_END)
			e:GetHandler():RegisterEffect(e1)
		end
	end
end
