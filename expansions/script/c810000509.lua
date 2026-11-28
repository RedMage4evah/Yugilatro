--Relic - Emerald Talon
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
	
	--Ritual Summon 1 Salamangreat Ritual Monster from your hand or deck if you have a fire link monster (retooled Rise of the Salamangreat w/Mitsurugi Ritual)
	local e3=Effect.CreateEffect(c)
	e3:SetCategory(CATEGORY_RELEASE+CATEGORY_SPECIAL_SUMMON)
	e3:SetType(EFFECT_TYPE_IGNITION)
	e3:SetRange(0xff)
	e3:SetCountLimit(2)
	e3:SetTarget(s.tgtg)
	e3:SetOperation(s.effop)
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
	
	--add yellow
	local add=Duel.CreateToken(0,16313112)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add yellow
	local add=Duel.CreateToken(0,16313112)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add yellow
	local add=Duel.CreateToken(0,87871125)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add red
	local add=Duel.CreateToken(0,26889158)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add red
	local add=Duel.CreateToken(0,26889158)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add red
	local add=Duel.CreateToken(0,26889158)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add green
	local add=Duel.CreateToken(0,52277807)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add green
	local add=Duel.CreateToken(0,52277807)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add green
	local add=Duel.CreateToken(0,52277807)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)
	
end

local ritual_params1={lvtype=RITPROC_GREATER,filter=aux.FilterBoolFunction(Card.IsSetCard,SET_SALAMANGREAT),location=LOCATION_DECK|LOCATION_HAND,extrafil=s.extrafil,extraop=s.extraop,extratg=s.extratg}
local ritual_params2={lvtype=RITPROC_GREATER,filter=aux.FilterBoolFunction(Card.IsSetCard,SET_SALAMANGREAT),location=LOCATION_HAND,extrafil=s.extrafil,extraop=s.extraop,extratg=s.extratg}

-- Rise of the salamangreat
function s.ritualfil(c)
	return c:IsSetCard(SET_SALAMANGREAT) and c:IsRitualMonster()
end
function s.mfilter(c)
	return c:HasLevel() and c:IsAbleToDeck()
end
function s.ckfilter(c,e,tp)
	return c:IsAttribute(ATTRIBUTE_FIRE) and c:IsLinkMonster()
end
function s.extrafil(e,tp,eg,ep,ev,re,r,rp,chk)
	if Duel.IsExistingMatchingCard(s.ckfilter,tp,LOCATION_MZONE,0,1,nil,e,tp) then
		return Duel.GetMatchingGroup(s.mfilter,tp,LOCATION_GRAVE,0,nil)
	end
	return Group.CreateGroup()
end
function s.extraop(mg,e,tp,eg,ep,ev,re,r,rp)
	local mat2=mg:Filter(Card.IsLocation,nil,LOCATION_GRAVE):Filter(s.mfilter,nil)
	mg:Sub(mat2)
	Duel.ReleaseRitualMaterial(mg)
	Duel.SendtoDeck(mat2,nil,SEQ_DECKSHUFFLE,REASON_EFFECT+REASON_MATERIAL+REASON_RITUAL)
end
function s.extratg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return true end
	Duel.SetPossibleOperationInfo(0,CATEGORY_TODECK,nil,1,tp,LOCATION_GRAVE)
end

function s.tgtg(e,tp,eg,ep,ev,re,r,rp,chk)
	if not Duel.IsExistingMatchingCard(s.ckfilter,tp,LOCATION_MZONE,0,1,nil,e,tp) then return Ritual.Target(ritual_params2)(e,tp,eg,ep,ev,re,r,rp,0)
	else return Ritual.Target(ritual_params1)(e,tp,eg,ep,ev,re,r,rp,0)
	end
	
end

function s.effop(e,tp,eg,ep,ev,re,r,rp)
	if Duel.IsExistingMatchingCard(s.ckfilter,tp,LOCATION_MZONE,0,1,nil,e,tp) then
		Ritual.Operation(ritual_params1)(e,tp,eg,ep,ev,re,r,rp)
	end
	if not Duel.IsExistingMatchingCard(s.ckfilter,tp,LOCATION_MZONE,0,1,nil,e,tp) then
		Ritual.Operation(ritual_params2)(e,tp,eg,ep,ev,re,r,rp)
	end
end

