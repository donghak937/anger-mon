extends Control

enum FlowState { TITLE, STORY, STARTING, DONE }

@export var hud_path: NodePath
@export var map_path: NodePath

const TITLE_BACKGROUND: Texture2D = preload("res://assets/title_school_portal_background.png")
const TITLE_TEXT: Texture2D = preload("res://assets/title_text_nadeulmok_high_school.png")
const TITLE_BUTTON: Texture2D = preload("res://assets/title_button_start.png")
const INTRO_CLASSROOM_CUTSCENE: Texture2D = preload("res://assets/cutscenes/intro_classroom_portal.png")
const FLOW_SIZE := Vector2(640, 360)
const TYPE_CHARS_PER_SECOND := 36.0

var state := FlowState.TITLE
var story_pages := [
	["나들목고의 평범한 오후.", "고아영은 마지막 수업이 끝나길 기다리던 참이었다."],
	["복도 끝에서 푸른 빛이 번졌고,", "아영이와 반 친구들은 알 수 없는 세계로 전송되었다."],
	["눈을 뜨자 손에는 낡은 경로 지도가 펼쳐져 있었다.", "아영이는 갈림길을 골라 이세계를 돌파하기로 했다."]
]

var story_index := 0
var visible_chars := 0
var type_progress := 0.0
var blink_time := 0.0
var title_time := 0.0
var fade_alpha := 0.0

var hud_node: CanvasItem
var map_node: Node


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_resolve_nodes()
	_set_gameplay_enabled(false)
	queue_redraw()


func _exit_tree() -> void:
	if state != FlowState.DONE:
		_set_gameplay_enabled(true)


func _process(delta: float) -> void:
	blink_time += delta
	title_time += delta

	if state == FlowState.STORY:
		var page_length := _current_story_page_length()
		if visible_chars < page_length:
			type_progress += TYPE_CHARS_PER_SECOND * delta
			var next_chars := int(type_progress)
			if next_chars > 0:
				visible_chars = min(page_length, visible_chars + next_chars)
				type_progress -= float(next_chars)
	elif state == FlowState.STARTING:
		fade_alpha = min(1.0, fade_alpha + delta * 0.9)
		if fade_alpha >= 1.0:
			_finish_flow()
			return

	queue_redraw()


func _unhandled_input(event: InputEvent) -> void:
	if not visible or state == FlowState.DONE:
		return
	if not (event is InputEventKey):
		return

	var key_event := event as InputEventKey
	if not key_event.pressed or key_event.echo:
		return

	var consumed := false
	match state:
		FlowState.TITLE:
			if _is_accept_key(key_event):
				_begin_story()
				consumed = true
		FlowState.STORY:
			if _is_accept_key(key_event):
				_advance_story()
				consumed = true

	if consumed:
		get_viewport().set_input_as_handled()
		queue_redraw()


func force_complete_for_tests() -> void:
	_finish_flow()


func _begin_story() -> void:
	state = FlowState.STORY
	story_index = 0
	visible_chars = 0
	type_progress = 0.0


func _advance_story() -> void:
	var page_length := _current_story_page_length()
	if visible_chars < page_length:
		visible_chars = page_length
		return

	if story_index < story_pages.size() - 1:
		story_index += 1
		visible_chars = 0
		type_progress = 0.0
	else:
		state = FlowState.STARTING
		fade_alpha = 0.0


func _finish_flow() -> void:
	state = FlowState.DONE
	_set_gameplay_enabled(true)
	visible = false
	if map_node != null and map_node.has_method("open_main_map"):
		map_node.call("open_main_map")
	set_process(false)
	set_process_unhandled_input(false)


func _resolve_nodes() -> void:
	if hud_node == null and str(hud_path) != "":
		hud_node = get_node_or_null(hud_path) as CanvasItem
	if map_node == null and str(map_path) != "":
		map_node = get_node_or_null(map_path)


func _set_gameplay_enabled(enabled: bool) -> void:
	_resolve_nodes()
	if hud_node != null:
		hud_node.visible = enabled
	if map_node != null and map_node is CanvasItem and not enabled:
		(map_node as CanvasItem).visible = false


