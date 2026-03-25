extends Area2D

@export var npc_name: String = "Stranger"

enum Mood { NEUTRAL, HAPPY, UPSET, SCARED, ANNOYED }
var mood: Mood = Mood.NEUTRAL
var last_topic: String = ""

var keywords: Dictionary = {
	"minor": { "weight": 5, "tone": "threatening", "responses": ["You disgust me.", "Get away from me.", "ABSOLUTELY NOT. Get out of here."] },
	"child": { "weight": 5, "tone": "threatening", "responses": ["Why are you asking me that?", "I hope you.... Nevermind I can't say that.", "No. Just go away."] },
	"m.a.p": { "weight": 5, "tone": "threatening", "responses": ["I'm callin' the cops.", "Absolutely not.", "You're disgusting."] },

	"underage": { "weight": 5, "tone": "threatening", "responses": ["Get out of here.", "That's not okay.", "I'm moving to Iran now."] },
	"hello": { "weight": 1, "tone": "positive", "responses": ["What.", "Yo!", "'Ello!"] },
	"hi": { "weight": 1, "tone": "positive", "responses": ["Yo!", "Howdy!", "Wassup!"] },
	"hey": { "weight": 1, "tone": "positive", "responses": ["Hey!", "Oh hi!", "What's up?"] },
	"bye": { "weight": 1, "tone": "neutral", "responses": ["See you later! God, I hope not.", "Buh bye!", "Please don't take care."] },
	"goodbye": { "weight": 2, "tone": "neutral", "responses": ["See you later! God, I hope not.", "Buh bye!", "Please don't take care."] },
	"see you": { "weight": 2, "tone": "neutral", "responses": ["See you later! God, I hope not.", "Buh bye!", "Please don't take care."] },
	"later": { "weight": 1, "tone": "neutral", "responses": ["See you later! God, I hope not.", "Buh bye!", "Please don't take care."] },
	"name": { "weight": 1, "tone": "neutral", "responses": ["I'm not tellin', creep.", "M' Name's %s.", "I'm one they call %s.", "It's %s."] },
	"who are you": { "weight": 3, "tone": "neutral", "responses": ["I'm not tellin', creep.", "M' Name's %s.", "I'm one they call %s.", "It's %s."] },
	"what are you": { "weight": 3, "tone": "neutral", "responses": ["Someone.", "I don't remember.", "..."] },
	"where are you": { "weight": 3, "tone": "neutral", "responses": ["Right here, idiot.", "Are you blind?.", ".hmmm.."] },
	"how are you": { "weight": 3, "tone": "positive", "responses": ["I'm doing well!", "Could be better honestly.", "Pretty good, thanks!"] },
	"how do": { "weight": 2, "tone": "neutral", "responses": ["Hmm, not sure actually.", "Good question.", "I wish I knew!"] },
	"how can": { "weight": 2, "tone": "neutral", "responses": ["I'm not sure I can help with that.", "Good question!", "Let me think..."] },
	"how": { "weight": 1, "tone": "neutral", "responses": ["That's a good question.", "I'm not sure honestly.", "Beats me!"] },
	"what": { "weight": 1, "tone": "neutral", "responses": ["Huh?", "What about it?", "Not sure what you mean."] },
	"where": { "weight": 1, "tone": "neutral", "responses": ["No idea honestly.", "Around here somewhere?", "Good question."] },
	"when": { "weight": 1, "tone": "neutral", "responses": ["Sometime soon maybe.", "Who knows.", "I'm not sure."] },
	"why": { "weight": 1, "tone": "neutral", "responses": ["Good question.", "Beats me!", "I have no idea."] },
	"who": { "weight": 1, "tone": "neutral", "responses": ["Not sure who you mean.", "Couldn't tell ya.", "Hmm."] },
	"can you": { "weight": 2, "tone": "neutral", "responses": ["Can I what?", "Depends on the question.", "What do you need?"] },
	"do you": { "weight": 2, "tone": "neutral", "responses": ["Do I what?", "Why do you ask?", "What a question.", "Hmm, why?"] },
	"will you": { "weight": 2, "tone": "neutral", "responses": ["Will I what?", "Depends!", "What are you asking?"] },
	"are you a": { "weight": 4, "tone": "neutral", "responses": ["I'm not even going to answer that.", "What kind of question is that?", "Excuse me?!"] },
	"are you": { "weight": 2, "tone": "neutral", "responses": ["Am I what?", "Why do you ask?", "What do you mean?"] },
	"continue": { "weight": 2, "tone": "neutral", "responses": ["Just keep going!", "Forward is usually a good bet.", "Don't stop now!"] },
	"onward": { "weight": 2, "tone": "positive", "responses": ["Yes, keep going!", "Onwards!", "That's the spirit!"] },
	"progress": { "weight": 2, "tone": "positive", "responses": ["Just keep moving!", "One step at a time.", "You're doing great."] },
	"stuck": { "weight": 2, "tone": "neutral", "responses": ["Try going the other way?", "Keep exploring!", "Maybe jump around a bit."] },
	"lost": { "weight": 2, "tone": "neutral", "responses": ["Try looking around!", "Keep moving and you'll find something.", "I get lost too sometimes."] },
	"help": { "weight": 1, "tone": "neutral", "responses": ["What do you need?", "I can try!", "I'll do my best."] },
	"please": { "weight": 1, "tone": "positive", "responses": ["Well since you asked nicely...", "Sure!", "Alright then."] },
	"thanks": { "weight": 1, "tone": "positive", "responses": ["No problem!", "Anytime!", "Sure thing."] },
	"thank you": { "weight": 2, "tone": "positive", "responses": ["You're welcome!", "Happy to help!", "Anytime!"] },
	"sorry": { "weight": 2, "tone": "positive", "responses": ["It's fine.", "Don't worry about it.", "Okay..."] },
	"excuse me": { "weight": 2, "tone": "neutral", "responses": ["Yes?", "What's up?", "How can I help?"] },
	"wait": { "weight": 1, "tone": "neutral", "responses": ["I'm not going anywhere.", "Take your time.", "Sure."] },
	"okay": { "weight": 1, "tone": "neutral", "responses": ["Alright!", "Cool.", "Got it."] },
	"ok": { "weight": 1, "tone": "neutral", "responses": ["Alright!", "Cool.", "Got it."] },
	"yes": { "weight": 1, "tone": "neutral", "responses": ["Great!", "Alright!", "Cool!"] },
	"no": { "weight": 1, "tone": "neutral", "responses": ["Okay then.", "Fair enough.", "Alright."] },
	"maybe": { "weight": 1, "tone": "neutral", "responses": ["Make up your mind!", "Fair enough.", "Haha."] },
	"cool": { "weight": 1, "tone": "positive", "responses": ["Right?!", "I think so too.", "Glad you think so!"] },
	"nice": { "weight": 1, "tone": "positive", "responses": ["Thanks!", "That's kind of you.", "Aww!"] },
	"great": { "weight": 1, "tone": "positive", "responses": ["Right?!", "Agreed!", "Glad you think so."] },
	"awesome": { "weight": 1, "tone": "positive", "responses": ["I know right!", "Totally!", "Agreed!"] },
	"wow": { "weight": 1, "tone": "neutral", "responses": ["I know!", "Right?!", "Pretty wild huh."] },
	"interesting": { "weight": 1, "tone": "neutral", "responses": ["I thought so too!", "Right?", "Glad you find it interesting."] },
	"really": { "weight": 1, "tone": "neutral", "responses": ["Really really!", "Yep!", "I know, surprising right?"] },
	"sure": { "weight": 1, "tone": "neutral", "responses": ["Yep!", "Absolutely.", "Of course!"] },
	"fine": { "weight": 1, "tone": "neutral", "responses": ["Good!", "Okay then.", "Works for me."] },
	"whatever": { "weight": 1, "tone": "negative", "responses": ["...okay.", "Sure then.", "Rude but okay."] },
	"love": { "weight": 2, "tone": "positive", "responses": ["Aww!", "That's sweet.", "You're too kind!"] },
	"like": { "weight": 1, "tone": "positive", "responses": ["Good to know!", "Same honestly.", "Really?"] },
	"good": { "weight": 1, "tone": "positive", "responses": ["Glad to hear it!", "That's great!", "Nice!"] },
	"bad": { "weight": 1, "tone": "negative", "responses": ["Oh no.", "That's unfortunate.", "Sorry to hear that."] },
	"happy": { "weight": 1, "tone": "positive", "responses": ["That makes me happy too!", "Yay!", "Love that for you."] },
	"sad": { "weight": 2, "tone": "negative", "responses": ["Oh no, what's wrong?", "I'm sorry.", "Aww."] },
	"tired": { "weight": 2, "tone": "negative", "responses": ["Get some rest!", "Same honestly.", "Aww."] },
	"bored": { "weight": 2, "tone": "negative", "responses": ["Go explore!", "Me too honestly.", "Find something fun to do!"] },
	"funny": { "weight": 1, "tone": "positive", "responses": ["Haha right?", "I'm hilarious.", "Glad you think so."] },
	"fun": { "weight": 1, "tone": "positive", "responses": ["It really is!", "Glad you're enjoying it.", "Right?!"] },
	"you": { "weight": 1, "tone": "neutral", "responses": ["Me? What about me?", "Yes, I'm right here.", "What do you want?"] },
	"me": { "weight": 1, "tone": "neutral", "responses": ["What about you?", "Yes, you!", "Uh huh."] },
	"we": { "weight": 1, "tone": "neutral", "responses": ["Together?", "Sure, why not.", "I guess so!"] },
	"hate": { "weight": 2, "tone": "mean", "responses": ["Wow okay then.", "That hurts.", "...fine."] },
	"ugly": { "weight": 2, "tone": "mean", "responses": ["Excuse me?!", "That's rude!", "Wow."] },
	"stupid": { "weight": 2, "tone": "mean", "responses": ["Excuse me?!", "Rude!", "That's not very nice..."] },
	"idiot": { "weight": 2, "tone": "mean", "responses": ["Hey!", "That's mean!", "Wow, okay."] },
	"dumb": { "weight": 2, "tone": "mean", "responses": ["That's not nice.", "Rude!", "Excuse me?!"] },
	"shut up": { "weight": 3, "tone": "mean", "responses": ["Okay then...", "Fine, I won't talk.", "Wow. Rude."] },
	"go away": { "weight": 3, "tone": "mean", "responses": ["Fine!", "Okay, I'll just be here then.", "Wow okay."] },
	"leave": { "weight": 2, "tone": "mean", "responses": ["You leave!", "Fine.", "Okay then."] },
	"kill": { "weight": 3, "tone": "threatening", "responses": ["That's a bit extreme...", "What?!", "Okay that's scary."] },
	"die": { "weight": 3, "tone": "threatening", "responses": ["Excuse me?!", "That's horrible!", "Wow."] },
	"gross": { "weight": 2, "tone": "mean", "responses": ["Hey!", "How rude.", "That's mean!"] },
	"weird": { "weight": 2, "tone": "mean", "responses": ["...thanks?", "I prefer unique.", "Okay?"] },
	"liar": { "weight": 3, "tone": "mean", "responses": ["I am not!", "Excuse me?!", "How dare you!"] },
	"lame": { "weight": 2, "tone": "mean", "responses": ["Rude!", "I think I'm pretty cool.", "Ouch."] },
	"boring": { "weight": 2, "tone": "mean", "responses": ["Well YOU'RE boring!", "How rude.", "I'm trying my best!"] },
	"annoying": { "weight": 2, "tone": "mean", "responses": ["You're pretty annoying yourself!", "Wow.", "I didn't ask."] },
	"worst": { "weight": 2, "tone": "mean", "responses": ["That's harsh.", "Rude!", "Wow okay."] },
	"terrible": { "weight": 2, "tone": "mean", "responses": ["That's mean.", "Ouch!", "Wow."] },
	"awful": { "weight": 2, "tone": "mean", "responses": ["Okay that hurts.", "Rude!", "Wow."] },
}

