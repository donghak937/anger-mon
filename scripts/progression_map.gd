extends Control

const SkillIconRegistry := preload("res://scripts/skill_icon_registry.gd")

const ROOT_STUDENT_ID := "go_ayoung"
const COLUMN_COUNT := 7
const PATH_COUNT := 6
const BOSS_FLOOR := 15
const CONTENT_HEIGHT_MIN := 2700.0
const CONTENT_TOP_PAD := 150.0
const CONTENT_BOTTOM_PAD := 160.0
const MAP_SIDE_MARGIN := 48.0
const LEGEND_WIDTH := 172.0
const BATTLE_CARD_REWARD_INTERVAL := 3
const SHOP_SKILL_INFO_HOLD_MSEC := 500
const PASSIVE_REWARD_POOL := [
	{
		"id": "sturdy_charm",
		"name": "튼튼한 부적",
		"detail": "보유 학생 전원의 최대 HP +5",
		"effect": "max_hp",
		"value": 5,
		"icon": "charm",
		"accent": "#6aa7e8"
	},
	{
		"id": "sharp_resolve",
		"name": "날 선 각오",
		"detail": "보유 학생 전원의 공격 +1",
		"effect": "attack",
		"value": 1,
		"icon": "blade",
		"accent": "#d96b55"
	},
	{
		"id": "chalk_resonance",
		"name": "분필 잔향",
		"detail": "보유 학생 전원의 마력 +1",
		"effect": "magic",
		"value": 1,
		"icon": "chalk",
		"accent": "#7f71d9"
	},
	{
		"id": "lucky_wallet",
		"name": "작은 지갑",
		"detail": "전투 보상 골드 +4",
		"effect": "gold_bonus",
		"value": 4,
		"icon": "wallet",
		"accent": "#d6a23a"
	},
	{
		"id": "review_note",
		"name": "복습 노트",
		"detail": "전투 보상 경험치 +3",
		"effect": "xp_bonus",
		"value": 3,
		"icon": "note",
		"accent": "#58a782"
	},
	{
		"id": "bandage_roll",
		"name": "비상 반창고",
		"detail": "전투 승리 후 살아있는 학생 HP +4",
		"effect": "after_battle_heal",
		"value": 4,
		"icon": "bandage",
		"accent": "#d7819c"
	},
	{
		"id": "iron_name_tag",
		"name": "철제 명찰",
		"detail": "보유 학생 전원의 최대 HP +8",
		"effect": "max_hp",
		"value": 8,
		"icon": "shield",
		"accent": "#7694ad"
	},
	{
		"id": "red_grading_pen",
		"name": "붉은 채점펜",
		"detail": "보유 학생 전원의 공격 +2",
		"effect": "attack",
		"value": 2,
		"icon": "blade",
		"accent": "#d2554b"
	},
	{
		"id": "blue_ink_bottle",
		"name": "푸른 잉크병",
		"detail": "보유 학생 전원의 마력 +2",
		"effect": "magic",
		"value": 2,
		"icon": "orb",
		"accent": "#557fd4"
	},
	{
		"id": "desk_corner",
		"name": "책상 모서리",
		"detail": "전투 시작 시 학생마다 보호막 +6",
		"effect": "starting_shield",
		"value": 6,
		"icon": "shield",
		"accent": "#798897"
	},
	{
		"id": "padded_uniform",
		"name": "누빈 교복",
		"detail": "받는 피해 -1",
		"effect": "flat_damage_reduction",
		"value": 1,
		"icon": "shield",
		"accent": "#6f8f76"
	},
	{
		"id": "cracked_bell",
		"name": "금 간 종",
		"detail": "모든 공격 피해 +1",
		"effect": "flat_damage_bonus",
		"value": 1,
		"icon": "spark",
		"accent": "#d49b43"
	},
	{
		"id": "gym_wrap",
		"name": "체육관 붕대",
		"detail": "물리 피해 +2",
		"effect": "physical_flat_damage_bonus",
		"value": 2,
		"icon": "fist",
		"accent": "#e17b3d"
	},
	{
		"id": "moon_chalk",
		"name": "달빛 분필",
		"detail": "마법 피해 +2",
		"effect": "magic_flat_damage_bonus",
		"value": 2,
		"icon": "orb",
		"accent": "#5d91df"
	},
	{
		"id": "rusted_compass",
		"name": "녹슨 컴퍼스",
		"detail": "고정 피해 +2",
		"effect": "fixed_flat_damage_bonus",
		"value": 2,
		"icon": "compass",
		"accent": "#c25b91"
	},
	{
		"id": "broken_metronome",
		"name": "고장 난 메트로놈",
		"detail": "공격의 매 타격 피해 +1",
		"effect": "passive_flat_per_hit_bonus",
		"value": 1,
		"icon": "chain",
		"accent": "#9b6fc2"
	},
	{
		"id": "shortcut_note",
		"name": "지름길 쪽지",
		"detail": "사용한 스킬의 쿨타임 -1턴",
		"effect": "cooldown_reduction",
		"value": 1,
		"icon": "clock",
		"accent": "#4fa3a5"
	},
	{
		"id": "blood_red_ribbon",
		"name": "붉은 리본",
		"detail": "빈사 상태에서 주는 피해 +4",
		"effect": "low_hp_flat_damage_bonus",
		"value": 4,
		"icon": "flame",
		"accent": "#c9404d"
	},
	{
		"id": "spotless_glove",
		"name": "새하얀 장갑",
		"detail": "HP가 가득 찼을 때 주는 피해 +2",
		"effect": "full_hp_flat_damage_bonus",
		"value": 2,
		"icon": "crown",
		"accent": "#d0b867"
	},
	{
		"id": "final_answer_sheet",
		"name": "마지막 답안지",
		"detail": "빈사인 적에게 주는 피해 +4",
		"effect": "execute_flat_damage_bonus",
		"value": 4,
		"icon": "target",
		"accent": "#b74b58"
	},
	{
		"id": "lunch_coupon",
		"name": "급식 쿠폰",
		"detail": "적 처치 시 공격한 학생 HP +3",
		"effect": "heal_on_kill",
		"value": 3,
		"icon": "heart",
		"accent": "#d57878"
	},
	{
		"id": "broken_lock",
		"name": "부서진 자물쇠",
		"detail": "적 처치 시 공격한 학생 보호막 +4",
		"effect": "shield_on_kill",
		"value": 4,
		"icon": "shield",
		"accent": "#668da8"
	},
	{
		"id": "first_bell",
		"name": "첫 종소리",
		"detail": "전투마다 첫 공격 피해 +5",
		"effect": "first_attack_flat_damage_bonus",
		"value": 5,
		"icon": "clock",
		"accent": "#d19a3f"
	},
	{
		"id": "unfolded_campus_map",
		"name": "펼친 교내도",
		"detail": "광역 공격 피해 +2",
		"effect": "area_flat_damage_bonus",
		"value": 2,
		"icon": "compass",
		"accent": "#4e9a83"
	},
	{
		"id": "duel_request",
		"name": "결투 신청서",
		"detail": "단일 대상 공격 피해 +2",
		"effect": "single_flat_damage_bonus",
		"value": 2,
		"icon": "target",
		"accent": "#b76250"
	},
	{
		"id": "bent_crowbar",
		"name": "구부러진 쇠지렛대",
		"detail": "공격 시 적 보호막을 추가로 4 파괴",
		"effect": "shield_break_bonus",
		"value": 4,
		"icon": "fist",
		"accent": "#92715a"
	},
	{
		"id": "emergency_whistle",
		"name": "비상 호루라기",
		"detail": "빈사 상태에서 받는 피해 -2",
		"effect": "low_hp_flat_damage_reduction",
		"value": 2,
		"icon": "heart",
		"accent": "#d05773"
	},
	{
		"id": "heavy_wallet",
		"name": "묵직한 지갑",
		"detail": "전투 보상 골드 +7",
		"effect": "gold_bonus",
		"value": 7,
		"icon": "wallet",
		"accent": "#b98227"
	},
	{
		"id": "cram_book",
		"name": "벼락치기 문제집",
		"detail": "전투 보상 경험치 +5",
		"effect": "xp_bonus",
		"value": 5,
		"icon": "note",
		"accent": "#4a9f72"
	},
	{
		"id": "nurse_pass",
		"name": "보건실 출입증",
		"detail": "전투 승리 후 살아있는 학생 HP +7",
		"effect": "after_battle_heal",
		"value": 7,
		"icon": "bandage",
		"accent": "#cc6f90"
	}
]
const PASSIVE_COMBAT_STATE_EFFECTS := [
	"starting_shield", "flat_damage_reduction", "flat_damage_bonus",
	"physical_flat_damage_bonus", "magic_flat_damage_bonus", "fixed_flat_damage_bonus",
	"passive_flat_per_hit_bonus", "cooldown_reduction", "low_hp_flat_damage_bonus",
	"full_hp_flat_damage_bonus", "execute_flat_damage_bonus", "heal_on_kill",
	"shield_on_kill", "first_attack_flat_damage_bonus", "area_flat_damage_bonus",
	"single_flat_damage_bonus", "shield_break_bonus", "low_hp_flat_damage_reduction"
]
const MAP_ICON_TEXTURES := {
	"enemy": preload("res://assets/map_icons/enemy.png"),
	"elite": preload("res://assets/map_icons/elite.png"),
	"mystery": preload("res://assets/map_icons/mystery.png"),
	"shop": preload("res://assets/map_icons/shop.png"),
	"treasure": preload("res://assets/map_icons/treasure.png"),
	"rest": preload("res://assets/map_icons/rest.png"),
	"boss": preload("res://assets/map_icons/boss.png")
}

@export var start_open := false
@export var battle_path: NodePath

var rng := RandomNumberGenerator.new()
var map_open := false
var scroll_y := 0.0
var drag_active := false
var drag_last_y := 0.0
var drag_distance := 0.0

var map_nodes: Array[Dictionary] = []
var node_index_by_id: Dictionary = {}
var cleared_node_ids := PackedStringArray()
var available_node_ids := PackedStringArray()
var owned_student_ids := PackedStringArray([ROOT_STUDENT_ID])
var owned_costume_ids_go_ayoung := PackedStringArray(["basic_uniform"])
var equipped_costume_id_go_ayoung := "basic_uniform"
var equipped_skill_ids_go_ayoung := PackedStringArray()
var equipped_skill_ids_by_costume_go_ayoung: Dictionary = {}
var student_runtime_states: Dictionary = {}
var gold := 0
var owned_passive_ids := PackedStringArray()
var battle_win_count := 0

var node_rects: Dictionary = {}
var option_rects: Array[Rect2] = []
var hovered_reward_option := -1
var reward_skip_rect := Rect2()
var pending_node_id := ""
var reward_mode := ""
var reward_options: Array[Dictionary] = []
var pending_skill_reward: Dictionary = {}
var level_up_entries: Array[Dictionary] = []
var pending_reward_summary := ""
var pending_mystery_title := ""
var pending_mystery_body := ""
var pending_mystery_scene := ""
var suspended_skill_options: Array[Dictionary] = []
var suspended_shop_options: Array[Dictionary] = []
var pending_shop_skill_index := -1
var shop_skill_press_index := -1
var shop_skill_press_started_msec := 0
var shop_skill_info_open := false
var shop_skill_info_option: Dictionary = {}
var shop_skill_info_close_rect := Rect2()
var shop_costume_reveal: Dictionary = {}
var shop_costume_reveal_confirm_rect := Rect2()
var field_message := "경로를 선택하세요."
var battle_node: Node
var active_battle_node_id := ""
var hovered_node_id := ""
var run_completed := false
var run_restart_rect := Rect2()


func _ready() -> void:
	_init_default_skills()
	_generate_map()
	_resolve_battle_node()
	map_open = start_open
	visible = start_open
	mouse_filter = Control.MOUSE_FILTER_STOP if start_open else Control.MOUSE_FILTER_IGNORE
	if start_open:
		call_deferred("_scroll_to_start")
	queue_redraw()


func _process(_delta: float) -> void:
	if _update_shop_skill_hold():
		queue_redraw()


func open_main_map() -> void:
	map_open = true
	visible = true
	mouse_filter = Control.MOUSE_FILTER_STOP
	_scroll_to_start()
	queue_redraw()


func force_open_for_tests() -> void:
	open_main_map()


func available_node_count_for_tests() -> int:
	return available_node_ids.size()


func map_node_count_for_tests() -> int:
	return map_nodes.size()


func map_kind_count_for_tests(kind: String) -> int:
	var count := 0
	for node: Dictionary in map_nodes:
		if String(node.get("kind", "")) == kind:
			count += 1
	return count


func run_completed_for_tests() -> bool:
	return run_completed


func force_boss_clear_for_tests() -> void:
	_complete_node("boss", "보스전 승리")


func reset_run_from_clear_for_tests() -> void:
	_reset_run_to_start("새 경로를 시작합니다.")


func force_skill_reward_for_tests() -> void:
	pending_node_id = available_node_ids[0] if not available_node_ids.is_empty() else ""
	reward_mode = "skill"
	pending_skill_reward.clear()
	reward_options = _skill_reward_options(1)
	queue_redraw()


func force_mystery_event_for_tests(outcome: String = "event") -> void:
	pending_node_id = available_node_ids[0] if not available_node_ids.is_empty() else ""
	reward_mode = "mystery_event"
	pending_skill_reward.clear()
	reward_options = _mystery_outcome_options(outcome, 1)
	_set_mystery_copy(outcome)
	queue_redraw()


func force_treasure_reward_for_tests() -> void:
	pending_node_id = available_node_ids[0] if not available_node_ids.is_empty() else ""
	reward_mode = "treasure_reward"
	pending_skill_reward.clear()
	reward_options = _treasure_reward_options(1)
	queue_redraw()


func apply_reward_option_for_tests(index: int) -> void:
	_apply_reward_option(index)


func reward_mode_for_tests() -> String:
	return reward_mode


func reward_option_count_for_tests() -> int:
	return reward_options.size()


func reward_option_action_for_tests(index: int) -> String:
	if index < 0 or index >= reward_options.size():
		return ""
	return String(reward_options[index].get("action", ""))


func gold_for_tests() -> int:
	return gold


func student_xp_for_tests(student_id: String) -> int:
	var state := _ensure_student_state(student_id)
	return int(state.get("xp", 0))


func student_level_for_tests(student_id: String) -> int:
	var state := _ensure_student_state(student_id)
	return int(state.get("level", 1))


func grant_xp_for_tests(amount: int) -> void:
	level_up_entries = _grant_xp_to_owned_students(amount)


func add_gold_for_tests(amount: int) -> void:
	_add_gold(amount)


func force_shop_for_tests() -> void:
	pending_node_id = available_node_ids[0] if not available_node_ids.is_empty() else ""
	_open_shop(1)


func equipped_skill_id_for_tests(slot: int) -> String:
	_init_default_skills()
	if slot < 0 or slot >= equipped_skill_ids_go_ayoung.size():
		return ""
	return equipped_skill_ids_go_ayoung[slot]


func equipped_skill_id_for_costume_for_tests(costume_id: String, slot: int) -> String:
	var loadout := _skill_loadout_for_costume(costume_id)
	if slot < 0 or slot >= loadout.size():
		return ""
	return loadout[slot]


func force_costume_gacha_for_tests() -> void:
	pending_node_id = available_node_ids[0] if not available_node_ids.is_empty() else ""
	reward_mode = "shop"
	pending_skill_reward.clear()
	var option := _costume_gacha_shop_option(1)
	reward_options.clear()
	if not option.is_empty():
		option["cost"] = 0
		reward_options.append(option)
	queue_redraw()


func equipped_costume_id_for_tests() -> String:
	return equipped_costume_id_go_ayoung


func battle_win_count_for_tests() -> int:
	return battle_win_count


func force_defeat_reset_for_tests() -> void:
	if available_node_ids.is_empty():
		return
	battle_win_count = 3
	cleared_node_ids.append("test_cleared")
	_add_owned_student("oh_heemin")
	_add_owned_ayoung_costume("ayoung_kunoichi")
	equipped_costume_id_go_ayoung = "ayoung_kunoichi"
	equipped_skill_ids_go_ayoung = PackedStringArray(["kunoichi_shuriken_throw"])
	equipped_skill_ids_by_costume_go_ayoung["ayoung_kunoichi"] = equipped_skill_ids_go_ayoung.duplicate()
	student_runtime_states[ROOT_STUDENT_ID] = {
		"level": 9,
		"hp": 0,
		"max_hp": 45,
		"mp": 0,
		"max_mp": 8,
		"attack": 20,
		"magic": 20
	}
	active_battle_node_id = available_node_ids[0]
	_on_battle_finished(false)


func owned_costume_ids_for_tests() -> PackedStringArray:
	return owned_costume_ids_go_ayoung


func equip_costume_for_tests(costume_id: String) -> void:
	_equip_ayoung_costume(costume_id)


func set_student_health_for_tests(student_id: String, hp: int) -> void:
	var state := _ensure_student_state(student_id)
	if state.is_empty():
		return
	state["hp"] = clampi(hp, 0, int(state.get("max_hp", 1)))
	_sync_state_health_ratio(state)


func student_health_ratio_for_tests(student_id: String) -> float:
	return _state_health_ratio(_ensure_student_state(student_id))


func owned_student_ids_for_hud() -> PackedStringArray:
	return owned_student_ids


func student_data_for_hud(student_id: String) -> Dictionary:
	var student := _student_with_equipped_costume(student_id)
	if student.is_empty():
		return {}
	var live_student := student.duplicate(true)
	var state := _ensure_student_state(student_id)
	for key: Variant in state.keys():
		live_student[key] = state[key]
	return live_student


func owned_costume_ids_for_hud(student_id: String) -> PackedStringArray:
	if student_id == ROOT_STUDENT_ID:
		return owned_costume_ids_go_ayoung
	return PackedStringArray()


func equipped_costume_id_for_hud(student_id: String) -> String:
	if student_id == ROOT_STUDENT_ID:
		return equipped_costume_id_go_ayoung
	return ""


func equip_costume_for_hud(student_id: String, costume_id: String) -> void:
	if student_id == ROOT_STUDENT_ID:
		_equip_ayoung_costume(costume_id)


func equipped_skill_ids_for_hud(student_id: String) -> PackedStringArray:
	if student_id == ROOT_STUDENT_ID:
		_init_default_skills()
		return equipped_skill_ids_go_ayoung
	var student := StudentDatabase.get_student_by_id(student_id)
	var result := PackedStringArray()
	if student.is_empty():
		return result
	for skill: Dictionary in StudentDatabase.get_equipped_skills(student):
		result.append(String(skill["id"]))
	return result


func student_runtime_state_for_hud(student_id: String) -> Dictionary:
	return _ensure_student_state(student_id).duplicate(true)


func owned_passives_for_hud() -> Array[Dictionary]:
	var passives: Array[Dictionary] = []
	for passive_id: String in owned_passive_ids:
		var passive := _passive_by_id(passive_id)
		if not passive.is_empty():
			passives.append(passive.duplicate(true))
	return passives


func grant_passive_for_tests(passive_id: String) -> void:
	var passive := _passive_by_id(passive_id)
	if not passive.is_empty():
		_add_passive_reward(passive)


func passive_pool_count_for_tests() -> int:
	return PASSIVE_REWARD_POOL.size()


func passive_pool_for_tests() -> Array[Dictionary]:
	var pool: Array[Dictionary] = []
	for passive: Dictionary in PASSIVE_REWARD_POOL:
		pool.append(passive.duplicate(true))
	return pool


func passive_for_tests(passive_id: String) -> Dictionary:
	return _passive_by_id(passive_id).duplicate(true)


