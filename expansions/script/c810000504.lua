--Relic - Merrli's Umbrella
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
	
	-- basic scoring
	local e3=Effect.CreateEffect(c)
	e3:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e3:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e3:SetCode(EVENT_TO_GRAVE)
	e3:SetCondition(s.tdcon)
	e3:SetRange(0xff)
	e3:SetOperation(s.score)
	Duel.RegisterEffect(e3,0)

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
	
end

-- add 2000 at standby
function s.heal(e)
	local c=e:GetHandler()
	local tp=c:GetOwner()
	if Duel.GetTurnPlayer()~=tp then return end
	Duel.Recover(1,2000,REASON_EFFECT)
end

-- only if sent from Deck (from Penguin Knight code)
function s.tdcon(e,tp,eg,ep,ev,re,r,rp)
	local cardsent = eg:GetFirst()
	return cardsent:IsPreviousLocation(LOCATION_DECK) and (r&REASON_EFFECT)~=0
end

-- filter cards sent to the GY (Skull invitation code)
function s.filter1(c,tp)
	return c:GetOwner()==1-tp
end
function s.filter2(c,tp)
	return c:GetOwner()==tp
end

-- basic scoring with ice counters as mult
function s.score(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	local tp=c:GetOwner()
	if Duel.GetCurrentPhase(0)==PHASE_END then return end
	if Duel.GetTurnPlayer()~=tp then return end
	-- Count the cards sent to the GY, TIMES 500
	local d1=eg:FilterCount(s.filter1,nil,tp)*500
	local d2=eg:FilterCount(s.filter2,nil,tp)*500
	local mult=Duel.GetCounter(0,1,1,0x1015)+1
	-- Counted amount gets scored (multiplied by ice counters)
	Duel.Recover(0,d1+d2*mult,REASON_EFFECT)
end