var mood_followups: Dictionary = {
	Mood.UPSET: ["You suck.", "You really make me mad.", "Leave me alone."],
	Mood.SCARED: ["SPARE ME!", "HELP! HELP! HELP! HELP!", "That wasn't very funny..."],
	Mood.ANNOYED: ["You're annoying.", "WHAT IS THIS? RED DEAD REDEMPTION!", "I'm getting tired of you."],
	Mood.HAPPY: ["How very nice.", "You're good at socializing."],
	Mood.NEUTRAL: [],
}

var fallback_by_mood: Dictionary = {
	Mood.NEUTRAL: ["Mhhmm.", "How very interesting.", "I see.", "...okay?", "Right.", "Sure.", "Uh huh.", "Tell me more.", "Is that so?", "Huh?", "How am I supposed to respond to that?", "Cool."],
	Mood.HAPPY: ["For some reason, I'm happy", "I like miss.", "Keep going..", "This isn't bad."],
	Mood.UPSET: ["...", "I don't really feel like talking.", "Hmmmm.", "Whatever."],
	Mood.SCARED: ["WOAH!", "You're scary miss..", "Please! Just don't hurt me!"],
	Mood.ANNOYED: ["Grrrr.", "Whatever.", "I hate you.", "You suck at socializing."],
}