func _generate_map() -> void:
	rng.randomize()
	map_nodes.clear()
	node_index_by_id.clear()
	cleared_node_ids.clear()
	available_node_ids.clear()

	var current_columns := PackedInt32Array()
	for path_index: int in range(PATH_COUNT):
		current_columns.append(rng.randi_range(0, COLUMN_COUNT - 1))

	for floor: int in range(BOSS_FLOOR):
		var next_columns := PackedInt32Array()
		for path_index: int in range(PATH_COUNT):
			var column: int = current_columns[path_index]
			var node_id := _node_id(floor, column)
			_ensure_node(floor, column)

			if floor < BOSS_FLOOR - 1:
				var next_column: int = clampi(column + rng.randi_range(-1, 1), 0, COLUMN_COUNT - 1)
				next_columns.append(next_column)
				var child_id := _node_id(floor + 1, next_column)
				_ensure_node(floor + 1, next_column)
				_connect_nodes(node_id, child_id)
			else:
				_ensure_boss_node()
				_connect_nodes(node_id, "boss")
		current_columns = next_columns

	for node: Dictionary in map_nodes:
		if int(node["floor"]) == 0 and not available_node_ids.has(String(node["id"])):
			available_node_ids.append(String(node["id"]))
	_ensure_map_has_kind("mystery", 1, BOSS_FLOOR - 2)


func _ensure_map_has_kind(kind: String, min_floor: int, max_floor: int) -> void:
	for node: Dictionary in map_nodes:
		if String(node.get("kind", "")) == kind:
			return
	for node: Dictionary in map_nodes:
		var floor := int(node.get("floor", -1))
		if floor < min_floor or floor > max_floor:
			continue
		if String(node.get("kind", "")) == "boss":
			continue
		node["kind"] = kind
		node["title"] = _kind_label(kind)
		return


func _ensure_node(floor: int, column: int) -> void:
	var id := _node_id(floor, column)
	if node_index_by_id.has(id):
		return

	var node := {
		"id": id,
		"floor": floor,
		"column": column,
		"x_jitter": rng.randf_range(-0.035, 0.035),
		"kind": _roll_kind_for_floor(floor),
		"title": "",
		"parents": PackedStringArray(),
		"children": PackedStringArray()
	}
	node["title"] = _kind_label(String(node["kind"]))
	node_index_by_id[id] = map_nodes.size()
	map_nodes.append(node)


func _ensure_boss_node() -> void:
	if node_index_by_id.has("boss"):
		return
	var node := {
		"id": "boss",
		"floor": BOSS_FLOOR,
		"column": COLUMN_COUNT / 2,
		"x_jitter": 0.0,
		"kind": "boss",
		"title": "보스",
		"parents": PackedStringArray(),
		"children": PackedStringArray()
	}
	node_index_by_id["boss"] = map_nodes.size()
	map_nodes.append(node)


func _connect_nodes(parent_id: String, child_id: String) -> void:
	var parent := _node_by_id(parent_id)
	var child := _node_by_id(child_id)
	if parent.is_empty() or child.is_empty():
		return

	var children: PackedStringArray = parent["children"]
	if not children.has(child_id):
		children.append(child_id)
		parent["children"] = children

	var parents: PackedStringArray = child["parents"]
	if not parents.has(parent_id):
		parents.append(parent_id)
		child["parents"] = parents


func _roll_kind_for_floor(floor: int) -> String:
	if floor == 0:
		return "enemy"
	if floor == 7:
		return "treasure"
	if floor == BOSS_FLOOR - 1:
		return "rest"

	var roll := rng.randf()
	if floor <= 2:
		if roll < 0.38:
			return "enemy"
		if roll < 0.68:
			return "mystery"
		if roll < 0.84:
			return "treasure"
		return "rest"
	if floor >= 5 and roll < 0.07:
		return "elite"
	if roll < 0.35:
		return "enemy"
	if roll < 0.66:
		return "mystery"
	if roll < 0.80:
		return "shop"
	if roll < 0.92:
		return "rest"
	return "treasure"


func _gui_input(event: InputEvent) -> void:
	if not map_open:
		return
	if event is InputEventMouseButton:
		_handle_mouse_button(event as InputEventMouseButton)
	elif event is InputEventMouseMotion:
		_handle_mouse_motion(event as InputEventMouseMotion)


func _handle_mouse_button(event: InputEventMouseButton) -> void:
	if run_completed:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed and run_restart_rect.has_point(event.position):
			_reset_run_to_start("새 경로를 시작합니다.")
			queue_redraw()
		accept_event()
		return
	if event.button_index == MOUSE_BUTTON_WHEEL_DOWN and event.pressed:
		_set_scroll(scroll_y + 120.0)
		accept_event()
		return
	if event.button_index == MOUSE_BUTTON_WHEEL_UP and event.pressed:
		_set_scroll(scroll_y - 120.0)
		accept_event()
		return
	if event.button_index != MOUSE_BUTTON_LEFT:
		return

	if reward_mode != "":
		hovered_node_id = ""
		if not shop_costume_reveal.is_empty():
			if event.pressed and shop_costume_reveal_confirm_rect.has_point(event.position):
				_dismiss_shop_costume_reveal()
				queue_redraw()
			accept_event()
			return
		if shop_skill_info_open:
			if not event.pressed:
				_reset_shop_skill_press()
			elif shop_skill_info_close_rect.has_point(event.position):
				_close_shop_skill_info()
				queue_redraw()
			accept_event()
			return
		if event.pressed:
			if reward_skip_rect.has_point(event.position):
				_reset_shop_skill_press()
				_skip_reward()
				accept_event()
				queue_redraw()
				return
			for index: int in range(option_rects.size()):
				if option_rects[index].has_point(event.position):
					if reward_mode == "shop" and index < reward_options.size() and String(reward_options[index].get("action", "")) == "shop_skill":
						_start_shop_skill_press(index)
						accept_event()
						return
					_apply_reward_option(index)
					accept_event()
					queue_redraw()
					return
			accept_event()
			return
		if shop_skill_press_index >= 0:
			var pressed_index := shop_skill_press_index
			var released_on_card := pressed_index < option_rects.size() and option_rects[pressed_index].has_point(event.position)
			_reset_shop_skill_press()
			if released_on_card:
				_apply_reward_option(pressed_index)
				queue_redraw()
			accept_event()
		return

	if event.pressed:
		drag_active = true
		drag_last_y = event.position.y
		drag_distance = 0.0
		hovered_node_id = ""
		accept_event()
		return

	if drag_active:
		drag_active = false
		if drag_distance < 8.0:
			_try_activate_node_at(event.position)
		accept_event()
		queue_redraw()


func _handle_mouse_motion(event: InputEventMouseMotion) -> void:
	if reward_mode != "":
		if shop_skill_info_open or not shop_costume_reveal.is_empty():
			if hovered_reward_option != -1:
				hovered_reward_option = -1
				queue_redraw()
			return
		if shop_skill_press_index >= 0 and (shop_skill_press_index >= option_rects.size() or not option_rects[shop_skill_press_index].has_point(event.position)):
			_reset_shop_skill_press()
		var next_hover := -1
		for index: int in range(option_rects.size()):
			if option_rects[index].has_point(event.position):
				next_hover = index
				break
		if next_hover != hovered_reward_option:
			hovered_reward_option = next_hover
			queue_redraw()
		return
	if run_completed:
		if hovered_node_id != "":
			hovered_node_id = ""
			queue_redraw()
		return
	if not drag_active:
		_set_hovered_node_at(event.position)
		return
	var delta_y := event.position.y - drag_last_y
	drag_last_y = event.position.y
	drag_distance += abs(delta_y)
	_set_scroll(scroll_y - delta_y)
	accept_event()


func _start_shop_skill_press(index: int) -> void:
	shop_skill_press_index = index
	shop_skill_press_started_msec = Time.get_ticks_msec()


func _reset_shop_skill_press() -> void:
	shop_skill_press_index = -1
	shop_skill_press_started_msec = 0


func _update_shop_skill_hold() -> bool:
	if shop_skill_press_index < 0 or reward_mode != "shop" or shop_skill_info_open or not shop_costume_reveal.is_empty():
		return false
	if shop_skill_press_index >= reward_options.size():
		_reset_shop_skill_press()
		return false
	if Time.get_ticks_msec() - shop_skill_press_started_msec < SHOP_SKILL_INFO_HOLD_MSEC:
		return false
	var option: Dictionary = reward_options[shop_skill_press_index]
	if String(option.get("action", "")) != "shop_skill":
		_reset_shop_skill_press()
		return false
	shop_skill_info_option = option.duplicate(true)
	shop_skill_info_open = true
	return true


func _close_shop_skill_info() -> void:
	shop_skill_info_open = false
	shop_skill_info_option.clear()
	shop_skill_info_close_rect = Rect2()
	_reset_shop_skill_press()


func _dismiss_shop_costume_reveal() -> void:
	shop_costume_reveal.clear()
	shop_costume_reveal_confirm_rect = Rect2()


func _set_hovered_node_at(position: Vector2) -> void:
	var next_hover := ""
	for node_id: Variant in node_rects.keys():
		var id := String(node_id)
		var rect: Rect2 = node_rects[node_id]
		if rect.has_point(position) and _is_node_available(id):
			next_hover = id
			break
	if hovered_node_id == next_hover:
		return
	hovered_node_id = next_hover
	queue_redraw()


func _try_activate_node_at(position: Vector2) -> void:
	for node_id: Variant in node_rects.keys():
		var id := String(node_id)
		var rect: Rect2 = node_rects[node_id]
		if rect.has_point(position) and _is_node_available(id):
			hovered_node_id = ""
			_activate_node(id)
			return


func _draw() -> void:
	if not map_open:
		return
	var font := ThemeDB.fallback_font
	_draw_backdrop()
	_draw_paper()
	_draw_route_lines()
	_draw_route_nodes(font)
	_draw_overlay(font)
	if reward_mode != "":
		_draw_reward_popup(font)
	elif run_completed:
		_draw_run_complete_popup(font)


func _draw_backdrop() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color("#080a10"))
	draw_rect(Rect2(0, 0, size.x, size.y), Color(0.02, 0.03, 0.05, 0.72))


func _draw_paper() -> void:
	var rect := _map_content_rect()
	var screen_rect := Rect2(rect.position - Vector2(0, scroll_y), rect.size)
	draw_style_box(_rounded_style(Color("#c8c0b3"), Color("#171923"), 5, 18), screen_rect)
	draw_style_box(_rounded_style(Color("#d8d0c3"), Color("#7b746a"), 1, 10), screen_rect.grow(-16))

	for index: int in range(180):
		var x := screen_rect.position.x + fposmod(float(index * 91 + 17), screen_rect.size.x)
		var y := screen_rect.position.y + fposmod(float(index * 47 + 31), screen_rect.size.y)
		var alpha := 0.025 + 0.025 * sin(float(index) * 1.33)
		draw_circle(Vector2(x, y), 1.2 + float(index % 3), Color(0.18, 0.16, 0.13, alpha))


func _draw_route_lines() -> void:
	var content_rect := _map_content_rect()
	for node: Dictionary in map_nodes:
		var to_pos := _node_screen_position(node, content_rect)
		for parent_id: String in _node_parents(node):
			var parent := _node_by_id(parent_id)
			if parent.is_empty():
				continue
			var from_pos := _node_screen_position(parent, content_rect)
			var active := cleared_node_ids.has(parent_id) and (_is_node_available(String(node["id"])) or cleared_node_ids.has(String(node["id"])))
			var line_color := Color("#1f2230") if active else Color(0.22, 0.21, 0.23, 0.36)
			_draw_dashed_line(from_pos, to_pos, line_color, 4.2 if active else 2.5, 12.0, 9.0)


func _draw_route_nodes(font: Font) -> void:
	node_rects.clear()
	var content_rect := _map_content_rect()
	for node: Dictionary in map_nodes:
		var node_id := String(node["id"])
		var kind := String(node["kind"])
		var position := _node_screen_position(node, content_rect)
		var radius := _node_radius(kind)
		var selected := _is_node_available(node_id)
		var cleared := cleared_node_ids.has(node_id)
		node_rects[node_id] = Rect2(position - Vector2(radius + 16, radius + 16), Vector2(radius * 2.0 + 32.0, radius * 2.0 + 32.0))

		var symbol := Color("#201e22")
		if not selected and not cleared:
			symbol = Color(0.22, 0.21, 0.23, 0.42)
		if cleared:
			symbol = Color(0.22, 0.21, 0.23, 0.58)

		if selected:
			draw_arc(position, radius + 7.0, 0.0, TAU, 48, Color("#fff8ea", 0.52), 2.2, true)
		if node_id == hovered_node_id:
			draw_circle(position, radius + 11.0, Color("#fff8ea", 0.10))
			draw_arc(position, radius + 11.0, 0.0, TAU, 48, Color("#fff8ea", 0.86), 2.8, true)
		_draw_symbol(kind, position, radius, symbol, font)


func _draw_symbol(kind: String, center: Vector2, radius: float, color: Color, font: Font) -> void:
	var icon_texture: Texture2D = MAP_ICON_TEXTURES.get(kind, null)
	if icon_texture != null:
		var icon_size := Vector2.ONE * radius * 2.0
		var icon_rect := Rect2(center - icon_size * 0.5, icon_size)
		draw_texture_rect(icon_texture, icon_rect, false, Color(1, 1, 1, color.a))
		return

	match kind:
		"enemy":
			draw_circle(center + Vector2(-radius * 0.32, -radius * 0.08), radius * 0.15, color)
			draw_circle(center + Vector2(radius * 0.32, -radius * 0.08), radius * 0.15, color)
			draw_line(center + Vector2(-radius * 0.42, radius * 0.28), center + Vector2(radius * 0.42, radius * 0.28), color, 4.0, true)
			draw_arc(center + Vector2(-radius * 0.58, -radius * 0.30), radius * 0.26, -PI * 0.1, PI * 1.0, 18, color, 4.0, true)
			draw_arc(center + Vector2(radius * 0.58, -radius * 0.30), radius * 0.26, 0.0, PI * 1.1, 18, color, 4.0, true)
		"elite":
			draw_circle(center + Vector2(-radius * 0.30, -radius * 0.04), radius * 0.14, Color("#8f2f3f"))
			draw_circle(center + Vector2(radius * 0.30, -radius * 0.04), radius * 0.14, Color("#8f2f3f"))
			draw_line(center + Vector2(-radius * 0.46, radius * 0.30), center + Vector2(radius * 0.46, radius * 0.30), color, 5.0, true)
			draw_colored_polygon(PackedVector2Array([
				center + Vector2(0, -radius * 0.72),
				center + Vector2(radius * 0.16, -radius * 0.30),
				center + Vector2(-radius * 0.16, -radius * 0.30)
			]), Color("#8f2f3f"))
		"mystery":
			draw_string(font, center + Vector2(-radius * 0.42, radius * 0.42), "?", HORIZONTAL_ALIGNMENT_CENTER, radius * 0.84, int(radius * 1.28), color)
		"shop":
			draw_colored_polygon(PackedVector2Array([
				center + Vector2(-radius * 0.48, radius * 0.30),
				center + Vector2(radius * 0.48, radius * 0.30),
				center + Vector2(radius * 0.34, -radius * 0.12),
				center + Vector2(-radius * 0.34, -radius * 0.12)
			]), color)
			draw_arc(center + Vector2(0, -radius * 0.12), radius * 0.30, PI, TAU, 20, color, 4.0, true)
		"treasure":
			draw_rect(Rect2(center + Vector2(-radius * 0.48, -radius * 0.10), Vector2(radius * 0.96, radius * 0.48)), color)
			draw_line(center + Vector2(-radius * 0.44, -radius * 0.10), center + Vector2(radius * 0.44, -radius * 0.10), Color("#d8d0c3"), 2.0, true)
			draw_circle(center + Vector2(0, radius * 0.12), radius * 0.08, Color("#d8d0c3"))
		"rest":
			draw_colored_polygon(PackedVector2Array([
				center + Vector2(0, -radius * 0.62),
				center + Vector2(radius * 0.34, radius * 0.12),
				center + Vector2(0, radius * 0.50),
				center + Vector2(-radius * 0.34, radius * 0.12)
			]), Color("#9b4031"))
			draw_line(center + Vector2(-radius * 0.42, radius * 0.42), center + Vector2(radius * 0.42, radius * 0.42), color, 4.0, true)
		"boss":
			draw_rect(Rect2(center + Vector2(-radius * 0.42, -radius * 0.34), Vector2(radius * 0.84, radius * 0.74)), color)
			draw_colored_polygon(PackedVector2Array([
				center + Vector2(-radius * 0.52, -radius * 0.34),
				center + Vector2(0, -radius * 0.72),
				center + Vector2(radius * 0.52, -radius * 0.34)
			]), color)
			draw_rect(Rect2(center + Vector2(-radius * 0.14, radius * 0.04), Vector2(radius * 0.28, radius * 0.36)), Color("#d8d0c3"))


func _draw_overlay(font: Font) -> void:
	var legend := Rect2(size.x - LEGEND_WIDTH - 18, 72, LEGEND_WIDTH, 278)
	draw_style_box(_rounded_style(Color(0.05, 0.06, 0.08, 0.72), Color("#3d4050"), 1, 10), legend)
	var entries := [["enemy", "적"], ["elite", "엘리트"], ["mystery", "미지"], ["shop", "상점"], ["treasure", "보물"], ["rest", "휴식"]]
	for index: int in range(entries.size()):
		var y := legend.position.y + 34 + index * 38
		var kind := String(entries[index][0])
		_draw_symbol(kind, Vector2(legend.position.x + 30, y - 6), 13, Color("#201e22"), font)
		draw_string(font, Vector2(legend.position.x + 56, y), String(entries[index][1]), HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#eee4d0"))
	draw_line(legend.position + Vector2(16, 246), legend.position + Vector2(legend.size.x - 16, 246), Color(0.93, 0.89, 0.82, 0.34), 1.0, true)
	draw_string(font, legend.position + Vector2(20, 270), "골드 " + str(gold), HORIZONTAL_ALIGNMENT_LEFT, legend.size.x - 40, 16, Color("#f5d06f"))

	var hint := Rect2(size.x - LEGEND_WIDTH - 18, size.y - 62, LEGEND_WIDTH, 38)
	draw_style_box(_rounded_style(Color(0.05, 0.06, 0.08, 0.72), Color("#3d4050"), 1, 8), hint)
	draw_string(font, hint.position + Vector2(0, 25), "드래그 / 휠", HORIZONTAL_ALIGNMENT_CENTER, hint.size.x, 13, Color("#cfc7b8"))


func _draw_run_complete_popup(font: Font) -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.02, 0.03, 0.06, 0.58))
	var panel := Rect2((size - Vector2(520.0, 238.0)) * 0.5, Vector2(520.0, 238.0))
	draw_style_box(_rounded_style(Color("#fff8ea"), Color("#172033"), 5, 18), panel)
	draw_style_box(_rounded_style(Color("#fffdf6"), Color("#d6c49d"), 1, 12), panel.grow(-12))
	draw_string(font, panel.position + Vector2(0, 70), "이세계 돌파", HORIZONTAL_ALIGNMENT_CENTER, panel.size.x, 34, Color("#17253a"))
	draw_string(font, panel.position + Vector2(0, 112), "나들목고로 돌아갈 길을 열었습니다.", HORIZONTAL_ALIGNMENT_CENTER, panel.size.x, 16, Color("#52616f"))
	run_restart_rect = Rect2(panel.position + Vector2(150.0, 156.0), Vector2(220.0, 48.0))
	draw_style_box(_rounded_style(Color("#dff0ff"), Color("#24466e"), 3, 12), run_restart_rect)
	draw_string(font, run_restart_rect.position + Vector2(0, 32), "처음으로", HORIZONTAL_ALIGNMENT_CENTER, run_restart_rect.size.x, 22, Color("#17253a"))


