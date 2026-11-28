--Relic - Lacrima's Magnum Opus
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
	e6:SetCode(EVENT_EQUIP)
	e6:SetRange(0xff)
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

--filter for link equips
function s.tgfilter(c,tp,e)
	return (c:IsMonster() or (c:IsEquipCard() and c:IsFaceup() and c:IsControler(tp)))
end

s.counter_list={0x1015}
function s.operation(e,tp,eg,ep,ev,re,r,rp)
	local g=Duel.GetMatchingGroup(s.tgfilter,tp,LOCATION_ONFIELD,LOCATION_MZONE,nil,tp,e)
	local links=g:Match(Card.IsFaceup,nil):Match(Card.IsEquipCard,nil):GetSum(Card.GetLink,nil)
	local tc=g:GetFirst()
	local counters=tc:GetCounter(0x1015)
	tc:RemoveCounter(0,0x1015,counters,REASON_EFFECT)
	tc:AddCounter(0x1015,links)
end