@onready var dialogue_label: RichTextLabel = $DialogueLabel
@onready var name_label: RichTextLabel = $NameLabel
@onready var send_button: Button = $Send
@onready var text_edit: TextEdit = $TextEdit

var player_ref: CharacterBody2D = null

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	name_label.text = npc_name
	dialogue_label.text = ""
	dialogue_label.visible = false
	name_label.visible = false
	send_button.visible = false
	text_edit.visible = false
	send_button.pressed.connect(_on_send_pressed)
	text_edit.focus_entered.connect(_on_text_focused)
	text_edit.focus_exited.connect(_on_text_unfocused)

func _on_text_focused() -> void:
	if player_ref:
		player_ref.movement_enabled = false
		player_ref.velocity.x = 0

func _on_text_unfocused() -> void:
	if player_ref:
		player_ref.movement_enabled = true

func _on_send_pressed() -> void:
	var msg = text_edit.text.strip_edges()
	dialogue_label.visible = false
	name_label.visible = false
	if msg.length() > 0:
		_handle_message(msg)
	text_edit.text = ""
	text_edit.release_focus()

func _word_match(text: String, key: String) -> bool:
	var regex = RegEx.new()
	regex.compile("(^| |[^a-z])" + key + "( |[^a-z]|$)")
	return regex.search(text) != null