func _draw_reward_popup(font: Font) -> void:
	option_rects.clear()
	reward_skip_rect = Rect2()
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.02, 0.03, 0.06, 0.60))

	if reward_mode == "level_up" or reward_mode == "level_up_rest":
		_draw_level_up_popup(font)
		return

	if reward_mode == "skill" or reward_mode == "skill_replace":
		_draw_skill_card_popup(font)
		return

	if reward_mode == "mystery_event":
		_draw_mystery_event_popup(font)
		return

	if reward_mode == "shop":
		_draw_shop_page(font)
		return

	if reward_mode == "treasure_reward":
		_draw_treasure_reward_popup(font)
		return

	var popup_height: float = max(300.0, 146.0 + reward_options.size() * 58.0)
	var popup := Rect2((size - Vector2(610, popup_height)) * 0.5, Vector2(610, popup_height))
	draw_style_box(_rounded_style(Color("#e6decc"), Color("#1f2230"), 4, 12), popup)
	draw_style_box(_rounded_style(Color("#f3eddd"), Color("#8c7f67"), 1, 8), popup.grow(-10))

	draw_string(font, popup.position + Vector2(32, 54), _reward_popup_title(), HORIZONTAL_ALIGNMENT_LEFT, -1, 27, Color("#1f2230"))
	draw_string(font, popup.position + Vector2(32, 80), _reward_popup_subtitle(), HORIZONTAL_ALIGNMENT_LEFT, popup.size.x - 64, 14, Color("#596070"))

	for index: int in range(reward_options.size()):
		var option: Dictionary = reward_options[index]
		var rect := Rect2(popup.position + Vector2(32, 106 + index * 58), Vector2(popup.size.x - 64, 46))
		option_rects.append(rect)
		var affordable := int(option.get("cost", 0)) <= gold
		var fill := Color("#f7f2e6") if affordable else Color("#ece5d8")
		var border := Color("#34405c") if affordable else Color("#9b9280")
		var name_color := Color("#1f2230") if affordable else Color("#817769")
		var detail_color := Color("#596070") if affordable else Color("#8e8474")
		draw_style_box(_rounded_style(fill, border, 2, 7), rect)
		var name_x := 18.0
		var detail_x := 238.0
		if String(option.get("action", "")) == "passive":
			_draw_passive_icon(option, Rect2(rect.position + Vector2(10, 5), Vector2(36, 36)), affordable)
			name_x = 58.0
			detail_x = 250.0
		draw_string(font, rect.position + Vector2(name_x, 29), String(option.get("name", "선택")), HORIZONTAL_ALIGNMENT_LEFT, detail_x - name_x - 18.0, 19, name_color)
		draw_string(font, rect.position + Vector2(detail_x, 29), String(option.get("detail", "")), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - detail_x - 14.0, 14, detail_color)


func _reward_popup_title() -> String:
	match reward_mode:
		"mystery_event":
			return "미지 이벤트"
		"rest_event":
			return "휴식 지점"
		"companion":
			return "동료 선택"
		"battle_reward":
			return "전투 보상"
		"elite_reward":
			return "엘리트 보상"
		"treasure_reward":
			return "보물 선택"
		"shop":
			return "상점"
		_:
			return "이벤트"


func _reward_popup_subtitle() -> String:
	match reward_mode:
		"mystery_event":
			return "갈림길에서 행동을 고르세요."
		"rest_event":
			return "회복할지, 경험치를 얻는 훈련을 할지 고르세요."
		"companion":
			return "함께 움직일 학생을 고르세요."
		"battle_reward":
			return pending_reward_summary + "  추가 보상을 하나 고르세요."
		"elite_reward":
			return pending_reward_summary + "  강한 전리품을 하나 고르세요."
		"treasure_reward":
			return "가져갈 전리품을 하나 고르세요."
		"shop":
			return "보유 골드 " + str(gold) + "  필요한 물건을 하나 고르세요."
		_:
			return ""


func _draw_shop_page(font: Font) -> void:
	var page_size := Vector2(min(size.x - 80.0, 1240.0), min(size.y - 60.0, 700.0))
	var page := Rect2((size - page_size) * 0.5, page_size)
	_draw_shop_cloth(page, font)

	var header := Rect2(page.position + Vector2(28, 24), Vector2(page.size.x - 56, 70))
	draw_style_box(_rounded_style(Color("#172a35"), Color("#0b1820"), 2, 10), header)
	draw_string(font, header.position + Vector2(24, 45), "상점", HORIZONTAL_ALIGNMENT_LEFT, 180, 30, Color("#fff4d4"))
	draw_string(font, header.position + Vector2(142, 42), "오늘의 물품", HORIZONTAL_ALIGNMENT_LEFT, 200, 15, Color("#9fc1b4"))
	_draw_gold_purse(Rect2(header.end - Vector2(216, 52), Vector2(190, 38)), font)

	var sidebar := Rect2(page.position + Vector2(28, 112), Vector2(170, page.size.y - 140))
	draw_style_box(_rounded_style(Color("#1c3b43"), Color("#10252e"), 2, 14), sidebar)
	var face_center := sidebar.position + Vector2(sidebar.size.x * 0.5, 62)
	draw_circle(face_center, 32, Color("#d9c89c"))
	draw_circle(face_center + Vector2(-10, -3), 3, Color("#172a35"))
	draw_circle(face_center + Vector2(10, -3), 3, Color("#172a35"))
	draw_line(face_center + Vector2(-9, 12), face_center + Vector2(9, 12), Color("#172a35"), 2.0, true)
	draw_string(font, sidebar.position + Vector2(12, 122), "나들목 상인", HORIZONTAL_ALIGNMENT_CENTER, sidebar.size.x - 24, 15, Color("#9fc1b4"))
	draw_string(font, sidebar.position + Vector2(12, 154), "잘 골라 봐.", HORIZONTAL_ALIGNMENT_CENTER, sidebar.size.x - 24, 18, Color("#fff2d6"))
	var wallet_label := Rect2(sidebar.position + Vector2(16, 184), Vector2(sidebar.size.x - 32, 82))
	draw_style_box(_rounded_style(Color("#f0d38b"), Color("#7e6232"), 2, 10), wallet_label)
	draw_string(font, wallet_label.position + Vector2(18, 27), "보유 골드", HORIZONTAL_ALIGNMENT_LEFT, wallet_label.size.x - 36, 13, Color("#59431f"))
	draw_string(font, wallet_label.position + Vector2(18, 64), str(gold), HORIZONTAL_ALIGNMENT_LEFT, wallet_label.size.x - 36, 30, Color("#2b2418"))

	var content := Rect2(Vector2(sidebar.end.x + 20.0, sidebar.position.y), Vector2(page.end.x - sidebar.end.x - 48.0, sidebar.size.y))
	draw_string(font, content.position + Vector2(0, 20), "스킬", HORIZONTAL_ALIGNMENT_LEFT, 90, 18, Color("#24333d"))
	draw_line(content.position + Vector2(58, 14), content.position + Vector2(content.size.x, 14), Color("#9f8b58"), 1.5, true)

	var skill_gap := 10.0
	var skill_top := content.position.y + 34.0
	var skill_height := 252.0
	var skill_width := (content.size.x - skill_gap * 4.0) / 5.0
	var lower_top := skill_top + skill_height + 30.0
	var lower_height := content.end.y - lower_top
	var costume_width := 248.0
	var relic_gap := 10.0
	var relic_start_x := content.position.x + costume_width + 22.0
	var relic_width := (content.end.x - relic_start_x - relic_gap * 2.0) / 3.0
	var skill_slot := 0
	var relic_slot := 0
	for index: int in range(reward_options.size()):
		var option: Dictionary = reward_options[index]
		var action := String(option.get("action", ""))
		var rect := Rect2()
		if action == "shop_skill":
			rect = Rect2(Vector2(content.position.x + skill_slot * (skill_width + skill_gap), skill_top), Vector2(skill_width, skill_height))
			skill_slot += 1
		elif action == "shop_passive":
			rect = Rect2(Vector2(relic_start_x + relic_slot * (relic_width + relic_gap), lower_top), Vector2(relic_width, lower_height))
			relic_slot += 1
		elif action == "shop_costume_gacha":
			rect = Rect2(Vector2(content.position.x, lower_top), Vector2(costume_width, lower_height))
		else:
			continue
		option_rects.append(rect)
		if action == "shop_skill":
			_draw_shop_skill_card(option, rect, font, index == hovered_reward_option)
		elif action == "shop_passive":
			_draw_shop_item(option, rect, font, index == hovered_reward_option)
		else:
			_draw_shop_costume_box(option, rect, font, index == hovered_reward_option)

	draw_string(font, Vector2(content.position.x, lower_top - 8.0), "코스튬", HORIZONTAL_ALIGNMENT_LEFT, costume_width, 15, Color("#6a537e"))
	draw_string(font, Vector2(relic_start_x, lower_top - 8.0), "유물", HORIZONTAL_ALIGNMENT_LEFT, content.end.x - relic_start_x, 15, Color("#7a6128"))

	reward_skip_rect = Rect2(sidebar.position + Vector2(16.0, sidebar.size.y - 62.0), Vector2(sidebar.size.x - 32.0, 42))
	var back_points := PackedVector2Array([
		reward_skip_rect.position + Vector2(0, 0),
		reward_skip_rect.position + Vector2(reward_skip_rect.size.x - 12, 0),
		reward_skip_rect.position + Vector2(reward_skip_rect.size.x, reward_skip_rect.size.y * 0.5),
		reward_skip_rect.position + Vector2(reward_skip_rect.size.x - 12, reward_skip_rect.size.y),
		reward_skip_rect.position + Vector2(0, reward_skip_rect.size.y),
	])
	draw_colored_polygon(back_points, Color("#c74d3f"))
	draw_polyline(back_points + PackedVector2Array([back_points[0]]), Color("#76291f"), 2.0, true)
	draw_string(font, reward_skip_rect.position + Vector2(0, 29), "나가기", HORIZONTAL_ALIGNMENT_CENTER, reward_skip_rect.size.x - 8, 18, Color("#fff7e7"))

	if shop_skill_info_open:
		_draw_shop_skill_info_popup(font)
	elif not shop_costume_reveal.is_empty():
		_draw_shop_costume_reveal(font)


func _draw_shop_skill_card(option: Dictionary, rect: Rect2, font: Font, hovered: bool) -> void:
	var cost := int(option.get("cost", 0))
	var affordable := gold >= cost
	var damage_type := String(option.get("damage_type", "보조"))
	var type_color := StudentDatabase.get_damage_type_color(damage_type)
	var rarity_color := _skill_rarity_color(option)
	var fill := Color("#fffaf0").lerp(rarity_color, 0.05) if affordable else Color("#ded9cf")
	var border := rarity_color.lightened(0.12) if hovered and affordable else (rarity_color if affordable else Color("#918979"))
	draw_style_box(_rounded_style(Color(0, 0, 0, 0.20), Color(0, 0, 0, 0), 0, 10), Rect2(rect.position + Vector2(4, 5), rect.size))
	draw_style_box(_rounded_style(fill, border, 3 if hovered else 2, 10), rect)
	var type_bar := Rect2(rect.position + Vector2(8, 8), Vector2(rect.size.x - 16, 28))
	draw_style_box(_rounded_style(Color(rarity_color, 0.92) if affordable else Color("#b9b1a3"), rarity_color.darkened(0.22) if affordable else Color("#8f8778"), 1, 8), type_bar)
	draw_string(font, type_bar.position + Vector2(10, 20), damage_type, HORIZONTAL_ALIGNMENT_LEFT, type_bar.size.x - 84, 13, Color.WHITE if affordable else Color("#6e675d"))
	draw_string(font, type_bar.position + Vector2(type_bar.size.x - 72, 20), StudentDatabase.skill_rarity(option), HORIZONTAL_ALIGNMENT_RIGHT, 62, 12, Color.WHITE if affordable else Color("#6e675d"))

	var art_size := minf(94.0, rect.size.x - 28.0)
	var art_rect := Rect2(rect.position + Vector2((rect.size.x - art_size) * 0.5, 42), Vector2(art_size, art_size))
	var custom_icon := _skill_custom_icon(option)
	if custom_icon != null:
		draw_texture_rect(custom_icon, art_rect, false, Color.WHITE if affordable else Color(0.58, 0.56, 0.52, 0.72))
	else:
		var icon := String(option.get("icon", "◆"))
		draw_string(font, art_rect.position + Vector2(0, art_rect.size.y * 0.68), icon, HORIZONTAL_ALIGNMENT_CENTER, art_rect.size.x, 38, Color(type_color, 0.95) if affordable else Color("#8f8778"))
	draw_string(font, rect.position + Vector2(10, 160), String(option.get("name", "스킬")), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 20, 18, Color("#17253a") if affordable else Color("#6e675d"))

	var owner_rect := Rect2(rect.position + Vector2(10, 169), Vector2(rect.size.x - 20, 28))
	draw_style_box(_rounded_style(Color(rarity_color, 0.10), Color(rarity_color, 0.32), 1, 8), owner_rect)
	var owner_label := String(option.get("student_name", "학생")) + " · " + String(option.get("costume_name", "기본"))
	draw_string(font, owner_rect.position + Vector2(6, 19), owner_label, HORIZONTAL_ALIGNMENT_CENTER, owner_rect.size.x - 12, 11, Color("#435260"))

	var price_rect := Rect2(rect.position + Vector2((rect.size.x - 82.0) * 0.5, rect.size.y - 34.0), Vector2(82, 28))
	draw_style_box(_rounded_style(Color("#f0d38b") if affordable else Color("#e2c5bc"), Color("#8f7640") if affordable else Color("#a85b50"), 2 if not affordable else 1, 12), price_rect)
	draw_circle(price_rect.position + Vector2(17, 14), 7, Color("#d9a734") if affordable else Color("#a99f8a"))
	draw_string(font, price_rect.position + Vector2(30, 20), str(cost), HORIZONTAL_ALIGNMENT_LEFT, 42, 14, Color("#453314") if affordable else Color("#6f534d"))


func _draw_shop_costume_box(option: Dictionary, rect: Rect2, font: Font, hovered: bool) -> void:
	var cost := int(option.get("cost", 0))
	var affordable := gold >= cost
	var accent := Color("#8f5fb3")
	var border := accent.lightened(0.16) if hovered and affordable else (accent if affordable else Color("#8f8778"))
	draw_style_box(_rounded_style(Color(0, 0, 0, 0.20), Color(0, 0, 0, 0), 0, 12), Rect2(rect.position + Vector2(4, 5), rect.size))
	draw_style_box(_rounded_style(Color("#f8f0ff") if affordable else Color("#ded8df"), border, 3 if hovered else 2, 12), rect)
	var box_rect := Rect2(rect.position + Vector2(18, 18), Vector2(86, rect.size.y - 36))
	draw_style_box(_rounded_style(Color("#3b2748"), Color("#c39add"), 3, 10), box_rect)
	draw_string(font, box_rect.position + Vector2(0, box_rect.size.y * 0.5 + 17), "?", HORIZONTAL_ALIGNMENT_CENTER, box_rect.size.x, 48, Color("#efd7ff"))
	draw_string(font, rect.position + Vector2(120, 44), "미스터리 박스", HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 134, 20, Color("#3f2850"))
	draw_string(font, rect.position + Vector2(120, 70), "코스튬", HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 134, 13, Color("#8f5fb3"))
	var detail_rect := Rect2(rect.position + Vector2(120, 82), Vector2(rect.size.x - 134, 48))
	_draw_wrapped_text(font, String(option.get("detail", "미보유 코스튬 1개")), detail_rect, 12, 17.0, Color("#62566a"))
	var price_rect := Rect2(rect.end - Vector2(104, 48), Vector2(86, 32))
	draw_style_box(_rounded_style(Color("#f0d38b") if affordable else Color("#e2c5bc"), Color("#8f7640") if affordable else Color("#a85b50"), 2, 13), price_rect)
	draw_circle(price_rect.position + Vector2(18, 16), 7, Color("#d9a734") if affordable else Color("#a99f8a"))
	draw_string(font, price_rect.position + Vector2(32, 22), str(cost), HORIZONTAL_ALIGNMENT_LEFT, 42, 15, Color("#453314") if affordable else Color("#6f534d"))


func _draw_shop_skill_info_popup(font: Font) -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.01, 0.02, 0.03, 0.72))
	var popup := Rect2((size - Vector2(780, 470)) * 0.5, Vector2(780, 470))
	draw_style_box(_rounded_style(Color("#f2ead8"), Color("#172a35"), 4, 16), popup)
	draw_style_box(_rounded_style(Color("#fffaf0"), Color("#b9aa87"), 1, 11), popup.grow(-12))
	var card_rect := Rect2(popup.position + Vector2(30, 66), Vector2(250, 342))
	_draw_shop_skill_preview_card(shop_skill_info_option, card_rect, font)
	var content_x := card_rect.end.x + 34.0
	var content_width := popup.end.x - content_x - 34.0
	draw_string(font, Vector2(content_x, popup.position.y + 58), "스킬 상세", HORIZONTAL_ALIGNMENT_LEFT, content_width, 16, Color("#7a6a50"))
	draw_string(font, Vector2(content_x, popup.position.y + 100), String(shop_skill_info_option.get("name", "스킬")), HORIZONTAL_ALIGNMENT_LEFT, content_width, 28, Color("#17253a"))
	var owner_label := String(shop_skill_info_option.get("student_name", "학생")) + " · " + String(shop_skill_info_option.get("costume_name", "기본"))
	draw_string(font, Vector2(content_x, popup.position.y + 132), owner_label, HORIZONTAL_ALIGNMENT_LEFT, content_width, 15, Color("#596b78"))
	draw_line(Vector2(content_x, popup.position.y + 152), Vector2(content_x + content_width, popup.position.y + 152), Color("#c8b88f"), 1.5, true)
	var description_rect := Rect2(Vector2(content_x, popup.position.y + 176), Vector2(content_width, 104))
	_draw_wrapped_text(font, String(shop_skill_info_option.get("description", shop_skill_info_option.get("shop_detail", ""))), description_rect, 16, 24.0, Color("#344553"))
	var stat_panel := Rect2(Vector2(content_x, popup.position.y + 294), Vector2(content_width, 66))
	draw_style_box(_rounded_style(Color("#e9e2d1"), Color("#c8b88f"), 1, 9), stat_panel)
	_draw_wrapped_stat_text(font, String(shop_skill_info_option.get("detail", "")), stat_panel.grow(-14), 14, 19.0, Color("#31495d"))
	shop_skill_info_close_rect = Rect2(Vector2(content_x + content_width - 138, popup.end.y - 62), Vector2(138, 38))
	draw_style_box(_rounded_style(Color("#dff0ff"), Color("#24466e"), 2, 10), shop_skill_info_close_rect)
	draw_string(font, shop_skill_info_close_rect.position + Vector2(0, 26), "확인", HORIZONTAL_ALIGNMENT_CENTER, shop_skill_info_close_rect.size.x, 17, Color("#17253a"))


func _draw_shop_skill_preview_card(option: Dictionary, rect: Rect2, font: Font) -> void:
	var damage_type := String(option.get("damage_type", "보조"))
	var type_color := StudentDatabase.get_damage_type_color(damage_type)
	var rarity_color := _skill_rarity_color(option)
	draw_style_box(_rounded_style(Color("#fffaf0").lerp(rarity_color, 0.04), rarity_color.darkened(0.24), 3, 12), rect)
	draw_style_box(_rounded_style(Color(rarity_color, 0.08), Color(rarity_color, 0.36), 1, 9), rect.grow(-8))
	var type_bar := Rect2(rect.position + Vector2(12, 12), Vector2(rect.size.x - 24, 30))
	draw_style_box(_rounded_style(Color(rarity_color, 0.92), rarity_color.darkened(0.22), 1, 8), type_bar)
	draw_string(font, type_bar.position + Vector2(10, 21), damage_type, HORIZONTAL_ALIGNMENT_LEFT, type_bar.size.x - 90, 13, Color.WHITE)
	draw_string(font, type_bar.position + Vector2(type_bar.size.x - 80, 21), StudentDatabase.skill_rarity(option), HORIZONTAL_ALIGNMENT_RIGHT, 70, 12, Color.WHITE)

	var art_rect := Rect2(rect.position + Vector2(18, 54), Vector2(rect.size.x - 36, rect.size.x - 36))
	var custom_icon := _skill_custom_icon(option)
	if custom_icon != null:
		draw_texture_rect(custom_icon, art_rect, false)
	else:
		draw_string(font, art_rect.position + Vector2(0, art_rect.size.y * 0.60), String(option.get("icon", "◆")), HORIZONTAL_ALIGNMENT_CENTER, art_rect.size.x, 52, Color(type_color, 0.95))

	draw_string(font, rect.position + Vector2(14, 310), String(option.get("name", "스킬")), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 28, 21, Color("#17253a"))


