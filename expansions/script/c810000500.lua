--Yugilatro
local s,id=GetID()
local startlps=8000

--Pack setup from Booster Draft Duel
--Scripted by edo9300
--This sets up the packs I think.
if self_table then
	function self_table.initial_effect(c) end
end

--define relics
--1 choice from each pool
local pack={}
	pack[1]={
		810000502,810000504
	}
	pack[2]={
		810000501,810000505,810000507,810000508,810000509
	}
	pack[3]={
		810000503,810000506
	}


function s.initial_effect(c)
	--Activate (Based on boss duel card (uncredited))
	local e1=Effect.CreateEffect(c)
	e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e1:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e1:SetCode(EVENT_PREDRAW)
	e1:SetRange(0xff)
	e1:SetOperation(s.stop)
	Duel.RegisterEffect(e1,0)

	-- Change LP to 1 for player and 8000 for opponent (Original code, just used the API docs)
	local e2=Effect.CreateEffect(c)
	e2:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e2:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e2:SetCode(EVENT_PREDRAW)
	e2:SetRange(0xff)
	e2:SetOperation(s.heal)
	Duel.RegisterEffect(e2,0)

	-- basic scoring
	-- heal when a card goes to grave (very simple, Irmistil + Cold enchanter )
	-- Irmistil scripted by pyrQ, Cold Enchanter uncredited
	local e3=Effect.CreateEffect(c)
	e3:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e3:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e3:SetCode(EVENT_TO_GRAVE)
	e3:SetRange(0xff)
	e3:SetOperation(s.score)
	Duel.RegisterEffect(e3,0)

	-- heal when a card is banished
	local e4=Effect.CreateEffect(c)
	e4:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e4:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e4:SetCode(EVENT_REMOVE)
	e4:SetRange(0xff)
	e4:SetOperation(s.score)
	Duel.RegisterEffect(e4,0)
	
	-- heal when a card is targeted
	local e5=Effect.CreateEffect(c)
	e5:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e5:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e5:SetCode(EVENT_BECOME_TARGET)
	e5:SetRange(0xff)
	e5:SetOperation(s.score)
	Duel.RegisterEffect(e5,0)

	--Everything to deck at end phase (based on Tsumuha-Kutsunagi the Lord of Swords)
	--Scripted by Eerie Code
	local e6=Effect.CreateEffect(c)
	e6:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e6:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e6:SetCode(EVENT_TURN_END)
	e6:SetTarget(s.tdtg)
	e6:SetOperation(s.tdop)
	Duel.RegisterEffect(e6,0)

	--skip opponent turn (Based on The World, uncredited)
	local e7=Effect.CreateEffect(c)
	e7:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e7:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e7:SetCode(EVENT_TURN_END)
	e7:SetOperation(s.skipop)
	Duel.RegisterEffect(e7,0)

	--thin out the deck before draws (based on Gold Sarcophagus code (also uncredited))
	local e8=Effect.CreateEffect(c)
	e8:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e8:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e8:SetCode(EVENT_PREDRAW)
	e8:SetOperation(s.activate)
	Duel.RegisterEffect(e8,0)

	--protection (This was on the Boss Duel card as well)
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

	--draw to 5 (Based on Future Silence.)
	--Scripted by Larry126
	local e13=Effect.CreateEffect(c)
	e13:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e13:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e13:SetCode(EVENT_PREDRAW)
	e13:SetOperation(s.draws)
	Duel.RegisterEffect(e13,0)
	
	--select an artifact (Booster draft code)
	local e14=Effect.CreateEffect(c)
	e14:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e14:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e14:SetCode(EVENT_TURN_END)
	e14:SetOperation(s.BoosterDraft)
	Duel.RegisterEffect(e14,0)
	
	--score check (this skips to end phase when the score is met, based on Melffy Footsteps)
	--scripted by Naim
	local e15=Effect.CreateEffect(c)
	e15:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e15:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e15:SetCode(EVENT_ADJUST)
	e15:SetOperation(s.scorecheck)
	Duel.RegisterEffect(e15,0)

	--Allow 1 Trap card to be activated the turn it was Set (Temple of the Kings, uncredited)
	local e16=Effect.CreateEffect(c)
	e16:SetDescription(aux.Stringid(id,1))
	e16:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e16:SetCode(EVENT_SSET)
	e16:SetRange(0xff)
	e16:SetOperation(s.activateset)
	e16:SetTargetRange(LOCATION_SZONE,0)
	Duel.RegisterEffect(e16,0)


end
-- this is the variable that targets everything in field, hand, GY and banish.
local LOC_HAND_FIELD_GRAVE_EXTRA=LOCATION_HAND|LOCATION_ONFIELD|LOCATION_GRAVE|LOCATION_EXTRA|LOCATION_REMOVED

-- start of turn setup
function s.stop(e)
	local c=e:GetHandler()
	local tp=c:GetOwner()
	if Duel.GetTurnPlayer()~=tp then return end
	if Duel.GetTurnPlayer()~=0 then return end
	if Duel.GetTurnCount()==1 then
		Duel.Remove(c,POS_FACEUP,REASON_RULE)
		Duel.Hint(HINT_CARD,0,id)
		return
	end
		

