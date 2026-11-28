--Relic - Fragment of Perlereino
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

	-- place counters for mult
	local e6=Effect.CreateEffect(c)
	e6:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e6:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e6:SetCode(EVENT_SPSUMMON_SUCCESS)
	e6:SetRange(0xff)
	e6:SetCondition(s.thcon)
	e6:SetOperation(s.operation)
	Duel.RegisterEffect(e6,0)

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

-- check if the summon was a fusion summon (Branded Lost)
function s.cfilter(c,tp)
	return c:IsSummonPlayer(tp) and c:IsFusionSummoned() and c:IsType(TYPE_FUSION)
end
function s.thcon(e,tp,eg,ep,ev,re,r,rp)
	return eg:IsExists(s.cfilter,1,nil,tp)
end


-- filter face up cards on your side of the field
function s.filter(c)
	return c:IsFaceup() and c:IsControler(0)
end

-- blanket apply counters (Mandragola)
s.counter_list={0x1015}
function s.operation(e,tp,eg,ep,ev,re,r,rp)
	local g=Duel.GetMatchingGroup(s.filter,tp,LOCATION_ONFIELD,LOCATION_ONFIELD,nil)
	local tc=g:GetFirst()
	for tc in aux.Next(g) do 
		tc:AddCounter(0x1015,1)
	end
end