func _skill_custom_icon(skill: Dictionary) -> Texture2D:
	return SkillIconRegistry.texture_for_skill(skill)


func _draw_shop_costume_reveal(font: Font) -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.01, 0.02, 0.03, 0.76))
	var popup := Rect2((size - Vector2(700, 470)) * 0.5, Vector2(700, 470))
	draw_style_box(_rounded_style(Color("#efe4f4"), Color("#523565"), 4, 18), popup)
	draw_style_box(_rounded_style(Color("#fff9ff"), Color("#b998c7"), 1, 12), popup.grow(-12))
	var portrait_rect := Rect2(popup.position + Vector2(30, 30), Vector2(250, 350))
	draw_style_box(_rounded_style(Color("#e3d5e8"), Color("#8f5fb3"), 2, 12), portrait_rect)
	var texture_value: Variant = shop_costume_reveal.get("texture")
	if texture_value is Texture2D:
		var texture := texture_value as Texture2D
		var source_region: Rect2 = shop_costume_reveal.get("region", Rect2(Vector2.ZERO, texture.get_size()))
		var image_rect := _fit_texture_region_rect(source_region, portrait_rect.grow(-8))
		draw_texture_rect_region(texture, image_rect, source_region)
	else:
		draw_string(font, portrait_rect.position + Vector2(0, 205), "?", HORIZONTAL_ALIGNMENT_CENTER, portrait_rect.size.x, 84, Color("#8f5fb3"))
	var content_x := portrait_rect.end.x + 38.0
	var content_width := popup.end.x - content_x - 34.0
	draw_string(font, Vector2(content_x, popup.position.y + 72), "코스튬 획득", HORIZONTAL_ALIGNMENT_LEFT, content_width, 18, Color("#8f5fb3"))
	draw_string(font, Vector2(content_x, popup.position.y + 122), String(shop_costume_reveal.get("name", "새 코스튬")), HORIZONTAL_ALIGNMENT_LEFT, content_width, 32, Color("#302038"))
	var student_label := String(shop_costume_reveal.get("student_name", "학생")) + " · " + String(shop_costume_reveal.get("rarity", ""))
	draw_string(font, Vector2(content_x, popup.position.y + 154), student_label, HORIZONTAL_ALIGNMENT_LEFT, content_width, 15, Color("#6e5876"))
	draw_line(Vector2(content_x, popup.position.y + 176), Vector2(content_x + content_width, popup.position.y + 176), Color("#c6aacd"), 1.5, true)
	var description_rect := Rect2(Vector2(content_x, popup.position.y + 204), Vector2(content_width, 116))
	_draw_wrapped_text(font, String(shop_costume_reveal.get("description", "새로운 코스튬을 획득했습니다.")), description_rect, 16, 24.0, Color("#493c50"))
	shop_costume_reveal_confirm_rect = Rect2(Vector2(content_x, popup.end.y - 76), Vector2(content_width, 44))
	draw_style_box(_rounded_style(Color("#8f5fb3"), Color("#523565"), 2, 11), shop_costume_reveal_confirm_rect)
	draw_string(font, shop_costume_reveal_confirm_rect.position + Vector2(0, 30), "확인", HORIZONTAL_ALIGNMENT_CENTER, shop_costume_reveal_confirm_rect.size.x, 19, Color.WHITE)


func _fit_texture_region_rect(source_region: Rect2, target_rect: Rect2) -> Rect2:
	if source_region.size.x <= 0.0 or source_region.size.y <= 0.0:
		return target_rect
	var scale := minf(target_rect.size.x / source_region.size.x, target_rect.size.y / source_region.size.y)
	var draw_size := source_region.size * scale
	var draw_position := Vector2(
		target_rect.position.x + (target_rect.size.x - draw_size.x) * 0.5,
		target_rect.end.y - draw_size.y
	)
	return Rect2(draw_position, draw_size)


func _draw_treasure_reward_popup(font: Font) -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color("#07121b"))
	var page := Rect2(Vector2(36, 32), size - Vector2(72, 64))
	draw_style_box(_rounded_style(Color("#1e3037"), Color("#77949d"), 3, 18), page)
	draw_style_box(_rounded_style(Color("#15232b"), Color("#2f4d58"), 1, 13), page.grow(-16))

	var stage_width: float = min(360.0, page.size.x * 0.34)
	var stage := Rect2(page.position + Vector2(44, 86), Vector2(stage_width, page.size.y - 142))
	_draw_treasure_chest_scene(stage, font)

	var content_x := stage.end.x + 44.0
	var content_width := page.end.x - content_x - 48.0
	var banner := Rect2(Vector2(content_x, page.position.y + 42), Vector2(content_width, 58))
	draw_style_box(_rounded_style(Color("#eadfbe"), Color("#8b7653"), 2, 12), banner)
	draw_string(font, banner.position + Vector2(0, 39), "보물 상자", HORIZONTAL_ALIGNMENT_CENTER, banner.size.x, 28, Color("#5d4a2e"))
	draw_string(font, Vector2(content_x + 16, page.position.y + 126), "가져갈 전리품을 챙기세요.", HORIZONTAL_ALIGNMENT_LEFT, content_width - 32, 18, Color("#fff2d8"))

	var option_area := Rect2(Vector2(content_x, page.position.y + 178), Vector2(content_width, page.size.y - 282))
	var card_height := 74.0
	for index: int in range(reward_options.size()):
		var option: Dictionary = reward_options[index]
		var rect := Rect2(option_area.position + Vector2(0, index * (card_height + 14.0)), Vector2(option_area.size.x, card_height))
		if rect.end.y > option_area.end.y:
			continue
		option_rects.append(rect)
		_draw_treasure_option_card(option, rect, font)

	reward_skip_rect = Rect2(page.end - Vector2(224, 72), Vector2(184, 46))
	_draw_treasure_skip_button(reward_skip_rect, font)


func _draw_treasure_chest_scene(rect: Rect2, font: Font) -> void:
	draw_style_box(_rounded_style(Color(0.02, 0.03, 0.04, 0.34), Color(0, 0, 0, 0), 0, 18), rect)
	var floor_points := PackedVector2Array([
		rect.position + Vector2(46, rect.size.y - 82),
		rect.position + Vector2(rect.size.x - 20, rect.size.y - 116),
		rect.position + Vector2(rect.size.x - 56, rect.size.y - 28),
		rect.position + Vector2(18, rect.size.y - 18)
	])
	draw_colored_polygon(floor_points, Color("#233c3f"))
	draw_polyline(floor_points + PackedVector2Array([floor_points[0]]), Color("#9e3d2f"), 3.0, true)
	var chest := Rect2(rect.position + Vector2(70, rect.size.y - 238), Vector2(174, 122))
	var lid := PackedVector2Array([
		chest.position + Vector2(12, 16),
		chest.position + Vector2(48, -20),
		chest.position + Vector2(chest.size.x - 30, -12),
		chest.position + Vector2(chest.size.x + 8, 24),
		chest.position + Vector2(chest.size.x - 12, 54),
		chest.position + Vector2(18, 48)
	])
	draw_colored_polygon(lid, Color("#6e4a2e"))
	draw_polyline(lid + PackedVector2Array([lid[0]]), Color("#e0c766"), 6.0, true)
	draw_style_box(_rounded_style(Color("#5b3826"), Color("#e0c766"), 5, 9), chest)
	draw_line(chest.position + Vector2(28, 8), chest.end - Vector2(28, chest.size.y - 8), Color("#e0c766"), 5.0, true)
	draw_line(chest.position + Vector2(16, 54), chest.end - Vector2(16, chest.size.y - 54), Color("#e0c766"), 5.0, true)
	draw_circle(chest.position + Vector2(chest.size.x * 0.5, 60), 20, Color("#efe3b3"))
	draw_circle(chest.position + Vector2(chest.size.x * 0.5, 60), 8, Color("#1f2026"))
	draw_string(font, rect.position + Vector2(24, 40), "✦", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color("#d6c37f"))
	draw_string(font, rect.position + Vector2(rect.size.x - 52, 96), "✦", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color("#d6c37f"))


func _draw_treasure_option_card(option: Dictionary, rect: Rect2, font: Font) -> void:
	var action := String(option.get("action", ""))
	var fill := Color("#234b53")
	var border := Color("#6fa4ad")
	var title_color := Color("#ffe07a")
	var detail_color := Color("#fff2d8")
	var points := PackedVector2Array([
		rect.position + Vector2(18, 0),
		rect.end - Vector2(18, rect.size.y),
		rect.end - Vector2(0, rect.size.y * 0.5),
		rect.end - Vector2(18, 0),
		rect.position + Vector2(18, rect.size.y),
		rect.position + Vector2(0, rect.size.y * 0.5)
	])
	draw_colored_polygon(points, fill)
	draw_polyline(points + PackedVector2Array([points[0]]), border, 2.5, true)
	var icon_rect := Rect2(rect.position + Vector2(24, 13), Vector2(48, 48))
	match action:
		"gold":
			_draw_treasure_gold_icon(icon_rect)
			draw_string(font, rect.position + Vector2(88, 30), String(option.get("name", "골드")), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 112, 19, title_color)
			draw_string(font, rect.position + Vector2(88, 53), String(option.get("detail", "")), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 112, 15, detail_color)
		"passive":
			_draw_passive_icon(option, icon_rect, true)
			draw_string(font, rect.position + Vector2(88, 30), String(option.get("name", "유물")), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 112, 19, title_color)
			draw_string(font, rect.position + Vector2(88, 53), String(option.get("detail", "")), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 112, 15, detail_color)
		_:
			draw_style_box(_rounded_style(Color("#fffaf0"), Color("#7fa4be"), 2, 8), icon_rect)
			draw_string(font, icon_rect.position + Vector2(0, 34), "◆", HORIZONTAL_ALIGNMENT_CENTER, icon_rect.size.x, 26, Color("#4d7da6"))
			draw_string(font, rect.position + Vector2(88, 30), String(option.get("name", "전리품")), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 112, 19, title_color)
			draw_string(font, rect.position + Vector2(88, 53), String(option.get("detail", "")), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 112, 15, detail_color)


func _draw_treasure_gold_icon(rect: Rect2) -> void:
	for index: int in range(4):
		var center := rect.position + Vector2(13 + index * 8, 31 - (index % 2) * 7)
		draw_circle(center, 10, Color("#d9a734"))
		draw_arc(center, 7, 0.0, TAU, 24, Color("#fff0b5"), 1.5, true)
	draw_circle(rect.position + Vector2(28, 19), 12, Color("#d9a734"))
	draw_arc(rect.position + Vector2(28, 19), 9, 0.0, TAU, 24, Color("#fff0b5"), 1.5, true)


func _draw_treasure_skip_button(rect: Rect2, font: Font) -> void:
	var points := PackedVector2Array([
		rect.position + Vector2(0, 0),
		rect.position + Vector2(rect.size.x - 22, 0),
		rect.position + Vector2(rect.size.x, rect.size.y * 0.5),
		rect.position + Vector2(rect.size.x - 22, rect.size.y),
		rect.position + Vector2(0, rect.size.y)
	])
	draw_colored_polygon(points, Color("#a94034"))
	draw_polyline(points + PackedVector2Array([points[0]]), Color("#e4be6e"), 2.0, true)
	draw_string(font, rect.position + Vector2(0, 30), "그냥 지나가기", HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 12, 16, Color("#fff4df"))


func _draw_mystery_event_popup(font: Font) -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.01, 0.025, 0.035, 0.78))
	var page_size := Vector2(min(size.x - 96.0, 1280.0), min(size.y - 80.0, 700.0))
	var page := Rect2((size - page_size) * 0.5, page_size)
	draw_style_box(_rounded_style(Color(0.0, 0.0, 0.0, 0.32), Color(0, 0, 0, 0), 0, 20), page.grow(12))
	draw_style_box(_rounded_style(Color("#112832"), Color("#91abb0"), 3, 16), page)
	draw_style_box(_rounded_style(Color("#0b1c24"), Color("#34515b"), 1, 11), page.grow(-12))

	var scene_width: float = min(420.0, page.size.x * 0.36)
	var scene_rect := Rect2(page.position + Vector2(30, 30), Vector2(scene_width, page.size.y - 60))
	_draw_mystery_scene(scene_rect, pending_mystery_scene, font)

	var content_x := scene_rect.end.x + 36.0
	var content_width := page.end.x - content_x - 34.0
	var event_tag := Rect2(Vector2(content_x, page.position.y + 32), Vector2(126, 28))
	draw_style_box(_rounded_style(Color("#d8bd5b"), Color("#806c2a"), 1, 12), event_tag)
	draw_string(font, event_tag.position + Vector2(0, 20), "미지의 사건", HORIZONTAL_ALIGNMENT_CENTER, event_tag.size.x, 13, Color("#17242a"))
	var title_rect := Rect2(Vector2(content_x + 146, page.position.y + 58), Vector2(content_width - 146, 38))
	draw_string(font, title_rect.position, pending_mystery_title if pending_mystery_title != "" else "미지", HORIZONTAL_ALIGNMENT_LEFT, title_rect.size.x, 32, Color("#f5d66f"))
	draw_line(Vector2(content_x, page.position.y + 94), Vector2(content_x + content_width, page.position.y + 94), Color("#42636b"), 1.5, true)

	var body_panel := Rect2(Vector2(content_x, page.position.y + 116), Vector2(content_width, 150))
	draw_style_box(_rounded_style(Color("#17323b"), Color("#31535d"), 1, 10), body_panel)
	draw_string(font, body_panel.position + Vector2(22, 30), "상황", HORIZONTAL_ALIGNMENT_LEFT, body_panel.size.x - 44, 13, Color("#8eb4ba"))
	var body_rect := Rect2(body_panel.position + Vector2(22, 48), body_panel.size - Vector2(44, 62))
	_draw_wrapped_text(font, pending_mystery_body, body_rect, 17, 27.0, Color("#f4eee0"))

	draw_string(font, Vector2(content_x, page.position.y + 310), "어떻게 할까?", HORIZONTAL_ALIGNMENT_LEFT, content_width, 17, Color("#a7c5c7"))
	var option_top := page.position.y + 336.0
	var option_width := content_width
	for index: int in range(reward_options.size()):
		var option: Dictionary = reward_options[index]
		var rect := Rect2(Vector2(content_x, option_top + index * 96.0), Vector2(option_width, 78.0))
		if rect.end.y > page.end.y - 24.0:
			continue
		option_rects.append(rect)
		_draw_mystery_option_card(option, rect, font, index, index == hovered_reward_option)


func _draw_mystery_scene(rect: Rect2, scene: String, font: Font) -> void:
	draw_style_box(_rounded_style(Color("#0b141a"), Color("#1e3440"), 2, 16), rect)
	var floor := PackedVector2Array([
		rect.position + Vector2(24, rect.size.y - 82),
		rect.position + Vector2(rect.size.x - 18, rect.size.y - 120),
		rect.position + Vector2(rect.size.x - 54, rect.size.y - 34),
		rect.position + Vector2(42, rect.size.y - 22)
	])
	draw_colored_polygon(floor, Color("#1c3033"))
	draw_polyline(floor + PackedVector2Array([floor[0]]), Color("#28555e"), 3.0, true)
	for index: int in range(4):
		var x := rect.position.x + 54 + index * 72
		draw_line(Vector2(x, rect.position.y + 70), Vector2(x - 38, rect.end.y - 86), Color(0.03, 0.04, 0.05, 0.52), 18.0, true)

	match scene:
		"enemy":
			var center := rect.position + Vector2(rect.size.x * 0.52, rect.size.y * 0.45)
			draw_circle(center, 70, Color("#101014"))
			draw_circle(center + Vector2(-26, -18), 8, Color("#f3e7c0"))
			draw_circle(center + Vector2(26, -18), 8, Color("#f3e7c0"))
			draw_line(center + Vector2(-42, 42), center + Vector2(42, 42), Color("#6e2c34"), 5.0, true)
		"treasure":
			_draw_mystery_chest(rect)
		"shop":
			var tent := PackedVector2Array([
				rect.position + Vector2(76, rect.size.y - 106),
				rect.position + Vector2(rect.size.x * 0.5, 92),
				rect.position + Vector2(rect.size.x - 70, rect.size.y - 106)
			])
			draw_colored_polygon(tent, Color("#37545b"))
			draw_polyline(tent + PackedVector2Array([tent[0]]), Color("#d7c274"), 5.0, true)
			draw_circle(rect.position + Vector2(rect.size.x * 0.5, rect.size.y - 126), 28, Color("#f0c85b"))
			draw_string(font, rect.position + Vector2(rect.size.x * 0.5 - 18, rect.size.y - 116), "?", HORIZONTAL_ALIGNMENT_CENTER, 36, 24, Color("#1a2630"))
		_:
			var gate := Rect2(rect.position + Vector2(112, 92), Vector2(126, rect.size.y - 190))
			draw_style_box(_rounded_style(Color("#111a22"), Color("#30a8ba"), 5, 64), gate)
			draw_circle(gate.get_center(), 38, Color("#061019"))
			draw_arc(gate.get_center(), 48, 0.1, TAU - 0.4, 48, Color("#37c5d2"), 3.0, true)
			draw_string(font, rect.position + Vector2(rect.size.x * 0.5 - 40, rect.size.y - 86), "?", HORIZONTAL_ALIGNMENT_CENTER, 80, 54, Color("#f2d46b"))
	draw_string(font, rect.position + Vector2(24, 38), "✦", HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("#d6c37f"))
	draw_string(font, rect.end - Vector2(54, 42), "✦", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color("#d6c37f"))


func _draw_mystery_chest(rect: Rect2) -> void:
	var chest := Rect2(rect.position + Vector2(98, rect.size.y - 210), Vector2(160, 104))
	draw_style_box(_rounded_style(Color("#583824"), Color("#dfc65f"), 4, 8), chest)
	draw_line(chest.position + Vector2(16, 44), chest.end - Vector2(16, chest.size.y - 44), Color("#dfc65f"), 4.0, true)
	draw_circle(chest.position + Vector2(chest.size.x * 0.5, 52), 16, Color("#f4e1a3"))
	draw_circle(chest.position + Vector2(chest.size.x * 0.5, 52), 6, Color("#10151b"))


func _draw_mystery_option_card(option: Dictionary, rect: Rect2, font: Font, index: int, hovered: bool = false) -> void:
	var accent := _mystery_option_accent(String(option.get("action", "")))
	var fill := Color("#244b53") if hovered else Color("#183740")
	var border := accent.lightened(0.18) if hovered else Color("#527882")
	draw_style_box(_rounded_style(Color(0, 0, 0, 0.22), Color(0, 0, 0, 0), 0, 10), Rect2(rect.position + Vector2(3, 4), rect.size))
	draw_style_box(_rounded_style(fill, border, 2 if hovered else 1, 9), rect)
	var number_rect := Rect2(rect.position + Vector2(12, 12), Vector2(52, rect.size.y - 24))
	draw_style_box(_rounded_style(Color(accent, 0.92), Color(accent.lightened(0.25), 0.75), 1, 8), number_rect)
	draw_string(font, number_rect.position + Vector2(0, 35), str(index + 1), HORIZONTAL_ALIGNMENT_CENTER, number_rect.size.x, 22, Color("#12232a"))
	draw_string(font, rect.position + Vector2(82, 31), String(option.get("name", "선택")), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 126, 19, Color("#ffe07a"))
	draw_string(font, rect.position + Vector2(82, 57), String(option.get("detail", "")), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 126, 14, Color("#f3ead7"))
	draw_string(font, rect.end - Vector2(40, 27), "›", HORIZONTAL_ALIGNMENT_CENTER, 24, 27, accent.lightened(0.25))