--This is where we create the opponent field, by creating tokens but giving them actual monster IDs they are actual cards
--Used to be just creating them out of thin air but changed to a simultaneous Special Summon based on Nibiru the Primal Being
--Scripted by Eerie Code
--Monster Zones (opponent's)
local veiler=Duel.CreateToken(1,21159309)
Duel.SpecialSummonStep(veiler,0,1,1,true,true,POS_FACEUP_ATTACK)
local veiler=Duel.CreateToken(1,21159309)
Duel.SpecialSummonStep(veiler,0,1,1,true,true,POS_FACEUP_ATTACK)
local veiler=Duel.CreateToken(1,89631139)
Duel.SpecialSummonStep(veiler,0,1,1,true,true,POS_FACEUP_ATTACK)
local veiler=Duel.CreateToken(1,21159309)
Duel.SpecialSummonStep(veiler,0,1,1,true,true,POS_FACEUP_ATTACK)
local veiler=Duel.CreateToken(1,21159309)
Duel.SpecialSummonStep(veiler,0,1,1,true,true,POS_FACEUP_ATTACK)
Duel.SpecialSummonComplete()

--Spell/trap zones (Opponent's)
local trap=Duel.CreateToken(1,40555959)
Duel.MoveToField(trap,1,1,LOCATION_SZONE,POS_FACEUP,true)
local trap=Duel.CreateToken(1,40555959)
Duel.MoveToField(trap,1,1,LOCATION_SZONE,POS_FACEUP,true)
local trap=Duel.CreateToken(1,40555959)
Duel.MoveToField(trap,1,1,LOCATION_SZONE,POS_FACEUP,true)
local trap=Duel.CreateToken(1,40555959)
Duel.MoveToField(trap,1,1,LOCATION_SZONE,POS_FACEUP,true)
local trap=Duel.CreateToken(1,40555959)
Duel.MoveToField(trap,1,1,LOCATION_SZONE,POS_FACEUP,true)
end

-- set LP at the start of turn
function s.heal(e)
	local c=e:GetHandler()
	local tp=c:GetOwner()
	if Duel.GetTurnPlayer()~=tp then return end

	--For now lets set a variable thats gonna be the turn count, minus 3 since the actual first turn would be 3
	local turncount = Duel.GetTurnCount() - 3
	Duel.SetLP(0,1)
	Duel.SetLP(1,8000 + turncount * 1000)
end

-- basic scoring with ice counters as mult
function s.score(e)
	local c=e:GetHandler()
	local tp=c:GetOwner()
	-- Getting the counters courtesy of Cold Enchanter (uncredited)
	local mult=Duel.GetCounter(0,1,1,0x1015)+1
	if Duel.GetTurnPlayer()~=tp then return end
	-- single line from Irmistil, repurposed
	Duel.Recover(0,500*mult,REASON_EFFECT)
end

-- filter for cards that need to return to deck in the End Phase
function s.tdfilter(c)
	return (c:IsLocation(LOCATION_GRAVE|LOCATION_ONFIELD|LOCATION_HAND|LOCATION_REMOVED) or (c:IsFaceup() and c:IsType(TYPE_PENDULUM))) and c:IsAbleToDeck()
end
-- then do it
function s.tdtg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return true end
	local g=Duel.GetMatchingGroup(s.tdfilter,tp,LOC_HAND_FIELD_GRAVE_EXTRA,LOC_HAND_FIELD_GRAVE_EXTRA,nil)
	Duel.SetOperationInfo(0,CATEGORY_TODECK,g,#g,0,0)
end
function s.tdop(e,tp,eg,ep,ev,re,r,rp)
	if Duel.GetTurnPlayer()~=tp then return end
	local g=Duel.GetMatchingGroup(s.tdfilter,tp,LOC_HAND_FIELD_GRAVE_EXTRA,LOC_HAND_FIELD_GRAVE_EXTRA,nil)
	Duel.SendtoDeck(g,nil,SEQ_DECKSHUFFLE,REASON_EFFECT)

end
-- draw to 5 at turn start because we shuffle everything in deck at end phase
function s.draws()
	if Duel.GetTurnPlayer()~=0 then return end
	Duel.ShuffleDeck(0)
	Duel.ShuffleDeck(1)
	local turn_p=Duel.GetTurnPlayer()
	local ct1=5-Duel.GetFieldGroupCount(turn_p,LOCATION_HAND,0)
	local ct2=5-Duel.GetFieldGroupCount(turn_p,0,LOCATION_HAND)
	if ct1>0 or ct2>0 then Duel.BreakEffect() end
	if ct1>0 then
		Duel.Draw(turn_p,ct1,REASON_EFFECT)
	end
	if ct2>0 then
		Duel.Draw(1-turn_p,ct2,REASON_EFFECT)
	end
	Duel.SkipPhase(turn_p,Duel.GetCurrentPhase(),RESET_PHASE|PHASE_END,1)
	-- skip entire turn 1 due to no BP
	if Duel.GetTurnCount()==1 then
		Duel.SkipPhase(turn_p,PHASE_STANDBY,RESET_PHASE|PHASE_END,1)
		Duel.SkipPhase(turn_p,PHASE_MAIN1,RESET_PHASE|PHASE_END,1)
	end
end

-- skip opponent turn so they don't ever get one
function s.skipop(e,tp,eg,ep,ev,re,r,rp)
	if Duel.GetTurnPlayer()~=0 then return end
	local e1=Effect.CreateEffect(e:GetHandler())
	e1:SetType(EFFECT_TYPE_FIELD)
	e1:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
	e1:SetCode(EFFECT_SKIP_TURN)
	e1:SetTargetRange(0,1)
	e1:SetReset(RESET_PHASE|PHASE_END|RESET_OPPO_TURN)
	Duel.RegisterEffect(e1,tp)
end

-- gold sarc code edit to delete from deck.
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if Duel.GetTurnPlayer()~=0 then return end
	if chk==0 then return Duel.IsExistingMatchingCard(Card.IsAbleToRemove,tp,LOCATION_DECK,0,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_REMOVE,nil,1,tp,LOCATION_DECK)
end
function s.activate(e,tp,eg,ep,ev,re,r,rp)
	if Duel.GetTurnPlayer()~=0 then return end
	if Duel.GetTurnCount()<=4 then return end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_REMOVE)
	local g=Duel.SelectMatchingCard(tp,Card.IsAbleToRemove,tp,LOCATION_DECK,0,0,99,nil)
	local tg=g:GetFirst()
	if tg==nil then return end
	-- How it works is Player -2 does not exist, this is how Booster Draft deletes cards from deck, by moving them to player -2
	Duel.SendtoDeck(g,nil,-2,REASON_RULE)
end

--booster draft code edited to only add 1 card to deck
function s.BoosterDraft(e,tp,eg,ep,ev,re,r,rp)
		if Duel.GetTurnCount()==1 then return end
		if Duel.GetTurnPlayer()~=0 then return end
		local z,o=tp,1-tp
		--Hint
		Duel.Hint(HINT_CARD,0,id)
		local function generate_packs()
			local retpacks={}
			for t=1,1 do
				local _pack={}
				for p=1,1 do
					for i=1,3 do
						local cpack=pack[i]
						local c=cpack[Duel.GetRandomNumber(1,#cpack)]
						table.insert(_pack,c)
					end
				end
				table.insert(retpacks,_pack)
			end
			return retpacks
		end
		local packs = generate_packs()
		local pack=table.remove(packs, 1)
		local tc=Duel.SelectCardsFromCodes(0,1,1,false,false,table.unpack(pack))
		local relic=Duel.CreateToken(0,tc)
		local effect=relic:GetActivateEffect()
		Duel.Activate(effect)
	end

-- The check to skip to end phase when the score is met. Based on Melffy Footsteps.
function s.scorecheck(e)
	local c=e:GetHandler()
	local tp=c:GetOwner()
	if Duel.GetLP(0)>=Duel.GetLP(1) then
		if Duel.GetCurrentPhase(0)==PHASE_MAIN1 then
			Duel.SkipPhase(tp,PHASE_MAIN1,RESET_PHASE|PHASE_END,1)
			Duel.SkipPhase(tp,PHASE_BATTLE,RESET_PHASE|PHASE_BATTLE_STEP,1)
			Duel.SkipPhase(tp,PHASE_MAIN2,RESET_PHASE|PHASE_END,1)
		end
		if Duel.GetCurrentPhase(0)==PHASE_DAMAGE then
			Duel.SkipPhase(tp,PHASE_BATTLE,RESET_PHASE|PHASE_BATTLE_STEP,1)
			Duel.SkipPhase(tp,PHASE_MAIN2,RESET_PHASE|PHASE_END,1)
		end
		if Duel.GetCurrentPhase(0)==PHASE_MAIN2 then
			Duel.SkipPhase(tp,PHASE_MAIN2,RESET_PHASE|PHASE_END,1)
		end
	end
end

-- Traps and quick plays can be activated the turn they are set. Based on Temple of the Kings.
function s.activateset(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	local sc=eg:GetFirst()
	--Can be activated this turn (traps)
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(id,2))
	e1:SetType(EFFECT_TYPE_SINGLE)
	e1:SetProperty(EFFECT_FLAG_SET_AVAILABLE)
	e1:SetCode(EFFECT_TRAP_ACT_IN_SET_TURN)
	e1:SetReset(RESET_EVENT|RESETS_STANDARD)
	sc:RegisterEffect(e1)
	--Can be activated this turn (quickplay)
	local e2=Effect.CreateEffect(c)
	e2:SetDescription(aux.Stringid(id,2))
	e2:SetType(EFFECT_TYPE_SINGLE)
	e2:SetProperty(EFFECT_FLAG_SET_AVAILABLE)
	e2:SetCode(EFFECT_QP_ACT_IN_SET_TURN)
	e2:SetReset(RESET_EVENT|RESETS_STANDARD)
	sc:RegisterEffect(e2)
end