func _is_accept_key(key_event: InputEventKey) -> bool:
	var code := _event_keycode(key_event)
	return code == KEY_ENTER or code == KEY_KP_ENTER or code == KEY_SPACE or code == KEY_Z


func _event_keycode(key_event: InputEventKey) -> int:
	if key_event.keycode != KEY_NONE:
		return key_event.keycode
	return key_event.physical_keycode


func _current_story_page_length() -> int:
	var total := 0
	var current_page: Array = story_pages[story_index]
	for line in current_page:
		var line_text: String = line
		total += line_text.length()
	return total


func _draw() -> void:
	var font := ThemeDB.fallback_font
	var draw_scale: float = min(size.x / FLOW_SIZE.x, size.y / FLOW_SIZE.y)
	var draw_offset: Vector2 = (size - FLOW_SIZE * draw_scale) * 0.5
	draw_set_transform(draw_offset, 0.0, Vector2(draw_scale, draw_scale))
	match state:
		FlowState.TITLE:
			_draw_title(font)
		FlowState.STORY:
			_draw_story(font)
		FlowState.STARTING:
			_draw_starting(font)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


func _draw_title(font: Font) -> void:
	draw_texture_rect(TITLE_BACKGROUND, Rect2(Vector2.ZERO, FLOW_SIZE), false)
	draw_rect(Rect2(0, FLOW_SIZE.y * 0.54, FLOW_SIZE.x, FLOW_SIZE.y * 0.46), Color(0, 0, 0, 0.18))

	var title_size := Vector2(500, 71)
	var title_y := 220.0 + sin(title_time * 2.0) * 2.0
	draw_texture_rect(TITLE_TEXT, Rect2(Vector2((FLOW_SIZE.x - title_size.x) * 0.5, title_y), title_size), false)

	if int(blink_time * 2.2) % 2 == 0:
		var button_size := Vector2(176, 48)
		draw_texture_rect(TITLE_BUTTON, Rect2(Vector2((FLOW_SIZE.x - button_size.x) * 0.5, 307), button_size), false)


func _draw_story(font: Font) -> void:
	draw_texture_rect(INTRO_CLASSROOM_CUTSCENE, Rect2(Vector2.ZERO, FLOW_SIZE), false)
	draw_string(font, Vector2(58, 112), " ", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color("#d9f2cf"))
	##여기 빈 따옴표 안에 칠판 글씨
	var box := Rect2(34, FLOW_SIZE.y - 112, FLOW_SIZE.x - 68, 88)
	_draw_message_box(box)
	_draw_current_story_dialogue(font, box.position + Vector2(18, 29), 17)

	if visible_chars >= _current_story_page_length() and int(blink_time * 4.0) % 2 == 0:
		draw_string(font, box.position + Vector2(box.size.x - 38, 67), "v", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("#273047"))


func _draw_starting(font: Font) -> void:
	draw_rect(Rect2(Vector2.ZERO, FLOW_SIZE), Color(0, 0, 0, fade_alpha))


func _draw_current_story_dialogue(font: Font, origin: Vector2, font_size: int) -> void:
	var remaining := visible_chars
	var current_page: Array = story_pages[story_index]
	for line_index in current_page.size():
		var line_text: String = current_page[line_index]
		var shown_count := remaining
		if shown_count > line_text.length():
			shown_count = line_text.length()
		if shown_count < 0:
			shown_count = 0
		if shown_count > 0:
			draw_string(font, origin + Vector2(0, line_index * 25), line_text.substr(0, shown_count), HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, Color("#273047"))
		remaining -= line_text.length()


func _draw_message_box(rect: Rect2) -> void:
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#f9f5df")
	style.corner_radius_top_left = 4
	style.corner_radius_top_right = 4
	style.corner_radius_bottom_left = 4
	style.corner_radius_bottom_right = 4
	style.border_width_left = 4
	style.border_width_top = 4
	style.border_width_right = 4
	style.border_width_bottom = 4
	style.border_color = Color("#273047")
	draw_style_box(style, rect)