func _mystery_option_accent(action: String) -> Color:
	match action:
		"mystery_enemy":
			return Color("#d76b62")
		"mystery_treasure", "skill":
			return Color("#e0bd55")
		"mystery_shop":
			return Color("#6db59c")
		"skip":
			return Color("#8ca2aa")
		_:
			return Color("#72aeba")


func _draw_shop_cloth(page: Rect2, font: Font) -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.01, 0.018, 0.022, 0.62))
	var shadow := page.grow(12)
	draw_style_box(_rounded_style(Color(0.0, 0.0, 0.0, 0.34), Color(0, 0, 0, 0), 0, 18), shadow)
	var cloth_points := PackedVector2Array([
		page.position + Vector2(18, 0),
		page.position + Vector2(page.size.x - 24, 0),
		page.position + Vector2(page.size.x, 24),
		page.position + Vector2(page.size.x - 8, page.size.y - 18),
		page.position + Vector2(page.size.x - 34, page.size.y),
		page.position + Vector2(30, page.size.y - 2),
		page.position + Vector2(0, page.size.y - 28),
		page.position + Vector2(6, 28)
	])
	draw_colored_polygon(cloth_points, Color("#d8cfb9"))
	draw_polyline(cloth_points + PackedVector2Array([cloth_points[0]]), Color("#172a35"), 5.0, true)
	draw_polyline(cloth_points + PackedVector2Array([cloth_points[0]]), Color("#b89e58"), 1.5, true)
	draw_style_box(_rounded_style(Color("#ebe4d2"), Color("#b7aa8c"), 1, 10), page.grow(-14))
	draw_line(page.position + Vector2(294, 108), page.position + Vector2(294, page.size.y - 28), Color("#b3a384"), 1.5, true)
	draw_string(font, page.position + Vector2(page.size.x - 132, page.size.y - 18), "나들목 상점", HORIZONTAL_ALIGNMENT_RIGHT, 108, 11, Color(0.13, 0.20, 0.23, 0.48))


func _draw_gold_purse(rect: Rect2, font: Font) -> void:
	draw_style_box(_rounded_style(Color("#ffe6a2"), Color("#8f7640"), 2, 12), rect)
	draw_circle(rect.position + Vector2(23, rect.size.y * 0.5), 11, Color("#d9a734"))
	draw_arc(rect.position + Vector2(23, rect.size.y * 0.5), 8, 0.0, TAU, 28, Color("#fff0b5"), 2.0, true)
	draw_string(font, rect.position + Vector2(44, 23), str(gold), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 54, 18, Color("#453314"))


func _draw_shop_item(option: Dictionary, rect: Rect2, font: Font, hovered: bool = false) -> void:
	var cost := int(option.get("cost", 0))
	var affordable := cost <= gold
	var action := String(option.get("action", ""))
	var palette := _shop_item_palette(action)
	var accent: Color = palette["accent"]
	if action == "shop_skill":
		accent = StudentDatabase.get_damage_type_color(String(option.get("damage_type", "보조")))
	var fill := Color("#fffaf0") if affordable else Color("#e1ddd3")
	if hovered and affordable:
		fill = Color("#ffffff")
	var border := accent.lightened(0.10) if hovered and affordable else (accent if affordable else Color("#968d7d"))
	var title_color := Color("#17253a") if affordable else Color("#6f685d")
	var detail_color := Color("#52616f") if affordable else Color("#81796d")
	draw_style_box(_rounded_style(Color(0.0, 0.0, 0.0, 0.16), Color(0, 0, 0, 0), 0, 10), Rect2(rect.position + Vector2(4, 5), rect.size))
	draw_style_box(_rounded_style(fill, border, 3 if hovered and affordable else 2, 10), rect)
	var art_rect := Rect2(rect.position + Vector2(14, 14), Vector2(86, 74))
	draw_style_box(_rounded_style(Color(accent, 0.16) if affordable else Color("#d0c9bc"), Color(accent, 0.45) if affordable else Color("#a69a88"), 1, 8), art_rect)
	_draw_shop_item_art(option, art_rect, font, affordable, accent)

	var chip := Rect2(rect.position + Vector2(114, 14), Vector2(82, 22))
	draw_style_box(_rounded_style(Color(accent, 0.90) if affordable else Color("#c7bfb1"), Color(accent.darkened(0.18)) if affordable else Color("#9b9280"), 1, 10), chip)
	draw_string(font, chip.position + Vector2(0, 16), _shop_item_section_label(option), HORIZONTAL_ALIGNMENT_CENTER, chip.size.x, 12, Color.WHITE if affordable else Color("#6f685d"))
	draw_string(font, rect.position + Vector2(114, 62), String(option.get("name", "상품")), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 128, 20, title_color)
	var detail_rect := Rect2(rect.position + Vector2(16, 102), Vector2(rect.size.x - 118, max(20.0, rect.size.y - 114.0)))
	_draw_wrapped_text(font, String(option.get("detail", option.get("shop_detail", ""))), detail_rect, 13, 18.0, detail_color)

	var price_rect := Rect2(rect.end - Vector2(94, 48), Vector2(78, 34))
	draw_style_box(_rounded_style(Color("#f0d38b") if affordable else Color("#e2c5bc"), Color("#8f7640") if affordable else Color("#a85b50"), 2 if not affordable else 1, 14), price_rect)
	draw_circle(price_rect.position + Vector2(17, 17), 8, Color("#d9a734") if affordable else Color("#a99f8a"))
	draw_arc(price_rect.position + Vector2(17, 17), 5.5, 0.0, TAU, 20, Color("#fff0b5") if affordable else Color("#ded6c5"), 1.5, true)
	draw_string(font, price_rect.position + Vector2(31, 23), str(cost), HORIZONTAL_ALIGNMENT_LEFT, price_rect.size.x - 36, 17, Color("#453314") if affordable else Color("#6f685d"))


func _draw_shop_item_art(option: Dictionary, rect: Rect2, font: Font, affordable: bool, accent: Color) -> void:
	var action := String(option.get("action", ""))
	if action == "shop_passive":
		_draw_passive_icon(option, rect.grow(-5), affordable)
		return
	if action == "shop_costume_gacha":
		_draw_costume_gacha_art(rect, font, affordable, accent)
		return
	var icon := String(option.get("icon", _shop_item_icon(action))) if action == "shop_skill" else _shop_item_icon(action)
	var icon_color := Color("#ffffff") if affordable else Color("#817769")
	var icon_radius: float = min(26.0, rect.size.y * 0.36)
	var center := rect.get_center()
	draw_circle(center, icon_radius, Color(accent, 0.82) if affordable else Color("#b8ad98"))
	draw_arc(center, icon_radius - 5.0, 0.0, TAU, 28, Color(accent.lightened(0.30), 0.8) if affordable else Color("#d4cbbb"), 2.0, true)
	draw_string(font, center + Vector2(-25, 9), icon, HORIZONTAL_ALIGNMENT_CENTER, 50, 22, icon_color)


func _draw_costume_gacha_art(rect: Rect2, font: Font, affordable: bool, accent: Color) -> void:
	var card_color := Color("#fff4d8") if affordable else Color("#c9c1b3")
	var back_color := Color(accent, 0.52) if affordable else Color("#9f9687")
	var card_width := 18.0
	var card_height: float = minf(42.0, rect.size.y - 22.0)
	var start_x := rect.get_center().x - 31.0
	for index: int in range(3):
		var card := Rect2(Vector2(start_x + index * 22.0, rect.get_center().y - card_height * 0.5 + abs(index - 1) * 4.0), Vector2(card_width, card_height))
		draw_style_box(_rounded_style(card_color, back_color, 1, 5), card)
		draw_circle(card.position + Vector2(card.size.x * 0.5, 11), 4, Color(accent, 0.80) if affordable else Color("#8c8376"))
		draw_line(card.position + Vector2(4, card.size.y - 8), card.position + Vector2(card.size.x - 4, card.size.y - 8), back_color, 1.5, true)
	draw_circle(rect.end - Vector2(16, 16), 12, Color(accent, 0.92) if affordable else Color("#aaa08e"))
	draw_string(font, rect.end - Vector2(28, 10), "?", HORIZONTAL_ALIGNMENT_CENTER, 24, 17, Color.WHITE if affordable else Color("#817769"))


func _draw_passive_icon(passive: Dictionary, rect: Rect2, enabled: bool) -> void:
	var accent := _passive_icon_color(passive, enabled)
	var bg := Color(0.98, 0.93, 0.78, 0.92) if enabled else Color("#cfc7b8")
	var border := Color(accent, 0.95) if enabled else Color("#8d8476")
	var center := rect.position + rect.size * 0.5
	var radius: float = min(rect.size.x, rect.size.y) * 0.36
	draw_style_box(_rounded_style(bg, border, 2, 8), rect)
	match String(passive.get("icon", "")):
		"charm":
			var shield := PackedVector2Array([
				center + Vector2(0, -radius),
				center + Vector2(radius * 0.84, -radius * 0.45),
				center + Vector2(radius * 0.58, radius * 0.52),
				center + Vector2(0, radius),
				center + Vector2(-radius * 0.58, radius * 0.52),
				center + Vector2(-radius * 0.84, -radius * 0.45)
			])
			draw_colored_polygon(shield, accent)
			draw_polyline(shield + PackedVector2Array([shield[0]]), Color.WHITE, 2.0, true)
		"blade":
			draw_line(center + Vector2(-radius * 0.55, radius * 0.62), center + Vector2(radius * 0.55, -radius * 0.62), accent, 6.0, true)
			draw_line(center + Vector2(-radius * 0.82, radius * 0.28), center + Vector2(-radius * 0.22, radius * 0.88), Color("#5a352d"), 4.0, true)
			draw_circle(center + Vector2(radius * 0.55, -radius * 0.62), 4.0, Color.WHITE)
		"chalk":
			draw_line(center + Vector2(-radius * 0.70, radius * 0.35), center + Vector2(radius * 0.52, -radius * 0.48), Color.WHITE, 8.0, true)
			draw_line(center + Vector2(-radius * 0.70, radius * 0.35), center + Vector2(radius * 0.52, -radius * 0.48), accent, 2.0, true)
			draw_line(center + Vector2(radius * 0.12, radius * 0.58), center + Vector2(radius * 0.34, radius * 0.12), accent, 2.0, true)
			draw_line(center + Vector2(radius * 0.48, radius * 0.28), center + Vector2(radius * 0.15, radius * 0.05), accent, 2.0, true)
		"wallet":
			var wallet := Rect2(center - Vector2(radius * 0.88, radius * 0.46), Vector2(radius * 1.76, radius * 1.02))
			draw_style_box(_rounded_style(accent, Color("#6b4d22"), 2, 5), wallet)
			draw_circle(wallet.position + Vector2(wallet.size.x * 0.74, wallet.size.y * 0.46), radius * 0.22, Color("#ffe6a2"))
			draw_line(wallet.position + Vector2(5, 7), wallet.position + Vector2(wallet.size.x - 5, 7), Color("#ffe6a2"), 2.0, true)
		"note":
			var paper := Rect2(center - Vector2(radius * 0.72, radius * 0.88), Vector2(radius * 1.44, radius * 1.76))
			draw_style_box(_rounded_style(Color("#fffaf0"), accent, 2, 4), paper)
			for row: int in range(3):
				draw_line(paper.position + Vector2(6, 9 + row * 7), paper.end - Vector2(6, paper.size.y - 9 - row * 7), accent, 1.5, true)
		"bandage":
			var bandage := Rect2(center - Vector2(radius * 0.95, radius * 0.36), Vector2(radius * 1.90, radius * 0.72))
			draw_style_box(_rounded_style(Color("#fff4d8"), accent, 2, 8), bandage)
			draw_line(center + Vector2(-radius * 0.22, 0), center + Vector2(radius * 0.22, 0), accent, 3.0, true)
			draw_line(center + Vector2(0, -radius * 0.22), center + Vector2(0, radius * 0.22), accent, 3.0, true)
		"shield":
			var shield := PackedVector2Array([
				center + Vector2(0, -radius), center + Vector2(radius * 0.82, -radius * 0.48),
				center + Vector2(radius * 0.62, radius * 0.48), center + Vector2(0, radius),
				center + Vector2(-radius * 0.62, radius * 0.48), center + Vector2(-radius * 0.82, -radius * 0.48)
			])
			draw_colored_polygon(shield, accent)
			draw_line(center + Vector2(0, -radius * 0.72), center + Vector2(0, radius * 0.66), Color.WHITE, 2.0, true)
		"orb":
			draw_circle(center, radius * 0.74, Color(accent, 0.90))
			draw_arc(center, radius, 0.0, TAU, 28, accent, 3.0, true)
			draw_circle(center - Vector2(radius * 0.24, radius * 0.26), radius * 0.18, Color.WHITE)
		"spark":
			var spark := PackedVector2Array([
				center + Vector2(0, -radius), center + Vector2(radius * 0.24, -radius * 0.24),
				center + Vector2(radius, 0), center + Vector2(radius * 0.24, radius * 0.24),
				center + Vector2(0, radius), center + Vector2(-radius * 0.24, radius * 0.24),
				center + Vector2(-radius, 0), center + Vector2(-radius * 0.24, -radius * 0.24)
			])
			draw_colored_polygon(spark, accent)
		"fist":
			var palm := Rect2(center - Vector2(radius * 0.62, radius * 0.10), Vector2(radius * 1.24, radius * 0.82))
			draw_style_box(_rounded_style(accent, Color("#704536"), 2, 7), palm)
			for finger: int in range(3):
				draw_circle(center + Vector2(-radius * 0.42 + finger * radius * 0.42, -radius * 0.38), radius * 0.28, accent)
		"compass":
			draw_arc(center, radius, 0.0, TAU, 32, accent, 3.0, true)
			var needle := PackedVector2Array([center + Vector2(0, -radius * 0.78), center + Vector2(radius * 0.22, radius * 0.18), center + Vector2(0, radius * 0.46), center + Vector2(-radius * 0.22, radius * 0.18)])
			draw_colored_polygon(needle, accent)
		"chain":
			draw_arc(center + Vector2(-radius * 0.32, 0), radius * 0.48, -1.0, 1.0, 20, accent, 4.0, true)
			draw_arc(center + Vector2(radius * 0.32, 0), radius * 0.48, PI - 1.0, PI + 1.0, 20, accent, 4.0, true)
			draw_line(center + Vector2(-radius * 0.18, 0), center + Vector2(radius * 0.18, 0), accent, 4.0, true)
		"clock":
			draw_arc(center, radius, 0.0, TAU, 32, accent, 4.0, true)
			draw_line(center, center + Vector2(0, -radius * 0.58), accent, 3.0, true)
			draw_line(center, center + Vector2(radius * 0.44, radius * 0.22), accent, 3.0, true)
		"flame":
			var flame := PackedVector2Array([center + Vector2(0, -radius), center + Vector2(radius * 0.72, -radius * 0.05), center + Vector2(radius * 0.42, radius * 0.78), center + Vector2(0, radius), center + Vector2(-radius * 0.56, radius * 0.58), center + Vector2(-radius * 0.68, -radius * 0.10)])
			draw_colored_polygon(flame, accent)
			draw_circle(center + Vector2(0, radius * 0.40), radius * 0.24, Color("#fff4d8"))
		"crown":
			var crown := PackedVector2Array([center + Vector2(-radius, -radius * 0.34), center + Vector2(-radius * 0.54, radius * 0.64), center + Vector2(radius * 0.54, radius * 0.64), center + Vector2(radius, -radius * 0.34), center + Vector2(radius * 0.34, radius * 0.02), center + Vector2(0, -radius * 0.72), center + Vector2(-radius * 0.34, radius * 0.02)])
			draw_colored_polygon(crown, accent)
		"target":
			for ring: int in range(3):
				draw_arc(center, radius * (1.0 - ring * 0.28), 0.0, TAU, 28, accent, 2.5, true)
			draw_circle(center, radius * 0.18, accent)
		"heart":
			draw_circle(center + Vector2(-radius * 0.34, -radius * 0.20), radius * 0.42, accent)
			draw_circle(center + Vector2(radius * 0.34, -radius * 0.20), radius * 0.42, accent)
			var heart_tip := PackedVector2Array([center + Vector2(-radius * 0.72, 0), center + Vector2(radius * 0.72, 0), center + Vector2(0, radius)])
			draw_colored_polygon(heart_tip, accent)
		_:
			draw_circle(center, radius, accent)
			draw_circle(center, radius * 0.46, Color.WHITE)


func _passive_icon_color(passive: Dictionary, enabled: bool) -> Color:
	if not enabled:
		return Color("#8f8778")
	return Color(String(passive.get("accent", "#b88a2d")))


func _shop_item_icon(action: String) -> String:
	match action:
		"shop_heal":
			return "+"
		"shop_skill":
			return "◆"
		"shop_passive":
			return "✦"
		"shop_costume_gacha":
			return "▣"
		_:
			return "?"


func _shop_item_palette(action: String) -> Dictionary:
	match action:
		"shop_heal":
			return {"accent": Color("#4f9f72")}
		"shop_skill":
			return {"accent": Color("#4d7da6")}
		"shop_passive":
			return {"accent": Color("#b88a2d")}
		"shop_costume_gacha":
			return {"accent": Color("#8f5fb3")}
		_:
			return {"accent": Color("#596070")}


func _shop_item_section_label(option: Dictionary) -> String:
	var section := String(option.get("section", ""))
	if section != "":
		return section
	match String(option.get("action", "")):
		"shop_heal", "shop_skill":
			return "기본 상품"
		"shop_passive":
			return "유물"
		"shop_costume_gacha":
			return "코스튬 뽑기"
		_:
			return "기타"


func _draw_level_up_popup(font: Font) -> void:
	var row_height := 62.0
	var popup_height: float = max(330.0, 162.0 + row_height * float(level_up_entries.size()))
	var popup := Rect2((size - Vector2(680, popup_height)) * 0.5, Vector2(680, popup_height))
	draw_style_box(_rounded_style(Color("#e6decc"), Color("#1f2230"), 4, 14), popup)
	draw_style_box(_rounded_style(Color("#f8f1df"), Color("#c8b88f"), 1, 10), popup.grow(-10))
	draw_string(font, popup.position + Vector2(36, 58), "레벨업", HORIZONTAL_ALIGNMENT_LEFT, -1, 30, Color("#1f2230"))
	draw_string(font, popup.position + Vector2(36, 88), "전투 경험으로 능력치가 올랐습니다.", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("#596070"))

	for index: int in range(level_up_entries.size()):
		var entry: Dictionary = level_up_entries[index]
		var rect := Rect2(popup.position + Vector2(36, 116 + index * row_height), Vector2(popup.size.x - 72, 50))
		draw_style_box(_rounded_style(Color("#fffaf0"), Color("#d5c39b"), 1, 9), rect)
		draw_string(font, rect.position + Vector2(18, 31), String(entry.get("name", "")) + "  Lv." + str(int(entry.get("from_level", 1))) + " → " + str(int(entry.get("to_level", 2))), HORIZONTAL_ALIGNMENT_LEFT, 230, 18, Color("#1f2230"))
		var stat_text := "HP +" + str(int(entry.get("max_hp_gain", 0))) + "   공격 +" + str(int(entry.get("attack_gain", 0))) + "   마력 +" + str(int(entry.get("magic_gain", 0)))
		draw_string(font, rect.position + Vector2(260, 31), stat_text, HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 278, 16, Color("#c54b38"))

	var confirm_rect := Rect2(popup.position + Vector2((popup.size.x - 220.0) * 0.5, popup.size.y - 68.0), Vector2(220, 44))
	option_rects.append(confirm_rect)
	draw_style_box(_rounded_style(Color("#dff0ff"), Color("#24466e"), 3, 12), confirm_rect)
	draw_string(font, confirm_rect.position + Vector2(0, 31), "확인", HORIZONTAL_ALIGNMENT_CENTER, confirm_rect.size.x, 22, Color("#1f2230"))


