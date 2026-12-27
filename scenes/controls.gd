extends Control
# all the convos in format [name,text,pfp,avatar,bg]
const intro = [
	["","You cross off another day on the calendar.","normal","hand","dec24"],
	["Frisk","Wait, New Year's is in a week!", "normal","hand","dec24"],
	["","You remember last year, and how you'd spent New Year's alone in your
	room.","sad","none","dec24"],
	["Frisk","I don't wanna be alone again! Why didn't I make any friends this year?
	What was I doing?","cry","none","dec24"],
	["Frisk","Did I really just waste another year on homework and reddit?","sad","none","dec24"],
	["Frisk","*sigh*","normal","none","dec24"],
	["","You turn off the lights and go to sleep.","sleep","none","ceiling"],
	["","...","sleep","none","ceiling"],
	["",".....","stress","none","ceiling"],
	["","You can't fall asleep...","normal","none","ceiling"]
]
const cv1 = [
	[]
]

# parts of ui
@onready var spcontent = $HBoxContainer/dialogue_box/dialogue
@onready var spname = $HBoxContainer/dialogue_box/speaker_name
@onready var pic = $HBoxContainer/dialogue_box/profile
@onready var avatar = $"../other"
@onready var bg = $"../background"

# other variables
var curr_convo: Array
var idx = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	curr_convo = intro
	print(len(curr_convo))
	print(len(intro))
	spname.text = intro[0][0]
	spcontent.text = intro[0][1]
	pic.texture = load("res://profiles/" + intro[0][2] + ".png")
	avatar.texture = load("res://avatars/"+ intro[0][3] +".png")
	bg.texture = load("res://backgrounds/"+ intro[0][4] +".png")
	

func next():
	if len(curr_convo) > (idx + 1):
		idx += 1
		spname.text = intro[idx][0]
		spcontent.text = intro[idx][1]
		pic.texture = load("res://profiles/" + intro[idx][2] + ".png")
		avatar.texture = load("res://avatars/"+ intro[idx][3] +".png")
		bg.texture = load("res://backgrounds/"+ intro[idx][4] +".png")

func back():
	if idx > 0:
		idx -= 1
		spname.text = intro[idx][0]
		spcontent.text = intro[idx][1]
		pic.texture = load("res://profiles/" + intro[idx][2] + ".png")
		avatar.texture = load("res://avatars/"+ intro[idx][3] +".png")
		bg.texture = load("res://backgrounds/"+ intro[idx][4] +".png")

func _on_back_pressed() -> void:
	back()

func _process(float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		next()
