--Relic - Mikage Raiment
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
	
	--Send 1 Mikanko card from your Deck to the GY, except Mikanko Divine Dance - Futahashira no Uzu no Miko, then you can Set 1 Mikanko Spell/Trap from your Deck, except Mikanko Divine Dance - Futahashira no Uzu no Miko
	local e4=Effect.CreateEffect(c)
	e4:SetDescription(aux.Stringid(id,0))
	e4:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e4:SetCategory(CATEGORY_TOGRAVE+CATEGORY_SET)
	e4:SetType(EFFECT_TYPE_IGNITION)
	e4:SetCode(EVENT_FREE_CHAIN)
	e4:SetRange(0xff)
	e4:SetCountLimit(1,id)
	e4:SetTarget(s.tgtg)
	e4:SetOperation(s.tgop)
	Duel.RegisterEffect(e4,0)
	--Special Summon 1 Mikanko Ritual Monster from your hand or Deck
	local e5=Effect.CreateEffect(c)
	e5:SetDescription(aux.Stringid(id,1))
	e5:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e5:SetCategory(CATEGORY_SPECIAL_SUMMON)
	e5:SetType(EFFECT_TYPE_IGNITION)
	e5:SetRange(0xff)
	e5:SetCost(s.spcost)
	e5:SetCountLimit(1,{id,1})
	e5:SetTarget(s.sptg)
	e5:SetOperation(s.spop)
	Duel.RegisterEffect(e5,0)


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
	
	--add huli
	local add=Duel.CreateToken(0,6327734)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add sanaki
	local add=Duel.CreateToken(0,11161666)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add Hare
	local add=Duel.CreateToken(0,18377261)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add nini
	local add=Duel.CreateToken(0,54862960)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add arahime
	local add=Duel.CreateToken(0,75771170)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add Ohime
	local add=Duel.CreateToken(0,81260679)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add Uzuhime
	local add=Duel.CreateToken(0,57566760)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add noble twins
	local add=Duel.CreateToken(0,84550369)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add kagura
	local add=Duel.CreateToken(0,16310544)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add ceremony
	local add=Duel.CreateToken(0,44649322)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	-- add purification dance
	local add=Duel.CreateToken(0,16433136)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add Arabesque
	local add=Duel.CreateToken(0,43527730)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add Mayo
	local add=Duel.CreateToken(0,57736667)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add Reflection
	local add=Duel.CreateToken(0,79912449)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add fire dance
	local add=Duel.CreateToken(0,80044027)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add promise
	local add=Duel.CreateToken(0,42705243)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add spiritwalk
	local add=Duel.CreateToken(0,53174748)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)

	--add rivalry
	local add=Duel.CreateToken(0,78199891)
	Duel.SendtoDeck(add,nil,0,REASON_RULE)
	
end

-- Noble Twins code
function s.tgfilter(c)
	return c:IsSetCard(SET_MIKANKO) and c:IsAbleToGrave() and not c:IsCode(id)
end
function s.tgtg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(s.tgfilter,tp,LOCATION_DECK,0,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_TOGRAVE,nil,1,tp,LOCATION_DECK)
end
function s.setfilter(c)
	return c:IsSetCard(SET_MIKANKO) and c:IsSpellTrap() and c:IsSSetable() and not c:IsCode(id)
end
function s.tgop(e,tp,eg,ep,ev,re,r,rp)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TOGRAVE)
	local dg=Duel.SelectMatchingCard(tp,s.tgfilter,tp,LOCATION_DECK,0,1,1,nil)
	if #dg>0 and Duel.SendtoGrave(dg,REASON_EFFECT)>0 and dg:GetFirst():IsLocation(LOCATION_GRAVE) then
		local g=Duel.GetMatchingGroup(s.setfilter,tp,LOCATION_DECK,0,nil)
		if #g>0 and Duel.SelectYesNo(tp,aux.Stringid(id,2)) then
			Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SET)
			local sg=g:Select(tp,1,1,nil)
			if #sg>0 then
				Duel.BreakEffect()
				Duel.SSet(tp,sg)
			end
		end
	end
	if not e:IsHasType(EFFECT_TYPE_ACTIVATE) then return end
end
function s.spcost(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.CheckRemoveOverlayCard(tp,1,0,1,REASON_COST) end
	Duel.RemoveOverlayCard(tp,1,0,1,1,REASON_COST)
end
function s.spfilter(c,e,tp)
	return c:IsSetCard(SET_MIKANKO) and c:IsRitualMonster() and c:IsCanBeSpecialSummoned(e,0,tp,false,true)
end
function s.sptg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0
		and Duel.IsExistingMatchingCard(s.spfilter,tp,LOCATION_HAND|LOCATION_DECK,0,1,nil,e,tp) end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_HAND|LOCATION_DECK)
end
function s.spop(e,tp,eg,ep,ev,re,r,rp)
	if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
	local g=Duel.SelectMatchingCard(tp,s.spfilter,tp,LOCATION_HAND|LOCATION_DECK,0,1,1,nil,e,tp)
	if #g>0 then
		Duel.SpecialSummon(g,0,tp,tp,false,true,POS_FACEUP)
	end
end