func _draw_skill_card_popup(font: Font) -> void:
	var popup_size := Vector2(min(size.x - 72.0, 900.0), 430.0)
	if reward_mode == "skill_replace":
		popup_size = Vector2(min(size.x - 72.0, 940.0), 520.0)
	var popup := Rect2((size - popup_size) * 0.5, popup_size)
	draw_style_box(_rounded_style(Color("#e6decc"), Color("#1f2230"), 4, 14), popup)
	draw_style_box(_rounded_style(Color("#f8f1df"), Color("#c8b88f"), 1, 10), popup.grow(-10))

	if reward_mode == "skill":
		draw_string(font, popup.position + Vector2(32, 54), "새 스킬 선택", HORIZONTAL_ALIGNMENT_LEFT, -1, 28, Color("#1f2230"))
		draw_string(font, popup.position + Vector2(32, 82), "획득할 스킬 카드를 고르세요. 필요 없으면 넘길 수 있습니다.", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("#596070"))
		var card_width: float = (popup.size.x - 96.0) / 3.0
		for index: int in range(reward_options.size()):
			var option: Dictionary = reward_options[index]
			var rect := Rect2(popup.position + Vector2(32.0 + index * (card_width + 16.0), 116.0), Vector2(card_width, 250.0))
			option_rects.append(rect)
			_draw_skill_card(option, rect, font, "획득")
		reward_skip_rect = Rect2(popup.position + Vector2(popup.size.x - 188.0, popup.size.y - 52.0), Vector2(156, 34))
		_draw_skip_button(reward_skip_rect, font)
		return

	draw_string(font, popup.position + Vector2(32, 54), "스킬 카드 교체", HORIZONTAL_ALIGNMENT_LEFT, -1, 28, Color("#1f2230"))
	draw_string(font, popup.position + Vector2(32, 82), "왼쪽 새 카드를 오른쪽 4칸 중 하나와 교체합니다. 원하면 그냥 넘기세요.", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("#596070"))

	var new_card_rect := Rect2(popup.position + Vector2(32, 122), Vector2(250, 318))
	_draw_skill_card(pending_skill_reward, new_card_rect, font, "새 스킬")

	var replace_origin := popup.position + Vector2(312, 122)
	var card_size := Vector2((popup.size.x - 360.0) * 0.5, 148.0)
	for index: int in range(reward_options.size()):
		var option: Dictionary = reward_options[index]
		var column := index % 2
		var row := index / 2
		var rect := Rect2(replace_origin + Vector2(column * (card_size.x + 16.0), row * (card_size.y + 16.0)), card_size)
		option_rects.append(rect)
		_draw_skill_card(option, rect, font, "교체")
	reward_skip_rect = Rect2(popup.position + Vector2(popup.size.x - 188.0, popup.size.y - 52.0), Vector2(156, 34))
	_draw_skip_button(reward_skip_rect, font)


func _draw_skip_button(rect: Rect2, font: Font) -> void:
	draw_style_box(_rounded_style(Color("#fffaf0"), Color("#8c7f67"), 2, 10), rect)
	var label := "받지 않기"
	if reward_mode == "skill_replace":
		label = "구매 취소" if pending_shop_skill_index >= 0 else "다른 카드"
	draw_string(font, rect.position + Vector2(0, 24), label, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 15, Color("#596070"))


func _draw_skill_card(option: Dictionary, rect: Rect2, font: Font, badge: String) -> void:
	var damage_type := String(option.get("damage_type", "보조"))
	var type_color := StudentDatabase.get_damage_type_color(damage_type)
	var rarity_color := _skill_rarity_color(option)
	draw_style_box(_rounded_style(Color("#fffaf0").lerp(rarity_color, 0.04), rarity_color.darkened(0.24), 3, 12), rect)
	draw_style_box(_rounded_style(Color(rarity_color, 0.08), Color(rarity_color, 0.36), 1, 9), rect.grow(-8))

	var badge_rect := Rect2(rect.position + Vector2(14, 13), Vector2(76, 24))
	draw_style_box(_rounded_style(Color(rarity_color, 0.92), rarity_color.darkened(0.28), 2, 12), badge_rect)
	draw_string(font, badge_rect.position + Vector2(0, 17), damage_type, HORIZONTAL_ALIGNMENT_CENTER, badge_rect.size.x, 13, Color.WHITE)
	draw_string(font, rect.position + Vector2(98, 31), StudentDatabase.skill_rarity(option), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 192, 13, rarity_color.darkened(0.28))
	draw_string(font, rect.position + Vector2(rect.size.x - 86, 31), badge, HORIZONTAL_ALIGNMENT_RIGHT, 72, 12, Color("#596070"))

	var custom_icon := _skill_custom_icon(option)
	if rect.size.y >= 220.0:
		var art_size := minf(rect.size.x - 36.0, rect.size.y - 108.0)
		var art_rect := Rect2(rect.position + Vector2((rect.size.x - art_size) * 0.5, 48), Vector2(art_size, art_size))
		if custom_icon != null:
			draw_texture_rect(custom_icon, art_rect, false)
		else:
			draw_string(font, art_rect.position + Vector2(0, art_rect.size.y * 0.62), String(option.get("icon", "◆")), HORIZONTAL_ALIGNMENT_CENTER, art_rect.size.x, 52, Color(type_color, 0.95))
		draw_string(font, rect.position + Vector2(16, rect.size.y - 18), String(option.get("name", "스킬")), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 32, 21, Color("#17253a"))
		return

	var compact_art_size := minf(82.0, rect.size.y - 58.0)
	var compact_art_rect := Rect2(rect.position + Vector2(14, 48), Vector2(compact_art_size, compact_art_size))
	if custom_icon != null:
		draw_texture_rect(custom_icon, compact_art_rect, false)
	else:
		draw_string(font, compact_art_rect.position + Vector2(0, compact_art_rect.size.y * 0.64), String(option.get("icon", "◆")), HORIZONTAL_ALIGNMENT_CENTER, compact_art_rect.size.x, 38, Color(type_color, 0.95))
	var title_x := compact_art_rect.end.x + 12.0
	draw_string(font, Vector2(title_x, rect.position.y + 88), String(option.get("name", "스킬")), HORIZONTAL_ALIGNMENT_LEFT, rect.end.x - title_x - 14.0, 20, Color("#17253a"))


func _skill_rarity_color(skill: Dictionary) -> Color:
	match StudentDatabase.skill_rarity(skill):
		"레어":
			return Color("#5479d8")
		"에픽":
			return Color("#8b5ac5")
		"신화":
			return Color("#c84e68")
		"전설":
			return Color("#d09a2d")
		_:
			return Color("#8593a3")


func _draw_wrapped_text(font: Font, text: String, rect: Rect2, font_size: int, line_height: float, color: Color) -> void:
	var lines := _wrap_text(font, text, rect.size.x, font_size)
	var max_lines: int = max(1, int(floor(rect.size.y / line_height)))
	for index: int in range(min(lines.size(), max_lines)):
		var line := String(lines[index])
		if index == max_lines - 1 and lines.size() > max_lines:
			line = line.substr(0, max(0, line.length() - 1)) + "…"
		draw_string(font, rect.position + Vector2(0, font_size + index * line_height), line, HORIZONTAL_ALIGNMENT_LEFT, rect.size.x, font_size, color)


func _draw_wrapped_stat_text(font: Font, text: String, rect: Rect2, font_size: int, line_height: float, color: Color) -> void:
	var lines := _wrap_bullet_text(font, text, rect.size.x, font_size)
	var max_lines: int = max(1, int(floor(rect.size.y / line_height)))
	for index: int in range(min(lines.size(), max_lines)):
		var line := String(lines[index])
		if index == max_lines - 1 and lines.size() > max_lines:
			line = line.substr(0, max(0, line.length() - 1)) + "…"
		draw_string(font, rect.position + Vector2(0, font_size + index * line_height), line, HORIZONTAL_ALIGNMENT_LEFT, rect.size.x, font_size, color)


