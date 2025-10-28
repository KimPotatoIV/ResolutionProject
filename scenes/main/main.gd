extends Node2D

##################################################
# 사용할 해상도 목록 (Vector2i로 정의)
var resolutions: Array = [
	Vector2i(640, 360),
	Vector2i(1280, 720),
	Vector2i(1920, 1080)
]

# UI 노드 참조 (onready로 씬 로드 후 할당)
@onready var res_label_node: Label = \
	$CanvasLayer/Control/MarginContainer/VBoxContainer/ResLabel
@onready var option_button_node: OptionButton = \
	$CanvasLayer/Control/MarginContainer/VBoxContainer/OptionButton
@onready var check_box_node: CheckBox = \
	$CanvasLayer/Control/MarginContainer/VBoxContainer/HBoxContainer/CheckBox

##################################################
func _ready() -> void:
	# OptionButton에서 항목 선택 시 호출될 함수 연결
	option_button_node.item_selected.connect(_on_option_button_item_focused)
	# CheckBox 토글 시 호출될 함수 연결
	check_box_node.toggled.connect(_on_check_box_toggled)
	
	# OptionButton 초기화 (해상도 목록 추가)
	_init_option_button_node()

##################################################
func _process(delta: float) -> void:
	# 매 프레임마다 현재 창 크기를 라벨에 표시
	res_label_node.text = str(DisplayServer.window_get_size())

##################################################
func _init_option_button_node() -> void:
	# OptionButton 초기화 후 해상도 목록 추가
	option_button_node.clear()
	
	for res in resolutions:
		# "가로 * 세로" 형식으로 표시
		option_button_node.add_item("%d * %d" % [res.x, res.y])

##################################################
func _on_option_button_item_focused(index: int) -> void:
	# 선택된 해상도로 창 크기 변경
	var res: Vector2i = resolutions[index]
	DisplayServer.window_set_size(res)

##################################################
func _on_check_box_toggled(toggled_on: bool) -> void:
	# 체크박스가 켜지면 전체화면, 꺼지면 창 모드
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