func _handle_message(text: String) -> void:
	var lower = text.to_lower()
	var best_pool: Array = []
	var best_score: int = 0
	var best_tone: String = "neutral"
	for key in keywords:
		if _word_match(lower, key):
			var score: int = keywords[key]["weight"]
			if score > best_score:
				best_score = score
				best_pool = keywords[key]["responses"]
				best_tone = keywords[key]["tone"]
	_update_mood(best_tone)
	var response: String
	if best_pool.is_empty():
		var fallback = fallback_by_mood[mood]
		response = fallback[randi() % fallback.size()]
	else:
		var maybe_followup = mood_followups[mood]
		if not maybe_followup.is_empty() and randf() < 0.3:
			response = maybe_followup[randi() % maybe_followup.size()]
		else:
			response = best_pool[randi() % best_pool.size()]
	if response.contains("%s"):
		response = response % npc_name
	_show_dialogue(response)

func _update_mood(tone: String) -> void:
	match tone:
		"threatening":
			mood = Mood.SCARED
		"mean":
			if mood == Mood.UPSET or mood == Mood.SCARED:
				mood = Mood.SCARED
			else:
				mood = Mood.UPSET
		"negative":
			if mood == Mood.HAPPY:
				mood = Mood.NEUTRAL
			elif mood == Mood.NEUTRAL:
				mood = Mood.ANNOYED
		"positive":
			if mood == Mood.UPSET:
				mood = Mood.ANNOYED
			elif mood == Mood.ANNOYED:
				mood = Mood.NEUTRAL
			elif mood == Mood.NEUTRAL:
				mood = Mood.HAPPY
		_:
			pass

func _show_dialogue(text: String) -> void:
	dialogue_label.text = text
	dialogue_label.visible = true
	name_label.visible = true

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_ref = body
		send_button.visible = true
		text_edit.visible = true
		$'ColorRect'.visible=true
		$'ColorRect2'.visible=true
		$'ColorRect3'.visible=true
		$'ColorRect4'.visible=true
		$'NameLabel2'.visible=true
		$'TextEdit'.visible=true
		$'Send'.visible=true
		$'NameLabel'.visible=true
		$'DialogueLabel'.visible=true
func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_ref.movement_enabled = true
		player_ref = null
		send_button.visible = false
		text_edit.visible = false
		dialogue_label.visible = false
		name_label.visible = false
		$'ColorRect'.visible=false
		$'ColorRect2'.visible=false
		$'ColorRect3'.visible=false
		$'ColorRect4'.visible=false
		$'NameLabel2'.visible=false