func _wrap_bullet_text(font: Font, text: String, width: float, font_size: int) -> PackedStringArray:
	var parts := text.split(" · ", false)
	if parts.size() <= 1:
		return _wrap_text(font, text, width, font_size)
	var lines := PackedStringArray()
	var current := ""
	for part: String in parts:
		var candidate := part if current == "" else current + " · " + part
		if font.get_string_size(candidate, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x <= width:
			current = candidate
		else:
			if current != "":
				lines.append(current)
			current = part
	if current != "":
		lines.append(current)
	if lines.is_empty():
		lines.append(text)
	return lines


func _wrap_text(font: Font, text: String, width: float, font_size: int) -> PackedStringArray:
	var lines := PackedStringArray()
	var words := text.split(" ", false)
	var current := ""
	for word: String in words:
		var candidate := word if current == "" else current + " " + word
		if font.get_string_size(candidate, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x <= width:
			current = candidate
		else:
			if current != "":
				lines.append(current)
			current = word
	if current != "":
		lines.append(current)
	if lines.is_empty():
		lines.append(text)
	return lines


func _activate_node(node_id: String) -> void:
	var node := _node_by_id(node_id)
	if node.is_empty():
		return

	match String(node["kind"]):
		"enemy", "elite":
			_start_battle_node(node_id)
		"mystery":
			_open_mystery_node(node_id)
		"shop":
			pending_node_id = node_id
			_open_shop(int(node["floor"]))
		"treasure":
			pending_node_id = node_id
			_open_chest_reward(int(node["floor"]))
		"rest":
			pending_node_id = node_id
			reward_mode = "rest_event"
			reward_options = _rest_event_options()
		"boss":
			_start_battle_node(node_id)


func _open_mystery_node(node_id: String) -> void:
	var node := _node_by_id(node_id)
	if node.is_empty():
		return
	pending_node_id = node_id
	var outcome := _roll_mystery_outcome()
	reward_mode = "mystery_event"
	reward_options = _mystery_outcome_options(outcome, int(node["floor"]))
	_set_mystery_copy(outcome)
	field_message = "미지"
	queue_redraw()


func _roll_mystery_outcome() -> String:
	var roll := rng.randf()
	if roll < 0.34:
		return "event"
	if roll < 0.58:
		return "enemy"
	if roll < 0.80:
		return "treasure"
	return "shop"


func _set_mystery_copy(outcome: String) -> void:
	pending_mystery_scene = outcome
	match outcome:
		"enemy":
			pending_mystery_title = "수상한 기척"
			pending_mystery_body = "숲길 너머에서 낮은 숨소리가 들립니다. 모른 척 지나갈 수도 있지만, 길을 막은 그림자의 정체를 확인할 수도 있습니다."
		"treasure":
			pending_mystery_title = "버려진 보관함"
			pending_mystery_body = "낡은 표식이 붙은 보관함이 수풀 사이에 놓여 있습니다. 잠금쇠는 녹슬었고, 안쪽에서는 작은 금속음이 새어 나옵니다."
		"shop":
			pending_mystery_title = "천막의 불빛"
			pending_mystery_body = "길가에 작은 천막이 켜져 있습니다. 이상할 만큼 조용하지만, 안쪽 선반에는 쓸 만한 물건들이 가지런히 놓여 있습니다."
		_:
			pending_mystery_title = "갈림길의 소문"
			pending_mystery_body = "희미한 흔적들이 서로 다른 방향으로 흩어집니다. 어느 쪽이든 그냥 지나치기엔 조금 아깝습니다."


func _mystery_outcome_options(outcome: String, floor: int) -> Array[Dictionary]:
	match outcome:
		"enemy":
			return [
				{
					"name": "기척을 쫓는다",
					"detail": "정체를 확인하고 전투에 들어갑니다.",
					"action": "mystery_enemy"
				},
				{
					"name": "조용히 지나간다",
					"detail": "위험을 피하고 다음 길로 이동합니다.",
					"action": "skip"
				}
			]
		"treasure":
			return [
				{
					"name": "보관함을 연다",
					"detail": "골드와 유물을 확인합니다.",
					"action": "mystery_treasure"
				},
				{
					"name": "건드리지 않는다",
					"detail": "보상을 포기하고 지나갑니다.",
					"action": "skip"
				}
			]
		"shop":
			return [
				{
					"name": "천막 안으로 들어간다",
					"detail": "상점 물건을 살펴봅니다.",
					"action": "mystery_shop"
				},
				{
					"name": "불빛을 지나친다",
					"detail": "상점을 이용하지 않습니다.",
					"action": "skip"
				}
			]
		_:
			return _mystery_event_options(floor)


func _start_battle_node(node_id: String, battle_kind: String = "") -> void:
	_resolve_battle_node()
	var node := _node_by_id(node_id)
	if node.is_empty():
		return
	if battle_node == null or not battle_node.has_method("start_battle"):
		pending_node_id = node_id
		_open_post_battle_reward(node)
		return

	active_battle_node_id = node_id
	map_open = false
	visible = false
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	var encounter_kind := battle_kind if battle_kind != "" else String(node["kind"])
	battle_node.call("start_battle", {
		"kind": encounter_kind,
		"floor": int(node["floor"]),
		"battle_index": battle_win_count,
		"encounter_seed": int(rng.randi())
	}, owned_student_ids, equipped_skill_ids_go_ayoung, _party_state_payload())


func _on_battle_finished(won: bool) -> void:
	map_open = true
	visible = true
	mouse_filter = Control.MOUSE_FILTER_STOP
	if active_battle_node_id == "":
		return

	var node_id := active_battle_node_id
	active_battle_node_id = ""
	if not won:
		_reset_run_after_defeat()
		queue_redraw()
		return

	var node := _node_by_id(node_id)
	if node.is_empty():
		return

	_sync_party_state_from_battle()
	battle_win_count += 1
	var gold_reward := _battle_gold_reward(node)
	var xp_reward := _battle_xp_reward(node)
	_add_gold(gold_reward)
	var gained_levels := _grant_xp_to_owned_students(xp_reward)
	_apply_after_battle_passives()
	pending_node_id = node_id
	pending_reward_summary = "골드 +" + str(gold_reward) + " · EXP +" + str(xp_reward)

	if not gained_levels.is_empty():
		level_up_entries = gained_levels
		reward_mode = "level_up"
		reward_options = [{"name": "확인"}]
		field_message = "레벨업"
		queue_redraw()
		return

	_open_post_battle_reward(node)


func _reset_run_after_defeat() -> void:
	_reset_run_to_start("처음으로 돌아왔습니다.")


func _reset_run_to_start(message: String) -> void:
	pending_node_id = ""
	reward_mode = ""
	reward_options.clear()
	pending_skill_reward.clear()
	level_up_entries.clear()
	pending_reward_summary = ""
	pending_mystery_title = ""
	pending_mystery_body = ""
	pending_mystery_scene = ""
	hovered_node_id = ""
	run_completed = false
	run_restart_rect = Rect2()
	battle_win_count = 0
	gold = 0
	owned_passive_ids = PackedStringArray()
	owned_student_ids = PackedStringArray([ROOT_STUDENT_ID])
	owned_costume_ids_go_ayoung = PackedStringArray(["basic_uniform"])
	equipped_costume_id_go_ayoung = "basic_uniform"
	equipped_skill_ids_go_ayoung = PackedStringArray()
	equipped_skill_ids_by_costume_go_ayoung.clear()
	student_runtime_states.clear()
	_init_default_skills()
	_generate_map()
	_scroll_to_start()
	field_message = message


func _apply_reward_option(index: int) -> void:
	if index < 0 or index >= reward_options.size():
		return

	var option: Dictionary = reward_options[index]
	if reward_mode == "level_up":
		_continue_after_level_up()
		return
	if reward_mode == "level_up_rest":
		_complete_node(pending_node_id, "훈련 완료")
		_cancel_reward()
		return
	if reward_mode == "mystery_event":
		_apply_mystery_event_option(option)
		return
	if reward_mode == "rest_event":
		_apply_rest_event_option(option)
		return
	if reward_mode == "treasure_reward":
		_apply_treasure_reward_option(index)
		return
	if reward_mode == "battle_reward" or reward_mode == "elite_reward":
		_apply_general_reward_option(option)
		return
	if reward_mode == "shop":
		_apply_shop_option(index)
		return
	if reward_mode == "skill":
		suspended_skill_options = reward_options.duplicate(true)
		pending_skill_reward = option.duplicate(true)
		reward_mode = "skill_replace"
		reward_options = _equipped_skill_replace_options()
		field_message = "교체할 스킬을 선택하세요."
		queue_redraw()
		return
	elif reward_mode == "skill_replace":
		if pending_skill_reward.is_empty():
			_cancel_reward()
			return
		var slot := int(option.get("slot", 0))
		if pending_shop_skill_index >= 0:
			var shop_cost := int(pending_skill_reward.get("cost", 0))
			if gold < shop_cost:
				_return_to_shop_from_skill_replace(false, "골드가 부족합니다.")
				return
			_spend_gold(shop_cost)
			_equip_ayoung_skill_at(String(pending_skill_reward["id"]), slot, String(pending_skill_reward.get("costume_id", "")))
			_return_to_shop_from_skill_replace(true, "스킬 구매 · " + String(pending_skill_reward.get("name", "")))
			return
		_equip_ayoung_skill_at(String(pending_skill_reward["id"]), slot, String(pending_skill_reward.get("costume_id", "")))
		_complete_node(pending_node_id, "스킬 교체 · " + String(pending_skill_reward["name"]))
	elif reward_mode == "companion":
		_add_owned_student(String(option["id"]))
		_complete_node(pending_node_id, String(option["name"]) + " 합류")
	_cancel_reward()


func _apply_mystery_event_option(option: Dictionary) -> void:
	var action := String(option.get("action", "skip"))
	var node := _node_by_id(pending_node_id)
	var floor := int(node.get("floor", 1))
	match action:
		"mystery_enemy":
			var node_id := pending_node_id
			_cancel_reward()
			_start_battle_node(node_id, "enemy")
		"mystery_treasure", "skill":
			_open_chest_reward(floor)
		"mystery_shop":
			_open_shop(floor)
		"companion":
			var companion_options := _companion_reward_options()
			if companion_options.is_empty():
				_complete_node(pending_node_id, "아무도 만나지 못함")
				_cancel_reward()
			else:
				reward_mode = "companion"
				reward_options = companion_options
				field_message = "동료 후보 발견"
				queue_redraw()
		"gold":
			var amount := 18 + floor * 2
			_add_gold(amount)
			_complete_node(pending_node_id, "골드 발견 · +" + str(amount))
			_cancel_reward()
		_:
			_complete_node(pending_node_id, "미지 통과")
			_cancel_reward()


func _apply_rest_event_option(option: Dictionary) -> void:
	match String(option.get("action", "rest")):
		"train":
			var xp_amount := 18
			level_up_entries = _grant_xp_to_owned_students(xp_amount)
			if level_up_entries.is_empty():
				_complete_node(pending_node_id, "훈련 완료 · EXP +" + str(xp_amount))
				_cancel_reward()
			else:
				reward_mode = "level_up_rest"
				reward_options = [{"name": "확인"}]
				field_message = "훈련"
				queue_redraw()
		_:
			_heal_owned_students()
			_complete_node(pending_node_id, "휴식 완료")
			_cancel_reward()


func _complete_node(node_id: String, message: String) -> void:
	if node_id != "" and not cleared_node_ids.has(node_id):
		cleared_node_ids.append(node_id)
	var node := _node_by_id(node_id)
	available_node_ids.clear()
	if node_id == "boss":
		field_message = message
		run_completed = true
		hovered_node_id = ""
		run_restart_rect = Rect2()
		queue_redraw()
		return
	if not node.is_empty():
		var children: PackedStringArray = node["children"]
		for child_id: String in children:
			available_node_ids.append(child_id)
	field_message = message
	_auto_scroll_to_available()


func _auto_scroll_to_available() -> void:
	if available_node_ids.is_empty():
		return
	var node := _node_by_id(available_node_ids[0])
	if node.is_empty():
		return
	var screen_y := _node_screen_position(node, _map_content_rect()).y
	if screen_y < 120.0:
		_set_scroll(scroll_y - (120.0 - screen_y))


func _cancel_reward() -> void:
	pending_node_id = ""
	reward_mode = ""
	reward_options.clear()
	option_rects.clear()
	hovered_reward_option = -1
	reward_skip_rect = Rect2()
	pending_skill_reward.clear()
	suspended_skill_options.clear()
	suspended_shop_options.clear()
	pending_shop_skill_index = -1
	_close_shop_skill_info()
	_dismiss_shop_costume_reveal()
	level_up_entries.clear()
	pending_reward_summary = ""


func _skip_reward() -> void:
	if reward_mode == "skill_replace":
		if pending_shop_skill_index >= 0:
			_return_to_shop_from_skill_replace(false, "스킬 구매 취소")
			return
		if not suspended_skill_options.is_empty():
			reward_mode = "skill"
			reward_options = suspended_skill_options.duplicate(true)
			suspended_skill_options.clear()
			pending_skill_reward.clear()
			hovered_reward_option = -1
			field_message = "스킬 카드"
			queue_redraw()
			return
	var node_id := pending_node_id
	if node_id != "":
		var message := "보상 통과"
		match reward_mode:
			"shop":
				message = "상점 통과"
			"treasure_reward":
				message = "상자 통과"
			"mystery_event":
				message = "미지 통과"
			"skill", "skill_replace":
				message = "스킬 유지"
		_complete_node(node_id, message)
	_cancel_reward()


func _continue_after_level_up() -> void:
	var node := _node_by_id(pending_node_id)
	level_up_entries.clear()
	if node.is_empty():
		_cancel_reward()
		return
	if String(node["kind"]) == "boss":
		_complete_node(pending_node_id, "보스전 승리")
		_cancel_reward()
		return

	_open_post_battle_reward(node)


func _open_chest_reward(floor: int) -> void:
	var treasure_options := _treasure_reward_options(floor)
	if treasure_options.is_empty():
		_complete_node(pending_node_id, "빈 상자")
		_cancel_reward()
		return
	reward_mode = "treasure_reward"
	pending_skill_reward.clear()
	reward_options = treasure_options
	field_message = "상자 발견"
	queue_redraw()


func _open_post_battle_reward(node: Dictionary) -> void:
	var node_kind := String(node.get("kind", "enemy"))
	var floor := int(node.get("floor", 0))
	if node_kind == "boss":
		_complete_node(pending_node_id, "보스전 승리 · " + pending_reward_summary)
		_cancel_reward()
		return

	if node_kind == "elite":
		reward_options = _passive_reward_options(floor)
		if not reward_options.is_empty():
			reward_mode = "elite_reward"
			field_message = "엘리트 보상"
			queue_redraw()
			return

	if battle_win_count % BATTLE_CARD_REWARD_INTERVAL == 0:
		reward_options = _battle_reward_options(floor)
		if not reward_options.is_empty():
			reward_mode = "battle_reward"
			field_message = "전투 보상"
			queue_redraw()
			return

	_complete_node(pending_node_id, "전투 승리 · " + pending_reward_summary)
	_cancel_reward()


func _open_shop(floor: int) -> void:
	reward_mode = "shop"
	pending_skill_reward.clear()
	suspended_skill_options.clear()
	suspended_shop_options.clear()
	pending_shop_skill_index = -1
	_close_shop_skill_info()
	_dismiss_shop_costume_reveal()
	reward_options = _shop_options(floor)
	field_message = "상점"
	if reward_options.is_empty():
		_complete_node(pending_node_id, "상점 통과")
		_cancel_reward()
		return
	queue_redraw()


func _apply_general_reward_option(option: Dictionary) -> void:
	match String(option.get("action", "")):
		"open_skill":
			_open_skill_reward_from_choice(int(_node_by_id(pending_node_id).get("floor", 0)))
		"passive":
			_add_passive_reward(option)
			_complete_node(pending_node_id, "유물 획득 · " + String(option.get("name", "")))
			_cancel_reward()
		"heal":
			_heal_owned_students_by_percent(int(option.get("percent", 30)))
			_complete_node(pending_node_id, "응급 회복")
			_cancel_reward()
		"gold":
			var amount := int(option.get("amount", 0))
			_add_gold(amount)
			_complete_node(pending_node_id, "골드 획득 · +" + str(amount))
			_cancel_reward()
		_:
			_complete_node(pending_node_id, "보상 통과")
			_cancel_reward()


func _apply_treasure_reward_option(index: int) -> void:
	if index < 0 or index >= reward_options.size():
		return
	var option: Dictionary = reward_options[index]
	match String(option.get("action", "")):
		"passive":
			_add_passive_reward(option)
			field_message = "유물 획득 · " + String(option.get("name", ""))
		"gold":
			var amount := int(option.get("amount", 0))
			_add_gold(amount)
			field_message = "골드 획득 · +" + str(amount)
		_:
			field_message = "전리품 획득"
	reward_options.remove_at(index)
	if reward_options.is_empty():
		_complete_node(pending_node_id, "상자 획득")
		_cancel_reward()
	else:
		queue_redraw()


func _apply_shop_option(index: int) -> void:
	if index < 0 or index >= reward_options.size():
		return
	var option: Dictionary = reward_options[index]
	var cost := int(option.get("cost", 0))
	if String(option.get("action", "")) == "shop_costume_gacha" and _costume_reward_options().is_empty():
		field_message = "남은 코스튬이 없습니다."
		queue_redraw()
		return
	if gold < cost:
		field_message = "골드가 부족합니다."
		queue_redraw()
		return

	match String(option.get("action", "")):
		"shop_skill":
			suspended_shop_options = reward_options.duplicate(true)
			pending_shop_skill_index = index
			pending_skill_reward = option.duplicate(true)
			reward_mode = "skill_replace"
			reward_options = _equipped_skill_replace_options()
			field_message = "교체할 스킬을 선택하세요."
			queue_redraw()
			return
		"shop_heal":
			_spend_gold(cost)
			_heal_owned_students()
			field_message = "상점 회복"
		"shop_passive":
			_spend_gold(cost)
			_add_passive_reward(option)
			field_message = "유물 구매 · " + String(option.get("name", ""))
		"shop_costume_gacha":
			_spend_gold(cost)
			var costume := _roll_costume_gacha()
			if costume.is_empty():
				field_message = "코스튬 품절"
			else:
				_add_owned_ayoung_costume(String(costume.get("id", "")))
				field_message = "코스튬 뽑기 · " + String(costume.get("name", ""))
				shop_costume_reveal = costume.duplicate(true)
				shop_costume_reveal["student_id"] = ROOT_STUDENT_ID
				shop_costume_reveal["student_name"] = String(StudentDatabase.get_student_by_id(ROOT_STUDENT_ID).get("name", "고아영"))
		_:
			return
	reward_options.remove_at(index)
	hovered_reward_option = -1
	queue_redraw()


func _return_to_shop_from_skill_replace(remove_purchased: bool, message: String) -> void:
	var restored_options := suspended_shop_options.duplicate(true)
	if remove_purchased and pending_shop_skill_index >= 0 and pending_shop_skill_index < restored_options.size():
		restored_options.remove_at(pending_shop_skill_index)
	reward_mode = "shop"
	reward_options = restored_options
	field_message = message
	pending_skill_reward.clear()
	suspended_shop_options.clear()
	pending_shop_skill_index = -1
	hovered_reward_option = -1
	queue_redraw()


func _open_skill_reward_from_choice(floor: int) -> void:
	var skill_options := _skill_reward_options(floor)
	if skill_options.is_empty():
		_complete_node(pending_node_id, "배울 스킬 없음")
		_cancel_reward()
		return
	reward_mode = "skill"
	pending_skill_reward.clear()
	suspended_skill_options.clear()
	suspended_shop_options.clear()
	pending_shop_skill_index = -1
	reward_options = skill_options
	field_message = "스킬 카드"
	queue_redraw()


func _battle_reward_options(floor: int) -> Array[Dictionary]:
	var options: Array[Dictionary] = []
	if not _skill_reward_options(floor).is_empty():
		options.append({
			"name": "스킬 카드",
			"detail": "새 스킬 후보를 보고 기존 스킬과 교체합니다.",
			"action": "open_skill"
		})
	options.append({
		"name": "응급 회복",
		"detail": "보유 학생 전원의 HP를 30% 회복합니다.",
		"action": "heal",
		"percent": 30
	})
	options.append({
		"name": "골드 추가",
		"detail": "추가 골드 +" + str(18 + floor * 2),
		"action": "gold",
		"amount": 18 + floor * 2
	})
	return _limit_reward_options(options, 3)


func _treasure_reward_options(floor: int) -> Array[Dictionary]:
	var options: Array[Dictionary] = []
	var passive_options := _passive_reward_options(floor)
	if not passive_options.is_empty():
		var passive := passive_options[0].duplicate(true)
		options.append(passive)
	options.append({
		"name": "골드 주머니",
		"detail": "골드 +" + str(35 + floor * 3),
		"action": "gold",
		"amount": 35 + floor * 3
	})
	return options


func _shop_options(floor: int) -> Array[Dictionary]:
	var options: Array[Dictionary] = []
	var shop_costume_ids := owned_costume_ids_go_ayoung.duplicate()
	var shop_skills := _skill_reward_options(floor, 5, shop_costume_ids)
	var root_student := StudentDatabase.get_student_by_id(ROOT_STUDENT_ID)
	var student_name := String(root_student.get("name", "고아영"))
	for skill: Dictionary in shop_skills:
		var skill_option := skill.duplicate(true)
		var costume_id := String(skill_option.get("costume_id", equipped_costume_id_go_ayoung))
		var costume := StudentDatabase.get_costume_by_id(ROOT_STUDENT_ID, costume_id)
		skill_option["action"] = "shop_skill"
		skill_option["cost"] = _shop_skill_cost(skill_option, floor)
		skill_option["section"] = StudentDatabase.skill_rarity(skill_option)
		skill_option["shop_detail"] = String(skill_option.get("description", ""))
		skill_option["detail"] = _skill_card_stat_text(skill_option)
		skill_option["student_id"] = ROOT_STUDENT_ID
		skill_option["student_name"] = student_name
		skill_option["costume_name"] = String(costume.get("name", "기본"))
		options.append(skill_option)
	var passive_options := _limit_reward_options(_passive_reward_options(floor + 1), 3)
	for passive: Dictionary in passive_options:
		passive["action"] = "shop_passive"
		passive["cost"] = 58 + floor * 3
		passive["shop_detail"] = String(passive.get("detail", "유물"))
		passive["section"] = "유물"
		options.append(passive)
	var costume_option := _costume_gacha_shop_option(floor)
	if not costume_option.is_empty():
		options.append(costume_option)
	return options


func _shop_skill_cost(skill: Dictionary, floor: int) -> int:
	var rarity_rank := StudentDatabase.skill_rarity_rank(StudentDatabase.skill_rarity(skill))
	return 38 + floor * 3 + rarity_rank * 14


func _passive_reward_options(floor: int) -> Array[Dictionary]:
	var candidates: Array[Dictionary] = []
	for passive: Dictionary in PASSIVE_REWARD_POOL:
		var passive_id := String(passive.get("id", ""))
		if passive_id == "" or owned_passive_ids.has(passive_id):
			continue
		var option := passive.duplicate(true)
		option["action"] = "passive"
		candidates.append(option)
	var options: Array[Dictionary] = []
	if candidates.is_empty():
		return options
	var start_index := (floor + battle_win_count) % candidates.size()
	for offset: int in range(min(3, candidates.size())):
		options.append(candidates[(start_index + offset) % candidates.size()].duplicate(true))
	return options


func _limit_reward_options(options: Array[Dictionary], count: int) -> Array[Dictionary]:
	var limited: Array[Dictionary] = []
	for index: int in range(min(count, options.size())):
		limited.append(options[index])
	return limited


func _costume_reward_options() -> Array[Dictionary]:
	var options: Array[Dictionary] = []
	for costume: Dictionary in StudentDatabase.get_costumes_for_student(ROOT_STUDENT_ID):
		var costume_id := String(costume.get("id", ""))
		if costume_id == "" or owned_costume_ids_go_ayoung.has(costume_id):
			continue
		options.append(costume.duplicate(true))
	return options


func _costume_gacha_shop_option(floor: int) -> Dictionary:
	var costume_options := _costume_reward_options()
	if costume_options.is_empty():
		return {}
	return {
		"name": "코스튬 뽑기",
		"detail": "미보유 코스튬 1개",
		"shop_detail": "상점에서만 얻는 코스튬 중 하나를 뽑습니다.",
		"action": "shop_costume_gacha",
		"cost": 95 + floor * 4,
		"section": "코스튬 뽑기",
		"pool_count": costume_options.size()
	}


func _roll_costume_gacha() -> Dictionary:
	var costume_options := _costume_reward_options()
	if costume_options.is_empty():
		return {}
	return costume_options[rng.randi_range(0, costume_options.size() - 1)].duplicate(true)


func _skill_reward_options(floor: int, option_count: int = 3, costume_ids: PackedStringArray = PackedStringArray()) -> Array[Dictionary]:
	var student := _student_with_equipped_costume(ROOT_STUDENT_ID)
	_init_default_skills()
	var source_costume_ids := costume_ids.duplicate()
	if source_costume_ids.is_empty():
		source_costume_ids.append(equipped_costume_id_go_ayoung)
	var candidate_skills := StudentDatabase.get_costume_skills(student, source_costume_ids)
	var candidates_by_rarity: Dictionary = {}
	for rarity_value: Variant in StudentDatabase.SKILL_RARITY_ORDER:
		candidates_by_rarity[String(rarity_value)] = []
	var candidate_count := 0
	for skill: Dictionary in candidate_skills:
		var skill_id := String(skill.get("id", ""))
		var skill_costume_id := String(skill.get("costume_id", equipped_costume_id_go_ayoung))
		if _skill_loadout_for_costume(skill_costume_id).has(skill_id):
			continue
		var rarity := StudentDatabase.skill_rarity(skill)
		var bucket: Array = candidates_by_rarity.get(rarity, [])
		bucket.append(skill)
		candidates_by_rarity[rarity] = bucket
		candidate_count += 1

	var options: Array[Dictionary] = []
	if candidate_count <= 0:
		return options
	for _option_index: int in range(min(option_count, candidate_count)):
		var rarity := _roll_skill_reward_rarity(floor, candidates_by_rarity)
		if rarity == "":
			break
		var bucket: Array = candidates_by_rarity.get(rarity, [])
		if bucket.is_empty():
			break
		var picked_index := rng.randi_range(0, bucket.size() - 1)
		var picked_skill: Dictionary = bucket[picked_index]
		bucket.remove_at(picked_index)
		candidates_by_rarity[rarity] = bucket
		options.append(_skill_reward_option_from_skill(picked_skill))
	return options


func _roll_skill_reward_rarity(floor: int, candidates_by_rarity: Dictionary) -> String:
	var weights := StudentDatabase.skill_rarity_weights_for_floor(floor)
	var total_weight := 0
	for rarity_value: Variant in StudentDatabase.SKILL_RARITY_ORDER:
		var rarity := String(rarity_value)
		var bucket: Array = candidates_by_rarity.get(rarity, [])
		if bucket.is_empty():
			continue
		total_weight += max(0, int(weights.get(rarity, 0)))
	if total_weight <= 0:
		return _first_available_skill_rarity(candidates_by_rarity)

	var roll := rng.randi_range(1, total_weight)
	var accumulated := 0
	for rarity_value: Variant in StudentDatabase.SKILL_RARITY_ORDER:
		var rarity := String(rarity_value)
		var bucket: Array = candidates_by_rarity.get(rarity, [])
		if bucket.is_empty():
			continue
		accumulated += max(0, int(weights.get(rarity, 0)))
		if roll <= accumulated:
			return rarity
	return _first_available_skill_rarity(candidates_by_rarity)


func _first_available_skill_rarity(candidates_by_rarity: Dictionary) -> String:
	for rarity_value: Variant in StudentDatabase.SKILL_RARITY_ORDER:
		var rarity := String(rarity_value)
		var bucket: Array = candidates_by_rarity.get(rarity, [])
		if not bucket.is_empty():
			return rarity
	return ""


func _mystery_event_options(floor: int) -> Array[Dictionary]:
	var options: Array[Dictionary] = []
	if not _companion_reward_options().is_empty():
		options.append({
			"name": "흔적을 따라간다",
			"detail": "이세계로 떨어진 학생의 흔적을 추적합니다.",
			"action": "companion"
		})
	options.append({
		"name": "낡은 보관함을 연다",
		"detail": "쓸 만한 전리품을 확인합니다.",
		"action": "skill"
	})
	options.append({
		"name": "반짝임을 챙긴다",
		"detail": "위험한 쪽은 피하고 골드만 챙깁니다.",
		"action": "gold"
	})
	options.append({
		"name": "그냥 지나간다",
		"detail": "아무것도 건드리지 않고 길을 잇습니다.",
		"action": "skip"
	})
	return options


func _rest_event_options() -> Array[Dictionary]:
	return [
		{
			"name": "휴식",
			"detail": "보유 학생 전원의 HP를 모두 회복합니다.",
			"action": "rest"
		},
		{
			"name": "훈련",
			"detail": "보유 학생 전원이 경험치를 얻습니다.",
			"action": "train"
		}
	]


func _skill_reward_option_from_skill(skill: Dictionary) -> Dictionary:
	var option := skill.duplicate(true)
	option["rarity"] = StudentDatabase.skill_rarity(skill)
	option["detail"] = _skill_card_stat_text(skill)
	return option


func _battle_gold_reward(node: Dictionary) -> int:
	var floor := int(node.get("floor", 0))
	match String(node.get("kind", "enemy")):
		"boss":
			return 70 + floor * 3 + _passive_effect_total("gold_bonus")
		"elite":
			return 26 + floor * 2 + _passive_effect_total("gold_bonus")
		_:
			return 10 + floor + _passive_effect_total("gold_bonus")


func _battle_xp_reward(node: Dictionary) -> int:
	var floor := int(node.get("floor", 0))
	match String(node.get("kind", "enemy")):
		"boss":
			return 42 + floor * 2 + _passive_effect_total("xp_bonus")
		"elite":
			return 18 + floor + _passive_effect_total("xp_bonus")
		_:
			return 9 + floor / 2 + _passive_effect_total("xp_bonus")


func _xp_to_next_level(level: int) -> int:
	return 18 + max(level - 5, 0) * 8


func _grant_xp_to_owned_students(amount: int) -> Array[Dictionary]:
	var entries: Array[Dictionary] = []
	var safe_amount: int = max(amount, 0)
	for student_id: String in owned_student_ids:
		var state := _ensure_student_state(student_id)
		if state.is_empty():
			continue
		var student := StudentDatabase.get_student_by_id(student_id)
		state["xp"] = int(state.get("xp", 0)) + safe_amount
		state["xp_to_next"] = int(state.get("xp_to_next", _xp_to_next_level(int(state.get("level", 1)))))
		while int(state["xp"]) >= int(state["xp_to_next"]):
			var old_level := int(state.get("level", 1))
			var old_max_hp := int(state.get("max_hp", 1))
			var old_max_mp := int(state.get("max_mp", 0))
			var old_attack := int(state.get("attack", 1))
			var old_magic := int(state.get("magic", 1))
			state["xp"] = int(state["xp"]) - int(state["xp_to_next"])
			state["level"] = old_level + 1
			state["max_hp"] = old_max_hp + 3
			state["max_mp"] = old_max_mp + 1
			state["attack"] = old_attack + 1
			state["magic"] = old_magic + 1
			state["hp"] = clampi(int(state.get("hp", 0)) + 3, 0, int(state["max_hp"]))
			state["mp"] = int(state["max_mp"])
			_sync_state_health_ratio(state)
			state["xp_to_next"] = _xp_to_next_level(int(state["level"]))
			entries.append({
				"id": student_id,
				"name": String(student.get("name", student_id)),
				"from_level": old_level,
				"to_level": int(state["level"]),
				"max_hp_gain": int(state["max_hp"]) - old_max_hp,
				"max_mp_gain": int(state["max_mp"]) - old_max_mp,
				"attack_gain": int(state["attack"]) - old_attack,
				"magic_gain": int(state["magic"]) - old_magic
			})
	return entries


func _add_gold(amount: int) -> void:
	gold = max(gold + amount, 0)


func _spend_gold(amount: int) -> void:
	gold = max(gold - amount, 0)


func _add_passive_reward(option: Dictionary) -> void:
	var passive_id := String(option.get("id", ""))
	if passive_id == "" or owned_passive_ids.has(passive_id):
		return
	owned_passive_ids.append(passive_id)
	_apply_passive_to_owned_states(option)


func _apply_passive_to_owned_states(passive: Dictionary) -> void:
	for student_id: String in owned_student_ids:
		var state := _ensure_student_state(student_id)
		_apply_passive_to_state(passive, state)


func _apply_owned_passives_to_state(state: Dictionary) -> void:
	for passive_id: String in owned_passive_ids:
		var passive := _passive_by_id(passive_id)
		if not passive.is_empty():
			_apply_passive_to_state(passive, state)


func _apply_passive_to_state(passive: Dictionary, state: Dictionary) -> void:
	if state.is_empty():
		return
	var value := int(passive.get("value", 0))
	var effect := String(passive.get("effect", ""))
	if PASSIVE_COMBAT_STATE_EFFECTS.has(effect):
		state[effect] = int(state.get(effect, 0)) + value
		return
	match effect:
		"max_hp":
			state["max_hp"] = int(state.get("max_hp", 1)) + value
			if int(state.get("hp", 0)) > 0:
				state["hp"] = min(int(state.get("hp", 0)) + value, int(state["max_hp"]))
			_sync_state_health_ratio(state)
		"attack":
			state["attack"] = int(state.get("attack", 1)) + value
		"magic":
			state["magic"] = int(state.get("magic", 1)) + value


func _passive_effect_total(effect: String) -> int:
	var total := 0
	for passive_id: String in owned_passive_ids:
		var passive := _passive_by_id(passive_id)
		if String(passive.get("effect", "")) == effect:
			total += int(passive.get("value", 0))
	return total


func _passive_by_id(passive_id: String) -> Dictionary:
	for passive: Dictionary in PASSIVE_REWARD_POOL:
		if String(passive.get("id", "")) == passive_id:
			return passive
	return {}


func _apply_after_battle_passives() -> void:
	var heal_amount := _passive_effect_total("after_battle_heal")
	if heal_amount <= 0:
		return
	_heal_owned_students_by_amount(heal_amount)


func _skill_card_stat_text(skill: Dictionary) -> String:
	var damage_type := String(skill.get("damage_type", "보조"))
	var damage_text := StudentDatabase.skill_effect_text(skill) if damage_type == "보조" else "보조"
	if damage_type != "보조":
		var damage := StudentDatabase.calculate_skill_damage(_ayoung_damage_preview_actor(), skill)
		var target_prefix := "전체 " if StudentDatabase.is_area_skill(skill) else ""
		damage_text = target_prefix + damage_type + " 기본 피해 " + str(damage)
		var effect_text := StudentDatabase.skill_effect_text(skill)
		if effect_text != "":
			damage_text += " · " + effect_text
	var cooldown := StudentDatabase.skill_cooldown(skill)
	var cooldown_text := "쿨타임 " + str(cooldown) + "턴"
	if cooldown <= 0:
		cooldown_text = "쿨타임 없음"
	return damage_text + " · " + cooldown_text


func _ayoung_damage_preview_actor() -> Dictionary:
	var student := _student_with_equipped_costume(ROOT_STUDENT_ID)
	var actor := student.duplicate(true)
	var state := _ensure_student_state(ROOT_STUDENT_ID)
	for key: Variant in state.keys():
		actor[key] = state[key]
	return actor


func _equipped_skill_replace_options() -> Array[Dictionary]:
	_init_default_skills()
	var target_costume_id := String(pending_skill_reward.get("costume_id", equipped_costume_id_go_ayoung))
	if target_costume_id == "":
		target_costume_id = equipped_costume_id_go_ayoung
	var student := StudentDatabase.apply_costume_to_student(StudentDatabase.get_student_by_id(ROOT_STUDENT_ID), target_costume_id)
	var target_loadout := _skill_loadout_for_costume(target_costume_id)
	var options: Array[Dictionary] = []
	while target_loadout.size() < 4:
		target_loadout.append("")
	for slot: int in range(4):
		var skill_id := String(target_loadout[slot])
		var skill := StudentDatabase.get_skill_by_id(student, skill_id)
		if skill.is_empty():
			options.append({
				"slot": slot,
				"costume_id": target_costume_id,
				"id": "",
				"name": str(slot + 1) + ". 빈 슬롯",
				"icon": "＋",
				"damage_type": "보조",
				"damage": 0,
				"power": 0.0,
				"mp_cost": 0,
				"description": "이 칸에 새 스킬을 장착합니다.",
				"detail": "이 칸에 장착"
			})
		else:
			var option := _skill_reward_option_from_skill(skill)
			option["slot"] = slot
			option["costume_id"] = target_costume_id
			option["name"] = str(slot + 1) + ". " + String(skill["name"])
			option["detail"] = _skill_card_stat_text(skill) + "  → 교체"
			options.append(option)
	return options


func _companion_reward_options() -> Array[Dictionary]:
	var options: Array[Dictionary] = []
	for student_id: String in PackedStringArray(["oh_heemin"]):
		if owned_student_ids.has(student_id):
			continue
		var student := StudentDatabase.get_student_by_id(student_id)
		if student.is_empty():
			continue
		options.append({
			"id": student_id,
			"name": String(student["name"]),
			"detail": String(student["fantasy_class"]) + " · " + String(student["battle_role"])
		})
	return options


func _equip_ayoung_skill_at(skill_id: String, slot: int, costume_id: String = "") -> void:
	_init_default_skills()
	var skill := StudentDatabase.get_skill_by_id(StudentDatabase.get_student_by_id(ROOT_STUDENT_ID), skill_id)
	var skill_costume_id := String(skill.get("costume_id", ""))
	var target_costume_id := costume_id
	if target_costume_id == "":
		target_costume_id = skill_costume_id if skill_costume_id != "" else equipped_costume_id_go_ayoung
	if skill_costume_id != "" and skill_costume_id != target_costume_id:
		return
	var target_loadout := _skill_loadout_for_costume(target_costume_id)
	while target_loadout.size() < 4:
		target_loadout.append("")
	var safe_slot := clampi(slot, 0, 3)
	target_loadout[safe_slot] = skill_id
	equipped_skill_ids_by_costume_go_ayoung[target_costume_id] = target_loadout.duplicate()
	if target_costume_id == equipped_costume_id_go_ayoung:
		equipped_skill_ids_go_ayoung = target_loadout


func _add_owned_ayoung_costume(costume_id: String) -> void:
	if costume_id != "" and not owned_costume_ids_go_ayoung.has(costume_id):
		owned_costume_ids_go_ayoung.append(costume_id)
		if not equipped_skill_ids_by_costume_go_ayoung.has(costume_id):
			equipped_skill_ids_by_costume_go_ayoung[costume_id] = StudentDatabase.get_costume_default_skill_ids(ROOT_STUDENT_ID, costume_id)


func _equip_ayoung_costume(costume_id: String) -> void:
	if active_battle_node_id != "":
		return
	if costume_id == "" or not owned_costume_ids_go_ayoung.has(costume_id):
		return
	if StudentDatabase.get_costume_by_id(ROOT_STUDENT_ID, costume_id).is_empty():
		return
	_init_default_skills()
	equipped_skill_ids_by_costume_go_ayoung[equipped_costume_id_go_ayoung] = equipped_skill_ids_go_ayoung.duplicate()
	var state := _ensure_student_state(ROOT_STUDENT_ID)
	var old_max_mp: int = max(int(state.get("max_mp", 0)), 1)
	var hp_ratio := _state_health_ratio(state)
	var mp_ratio := float(int(state.get("mp", old_max_mp))) / float(old_max_mp)
	equipped_costume_id_go_ayoung = costume_id
	equipped_skill_ids_go_ayoung = _skill_loadout_for_costume(costume_id)
	_apply_costume_stats_to_state(ROOT_STUDENT_ID, state, hp_ratio, mp_ratio)
	queue_redraw()


func _add_owned_student(student_id: String) -> void:
	if student_id != "" and not owned_student_ids.has(student_id):
		owned_student_ids.append(student_id)
		var state := _ensure_student_state(student_id)
		_apply_owned_passives_to_state(state)


func _init_default_skills() -> void:
	if equipped_costume_id_go_ayoung == "":
		return
	if equipped_skill_ids_go_ayoung.is_empty():
		equipped_skill_ids_go_ayoung = _skill_loadout_for_costume(equipped_costume_id_go_ayoung)
	elif not equipped_skill_ids_by_costume_go_ayoung.has(equipped_costume_id_go_ayoung):
		equipped_skill_ids_by_costume_go_ayoung[equipped_costume_id_go_ayoung] = equipped_skill_ids_go_ayoung.duplicate()


func _skill_loadout_for_costume(costume_id: String) -> PackedStringArray:
	if costume_id == "":
		return PackedStringArray()
	if equipped_skill_ids_by_costume_go_ayoung.has(costume_id):
		var stored: PackedStringArray = equipped_skill_ids_by_costume_go_ayoung[costume_id]
		return stored.duplicate()
	var defaults := StudentDatabase.get_costume_default_skill_ids(ROOT_STUDENT_ID, costume_id)
	equipped_skill_ids_by_costume_go_ayoung[costume_id] = defaults.duplicate()
	return defaults


func _ensure_student_state(student_id: String) -> Dictionary:
	if student_runtime_states.has(student_id):
		return student_runtime_states[student_id]
	var student := StudentDatabase.get_student_by_id(student_id)
	if student.is_empty():
		return {}
	if student_id == ROOT_STUDENT_ID:
		student = StudentDatabase.apply_costume_to_student(student, equipped_costume_id_go_ayoung)
	student_runtime_states[student_id] = {
		"level": int(student["level"]),
		"xp": 0,
		"xp_to_next": _xp_to_next_level(int(student["level"])),
		"hp": int(student["hp"]),
		"max_hp": int(student["max_hp"]),
		"mp": int(student["mp"]),
		"max_mp": int(student["max_mp"]),
		"attack": int(student.get("attack", 1)),
		"magic": int(student.get("magic", 1)),
		"health_ratio": 1.0
	}
	return student_runtime_states[student_id]


func _apply_costume_stats_to_state(student_id: String, state: Dictionary, hp_ratio: float, mp_ratio: float) -> void:
	if state.is_empty():
		return
	var student := StudentDatabase.get_student_by_id(student_id)
	if student.is_empty():
		return
	var costume_id := equipped_costume_id_go_ayoung if student_id == ROOT_STUDENT_ID else String(student.get("equipped_costume_id", "basic_uniform"))
	var costumed := StudentDatabase.apply_costume_to_student(student, costume_id)
	var level_delta: int = max(int(state.get("level", student.get("level", 1))) - int(student.get("level", 1)), 0)
	state["max_hp"] = int(costumed.get("max_hp", student.get("max_hp", 1))) + level_delta * 3
	state["max_mp"] = int(costumed.get("max_mp", student.get("max_mp", 0))) + level_delta
	state["attack"] = int(costumed.get("attack", student.get("attack", 1))) + level_delta
	state["magic"] = int(costumed.get("magic", student.get("magic", 1))) + level_delta
	for effect: String in PASSIVE_COMBAT_STATE_EFFECTS:
		state[effect] = 0
	_apply_owned_passives_to_state(state)
	_set_state_health_ratio(state, hp_ratio)
	state["mp"] = clampi(int(round(float(state["max_mp"]) * clampf(mp_ratio, 0.0, 1.0))), 0, int(state["max_mp"]))


func _state_health_ratio(state: Dictionary) -> float:
	if state.is_empty():
		return 0.0
	if state.has("health_ratio"):
		return clampf(float(state["health_ratio"]), 0.0, 1.0)
	var max_hp: int = maxi(int(state.get("max_hp", 1)), 1)
	return clampf(float(int(state.get("hp", max_hp))) / float(max_hp), 0.0, 1.0)


func _sync_state_health_ratio(state: Dictionary) -> void:
	if state.is_empty():
		return
	var max_hp: int = maxi(int(state.get("max_hp", 1)), 1)
	state["health_ratio"] = clampf(float(int(state.get("hp", max_hp))) / float(max_hp), 0.0, 1.0)


func _set_state_health_ratio(state: Dictionary, ratio: float) -> void:
	if state.is_empty():
		return
	var safe_ratio: float = clampf(ratio, 0.0, 1.0)
	var max_hp: int = maxi(int(state.get("max_hp", 1)), 1)
	state["health_ratio"] = safe_ratio
	state["hp"] = 0 if safe_ratio <= 0.0 else clampi(int(round(float(max_hp) * safe_ratio)), 1, max_hp)


func _health_reference_max_hp(student_id: String, state: Dictionary) -> int:
	var student := StudentDatabase.get_student_by_id(student_id)
	if student.is_empty():
		return max(int(state.get("max_hp", 1)), 1)
	var level_delta: int = maxi(int(state.get("level", student.get("level", 1))) - int(student.get("level", 1)), 0)
	return max(int(student.get("max_hp", 1)) + level_delta * 3 + _passive_effect_total("max_hp"), 1)


func _student_with_equipped_costume(student_id: String) -> Dictionary:
	var student := StudentDatabase.get_student_by_id(student_id)
	if student.is_empty():
		return {}
	if student_id == ROOT_STUDENT_ID:
		return StudentDatabase.apply_costume_to_student(student, equipped_costume_id_go_ayoung)
	return student


func _party_state_payload() -> Dictionary:
	var payload := {}
	for student_id: String in owned_student_ids:
		var state := _ensure_student_state(student_id).duplicate(true)
		if student_id == ROOT_STUDENT_ID:
			state["costume_id"] = equipped_costume_id_go_ayoung
		payload[student_id] = state
	return payload


func _sync_party_state_from_battle() -> void:
	if battle_node == null or not battle_node.has_method("party_snapshots_after_battle"):
		return
	var snapshots: Variant = battle_node.call("party_snapshots_after_battle")
	if typeof(snapshots) != TYPE_DICTIONARY:
		return
	for student_id: String in snapshots.keys():
		var snapshot: Dictionary = snapshots[student_id]
		var state := _ensure_student_state(student_id)
		if state.is_empty():
			continue
		state["max_hp"] = int(snapshot.get("max_hp", state["max_hp"]))
		state["hp"] = clampi(int(snapshot.get("hp", state["hp"])), 0, int(state["max_hp"]))
		state["mp"] = int(snapshot.get("mp", state["mp"]))
		state["max_mp"] = int(snapshot.get("max_mp", state["max_mp"]))
		state["attack"] = int(snapshot.get("attack", state["attack"]))
		state["magic"] = int(snapshot.get("magic", state["magic"]))
		_sync_state_health_ratio(state)


func _heal_owned_students() -> void:
	for student_id: String in owned_student_ids:
		var state := _ensure_student_state(student_id)
		if state.is_empty():
			continue
		_set_state_health_ratio(state, 1.0)
		state["mp"] = int(state["max_mp"])


func _heal_owned_students_by_amount(amount: int) -> void:
	for student_id: String in owned_student_ids:
		var state := _ensure_student_state(student_id)
		if state.is_empty() or int(state.get("hp", 0)) <= 0:
			continue
		var ratio_gain := float(max(amount, 0)) / float(_health_reference_max_hp(student_id, state))
		_set_state_health_ratio(state, _state_health_ratio(state) + ratio_gain)


func _heal_owned_students_by_percent(percent: int) -> void:
	for student_id: String in owned_student_ids:
		var state := _ensure_student_state(student_id)
		if state.is_empty() or int(state.get("hp", 0)) <= 0:
			continue
		_set_state_health_ratio(state, _state_health_ratio(state) + float(max(percent, 0)) / 100.0)
		state["mp"] = clampi(int(state.get("mp", 0)) + 1, 0, int(state.get("max_mp", 0)))


func _is_node_available(node_id: String) -> bool:
	return available_node_ids.has(node_id)


func _node_by_id(node_id: String) -> Dictionary:
	if not node_index_by_id.has(node_id):
		return {}
	return map_nodes[int(node_index_by_id[node_id])]


func _node_parents(node: Dictionary) -> PackedStringArray:
	var value: Variant = node.get("parents", PackedStringArray())
	if typeof(value) == TYPE_PACKED_STRING_ARRAY:
		return value
	var parents := PackedStringArray()
	if typeof(value) == TYPE_ARRAY:
		for item: Variant in value:
			parents.append(String(item))
	return parents


func _node_id(floor: int, column: int) -> String:
	return "f" + str(floor) + "_c" + str(column)


func _kind_label(kind: String) -> String:
	match kind:
		"enemy":
			return "적"
		"elite":
			return "엘리트"
		"mystery":
			return "미지"
		"shop":
			return "상점"
		"treasure":
			return "보물"
		"rest":
			return "휴식"
		"boss":
			return "보스"
		_:
			return "?"


func _map_content_rect() -> Rect2:
	var width: float = max(size.x - LEGEND_WIDTH - MAP_SIDE_MARGIN * 3.0, 720.0)
	var height: float = max(CONTENT_HEIGHT_MIN, size.y * 3.4)
	return Rect2(Vector2(MAP_SIDE_MARGIN, 0), Vector2(width, height))


func _max_scroll() -> float:
	return max(_map_content_rect().size.y - size.y, 0.0)


func _scroll_to_start() -> void:
	scroll_y = _max_scroll()


func _set_scroll(value: float) -> void:
	scroll_y = clampf(value, 0.0, _max_scroll())
	queue_redraw()


func _node_content_position(node: Dictionary, content_rect: Rect2) -> Vector2:
	var floor := float(int(node["floor"]))
	var column := float(int(node["column"]))
	var x_jitter := float(node["x_jitter"])
	var usable_width := content_rect.size.x - 190.0
	var x := content_rect.position.x + 95.0 + (usable_width / float(COLUMN_COUNT - 1)) * column + usable_width * x_jitter
	var route_height := content_rect.size.y - CONTENT_TOP_PAD - CONTENT_BOTTOM_PAD
	var y := content_rect.position.y + content_rect.size.y - CONTENT_BOTTOM_PAD - floor * (route_height / float(BOSS_FLOOR))
	return Vector2(x, y)


func _node_screen_position(node: Dictionary, content_rect: Rect2) -> Vector2:
	return _node_content_position(node, content_rect) - Vector2(0, scroll_y)


func _node_radius(kind: String) -> float:
	match kind:
		"boss":
			return 46.0
		"elite":
			return 31.0
		_:
			return 27.0


func _draw_dashed_line(from: Vector2, to: Vector2, color: Color, width: float, dash: float, gap: float) -> void:
	var delta := to - from
	var length := delta.length()
	if length <= 0.01:
		return
	var direction := delta / length
	var cursor := 0.0
	while cursor < length:
		var segment_end: float = min(cursor + dash, length)
		draw_line(from + direction * cursor, from + direction * segment_end, color, width, true)
		cursor += dash + gap


func _rounded_style(fill: Color, border: Color, border_width: int, radius: int) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.corner_radius_top_left = radius
	style.corner_radius_top_right = radius
	style.corner_radius_bottom_left = radius
	style.corner_radius_bottom_right = radius
	style.border_width_left = border_width
	style.border_width_top = border_width
	style.border_width_right = border_width
	style.border_width_bottom = border_width
	style.border_color = border
	return style


func _resolve_battle_node() -> void:
	if battle_node == null and str(battle_path) != "":
		battle_node = get_node_or_null(battle_path)
		if battle_node != null and battle_node.has_signal("battle_finished"):
			var callback := Callable(self, "_on_battle_finished")
			if not battle_node.is_connected("battle_finished", callback):
				battle_node.connect("battle_finished", callback)
