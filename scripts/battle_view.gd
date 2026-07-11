extends Control

signal battle_finished(victory: bool)

const ROOT_STUDENT_ID := "go_ayoung"
const HEEMIN_STUDENT_ID := "oh_heemin"
const HEEMIN_TEAM_DAMAGE_ECHO_CAP := 12
const BATTLEFIELD_TEXTURE := preload("res://assets/battle/image2.png")
const ENEMY_BEAST_TEXTURE := preload("res://assets/battle/enemy_shadow_beast.png")
const ENEMY_BLURRY_SHADOW_TEXTURE := preload("res://assets/battle/enemies/enemy_blurry_shadow.png")
const ENEMY_SMALL_RIFT_TEXTURE := preload("res://assets/battle/enemies/enemy_small_rift.png")
const ENEMY_FAINT_SHADOW_TEXTURE := preload("res://assets/battle/enemies/enemy_faint_shadow.png")
const ENEMY_RIFT_FRAGMENT_SMALL_TEXTURE := preload("res://assets/battle/enemies/enemy_rift_fragment_small.png")
const ENEMY_UNFAMILIAR_SHADOW_TEXTURE := preload("res://assets/battle/enemies/enemy_unfamiliar_shadow.png")
const ENEMY_HALLWAY_SHADOW_TEXTURE := preload("res://assets/battle/enemies/enemy_hallway_shadow.png")
const ENEMY_WANDERING_SHADOW_TEXTURE := preload("res://assets/battle/enemies/enemy_wandering_shadow.png")
const ENEMY_TWISTED_DESK_TEXTURE := preload("res://assets/battle/enemies/enemy_twisted_desk.png")
const ENEMY_BLACK_LIGHT_TEXTURE := preload("res://assets/battle/enemies/enemy_black_light.png")
const ENEMY_RIFT_SHARD_TEXTURE := preload("res://assets/battle/enemies/enemy_rift_shard.png")
const ENEMY_SMALL_SHADOW_TEXTURE := preload("res://assets/battle/enemies/enemy_small_shadow.png")
const ENEMY_BLACK_ARMBAND_TEXTURE := preload("res://assets/battle/enemies/enemy_black_armband.png")
const ENEMY_SHADOW_BEAST_UNIQUE_TEXTURE := preload("res://assets/battle/enemies/enemy_shadow_beast_unique.png")
const ENEMY_RIFT_WATCHER_TEXTURE := preload("res://assets/battle/enemies/enemy_rift_watcher.png")
const ENEMY_RIFT_GATEKEEPER_TEXTURE := preload("res://assets/battle/enemies/enemy_rift_gatekeeper.png")
const ENEMY_BLURRY_SHADOW_ATTACK_POSE := preload("res://assets/battle/enemies/poses/enemy_blurry_shadow_attack_pose.png")
const ENEMY_BLURRY_SHADOW_DEATH_POSE := preload("res://assets/battle/enemies/poses/enemy_blurry_shadow_death_pose.png")
const ENEMY_SMALL_RIFT_ATTACK_POSE := preload("res://assets/battle/enemies/poses/enemy_small_rift_attack_pose.png")
const ENEMY_SMALL_RIFT_DEATH_POSE := preload("res://assets/battle/enemies/poses/enemy_small_rift_death_pose.png")
const ENEMY_FAINT_SHADOW_ATTACK_POSE := preload("res://assets/battle/enemies/poses/enemy_faint_shadow_attack_pose.png")
const ENEMY_FAINT_SHADOW_DEATH_POSE := preload("res://assets/battle/enemies/poses/enemy_faint_shadow_death_pose.png")
const ENEMY_RIFT_FRAGMENT_SMALL_ATTACK_POSE := preload("res://assets/battle/enemies/poses/enemy_rift_fragment_small_attack_pose.png")
const ENEMY_RIFT_FRAGMENT_SMALL_DEATH_POSE := preload("res://assets/battle/enemies/poses/enemy_rift_fragment_small_death_pose.png")
const ENEMY_SMALL_SHADOW_ATTACK_POSE := preload("res://assets/battle/enemies/poses/enemy_small_shadow_attack_pose.png")
const ENEMY_SMALL_SHADOW_DEATH_POSE := preload("res://assets/battle/enemies/poses/enemy_small_shadow_death_pose.png")
const ENEMY_UNFAMILIAR_SHADOW_ATTACK_POSE := preload("res://assets/battle/enemies/poses/enemy_unfamiliar_shadow_attack_pose.png")
const ENEMY_UNFAMILIAR_SHADOW_DEATH_POSE := preload("res://assets/battle/enemies/poses/enemy_unfamiliar_shadow_death_pose.png")
const ENEMY_HALLWAY_SHADOW_ATTACK_POSE := preload("res://assets/battle/enemies/poses/enemy_hallway_shadow_attack_pose.png")
const ENEMY_HALLWAY_SHADOW_DEATH_POSE := preload("res://assets/battle/enemies/poses/enemy_hallway_shadow_death_pose.png")
const ENEMY_WANDERING_SHADOW_ATTACK_POSE := preload("res://assets/battle/enemies/poses/enemy_wandering_shadow_attack_pose.png")
const ENEMY_WANDERING_SHADOW_DEATH_POSE := preload("res://assets/battle/enemies/poses/enemy_wandering_shadow_death_pose.png")
const ENEMY_TWISTED_DESK_ATTACK_POSE := preload("res://assets/battle/enemies/poses/enemy_twisted_desk_attack_pose.png")
const ENEMY_TWISTED_DESK_DEATH_POSE := preload("res://assets/battle/enemies/poses/enemy_twisted_desk_death_pose.png")
const ENEMY_BLACK_LIGHT_ATTACK_POSE := preload("res://assets/battle/enemies/poses/enemy_black_light_attack_pose.png")
const ENEMY_BLACK_LIGHT_DEATH_POSE := preload("res://assets/battle/enemies/poses/enemy_black_light_death_pose.png")
const ENEMY_RIFT_SHARD_ATTACK_POSE := preload("res://assets/battle/enemies/poses/enemy_rift_shard_attack_pose.png")
const ENEMY_RIFT_SHARD_DEATH_POSE := preload("res://assets/battle/enemies/poses/enemy_rift_shard_death_pose.png")
const ENEMY_BLACK_ARMBAND_ATTACK_POSE := preload("res://assets/battle/enemies/poses/enemy_black_armband_attack_pose.png")
const ENEMY_BLACK_ARMBAND_DEATH_POSE := preload("res://assets/battle/enemies/poses/enemy_black_armband_death_pose.png")
const ENEMY_SHADOW_BEAST_UNIQUE_ATTACK_POSE := preload("res://assets/battle/enemies/poses/enemy_shadow_beast_unique_attack_pose.png")
const ENEMY_SHADOW_BEAST_UNIQUE_DEATH_POSE := preload("res://assets/battle/enemies/poses/enemy_shadow_beast_unique_death_pose.png")
const ENEMY_RIFT_WATCHER_ATTACK_POSE := preload("res://assets/battle/enemies/poses/enemy_rift_watcher_attack_pose.png")
const ENEMY_RIFT_WATCHER_DEATH_POSE := preload("res://assets/battle/enemies/poses/enemy_rift_watcher_death_pose.png")
const ENEMY_RIFT_GATEKEEPER_ATTACK_POSE := preload("res://assets/battle/enemies/poses/enemy_rift_gatekeeper_attack_pose.png")
const ENEMY_RIFT_GATEKEEPER_DEATH_POSE := preload("res://assets/battle/enemies/poses/enemy_rift_gatekeeper_death_pose.png")
const SKILL_ICON_PHYSICAL := preload("res://assets/ui/skill_icons/physical.png")
const SKILL_ICON_MAGIC := preload("res://assets/ui/skill_icons/magic.png")
const SKILL_ICON_FIXED := preload("res://assets/ui/skill_icons/fixed.png")
const SKILL_ICON_DEFENSE := preload("res://assets/ui/skill_icons/defense.png")
const SKILL_ICON_WEAKEN := preload("res://assets/ui/skill_icons/weaken.png")
const SKILL_ICON_COOLDOWN := preload("res://assets/ui/skill_icons/cooldown.png")
const SKILL_ICON_AYOUNG_BAG_SWING := preload("res://assets/ui/skill_icons/ayoung_basic/bag_swing.png")
const SKILL_ICON_AYOUNG_CHALK_DUST := preload("res://assets/ui/skill_icons/ayoung_basic/chalk_dust.png")
const SKILL_ICON_AYOUNG_BACKPACK_GUARD := preload("res://assets/ui/skill_icons/ayoung_basic/backpack_guard.png")
const SKILL_ICON_AYOUNG_WEAK_SPOT_POKE := preload("res://assets/ui/skill_icons/ayoung_basic/weak_spot_poke.png")
const SKILL_ICON_AYOUNG_PENCIL_CASE_THROW := preload("res://assets/ui/skill_icons/ayoung_common/pencil_case_throw.png")
const SKILL_ICON_AYOUNG_BOOK_CORNER := preload("res://assets/ui/skill_icons/ayoung_common/book_corner.png")
const SKILL_ICON_AYOUNG_CATCH_BREATH := preload("res://assets/ui/skill_icons/ayoung_common/catch_breath.png")
const SKILL_ICON_AYOUNG_CHAIR_PUSH := preload("res://assets/ui/skill_icons/ayoung_common/chair_push.png")
const SKILL_ICON_AYOUNG_ESCAPE_OPENING := preload("res://assets/ui/skill_icons/ayoung_rare/escape_opening.png")
const SKILL_ICON_AYOUNG_BRACE_UP := preload("res://assets/ui/skill_icons/ayoung_rare/brace_up.png")
const SKILL_ICON_AYOUNG_FIRE_EXTINGUISHER := preload("res://assets/ui/skill_icons/ayoung_rare/fire_extinguisher.png")
const SKILL_ICON_AYOUNG_DESK_PUSH := preload("res://assets/ui/skill_icons/ayoung_rare/desk_push.png")
const SKILL_ICON_AYOUNG_ERASER_THROW := preload("res://assets/ui/skill_icons/ayoung_rare/eraser_throw.png")
const SKILL_ICON_AYOUNG_SNEAKER_KICK := preload("res://assets/ui/skill_icons/ayoung_rare/sneaker_kick.png")
const SKILL_ICON_AYOUNG_TRAY_BOUNCE := preload("res://assets/ui/skill_icons/ayoung_rare/tray_bounce.png")
const SKILL_ICON_AYOUNG_WET_MOP_SWING := preload("res://assets/ui/skill_icons/ayoung_rare/wet_mop_swing.png")
const SKILL_ICON_AYOUNG_LOCKER_SHOVE := preload("res://assets/ui/skill_icons/ayoung_epic/locker_shove.png")
const SKILL_ICON_AYOUNG_HALLWAY_DASH := preload("res://assets/ui/skill_icons/ayoung_epic/hallway_dash.png")
const SKILL_ICON_AYOUNG_TEST_PAPER_FLURRY := preload("res://assets/ui/skill_icons/ayoung_epic/test_paper_flurry.png")
const SKILL_ICON_AYOUNG_WINDOW_REFLECTION := preload("res://assets/ui/skill_icons/ayoung_epic/window_reflection.png")
const SKILL_ICON_AYOUNG_CLASSROOM_BARRICADE := preload("res://assets/ui/skill_icons/ayoung_epic/classroom_barricade.png")
const SKILL_ICON_AYOUNG_BROOM_SMASH := preload("res://assets/ui/skill_icons/ayoung_epic/broom_smash.png")
const SKILL_ICON_AYOUNG_CHALK_STORM := preload("res://assets/ui/skill_icons/ayoung_epic/chalk_storm.png")
const SKILL_ICON_AYOUNG_OPENING_CALCULATION := preload("res://assets/ui/skill_icons/ayoung_mythic/opening_calculation.png")
const SKILL_ICON_AYOUNG_WEAK_SPOT_COMBO := preload("res://assets/ui/skill_icons/ayoung_mythic/weak_spot_combo.png")
const SKILL_ICON_AYOUNG_BOOK_PILE_THROW := preload("res://assets/ui/skill_icons/ayoung_mythic/book_pile_throw.png")
const SKILL_ICON_AYOUNG_EXTINGUISHER_BURST := preload("res://assets/ui/skill_icons/ayoung_mythic/extinguisher_burst.png")
const SKILL_ICON_AYOUNG_HOLD_GROUND := preload("res://assets/ui/skill_icons/ayoung_mythic/hold_ground.png")
const SKILL_ICON_AYOUNG_RESOLVE_STRIKE := preload("res://assets/ui/skill_icons/ayoung_legendary/resolve_strike.png")
const SKILL_ICON_AYOUNG_NADEULMOK_FINISH := preload("res://assets/ui/skill_icons/ayoung_legendary/nadeulmok_finish.png")
const SKILL_ICON_HEEMIN_BOOK_TAP := preload("res://assets/ui/skill_icons/heemin_basic/book_tap.png")
const SKILL_ICON_HEEMIN_CHALK_LINE := preload("res://assets/ui/skill_icons/heemin_basic/chalk_line.png")
const SKILL_ICON_HEEMIN_HIDE_DESK := preload("res://assets/ui/skill_icons/heemin_basic/hide_desk.png")
const SKILL_ICON_HEEMIN_FLUORESCENT_FLICKER := preload("res://assets/ui/skill_icons/heemin_basic/fluorescent_flicker.png")
const SKILL_ICON_HEEMIN_PEN_THROW := preload("res://assets/ui/skill_icons/heemin_common/pen_throw.png")
const SKILL_ICON_HEEMIN_ERASER_TOSS := preload("res://assets/ui/skill_icons/heemin_common/eraser_toss.png")
const SKILL_ICON_HEEMIN_BAG_PUSH := preload("res://assets/ui/skill_icons/heemin_common/bag_push.png")
const SKILL_ICON_HEEMIN_WATER_CUP := preload("res://assets/ui/skill_icons/heemin_common/water_cup.png")
const SKILL_ICON_HEEMIN_TEXTBOOK_PUSH := preload("res://assets/ui/skill_icons/heemin_rare/textbook_push.png")
const SKILL_ICON_HEEMIN_WATCH_MOOD := preload("res://assets/ui/skill_icons/heemin_rare/watch_mood.png")
const SKILL_ICON_HEEMIN_DESK_CORNER := preload("res://assets/ui/skill_icons/heemin_rare/desk_corner.png")
const SKILL_ICON_HEEMIN_CHALK_DUST := preload("res://assets/ui/skill_icons/heemin_rare/chalk_dust.png")
const SKILL_ICON_HEEMIN_BREATH := preload("res://assets/ui/skill_icons/heemin_rare/breath.png")
const SKILL_ICON_HEEMIN_CAREFUL_THROW := preload("res://assets/ui/skill_icons/heemin_rare/careful_throw.png")
const SKILL_ICON_HEEMIN_BROOM_POKE := preload("res://assets/ui/skill_icons/heemin_mythic/broom_poke.png")
const SKILL_ICON_HEEMIN_STATIC_TOUCH := preload("res://assets/ui/skill_icons/heemin_mythic/static_touch.png")
const SKILL_ICON_HEEMIN_BLIND_THROW := preload("res://assets/ui/skill_icons/heemin_mythic/blind_throw.png")
const SKILL_ICON_HEEMIN_CLASSROOM_DUST := preload("res://assets/ui/skill_icons/heemin_mythic/classroom_dust.png")
const SKILL_ICON_HEEMIN_CHAIR_HIDE := preload("res://assets/ui/skill_icons/heemin_mythic/chair_hide.png")
const SKILL_ICON_HEEMIN_NOTEBOOK_CORNER := preload("res://assets/ui/skill_icons/heemin_mythic/notebook_corner.png")
const SKILL_ICON_HEEMIN_EMERGENCY_LIGHT := preload("res://assets/ui/skill_icons/heemin_mythic/emergency_light.png")
const SKILL_ICON_HEEMIN_DESPERATE_PUSH := preload("res://assets/ui/skill_icons/heemin_legendary/desperate_push.png")
const SKILL_ICON_HEEMIN_FINAL_THROW := preload("res://assets/ui/skill_icons/heemin_legendary/final_throw.png")
const SFX_FILES := {
	"ui_select": "res://assets/audio/sfx/ui_select.wav",
	"attack": "res://assets/audio/sfx/attack.wav",
	"magic": "res://assets/audio/sfx/magic.wav",
	"hit": "res://assets/audio/sfx/hit.wav",
	"guard": "res://assets/audio/sfx/guard.wav",
	"support": "res://assets/audio/sfx/support.wav",
	"death": "res://assets/audio/sfx/death.wav",
	"victory": "res://assets/audio/sfx/victory.wav",
	"defeat": "res://assets/audio/sfx/defeat.wav"
}
const PLAYER_ACTION_PAUSE := 0.72
const ENEMY_ACTION_PAUSE := 0.68
const ENEMY_ATTACK_ANIMATION_DURATION := 0.48
const ENEMY_DEATH_ANIMATION_DURATION := 0.72
const ENEMY_SPRITE_SCALE := 1.38
const ENEMY_ATTACK_POSE_START := 0.16
const ENEMY_ATTACK_POSE_END := 0.72
const ENEMY_ATTACK_APPROACH_END := 0.32
const ENEMY_ATTACK_STRIKE_END := 0.62
const ENEMY_ATTACK_LUNGE_DISTANCE := 54.0
const ENEMY_ATTACK_BOB_DISTANCE := 8.0
const SKILL_INFO_HOLD_MSEC := 480
const UNIT_INFO_HOLD_MSEC := 480
const WAIT_COOLDOWN_REDUCTION := 1
const PARTY_DEATH_ANIMATION_DURATION := 0.72
const PARTY_MELEE_ATTACK_DURATION := 0.72
const PARTY_MELEE_APPROACH_END := 0.34
const PARTY_MELEE_STRIKE_START := 0.36
const PARTY_MELEE_STRIKE_END := 0.62
const PARTY_MELEE_STOP_DISTANCE := 112.0
const PARTY_MAGIC_ATTACK_DURATION := 0.72
const PARTY_MAGIC_CAST_START := 0.08
const PARTY_MAGIC_CAST_END := 0.58
const PARTY_MAGIC_PROJECTILE_START := 0.24
const PARTY_MAGIC_RELEASE_PEAK := 0.36
const PARTY_MAGIC_RECOIL_DISTANCE := 8.0
const PARTY_MAGIC_RELEASE_DISTANCE := 14.0
const ENEMY_MAGIC_HIT_START := 0.72
const ENEMY_MAGIC_KNOCKBACK_DISTANCE := 12.0
const ENEMY_HIT_RESPONSE_WINDOW := 0.36
const ENEMY_HIT_KNOCKBACK_DISTANCE := 14.0
const ENEMY_HIT_SHAKE_DISTANCE := 4.0
const ENEMY_HIT_FLASH_ALPHA := 0.62
const TARGET_LINK_ACTIVE_COLOR := Color("#64bfff")
const PARTY_ORDER_DRAG_THRESHOLD := 12.0
const PARTY_ACTION_DRAG_THRESHOLD := 18.0

var active := false
var battle_over := false
var victory := false
var action_locked := false
var encounter_kind := "enemy"
var encounter_floor := 0
var encounter_battle_index := 0
var encounter_seed := 0
var actor_index := 0

var party: Array[Dictionary] = []
var enemies: Array[Dictionary] = []
var skill_rects: Array[Rect2] = []
var enemy_target_rects: Dictionary = {}
var party_actor_rects: Dictionary = {}
var party_order_rects: Dictionary = {}
var effects: Array[Dictionary] = []
var continue_rect := Rect2()
var skill_action_rect := Rect2()
var wait_action_rect := Rect2()
var turn_end_rect := Rect2()
var skill_info_close_rect := Rect2()
var skill_info_confirm_rect := Rect2()
var selected_skill_index := 0
var selected_action := "skill"
var skill_press_index := -1
var skill_press_started_msec := 0
var skill_press_info_opened := false
var skill_info_popup_open := false
var skill_info_skill: Dictionary = {}
var skill_info_actor: Dictionary = {}
var target_select_actor_index := -1
var target_select_skill_index := -1
var target_select_position := Vector2.ZERO
var unit_press_kind := ""
var unit_press_index := -1
var unit_press_started_msec := 0
var unit_press_info_opened := false
var unit_info_popup_open := false
var unit_info_kind := ""
var unit_info_index := -1
var unit_info_close_rect := Rect2()
var unit_info_confirm_rect := Rect2()
var planned_actions: Dictionary = {}
var planned_order := PackedInt32Array()
var enemy_intents: Dictionary = {}
var party_order_drag_index := -1
var party_order_drag_origin := Vector2.ZERO
var party_order_dragging := false
var party_action_drag_index := -1
var party_action_drag_origin := Vector2.ZERO
var party_action_dragging := false
var action_menu_open := false
var action_menu_actor_index := -1
var action_menu_rect := Rect2()
var sfx_streams: Dictionary = {}
var sfx_players: Array[AudioStreamPlayer] = []
var sfx_player_index := 0


func _ready() -> void:
	visible = false
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_load_sfx_streams()
	_setup_sfx_players()
	set_process(false)


func _load_sfx_streams() -> void:
	if not sfx_streams.is_empty():
		return
	for sfx_name: String in SFX_FILES.keys():
		var stream := _load_wav_stream(String(SFX_FILES[sfx_name]))
		if stream != null:
			sfx_streams[sfx_name] = stream


func _load_wav_stream(path: String) -> AudioStreamWAV:
	if not FileAccess.file_exists(path):
		return null
	var bytes := FileAccess.get_file_as_bytes(path)
	if bytes.size() < 44:
		return null
	if _bytes_ascii(bytes, 0, 4) != "RIFF" or _bytes_ascii(bytes, 8, 4) != "WAVE":
		return null

	var channels := 1
	var sample_rate := 44100
	var bits_per_sample := 16
	var data_start := -1
	var data_size := 0
	var offset := 12
	while offset + 8 <= bytes.size():
		var chunk_id := _bytes_ascii(bytes, offset, 4)
		var chunk_size := _read_u32_le(bytes, offset + 4)
		var chunk_data := offset + 8
		if chunk_id == "fmt " and chunk_data + 16 <= bytes.size():
			if _read_u16_le(bytes, chunk_data) != 1:
				return null
			channels = _read_u16_le(bytes, chunk_data + 2)
			sample_rate = _read_u32_le(bytes, chunk_data + 4)
			bits_per_sample = _read_u16_le(bytes, chunk_data + 14)
		elif chunk_id == "data":
			data_start = chunk_data
			data_size = mini(chunk_size, bytes.size() - chunk_data)
			break
		offset = chunk_data + chunk_size + int(chunk_size % 2)

	if data_start < 0 or data_size <= 0 or bits_per_sample != 16:
		return null
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = sample_rate
	stream.stereo = channels > 1
	stream.data = bytes.slice(data_start, data_start + data_size)
	return stream


func _bytes_ascii(bytes: PackedByteArray, start: int, length: int) -> String:
	if start < 0 or start + length > bytes.size():
		return ""
	return bytes.slice(start, start + length).get_string_from_ascii()


func _read_u16_le(bytes: PackedByteArray, offset: int) -> int:
	if offset + 1 >= bytes.size():
		return 0
	return int(bytes[offset]) | (int(bytes[offset + 1]) << 8)


func _read_u32_le(bytes: PackedByteArray, offset: int) -> int:
	if offset + 3 >= bytes.size():
		return 0
	return int(bytes[offset]) | (int(bytes[offset + 1]) << 8) | (int(bytes[offset + 2]) << 16) | (int(bytes[offset + 3]) << 24)


func _setup_sfx_players() -> void:
	if not sfx_players.is_empty():
		return
	for index: int in range(6):
		var player := AudioStreamPlayer.new()
		player.name = "SfxPlayer" + str(index + 1)
		player.bus = "Master"
		player.volume_db = -7.0
		add_child(player)
		sfx_players.append(player)


func _play_sfx(name: String) -> void:
	if sfx_streams.is_empty():
		_load_sfx_streams()
	var stream_value: Variant = sfx_streams.get(name, null)
	if not stream_value is AudioStream:
		return
	if sfx_players.is_empty():
		_setup_sfx_players()
	if sfx_players.is_empty():
		return
	var player := sfx_players[sfx_player_index % sfx_players.size()]
	sfx_player_index = (sfx_player_index + 1) % sfx_players.size()
	player.stop()
	player.stream = stream_value
	player.play()


func _play_sfx_delayed(name: String, delay: float) -> void:
	if delay > 0.0:
		await get_tree().create_timer(delay).timeout
	if not is_inside_tree():
		return
	_play_sfx(name)


func _attack_sfx_name(damage_type: String) -> String:
	return "magic" if damage_type == "마법" else "attack"


func _hit_sfx_delay(damage_type: String, source_party_index: int, source_enemy_index: int) -> float:
	if source_party_index >= 0:
		return PARTY_MAGIC_RELEASE_PEAK if damage_type == "마법" else PARTY_MELEE_STRIKE_START
	if source_enemy_index >= 0:
		return ENEMY_ATTACK_STRIKE_END * ENEMY_ATTACK_ANIMATION_DURATION
	return 0.08


func _process(delta: float) -> void:
	var needs_redraw := false

	if active and not battle_over:
		needs_redraw = true
	if _update_skill_hold():
		needs_redraw = true
	if _update_unit_hold():
		needs_redraw = true

	for index: int in range(effects.size() - 1, -1, -1):
		var effect: Dictionary = effects[index]
		effect["age"] = float(effect.get("age", 0.0)) + delta
		if float(effect["age"]) >= float(effect.get("duration", 0.45)):
			effects.remove_at(index)
		else:
			effects[index] = effect
		needs_redraw = true

	if effects.is_empty() and not active and skill_press_index < 0:
		set_process(false)

	if needs_redraw:
		queue_redraw()


func start_battle(encounter: Dictionary, party_ids: PackedStringArray, ayoung_skill_ids: PackedStringArray, student_states: Dictionary = {}) -> void:
	encounter_kind = String(encounter.get("kind", "enemy"))
	encounter_floor = int(encounter.get("floor", 0))
	encounter_battle_index = int(encounter.get("battle_index", encounter_floor))
	encounter_seed = int(encounter.get("encounter_seed", _default_encounter_seed(encounter_kind, encounter_floor, encounter_battle_index)))
	party = _build_party(party_ids, ayoung_skill_ids, student_states)
	enemies = _build_enemies(encounter_kind, encounter_floor)
	actor_index = _next_alive_party_index(0)
	battle_over = false
	victory = false
	action_locked = false
	selected_skill_index = -1
	selected_action = ""
	_reset_skill_press()
	_reset_target_select()
	_reset_party_action_drag()
	_reset_party_order_drag()
	_close_skill_info()
	_close_unit_info()
	_reset_unit_press()
	effects.clear()
	enemy_intents.clear()
	_initialize_planned_actions()
	_refresh_enemy_intents()
	active = true
	visible = true
	mouse_filter = Control.MOUSE_FILTER_STOP
	set_process(true)
	queue_redraw()


func battle_active_for_tests() -> bool:
	return active and visible and not battle_over


func party_count_for_tests() -> int:
	return party.size()


func enemy_count_for_tests() -> int:
	return enemies.size()


func enemy_names_for_tests() -> PackedStringArray:
	var names := PackedStringArray()
	for enemy: Dictionary in enemies:
		names.append(String(enemy.get("name", "")))
	return names


func skill_count_for_tests() -> int:
	if party.is_empty():
		return 0
	var actor: Dictionary = party[0]
	var skills: Array = actor.get("skills", [])
	return skills.size()


func effect_count_for_tests() -> int:
	return effects.size()


func selected_skill_index_for_tests() -> int:
	return selected_skill_index


func selected_action_for_tests() -> String:
	return selected_action


func open_action_menu_for_tests(index: int = 0) -> void:
	_open_action_menu(index)


func select_skill_for_tests(index: int, actor_slot: int = 0) -> void:
	_select_skill_for_actor(actor_slot, index)


func sfx_stream_count_for_tests() -> int:
	return sfx_streams.size()


func sfx_player_count_for_tests() -> int:
	return sfx_players.size()


func battle_status_text_for_tests() -> String:
	return _battle_status_text()


func party_snapshots_after_battle() -> Dictionary:
	var snapshots := {}
	for actor: Dictionary in party:
		var student_id := String(actor.get("id", ""))
		if student_id == "":
			continue
		snapshots[student_id] = {
			"level": int(actor.get("level", 1)),
			"hp": int(actor.get("hp", 0)),
			"max_hp": int(actor.get("max_hp", 1)),
			"mp": int(actor.get("mp", 0)),
			"max_mp": int(actor.get("max_mp", 0)),
			"attack": int(actor.get("attack", 1)),
			"magic": int(actor.get("magic", 1))
		}
	return snapshots


func use_first_skill_for_tests() -> void:
	_set_planned_skill(0)
	_commit_planned_turn()


func set_shields_for_tests(party_shield: int, enemy_shield: int) -> void:
	if not party.is_empty():
		var actor: Dictionary = party[0]
		actor["shield"] = max(0, party_shield)
		party[0] = actor
	if not enemies.is_empty():
		var enemy: Dictionary = enemies[0]
		enemy["shield"] = max(0, enemy_shield)
		enemies[0] = enemy


func party_shield_for_tests(index: int = 0) -> int:
	if index < 0 or index >= party.size():
		return 0
	return int(party[index].get("shield", 0))


func enemy_shield_for_tests(index: int = 0) -> int:
	if index < 0 or index >= enemies.size():
		return 0
	return int(enemies[index].get("shield", 0))


func expire_shields_for_tests() -> void:
	_clear_enemy_shields()
	_clear_party_shields()


func _gui_input(event: InputEvent) -> void:
	if not active:
		return

	if event is InputEventMouseMotion:
		var motion_event := event as InputEventMouseMotion
		if _handle_target_select_motion(motion_event):
			accept_event()
			queue_redraw()
			return
		if _handle_party_action_drag_motion(motion_event):
			accept_event()
			queue_redraw()
			return
		if _handle_party_order_drag_motion(motion_event):
			accept_event()
			queue_redraw()
		return

	if not (event is InputEventMouseButton):
		return

	var mouse_event := event as InputEventMouseButton
	if mouse_event.button_index != MOUSE_BUTTON_LEFT:
		return

	if skill_info_popup_open:
		if not mouse_event.pressed:
			_reset_skill_press()
			_reset_party_order_drag()
			accept_event()
			return
		if mouse_event.pressed and (skill_info_close_rect.has_point(mouse_event.position) or skill_info_confirm_rect.has_point(mouse_event.position)):
			_close_skill_info()
			_reset_party_order_drag()
			accept_event()
			queue_redraw()
		elif mouse_event.pressed:
			accept_event()
		return

	if unit_info_popup_open:
		if not mouse_event.pressed:
			_reset_unit_press()
			_reset_party_order_drag()
			accept_event()
			return
		if mouse_event.pressed and (unit_info_close_rect.has_point(mouse_event.position) or unit_info_confirm_rect.has_point(mouse_event.position)):
			_close_unit_info()
			_reset_party_order_drag()
			accept_event()
			queue_redraw()
		elif mouse_event.pressed:
			accept_event()
		return

	if battle_over:
		if mouse_event.pressed and continue_rect.has_point(mouse_event.position):
			_play_sfx("ui_select")
			_close_battle()
		accept_event()
		return

	if action_locked:
		_reset_party_order_drag()
		_reset_party_action_drag()
		_reset_target_select()
		_close_action_menu()
		accept_event()
		return

	if mouse_event.pressed:
		if _target_select_active():
			var target := _target_select_target_at(mouse_event.position)
			if not target.is_empty():
				_set_planned_skill_target(target_select_actor_index, target_select_skill_index, String(target.get("kind", "")), int(target.get("index", -1)))
			_reset_target_select()
			_reset_party_action_drag()
			accept_event()
			queue_redraw()
			return
		if turn_end_rect.has_point(mouse_event.position):
			if not _all_living_party_planned():
				var waiting_actor := _first_unplanned_party_index()
				if waiting_actor >= 0:
					_open_action_menu(waiting_actor)
				accept_event()
				queue_redraw()
				return
			_commit_planned_turn()
			accept_event()
			queue_redraw()
			return
		if action_menu_open:
			if wait_action_rect.has_point(mouse_event.position):
				_set_planned_wait(action_menu_actor_index)
				accept_event()
				queue_redraw()
				return
			for index: int in range(skill_rects.size()):
				if skill_rects[index].has_point(mouse_event.position):
					var pressed_skill := _skill_for_actor(action_menu_actor_index, index)
					if pressed_skill.is_empty() or not _skill_is_ready(party[action_menu_actor_index], pressed_skill):
						accept_event()
						return
					skill_press_index = index
					skill_press_started_msec = Time.get_ticks_msec()
					skill_press_info_opened = false
					set_process(true)
					accept_event()
					return
			if action_menu_rect.has_point(mouse_event.position):
				accept_event()
				return
			_close_action_menu()
		var pressed_order_index := _party_order_index_at(mouse_event.position)
		if pressed_order_index >= 0:
			if _actor_has_turn_plan(pressed_order_index) and _turn_party_order().size() > 1:
				_start_party_order_drag(pressed_order_index, mouse_event.position)
			_start_unit_press("party", pressed_order_index)
			accept_event()
			return
		var pressed_party_index := _party_actor_index_at(mouse_event.position)
		if pressed_party_index >= 0:
			_start_party_action_drag(pressed_party_index, mouse_event.position)
			_start_unit_press("party", pressed_party_index)
			accept_event()
			queue_redraw()
			return
		for enemy_key: Variant in enemy_target_rects.keys():
			var enemy_rect: Rect2 = enemy_target_rects[enemy_key]
			if enemy_rect.has_point(mouse_event.position):
				_start_unit_press("enemy", int(enemy_key))
				accept_event()
				return
		queue_redraw()
	else:
		if _target_select_active():
			var target := _target_select_target_at(mouse_event.position)
			if not target.is_empty():
				_set_planned_skill_target(target_select_actor_index, target_select_skill_index, String(target.get("kind", "")), int(target.get("index", -1)))
			_reset_target_select()
			_reset_party_action_drag()
			_reset_unit_press()
			accept_event()
			queue_redraw()
			return
		if party_order_drag_index >= 0:
			var was_dragging := party_order_dragging
			if was_dragging:
				_reorder_party_order_by_point(party_order_drag_index, mouse_event.position)
				_reset_party_order_drag()
				accept_event()
				queue_redraw()
				return
			_reset_party_order_drag()
		if party_action_drag_index >= 0:
			_reset_party_action_drag()
		if unit_press_kind != "":
			var kind := unit_press_kind
			var index := unit_press_index
			var still_inside := _unit_press_has_point(kind, index, mouse_event.position)
			_reset_unit_press()
			if still_inside:
				if kind == "party":
					_open_action_menu(index)
				elif kind == "enemy":
					_open_unit_info("enemy", index)
			accept_event()
			queue_redraw()
			return
		if skill_press_index >= 0:
			var skill_index := skill_press_index
			var released_on_skill := skill_index < skill_rects.size() and skill_rects[skill_index].has_point(mouse_event.position)
			var menu_actor_index := action_menu_actor_index
			var info_was_opened := skill_press_info_opened
			_reset_skill_press()
			if released_on_skill and not info_was_opened:
				_select_skill_for_actor(menu_actor_index, skill_index)
			accept_event()
			queue_redraw()
			return


func _draw() -> void:
	if not active:
		return

	var font := ThemeDB.fallback_font
	draw_rect(Rect2(Vector2.ZERO, size), Color("#06100b"))

	_draw_battlefield(font)
	_draw_enemy_area(font)
	_draw_party_area(font)
	_draw_targeting_links()
	_draw_target_select_targeting()
	_draw_target_damage_previews(font)
	_draw_effects(font)
	_draw_party_order_strip(font)
	_draw_turn_end_button(font)
	_draw_action_menu(font)
	_draw_battle_status_banner(font)

	if skill_info_popup_open:
		_draw_skill_info_popup(font)

	if unit_info_popup_open:
		_draw_unit_info_popup(font)

	if battle_over:
		_draw_result(font)


func _draw_battlefield(font: Font) -> void:
	var bottom := _bottom_ui_rect()
	var field := Rect2(0, 0, size.x, bottom.position.y + 12.0)
	_draw_cover_texture(BATTLEFIELD_TEXTURE, field)
	draw_rect(field, Color(1.0, 0.94, 0.78, 0.04))
	draw_string(font, Vector2(22, 34), _encounter_title(), HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color("#e8edd8"))


func _draw_enemy_area(font: Font) -> void:
	enemy_target_rects.clear()
	var alive_enemies := _alive_enemy_indices()
	for slot: int in range(alive_enemies.size()):
		var enemy_index: int = alive_enemies[slot]
		var enemy: Dictionary = enemies[enemy_index]
		var foot := _enemy_position(slot, alive_enemies.size())
		var texture := enemy.get("texture", ENEMY_BEAST_TEXTURE) as Texture2D
		var sprite_height := float(enemy.get("sprite_height", 150.0))
		var hit_effect := _enemy_hit_effect_for(enemy_index)
		var hit_offset := _enemy_hit_offset(hit_effect)
		var hit_flash_alpha := _enemy_hit_flash_alpha(hit_effect)
		var source := Rect2(0, 0, texture.get_width(), texture.get_height())
		var attack_effect := _enemy_attack_effect_for(enemy_index)
		var draw_foot := foot + hit_offset
		if not attack_effect.is_empty():
			var attack_progress := clampf(float(attack_effect.get("age", 0.0)) / max(float(attack_effect.get("duration", ENEMY_ATTACK_ANIMATION_DURATION)), 0.01), 0.0, 0.999)
			draw_foot = _enemy_attack_draw_foot(foot, attack_effect) + hit_offset
			var attack_pose_value: Variant = enemy.get("attack_pose_texture", null)
			if _enemy_attack_pose_active(attack_progress) and attack_pose_value is Texture2D:
				texture = attack_pose_value
				source = Rect2(0, 0, texture.get_width(), texture.get_height())
		enemy_target_rects[enemy_index] = Rect2(foot - Vector2(sprite_height * 0.58, sprite_height + 62.0), Vector2(sprite_height * 1.16, sprite_height + 154.0))
		_draw_sprite_region_at_feet(texture, source, draw_foot, sprite_height, false, hit_flash_alpha)
		_draw_enemy_hit_burst(draw_foot, sprite_height, hit_flash_alpha)
		_draw_enemy_intent(enemy_index, enemy, foot + Vector2(0, -sprite_height - 36.0), font)
		draw_string(font, foot + Vector2(-88, 26), String(enemy["name"]), HORIZONTAL_ALIGNMENT_CENTER, 176, 15, Color("#f1e6d0"))
		_draw_enemy_vitals_bar(Rect2(foot + Vector2(-70, 43), Vector2(140, 14)), enemy, font)


func _draw_party_area(font: Font) -> void:
	party_actor_rects.clear()
	for index: int in range(party.size()):
		var actor: Dictionary = party[index]
		var foot := _party_position(index, party.size())
		var draw_foot := _party_draw_foot(foot, index)
		var hit_height := _party_sprite_height()
		var hit_width := maxf(150.0, hit_height * 0.62)
		party_actor_rects[index] = Rect2(draw_foot - Vector2(hit_width * 0.5, hit_height + 22.0), Vector2(hit_width, hit_height + 86.0))
		_draw_party_ground_shadow(actor, draw_foot, hit_height)
		_draw_party_sprite(actor, draw_foot, index)
		_draw_party_vitals_bar(Rect2(draw_foot + Vector2(-70.0, 18.0), Vector2(140.0, 14.0)), actor, font)
		_draw_heemin_echo(actor, draw_foot, font)
		if not battle_over:
			_draw_party_plan_label(index, draw_foot, font)


func _draw_targeting_links() -> void:
	if battle_over or action_locked:
		return
	if _target_select_active():
		return
	if actor_index < 0 or actor_index >= party.size():
		return
	if int(party[actor_index].get("hp", 0)) <= 0:
		return
	var alive_enemies := _alive_enemy_indices()
	if alive_enemies.is_empty():
		return

	var plan := _plan_for_actor(actor_index)
	if String(plan.get("action", "")) != "skill":
		return
	var skill := _planned_skill_for_actor(actor_index)
	if skill.is_empty():
		return
	if _is_support_skill(skill):
		var party_target := _planned_party_target_for_actor(actor_index)
		if not _is_party_alive(party_target):
			return
		_draw_party_targeting_link(actor_index, party_target, TARGET_LINK_ACTIVE_COLOR, true)
	elif StudentDatabase.is_area_skill(skill):
		_draw_area_targeting_link(actor_index, alive_enemies, TARGET_LINK_ACTIVE_COLOR, true)
	else:
		var target_index := _planned_target_for_actor(actor_index)
		if not _is_enemy_alive(target_index):
			return
		var target_slot := _enemy_slot_for_index(target_index, alive_enemies)
		_draw_single_targeting_link(actor_index, target_slot, alive_enemies.size(), TARGET_LINK_ACTIVE_COLOR, true)


func _draw_target_select_targeting() -> void:
	if not _target_select_active():
		return
	if target_select_actor_index >= party.size() or int(party[target_select_actor_index].get("hp", 0)) <= 0:
		return
	var skill := _skill_for_actor(target_select_actor_index, target_select_skill_index)
	if skill.is_empty():
		return

	var start := _targeting_start_for_actor(target_select_actor_index)
	var target := _target_select_target_at(target_select_position)
	var color := TARGET_LINK_ACTIVE_COLOR
	var active_link := not target.is_empty()
	var end := target_select_position
	if active_link:
		var target_kind := String(target.get("kind", ""))
		var target_index := int(target.get("index", -1))
		if target_kind == "party":
			end = _targeting_center_for_party(target_index)
		elif target_kind == "enemy":
			var alive_enemies := _alive_enemy_indices()
			var target_slot := _enemy_slot_for_index(target_index, alive_enemies)
			end = _targeting_center_for_enemy(target_slot, alive_enemies.size())
	else:
		color = Color("#9bb0c4")

	_draw_targeting_line(start, end, color, active_link)
	_draw_targeting_source(start, color, true)
	if active_link:
		_draw_targeting_reticle(end, color, true)
	else:
		draw_circle(target_select_position, 7.0, Color(color, 0.78))


func _draw_target_damage_previews(font: Font) -> void:
	if not _target_select_active():
		return
	if target_select_actor_index >= party.size() or int(party[target_select_actor_index].get("hp", 0)) <= 0:
		return
	var skill := _skill_for_actor(target_select_actor_index, target_select_skill_index)
	if skill.is_empty() or _is_support_skill(skill):
		return

	var actor: Dictionary = party[target_select_actor_index]
	var target := _target_select_target_at(target_select_position)
	if target.is_empty() or String(target.get("kind", "")) != "enemy":
		return
	var enemy_index := int(target.get("index", -1))
	if not _is_enemy_alive(enemy_index):
		return
	var alive_enemies := _alive_enemy_indices()
	var slot := _enemy_slot_for_index(enemy_index, alive_enemies)
	var preview := _target_damage_preview(actor, skill, enemies[enemy_index])
	var end := _targeting_center_for_enemy(slot, alive_enemies.size())
	_draw_target_damage_badge(font, end + Vector2(-42.0, -34.0), preview)


func _target_damage_preview(actor: Dictionary, skill: Dictionary, enemy: Dictionary) -> Dictionary:
	var damage := StudentDatabase.calculate_skill_damage(actor, skill, enemy)
	var bonus := int(actor.get("damage_bonus_percent", 0))
	if bonus > 0:
		damage = max(1, int(ceil(float(damage) * (100.0 + float(bonus)) / 100.0)))

	var shield: int = maxi(0, int(enemy.get("shield", 0)))
	var shield_break := int(StudentDatabase.skill_utility(skill, "break_shield", 0))
	var remaining_shield: int = maxi(0, shield - mini(shield, shield_break))
	var shield_blocked := false
	if remaining_shield > 0 and not bool(StudentDatabase.skill_utility(skill, "pierce_shield", false)):
		var blocked: int = min(remaining_shield, damage)
		damage -= blocked
		shield_blocked = blocked > 0

	return {
		"damage": max(0, damage),
		"damage_type": String(skill.get("damage_type", "고정")),
		"relation": StudentDatabase.damage_relation(skill, enemy),
		"near_death_bonus": int(StudentDatabase.skill_utility(skill, "near_death_bonus_damage", 0)) > 0 and StudentDatabase.is_near_death(enemy),
		"shield_blocked": shield_blocked
	}


func _draw_target_damage_badge(font: Font, position: Vector2, preview: Dictionary) -> void:
	var damage_type := String(preview.get("damage_type", "고정"))
	var relation := String(preview.get("relation", "normal"))
	var damage_text := str(int(preview.get("damage", 0)))
	var text := damage_text
	var color := _damage_type_color(damage_type)
	if relation == "strong":
		text = "!" + damage_text
		color = Color("#ff3b30")
	elif relation == "weak":
		text = "↓" + damage_text
		color = Color("#2d8cff")
	if bool(preview.get("shield_blocked", false)):
		color = Color("#8bb8ff")

	var width := 84.0
	var font_size := 30
	draw_string(font, position + Vector2(3, 3), text, HORIZONTAL_ALIGNMENT_CENTER, width, font_size, Color("#02050a", 0.82))
	draw_string(font, position + Vector2(-1, -1), text, HORIZONTAL_ALIGNMENT_CENTER, width, font_size, Color("#fff8ea", 0.62))
	draw_string(font, position, text, HORIZONTAL_ALIGNMENT_CENTER, width, font_size, color)


func _draw_single_targeting_link(actor_slot: int, target_slot: int, enemy_count: int, color: Color, active_link: bool) -> void:
	var start := _targeting_start_for_actor(actor_slot)
	var target := _targeting_center_for_enemy(target_slot, enemy_count)
	_draw_targeting_line(start, target, color, active_link)
	_draw_targeting_reticle(target, color, active_link)
	_draw_targeting_source(start, color, active_link)


func _draw_party_targeting_link(actor_slot: int, target_index: int, color: Color, active_link: bool) -> void:
	var start := _targeting_start_for_actor(actor_slot)
	var target := _targeting_center_for_party(target_index)
	_draw_targeting_line(start, target, color, active_link)
	_draw_targeting_reticle(target, color, active_link)
	_draw_targeting_source(start, color, active_link)


func _draw_area_targeting_link(actor_slot: int, alive_enemies: PackedInt32Array, color: Color, active_link: bool) -> void:
	var start := _targeting_start_for_actor(actor_slot)
	var center := Vector2.ZERO
	for slot: int in range(alive_enemies.size()):
		center += _targeting_center_for_enemy(slot, alive_enemies.size())
	center /= float(max(alive_enemies.size(), 1))
	_draw_targeting_line(start, center, color, active_link)
	for slot: int in range(alive_enemies.size()):
		_draw_targeting_reticle(_targeting_center_for_enemy(slot, alive_enemies.size()), color, active_link)
	_draw_targeting_source(start, color, active_link)


func _targeting_start_for_actor(index: int) -> Vector2:
	var foot := _party_draw_foot(_party_position(index, party.size()), index)
	return foot + Vector2(54.0, -_party_sprite_height() * 0.48)


func _targeting_center_for_enemy(slot: int, total: int) -> Vector2:
	var safe_total: int = max(total, 1)
	var foot := _enemy_position(slot, safe_total)
	var alive_enemies := _alive_enemy_indices()
	var enemy_index := -1
	if slot >= 0 and slot < alive_enemies.size():
		enemy_index = alive_enemies[slot]
	var sprite_height := 150.0
	if enemy_index >= 0 and enemy_index < enemies.size():
		sprite_height = float(enemies[enemy_index].get("sprite_height", 150.0))
	return foot + Vector2(-10.0, -sprite_height * 0.46)


func _targeting_center_for_party(index: int) -> Vector2:
	var foot := _party_draw_foot(_party_position(index, party.size()), index)
	return foot + Vector2(0.0, -_party_sprite_height() * 0.48)


func _draw_targeting_line(start: Vector2, target: Vector2, color: Color, active_link: bool) -> void:
	var direction := target - start
	if direction.length() < 1.0:
		return
	var normal := Vector2(-direction.y, direction.x).normalized()
	var unit := direction.normalized()
	var end := target - unit * (24.0 if active_link else 20.0)
	var width := 4.0 if active_link else 2.4
	var alpha := 0.82 if active_link else 0.42
	draw_line(start, end, Color(0.02, 0.03, 0.05, alpha * 0.58), width + 2.0, true)
	draw_line(start, end, Color(color, alpha), width, true)

	var tip := end
	var arrow := PackedVector2Array([
		tip,
		tip - unit * 20.0 + normal * 8.0,
		tip - unit * 20.0 - normal * 8.0
	])
	draw_colored_polygon(arrow, Color(color, alpha))


func _draw_targeting_reticle(center: Vector2, color: Color, active_link: bool) -> void:
	var radius := 25.0 if active_link else 19.0
	var alpha := 0.90 if active_link else 0.48
	var points := PackedVector2Array([
		center + Vector2(0, -radius),
		center + Vector2(radius, 0),
		center + Vector2(0, radius),
		center + Vector2(-radius, 0),
		center + Vector2(0, -radius)
	])
	draw_polyline(points, Color(0.02, 0.03, 0.05, alpha * 0.60), 4.5 if active_link else 3.0, true)
	draw_polyline(points, Color(color, alpha), 2.6 if active_link else 1.8, true)
	draw_line(center + Vector2(-radius * 0.42, 0), center + Vector2(radius * 0.42, 0), Color(color, alpha), 1.6, true)
	draw_line(center + Vector2(0, -radius * 0.42), center + Vector2(0, radius * 0.42), Color(color, alpha), 1.6, true)


func _draw_targeting_source(center: Vector2, color: Color, active_link: bool) -> void:
	var alpha := 0.92 if active_link else 0.56
	draw_circle(center, 8.0 if active_link else 6.0, Color(0.02, 0.03, 0.05, alpha * 0.64))
	draw_circle(center, 5.0 if active_link else 4.0, Color(color, alpha))


func _handle_party_order_drag_motion(mouse_event: InputEventMouseMotion) -> bool:
	if party_order_drag_index < 0:
		return false
	if action_locked or battle_over or skill_info_popup_open or unit_info_popup_open:
		_reset_party_order_drag()
		return true
	if (mouse_event.button_mask & MOUSE_BUTTON_MASK_LEFT) == 0:
		_reset_party_order_drag()
		return true
	if not _actor_has_turn_plan(party_order_drag_index):
		_reset_party_order_drag()
		return true
	if not party_order_dragging:
		if mouse_event.position.distance_to(party_order_drag_origin) < PARTY_ORDER_DRAG_THRESHOLD:
			return false
		party_order_dragging = true
		_reset_unit_press()
	return true


func _start_party_order_drag(index: int, origin: Vector2) -> void:
	party_order_drag_index = index
	party_order_drag_origin = origin
	party_order_dragging = false


func _reset_party_order_drag() -> void:
	party_order_drag_index = -1
	party_order_drag_origin = Vector2.ZERO
	party_order_dragging = false


func _reorder_party_order_by_point(drag_index: int, point: Vector2) -> bool:
	var order := _turn_party_order()
	if order.size() <= 1 or not order.has(drag_index):
		return false

	var without_dragged := PackedInt32Array()
	for index: int in order:
		if index != drag_index:
			without_dragged.append(index)

	var drop_slot := _party_order_drop_slot(point, without_dragged)
	var reordered := PackedInt32Array()
	for slot: int in range(without_dragged.size() + 1):
		if slot == drop_slot:
			reordered.append(drag_index)
		if slot < without_dragged.size():
			reordered.append(without_dragged[slot])

	if _party_order_equals(order, reordered):
		return false
	planned_order = reordered
	return true


func _party_order_drop_slot(point: Vector2, order_without_dragged: PackedInt32Array) -> int:
	for slot: int in range(order_without_dragged.size()):
		var index: int = order_without_dragged[slot]
		if not party_order_rects.has(index):
			continue
		var rect: Rect2 = party_order_rects[index]
		if point.x < rect.get_center().x:
			return slot
	return order_without_dragged.size()


func _party_order_equals(left: PackedInt32Array, right: PackedInt32Array) -> bool:
	if left.size() != right.size():
		return false
	for index: int in range(left.size()):
		if left[index] != right[index]:
			return false
	return true


func _draw_party_order_strip(font: Font) -> void:
	party_order_rects.clear()
	if battle_over:
		return

	var order := _party_order_display_indices()
	if order.is_empty():
		return

	var icon_size := 44.0
	var gap := 8.0
	var padding := Vector2(7.0, 7.0)
	var row_width := float(order.size()) * icon_size + float(max(order.size() - 1, 0)) * gap + padding.x * 2.0
	var bottom := _bottom_ui_rect()
	var panel := _battle_panel_rect()
	var rect := Rect2(
		Vector2(panel.position.x + 24.0, bottom.position.y - icon_size - padding.y * 2.0 - 8.0),
		Vector2(row_width, icon_size + padding.y * 2.0)
	)
	draw_style_box(_style(Color("#071526", 0.78), Color("#172033"), 2, 14), rect)

	for slot: int in range(order.size()):
		var party_index: int = order[slot]
		var icon_rect := Rect2(rect.position + padding + Vector2(float(slot) * (icon_size + gap), 0.0), Vector2(icon_size, icon_size))
		party_order_rects[party_index] = icon_rect
		_draw_party_order_icon(
			party_index,
			icon_rect,
			party_index == actor_index,
			_actor_has_turn_plan(party_index),
			party_index == party_order_drag_index and party_order_dragging,
			font
		)


func _party_order_display_indices() -> PackedInt32Array:
	var order := _turn_party_order()
	for index: int in range(party.size()):
		if int(party[index].get("hp", 0)) <= 0:
			continue
		if not order.has(index):
			order.append(index)
	return order


func _draw_party_order_icon(index: int, rect: Rect2, is_selected: bool, is_planned: bool, is_dragging: bool, font: Font) -> void:
	if index < 0 or index >= party.size():
		return

	var border := Color("#758194")
	if is_planned:
		border = Color("#d6c49d")
	if is_dragging:
		border = Color("#fff8ea")
	if is_selected:
		border = Color("#64bfff")
	var fill := Color("#d9dee7", 0.70)
	if is_planned:
		fill = Color("#fffaf0", 0.96)
	if is_dragging:
		fill = Color("#e9f6ff", 0.98)
	var border_width := 2
	if is_selected:
		border_width = 3
	draw_style_box(_style(fill, border, border_width, 14), rect)
	_draw_actor_portrait(party[index], rect.grow(-4), font)
	if not is_planned:
		draw_style_box(_style(Color("#071526", 0.36), Color(1, 1, 1, 0), 0, 12), rect.grow(-4))


func _draw_turn_end_button(font: Font) -> void:
	if battle_over:
		return
	var waiting_count := _unplanned_party_count()
	var can_end_turn := waiting_count == 0
	var bottom := _bottom_ui_rect()
	turn_end_rect = Rect2(Vector2(size.x - 174.0, bottom.position.y - 56.0), Vector2(142.0, 40.0))
	var fill := Color("#d7dde5") if not can_end_turn else Color("#dff0ff")
	var border := Color("#9aa1aa") if not can_end_turn else Color("#24466e")
	var text_color := Color("#5c6675") if not can_end_turn else Color("#17253a")
	var label := "턴 종료" if can_end_turn else "대기 " + str(waiting_count) + "명"
	draw_style_box(_style(Color(0.02, 0.03, 0.06, 0.46), Color(0.02, 0.03, 0.06, 0.0), 0, 12), turn_end_rect.grow(5))
	draw_style_box(_style(fill, border, 3, 10), turn_end_rect)
	draw_string(font, turn_end_rect.position + Vector2(0, 27), label, HORIZONTAL_ALIGNMENT_CENTER, turn_end_rect.size.x, 18, text_color)


func _open_action_menu(index: int) -> void:
	if index < 0 or index >= party.size():
		return
	if int(party[index].get("hp", 0)) <= 0:
		return
	var keep_skill_index := -1
	if index == actor_index and selected_action == "skill":
		var selected_skill := _skill_for_actor(index, selected_skill_index)
		if not selected_skill.is_empty() and _skill_is_ready(party[index], selected_skill):
			keep_skill_index = selected_skill_index
	_select_actor(index)
	_close_unit_info()
	action_menu_actor_index = index
	action_menu_open = true
	if keep_skill_index >= 0:
		selected_action = "skill"
		selected_skill_index = keep_skill_index


func _close_action_menu() -> void:
	action_menu_open = false
	action_menu_actor_index = -1
	action_menu_rect = Rect2()
	skill_rects.clear()
	skill_action_rect = Rect2()
	wait_action_rect = Rect2()


func _draw_action_menu(font: Font) -> void:
	skill_rects.clear()
	skill_action_rect = Rect2()
	wait_action_rect = Rect2()
	action_menu_rect = Rect2()
	if battle_over or not action_menu_open:
		return
	if action_menu_actor_index < 0 or action_menu_actor_index >= party.size():
		return
	if int(party[action_menu_actor_index].get("hp", 0)) <= 0:
		return

	var actor: Dictionary = party[action_menu_actor_index]
	var skills: Array[Dictionary] = actor.get("skills", [])
	var count: int = min(skills.size(), 4)
	var card_width := clampf(size.x * 0.112, 108.0, 148.0)
	var card_size := Vector2(card_width, card_width + clampf(size.y * 0.07, 58.0, 72.0))
	var gap := clampf(size.x * 0.018, 12.0, 26.0)
	var wait_width := 74.0
	var total_width := float(count) * card_size.x + float(max(count - 1, 0)) * gap + wait_width + gap
	var start_x := (size.x - total_width) * 0.5
	var cards_y := size.y - card_size.y - 22.0
	action_menu_rect = Rect2(Vector2(start_x - 16.0, cards_y - 18.0), Vector2(total_width + 32.0, card_size.y + 36.0))
	draw_style_box(_style(Color("#071526", 0.18), Color("#071526", 0.0), 0, 18), action_menu_rect)

	for index: int in range(count):
		var skill: Dictionary = skills[index]
		var rect := Rect2(Vector2(start_x + float(index) * (card_size.x + gap), cards_y), card_size)
		skill_rects.append(rect)
		var ready := _skill_is_ready(actor, skill)
		_draw_action_menu_skill_row(rect, skill, actor, ready, selected_action == "skill" and selected_skill_index == index, font)

	wait_action_rect = Rect2(Vector2(start_x + float(count) * (card_size.x + gap), cards_y + card_size.y - 58.0), Vector2(wait_width, 54.0))
	var wait_selected := selected_action == "wait"
	var wait_fill := Color("#386bd9") if wait_selected else Color("#fffdf6", 0.94)
	var wait_border := Color("#64bfff") if wait_selected else Color("#172033")
	draw_style_box(_style(Color("#071526", 0.32), Color("#071526", 0.0), 0, 12), wait_action_rect.grow(4))
	draw_style_box(_style(wait_fill, wait_border, 3 if wait_selected else 2, 10), wait_action_rect)
	draw_string(font, wait_action_rect.position + Vector2(0, 34), "대기", HORIZONTAL_ALIGNMENT_CENTER, wait_action_rect.size.x, 18, Color.WHITE if wait_selected else Color("#17253a"))
	draw_string(font, wait_action_rect.position + Vector2(0, 50), "↻-" + str(WAIT_COOLDOWN_REDUCTION), HORIZONTAL_ALIGNMENT_CENTER, wait_action_rect.size.x, 12, Color("#eaf5ff") if wait_selected else Color("#52616f"))


func _skill_custom_icon(skill: Dictionary) -> Texture2D:
	match String(skill.get("id", "")):
		"bag_swing":
			return SKILL_ICON_AYOUNG_BAG_SWING
		"chalk_dust":
			return SKILL_ICON_AYOUNG_CHALK_DUST
		"backpack_guard":
			return SKILL_ICON_AYOUNG_BACKPACK_GUARD
		"weak_spot_poke":
			return SKILL_ICON_AYOUNG_WEAK_SPOT_POKE
		"pencil_case_throw":
			return SKILL_ICON_AYOUNG_PENCIL_CASE_THROW
		"book_corner":
			return SKILL_ICON_AYOUNG_BOOK_CORNER
		"catch_breath":
			return SKILL_ICON_AYOUNG_CATCH_BREATH
		"chair_push":
			return SKILL_ICON_AYOUNG_CHAIR_PUSH
		"escape_opening":
			return SKILL_ICON_AYOUNG_ESCAPE_OPENING
		"brace_up":
			return SKILL_ICON_AYOUNG_BRACE_UP
		"fire_extinguisher":
			return SKILL_ICON_AYOUNG_FIRE_EXTINGUISHER
		"desk_push":
			return SKILL_ICON_AYOUNG_DESK_PUSH
		"eraser_throw":
			return SKILL_ICON_AYOUNG_ERASER_THROW
		"sneaker_kick":
			return SKILL_ICON_AYOUNG_SNEAKER_KICK
		"tray_bounce":
			return SKILL_ICON_AYOUNG_TRAY_BOUNCE
		"wet_mop_swing":
			return SKILL_ICON_AYOUNG_WET_MOP_SWING
		"locker_shove":
			return SKILL_ICON_AYOUNG_LOCKER_SHOVE
		"hallway_dash":
			return SKILL_ICON_AYOUNG_HALLWAY_DASH
		"test_paper_flurry":
			return SKILL_ICON_AYOUNG_TEST_PAPER_FLURRY
		"window_reflection":
			return SKILL_ICON_AYOUNG_WINDOW_REFLECTION
		"classroom_barricade":
			return SKILL_ICON_AYOUNG_CLASSROOM_BARRICADE
		"broom_smash":
			return SKILL_ICON_AYOUNG_BROOM_SMASH
		"chalk_storm":
			return SKILL_ICON_AYOUNG_CHALK_STORM
		"opening_calculation":
			return SKILL_ICON_AYOUNG_OPENING_CALCULATION
		"weak_spot_combo":
			return SKILL_ICON_AYOUNG_WEAK_SPOT_COMBO
		"book_pile_throw":
			return SKILL_ICON_AYOUNG_BOOK_PILE_THROW
		"extinguisher_burst":
			return SKILL_ICON_AYOUNG_EXTINGUISHER_BURST
		"hold_ground":
			return SKILL_ICON_AYOUNG_HOLD_GROUND
		"resolve_strike":
			return SKILL_ICON_AYOUNG_RESOLVE_STRIKE
		"nadeulmok_finish":
			return SKILL_ICON_AYOUNG_NADEULMOK_FINISH
		"heemin_book_tap":
			return SKILL_ICON_HEEMIN_BOOK_TAP
		"heemin_chalk_line":
			return SKILL_ICON_HEEMIN_CHALK_LINE
		"heemin_hide_desk":
			return SKILL_ICON_HEEMIN_HIDE_DESK
		"heemin_fluorescent_flicker":
			return SKILL_ICON_HEEMIN_FLUORESCENT_FLICKER
		"heemin_pen_throw":
			return SKILL_ICON_HEEMIN_PEN_THROW
		"heemin_eraser_toss":
			return SKILL_ICON_HEEMIN_ERASER_TOSS
		"heemin_bag_push":
			return SKILL_ICON_HEEMIN_BAG_PUSH
		"heemin_water_cup":
			return SKILL_ICON_HEEMIN_WATER_CUP
		"heemin_textbook_push":
			return SKILL_ICON_HEEMIN_TEXTBOOK_PUSH
		"heemin_watch_mood":
			return SKILL_ICON_HEEMIN_WATCH_MOOD
		"heemin_desk_corner":
			return SKILL_ICON_HEEMIN_DESK_CORNER
		"heemin_chalk_dust":
			return SKILL_ICON_HEEMIN_CHALK_DUST
		"heemin_breath":
			return SKILL_ICON_HEEMIN_BREATH
		"heemin_careful_throw":
			return SKILL_ICON_HEEMIN_CAREFUL_THROW
		"heemin_broom_poke":
			return SKILL_ICON_HEEMIN_BROOM_POKE
		"heemin_static_touch":
			return SKILL_ICON_HEEMIN_STATIC_TOUCH
		"heemin_blind_throw":
			return SKILL_ICON_HEEMIN_BLIND_THROW
		"heemin_classroom_dust":
			return SKILL_ICON_HEEMIN_CLASSROOM_DUST
		"heemin_chair_hide":
			return SKILL_ICON_HEEMIN_CHAIR_HIDE
		"heemin_notebook_corner":
			return SKILL_ICON_HEEMIN_NOTEBOOK_CORNER
		"heemin_emergency_light":
			return SKILL_ICON_HEEMIN_EMERGENCY_LIGHT
		"heemin_desperate_push":
			return SKILL_ICON_HEEMIN_DESPERATE_PUSH
		"heemin_final_throw":
			return SKILL_ICON_HEEMIN_FINAL_THROW
	return null


func _skill_type_icon(skill: Dictionary) -> Texture2D:
	match String(skill.get("damage_type", "보조")):
		"물리":
			return SKILL_ICON_PHYSICAL
		"마법":
			return SKILL_ICON_MAGIC
		"고정":
			return SKILL_ICON_FIXED
		"보조":
			match String(skill.get("effect_type", "shield")):
				"mp_restore", "cooldown_reduction":
					return SKILL_ICON_COOLDOWN
				"damage_bonus", "per_hit_damage_bonus", "enemy_attack_reduction":
					return SKILL_ICON_WEAKEN
				_:
					return SKILL_ICON_DEFENSE
	return SKILL_ICON_FIXED


func _skill_card_value_text(actor: Dictionary, skill: Dictionary) -> String:
	var damage_type := String(skill.get("damage_type", "보조"))
	if damage_type != "보조":
		var damage := StudentDatabase.calculate_skill_damage(actor, skill)
		return str(damage)

	match String(skill.get("effect_type", "")):
		"shield":
			return str(int(skill.get("shield", 0)))
		"damage_reduction":
			return str(int(skill.get("damage_reduction_percent", 0))) + "%"
		"party_damage_reduction":
			return str(int(skill.get("damage_reduction_percent", 0))) + "%"
		"enemy_attack_reduction":
			return str(int(skill.get("enemy_attack_reduction_percent", 0))) + "%"
		"damage_bonus":
			return str(int(skill.get("damage_bonus_percent", 0))) + "%"
		"per_hit_damage_bonus":
			return "+" + str(int(skill.get("flat_damage_per_hit", 0)))
		"cooldown_reduction":
			return str(int(skill.get("cooldown_reduction", 0)))
		"mp_restore":
			return str(int(skill.get("restore_mp", 0)))
		"heal":
			return str(int(skill.get("heal", 0)))
	return "-"


func _draw_skill_icon(texture: Texture2D, rect: Rect2, modulate: Color = Color.WHITE) -> void:
	if texture == null or rect.size.x <= 0.0 or rect.size.y <= 0.0:
		return
	var texture_size := Vector2(texture.get_width(), texture.get_height())
	if texture_size.x <= 0.0 or texture_size.y <= 0.0:
		return
	var scale: float = minf(rect.size.x / texture_size.x, rect.size.y / texture_size.y)
	var draw_size := texture_size * scale
	var draw_pos := rect.position + (rect.size - draw_size) * 0.5
	draw_texture_rect(texture, Rect2(draw_pos, draw_size), false, modulate)


func _draw_action_menu_skill_row(rect: Rect2, skill: Dictionary, actor: Dictionary, ready: bool, selected: bool, font: Font) -> void:
	var card := rect
	if selected:
		card.position.y -= 12.0
	var damage_type := String(skill.get("damage_type", "보조"))
	var type_color := StudentDatabase.get_damage_type_color(damage_type)
	var type_text_color := StudentDatabase.get_damage_type_text_color(damage_type)
	var icon_alpha := 0.96 if ready else 0.42
	var cooldown := StudentDatabase.skill_cooldown(skill)
	var remaining := _skill_cooldown_remaining(actor, skill)
	var custom_icon := _skill_custom_icon(skill)
	if custom_icon != null:
		var card_border := Color("#64bfff") if selected else Color("#172033")
		if not ready:
			card_border = Color("#8d8990")
		draw_style_box(_style(Color("#071526", 0.30), Color("#071526", 0.0), 0, 12), card.grow(6.0))
		draw_style_box(_style(Color("#fffdf6", 0.96 if ready else 0.72), card_border, 4 if selected else 3, 9), card)

		var inner := card.grow(-5.0)
		var footer_height := clampf(card.size.y * 0.25, 48.0, 52.0)
		var art_rect := Rect2(inner.position, Vector2(inner.size.x, maxf(56.0, inner.size.y - footer_height - 3.0)))
		_draw_skill_icon(custom_icon, art_rect, Color(1, 1, 1, icon_alpha))

		var custom_type_icon := _skill_type_icon(skill)
		var info_rect := Rect2(inner.position + Vector2(0.0, inner.size.y - footer_height), Vector2(inner.size.x, footer_height))
		draw_rect(info_rect, Color("#fffaf0", 0.98 if ready else 0.76))
		draw_line(info_rect.position, Vector2(info_rect.end.x, info_rect.position.y), Color("#172033", 0.20), 1.0)

		var name_rect := Rect2(info_rect.position + Vector2(7.0, 2.0), Vector2(info_rect.size.x - 14.0, 22.0))
		var custom_name_color := Color("#17253a") if ready else Color("#747b86")
		var custom_name := String(skill.get("name", "스킬"))
		var custom_name_pos := name_rect.position + Vector2(0.0, 19.0)
		draw_string(font, custom_name_pos + Vector2(1.0, 1.0), custom_name, HORIZONTAL_ALIGNMENT_CENTER, name_rect.size.x, 18, Color("#071526", 0.28))
		draw_string(font, custom_name_pos, custom_name, HORIZONTAL_ALIGNMENT_CENTER, name_rect.size.x, 18, custom_name_color)

		var value_label := _skill_card_value_text(actor, skill)
		var cooldown_text := str(remaining if remaining > 0 else cooldown)
		var has_cooldown := cooldown > 0 or remaining > 0
		var stat_y := info_rect.end.y - 21.0
		var type_rect := Rect2(info_rect.position + Vector2(8.0, stat_y - info_rect.position.y), Vector2(24.0, 18.0))
		var value_rect := Rect2(Vector2(type_rect.end.x + 5.0, stat_y), Vector2(36.0, 19.0))
		var cooldown_width := 44.0
		var cooldown_rect := Rect2(Vector2(info_rect.end.x - 8.0 - cooldown_width, stat_y - 1.0), Vector2(cooldown_width, 20.0))
		draw_style_box(_style(Color(type_color, 0.14 if ready else 0.08), Color(type_color, 0.28 if ready else 0.14), 1, 5), type_rect)
		if custom_type_icon != null:
			_draw_skill_icon(custom_type_icon, Rect2(type_rect.position + Vector2(5.0, 2.0), Vector2(14.0, 14.0)), Color(1, 1, 1, icon_alpha))

		draw_string(font, value_rect.position + Vector2(0.0, 16.0), value_label, HORIZONTAL_ALIGNMENT_LEFT, value_rect.size.x, 16, type_text_color if ready else Color("#747b86"))
		if has_cooldown:
			draw_style_box(_style(Color("#fff5df", 0.98 if ready else 0.70), Color("#b58a4c", 0.62 if ready else 0.28), 1, 5), cooldown_rect)
			_draw_skill_icon(SKILL_ICON_COOLDOWN, Rect2(cooldown_rect.position + Vector2(3.0, 2.0), Vector2(16.0, 16.0)), Color(1, 1, 1, icon_alpha))
			draw_string(font, cooldown_rect.position + Vector2(22.0, 16.0), cooldown_text, HORIZONTAL_ALIGNMENT_CENTER, 17.0, 15, Color("#7b5627") if ready else Color("#747b86"))
		if selected:
			draw_style_box(_style(Color(1, 1, 1, 0), Color("#64bfff"), 4, 9), card.grow(2.0))
		if not ready:
			draw_style_box(_style(Color("#071526", 0.35), Color(1, 1, 1, 0), 0, 7), card.grow(-2.0))
		return

	var fill := Color("#fffdf6") if ready else Color("#d8d2c7")
	var border := Color("#172033") if ready else Color("#8d8990")
	if selected:
		border = Color("#64bfff")
	draw_style_box(_style(Color("#071526", 0.36), Color("#071526", 0.0), 0, 10), card.grow(5))
	draw_style_box(_style(fill, border, 4 if selected else 3, 7), card)
	draw_style_box(_style(Color(type_color, 0.13 if ready else 0.05), Color(1, 1, 1, 0), 0, 6), card.grow(-7))

	if cooldown > 0 or remaining > 0:
		var cooldown_rect := Rect2(card.position + Vector2(8.0, 8.0), Vector2(22.0, 22.0))
		_draw_skill_icon(SKILL_ICON_COOLDOWN, cooldown_rect, Color(1, 1, 1, icon_alpha))
		var cooldown_text := str(remaining if remaining > 0 else cooldown)
		var cooldown_color := Color("#b06f26") if ready else Color("#747b86")
		draw_string(font, cooldown_rect.position + Vector2(21.0, 17.0), cooldown_text, HORIZONTAL_ALIGNMENT_LEFT, 30.0, 15, cooldown_color)

	var type_icon := _skill_type_icon(skill)
	if type_icon != null:
		var type_rect := Rect2(card.position + Vector2(card.size.x - 34.0, 8.0), Vector2(26.0, 26.0))
		draw_style_box(_style(Color("#fffaf0", 0.76 if ready else 0.38), Color("#172033", 0.30), 1, 7), type_rect.grow(2.0))
		_draw_skill_icon(type_icon, type_rect, Color(1, 1, 1, icon_alpha))

	var icon_text := String(skill.get("icon", "◆"))
	var icon_color := type_text_color if ready else Color("#747b86")
	draw_string(font, card.position + Vector2(0, card.size.y * 0.58), icon_text, HORIZONTAL_ALIGNMENT_CENTER, card.size.x, 44, icon_color)

	var name_color := Color("#17253a") if ready else Color("#747b86")
	draw_string(font, card.position + Vector2(8, card.size.y - 14.0), String(skill.get("name", "스킬")), HORIZONTAL_ALIGNMENT_CENTER, card.size.x - 16, 13, name_color)
	if selected:
		draw_line(card.position + Vector2(10, card.size.y - 27.0), card.position + Vector2(card.size.x - 10.0, card.size.y - 27.0), Color("#64bfff"), 3.0, true)
	if not ready:
		draw_style_box(_style(Color("#071526", 0.30), Color(1, 1, 1, 0), 0, 7), card.grow(-4))


func _skill_for_actor(actor_slot: int, skill_index: int) -> Dictionary:
	if actor_slot < 0 or actor_slot >= party.size():
		return {}
	var actor: Dictionary = party[actor_slot]
	var skills: Array[Dictionary] = actor.get("skills", [])
	if skill_index < 0 or skill_index >= min(skills.size(), 4):
		return {}
	return skills[skill_index]


func _select_skill_for_actor(actor_slot: int, skill_index: int) -> bool:
	if actor_slot < 0 or actor_slot >= party.size():
		return false
	var skill := _skill_for_actor(actor_slot, skill_index)
	if skill.is_empty() or not _skill_is_ready(party[actor_slot], skill):
		return false

	_select_actor(actor_slot)
	selected_action = "skill"
	selected_skill_index = skill_index

	var plan := _plan_for_actor(actor_slot)
	if String(plan.get("action", "")) == "skill":
		var target_kind := String(plan.get("target_kind", ""))
		var target_index := int(plan.get("target_index", -1))
		var can_keep_target := false
		if _is_support_skill(skill):
			can_keep_target = target_kind == "party" and _is_party_alive(target_index)
		else:
			can_keep_target = target_kind == "enemy" and _is_enemy_alive(target_index)
		if can_keep_target:
			plan["skill_index"] = skill_index
			planned_actions[actor_slot] = plan

	_play_sfx("ui_select")
	return true


func _is_support_skill(skill: Dictionary) -> bool:
	return not skill.is_empty() and String(skill.get("damage_type", "보조")) == "보조"


func _update_skill_hold() -> bool:
	if skill_press_index < 0 or skill_press_info_opened:
		return false
	if battle_over or action_locked or skill_info_popup_open:
		return false
	if Time.get_ticks_msec() - skill_press_started_msec < SKILL_INFO_HOLD_MSEC:
		return false

	skill_press_info_opened = true
	_open_skill_info(skill_press_index)
	return true


func _open_skill_info(skill_index: int) -> void:
	var info_actor_index := action_menu_actor_index if action_menu_open else actor_index
	if info_actor_index < 0 or info_actor_index >= party.size():
		return
	var actor: Dictionary = party[info_actor_index]
	var skills: Array[Dictionary] = actor["skills"]
	if skill_index < 0 or skill_index >= skills.size():
		return
	skill_info_actor = actor.duplicate(true)
	skill_info_skill = skills[skill_index].duplicate(true)
	skill_info_popup_open = true


func _close_skill_info() -> void:
	skill_info_popup_open = false
	skill_info_skill.clear()
	skill_info_actor.clear()
	skill_info_confirm_rect = Rect2()
	skill_info_close_rect = Rect2()


func _reset_skill_press() -> void:
	skill_press_index = -1
	skill_press_started_msec = 0
	skill_press_info_opened = false


func _target_select_active() -> bool:
	return target_select_actor_index >= 0 and target_select_skill_index >= 0


func _start_target_select(actor_slot: int, skill_index: int, position: Vector2) -> void:
	if actor_slot < 0 or actor_slot >= party.size():
		return
	var skill := _skill_for_actor(actor_slot, skill_index)
	if skill.is_empty() or not _skill_is_ready(party[actor_slot], skill):
		return
	_select_actor(actor_slot)
	target_select_actor_index = actor_slot
	target_select_skill_index = skill_index
	target_select_position = position
	_play_sfx("ui_select")


func _reset_target_select() -> void:
	target_select_actor_index = -1
	target_select_skill_index = -1
	target_select_position = Vector2.ZERO


func _handle_target_select_motion(event: InputEventMouseMotion) -> bool:
	if not _target_select_active():
		return false
	target_select_position = event.position
	return true


func _handle_party_action_drag_motion(event: InputEventMouseMotion) -> bool:
	if party_action_drag_index < 0:
		return false
	if action_locked or battle_over or skill_info_popup_open or unit_info_popup_open:
		_reset_party_action_drag()
		return true
	if (event.button_mask & MOUSE_BUTTON_MASK_LEFT) == 0:
		_reset_party_action_drag()
		return true
	if not _is_party_alive(party_action_drag_index):
		_reset_party_action_drag()
		return true
	if event.position.distance_to(party_action_drag_origin) < PARTY_ACTION_DRAG_THRESHOLD:
		return false

	var skill_index := _selected_drag_skill_index(party_action_drag_index)
	if skill_index < 0:
		_reset_party_action_drag()
		return true

	party_action_dragging = true
	_reset_unit_press()
	if not _target_select_active():
		_start_target_select(party_action_drag_index, skill_index, event.position)
	target_select_position = event.position
	return true


func _start_party_action_drag(index: int, origin: Vector2) -> void:
	party_action_drag_index = index
	party_action_drag_origin = origin
	party_action_dragging = false


func _reset_party_action_drag() -> void:
	party_action_drag_index = -1
	party_action_drag_origin = Vector2.ZERO
	party_action_dragging = false


func _selected_drag_skill_index(index: int) -> int:
	if index < 0 or index >= party.size():
		return -1
	if index != actor_index:
		_select_actor(index)
	var actor: Dictionary = party[index]
	var skills: Array[Dictionary] = actor.get("skills", [])
	if selected_action == "skill" and selected_skill_index >= 0 and selected_skill_index < min(skills.size(), 4):
		var selected_skill: Dictionary = skills[selected_skill_index]
		if _skill_is_ready(actor, selected_skill):
			return selected_skill_index
	return -1


func _target_select_target_at(position: Vector2) -> Dictionary:
	if not _target_select_active():
		return {}
	var skill := _skill_for_actor(target_select_actor_index, target_select_skill_index)
	if skill.is_empty():
		return {}
	if _is_support_skill(skill):
		var party_index := _party_actor_index_at(position)
		if party_index >= 0:
			return {"kind": "party", "index": party_index}
		return {}

	for enemy_key: Variant in enemy_target_rects.keys():
		var enemy_index := int(enemy_key)
		if not _is_enemy_alive(enemy_index):
			continue
		var enemy_rect: Rect2 = enemy_target_rects[enemy_key]
		if enemy_rect.has_point(position):
			return {"kind": "enemy", "index": enemy_index}
	return {}


func _party_actor_index_at(point: Vector2) -> int:
	for index: int in range(party.size() - 1, -1, -1):
		if not _is_party_alive(index) or not party_actor_rects.has(index):
			continue
		var actor_rect: Rect2 = party_actor_rects[index]
		if actor_rect.has_point(point):
			return index
	return -1


func _party_order_index_at(point: Vector2) -> int:
	for index: int in range(party.size() - 1, -1, -1):
		if not _is_party_alive(index) or not party_order_rects.has(index):
			continue
		var order_rect: Rect2 = party_order_rects[index]
		if order_rect.has_point(point):
			return index
	return -1


func _start_unit_press(kind: String, index: int) -> void:
	unit_press_kind = kind
	unit_press_index = index
	unit_press_started_msec = Time.get_ticks_msec()
	unit_press_info_opened = false
	set_process(true)


func _update_unit_hold() -> bool:
	if unit_press_kind == "" or unit_press_info_opened:
		return false
	if unit_press_kind == "party":
		return false
	if battle_over or action_locked or skill_info_popup_open or unit_info_popup_open:
		return false
	if Time.get_ticks_msec() - unit_press_started_msec < UNIT_INFO_HOLD_MSEC:
		return false

	unit_press_info_opened = true
	_open_unit_info(unit_press_kind, unit_press_index)
	return true


func _open_unit_info(kind: String, index: int) -> void:
	if kind == "enemy" and not _is_enemy_alive(index):
		return
	if kind == "party" and (index < 0 or index >= party.size() or int(party[index].get("hp", 0)) <= 0):
		return
	if kind != "enemy" and kind != "party":
		return
	_reset_party_order_drag()
	unit_info_kind = kind
	unit_info_index = index
	unit_info_popup_open = true


func _close_unit_info() -> void:
	unit_info_popup_open = false
	unit_info_kind = ""
	unit_info_index = -1
	unit_info_close_rect = Rect2()
	unit_info_confirm_rect = Rect2()


func _reset_unit_press() -> void:
	unit_press_kind = ""
	unit_press_index = -1
	unit_press_started_msec = 0
	unit_press_info_opened = false


func _unit_press_has_point(kind: String, index: int, point: Vector2) -> bool:
	if kind == "enemy" and enemy_target_rects.has(index):
		var enemy_rect: Rect2 = enemy_target_rects[index]
		return enemy_rect.has_point(point)
	if kind == "party" and party_actor_rects.has(index):
		var party_rect: Rect2 = party_actor_rects[index]
		if party_rect.has_point(point):
			return true
	if kind == "party" and party_order_rects.has(index):
		var order_rect: Rect2 = party_order_rects[index]
		return order_rect.has_point(point)
	return false


func _draw_skill_info_popup(font: Font) -> void:
	if skill_info_skill.is_empty():
		return

	draw_rect(Rect2(Vector2.ZERO, size), Color(0.0, 0.0, 0.0, 0.56))
	var panel_size := Vector2(min(760.0, size.x - 96.0), min(500.0, size.y - 96.0))
	var panel := Rect2((size - panel_size) * 0.5, panel_size)
	draw_style_box(_style(Color("#071526"), Color("#071526"), 0, 20), panel.grow(8))
	draw_style_box(_style(Color("#fffaf0"), Color("#172033"), 5, 18), panel)
	draw_style_box(_style(Color("#fffdf6"), Color("#d6c49d"), 2, 12), panel.grow(-12))
	draw_style_box(_style(Color(1, 0.96, 0.84, 0.32), Color("#eadcc2"), 1, 10), panel.grow(-26))

	var skill := skill_info_skill
	var actor := skill_info_actor
	var damage_type := String(skill.get("damage_type", "보조"))
	var type_color := StudentDatabase.get_damage_type_color(damage_type)
	var type_text_color := StudentDatabase.get_damage_type_text_color(damage_type)
	var cooldown := StudentDatabase.skill_cooldown(skill)
	var cooldown_label := "쿨타임: " + str(cooldown) + "턴" if cooldown > 0 else "쿨타임 없음"
	var is_area := StudentDatabase.is_area_skill(skill)
	var base_damage := StudentDatabase.calculate_skill_damage(actor, skill)

	skill_info_close_rect = Rect2(panel.end - Vector2(82, panel.size.y - 30), Vector2(52, 52))
	draw_style_box(_style(Color("#fffaf0"), Color("#9a8a70"), 3, 11), skill_info_close_rect)
	draw_string(font, skill_info_close_rect.position + Vector2(0, 36), "×", HORIZONTAL_ALIGNMENT_CENTER, skill_info_close_rect.size.x, 32, Color("#8a6f48"))

	var icon_center := panel.position + Vector2(150, 128)
	var custom_icon := _skill_custom_icon(skill)
	if custom_icon != null:
		var icon_rect := Rect2(icon_center - Vector2(70, 70), Vector2(140, 140))
		draw_style_box(_style(Color("#fffdf6"), Color("#d6c49d"), 2, 12), icon_rect.grow(4.0))
		_draw_skill_icon(custom_icon, icon_rect)
	else:
		draw_circle(icon_center, 68, Color("#d6c49d"))
		draw_circle(icon_center, 58, Color(type_color, 0.96))
		draw_circle(icon_center, 43, Color(type_color, 0.82))
		draw_string(font, icon_center - Vector2(54, -18), String(skill.get("icon", "◆")), HORIZONTAL_ALIGNMENT_CENTER, 108, 42, Color.WHITE)

	var title_pos := panel.position + Vector2(300, 144)
	var title_text := String(skill.get("name", "스킬"))
	var title_font_size := 44
	draw_string(font, title_pos, title_text, HORIZONTAL_ALIGNMENT_LEFT, panel.size.x - 390, title_font_size, type_text_color)
	var title_width := font.get_string_size(title_text, HORIZONTAL_ALIGNMENT_LEFT, -1, title_font_size).x
	var chip_pos := title_pos + Vector2(title_width + 24.0, -34.0)
	if chip_pos.x + 92.0 > panel.end.x - 92.0:
		chip_pos = title_pos + Vector2(0, 18)
	var chip := Rect2(chip_pos, Vector2(92, 36))
	draw_style_box(_style(Color(type_color, 0.92), Color("#273047"), 2, 16), chip)
	draw_string(font, chip.position + Vector2(0, 25), damage_type, HORIZONTAL_ALIGNMENT_CENTER, chip.size.x, 16, Color.WHITE)

	var divider_y := panel.position.y + 246
	draw_line(Vector2(panel.position.x + 64, divider_y), Vector2(panel.end.x - 64, divider_y), Color("#d6c49d"), 2.0, true)
	draw_string(font, Vector2(panel.get_center().x - 10, divider_y + 8), "✦", HORIZONTAL_ALIGNMENT_CENTER, 20, 22, Color("#d0bd91"))

	var content_x := panel.position.x + 90
	var content_y := panel.position.y + 312
	if damage_type == "보조":
		draw_string(font, Vector2(content_x, content_y), StudentDatabase.skill_effect_text(skill), HORIZONTAL_ALIGNMENT_LEFT, panel.size.x - 180, 28, Color("#52616f"))
	else:
		_draw_popup_damage_sentence(font, Vector2(content_x, content_y), base_damage, damage_type, is_area)

	var description := String(skill.get("description", ""))
	draw_string(font, Vector2(content_x, content_y + 48), description, HORIZONTAL_ALIGNMENT_LEFT, panel.size.x - 180, 20, Color("#52616f"))
	var effect_text := StudentDatabase.skill_effect_text(skill)
	var bottom_text := cooldown_label if effect_text == "" else effect_text + " · " + cooldown_label
	draw_string(font, Vector2(content_x, content_y + 92), bottom_text, HORIZONTAL_ALIGNMENT_LEFT, panel.size.x - 180, 26, Color("#248aff" if cooldown > 0 else "#52616f"))

	skill_info_confirm_rect = Rect2(panel.position + Vector2((panel.size.x - 280.0) * 0.5, panel.size.y - 74), Vector2(280, 48))
	draw_style_box(_style(Color("#dff0ff"), Color("#24466e"), 3, 12), skill_info_confirm_rect)
	draw_string(font, skill_info_confirm_rect.position + Vector2(0, 33), "확인", HORIZONTAL_ALIGNMENT_CENTER, skill_info_confirm_rect.size.x, 26, Color("#17253a"))


func _draw_unit_info_popup(font: Font) -> void:
	var unit: Dictionary = {}
	if unit_info_kind == "enemy":
		if unit_info_index < 0 or unit_info_index >= enemies.size():
			return
		unit = enemies[unit_info_index]
	elif unit_info_kind == "party":
		if unit_info_index < 0 or unit_info_index >= party.size():
			return
		unit = party[unit_info_index]
	else:
		return

	if unit_info_kind == "party":
		_draw_party_summary_popup(font, unit)
		return

	draw_rect(Rect2(Vector2.ZERO, size), Color(0.0, 0.0, 0.0, 0.52))
	var panel_size := Vector2(min(560.0, size.x - 96.0), min(380.0, size.y - 96.0))
	var panel := Rect2((size - panel_size) * 0.5, panel_size)
	draw_style_box(_style(Color("#071526"), Color("#071526"), 0, 18), panel.grow(7))
	draw_style_box(_style(Color("#fffaf0"), Color("#172033"), 4, 16), panel)
	draw_style_box(_style(Color("#fffdf6"), Color("#d6c49d"), 1, 10), panel.grow(-12))

	unit_info_close_rect = Rect2(panel.end - Vector2(72, panel.size.y - 24), Vector2(48, 48))
	draw_style_box(_style(Color("#fffaf0"), Color("#9a8a70"), 3, 10), unit_info_close_rect)
	draw_string(font, unit_info_close_rect.position + Vector2(0, 34), "×", HORIZONTAL_ALIGNMENT_CENTER, unit_info_close_rect.size.x, 30, Color("#8a6f48"))

	var title := String(unit.get("name", "정보"))
	draw_string(font, panel.position + Vector2(42, 66), title, HORIZONTAL_ALIGNMENT_LEFT, panel.size.x - 116, 34, Color("#17253a"))
	_draw_separator_line(panel.position + Vector2(42, 86), panel.size.x - 84)

	var content_origin := panel.position + Vector2(58, 126)
	var content_width: float = min(270.0, panel.size.x * 0.50)
	if unit_info_kind == "enemy":
		_draw_enemy_info_rows(font, unit, content_origin, content_width)
		_draw_enemy_info_sprite(unit, panel)
	else:
		_draw_party_info_rows(font, unit, content_origin, content_width)

	unit_info_confirm_rect = Rect2(panel.position + Vector2((panel.size.x - 220.0) * 0.5, panel.size.y - 68), Vector2(220, 44))
	draw_style_box(_style(Color("#dff0ff"), Color("#24466e"), 3, 11), unit_info_confirm_rect)
	draw_string(font, unit_info_confirm_rect.position + Vector2(0, 30), "확인", HORIZONTAL_ALIGNMENT_CENTER, unit_info_confirm_rect.size.x, 22, Color("#17253a"))


func _draw_enemy_info_sprite(enemy: Dictionary, panel: Rect2) -> void:
	var texture_value: Variant = enemy.get("texture", null)
	if not texture_value is Texture2D:
		return
	var texture: Texture2D = texture_value
	var source := Rect2(0, 0, texture.get_width(), texture.get_height())
	var preview_rect := Rect2(
		panel.position + Vector2(panel.size.x * 0.55, 96.0),
		Vector2(panel.size.x * 0.35, panel.size.y - 184.0)
	)
	if preview_rect.size.x <= 0.0 or preview_rect.size.y <= 0.0:
		return
	var max_height_by_width: float = preview_rect.size.x * source.size.y / max(source.size.x, 1.0)
	var max_sprite_height: float = min(preview_rect.size.y, max_height_by_width)
	if max_sprite_height <= 0.0:
		return
	var min_sprite_height: float = min(116.0, max_sprite_height)
	var sprite_height: float = clampf(float(enemy.get("sprite_height", 150.0)) * 0.82, min_sprite_height, max_sprite_height)
	var foot := Vector2(preview_rect.position.x + preview_rect.size.x * 0.5, preview_rect.end.y)
	_draw_sprite_region_at_feet(texture, source, foot, sprite_height, false)


func _draw_party_summary_popup(font: Font, actor: Dictionary) -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.0, 0.0, 0.0, 0.42))
	var panel_size := Vector2(min(520.0, size.x - 96.0), min(280.0, size.y - 96.0))
	var panel := Rect2((size - panel_size) * 0.5, panel_size)
	draw_style_box(_style(Color("#071526"), Color("#071526"), 0, 18), panel.grow(7))
	draw_style_box(_style(Color("#fffaf0"), Color("#172033"), 4, 16), panel)
	draw_style_box(_style(Color("#fffdf6"), Color("#d6c49d"), 1, 10), panel.grow(-12))

	unit_info_close_rect = Rect2(panel.end - Vector2(66, panel.size.y - 22), Vector2(44, 44))
	draw_style_box(_style(Color("#fffaf0"), Color("#9a8a70"), 3, 10), unit_info_close_rect)
	draw_string(font, unit_info_close_rect.position + Vector2(0, 31), "×", HORIZONTAL_ALIGNMENT_CENTER, unit_info_close_rect.size.x, 28, Color("#8a6f48"))

	var portrait := Rect2(panel.position + Vector2(36, 62), Vector2(112, 112))
	_draw_actor_portrait(actor, portrait, font)

	var text_x := portrait.end.x + 30.0
	var text_width := panel.end.x - text_x - 38.0
	draw_string(font, Vector2(text_x, panel.position.y + 74), String(actor.get("name", "학생")), HORIZONTAL_ALIGNMENT_LEFT, text_width, 31, Color("#17253a"))
	draw_string(font, Vector2(text_x, panel.position.y + 106), String(actor.get("role", "-")), HORIZONTAL_ALIGNMENT_LEFT, text_width, 15, Color("#52616f"))

	var hp_ratio := float(actor.get("hp", 0)) / float(max(int(actor.get("max_hp", 1)), 1))
	var hp_y := panel.position.y + 146.0
	draw_string(font, Vector2(text_x, hp_y - 2.0), "HP", HORIZONTAL_ALIGNMENT_LEFT, 42, 15, Color("#52616f"))
	_draw_soft_bar(Rect2(Vector2(text_x + 48.0, hp_y), Vector2(text_width - 108.0, 12.0)), hp_ratio, Color("#62c66d"))
	draw_string(font, Vector2(panel.end.x - 88.0, hp_y + 10.0), str(int(actor.get("hp", 0))) + "/" + str(int(actor.get("max_hp", 1))), HORIZONTAL_ALIGNMENT_RIGHT, 50, 15, Color("#52616f"))

	var shield := int(actor.get("shield", 0))
	var stat_text := "공격 " + str(int(actor.get("attack", 0))) + "   마법 " + str(int(actor.get("magic", 0)))
	if shield > 0:
		stat_text += "   방어 " + str(shield)
	draw_string(font, Vector2(text_x, panel.position.y + 222), stat_text, HORIZONTAL_ALIGNMENT_LEFT, text_width, 17, Color("#17253a"))

	unit_info_confirm_rect = Rect2(panel.position + Vector2((panel.size.x - 190.0) * 0.5, panel.size.y - 56), Vector2(190, 38))
	draw_style_box(_style(Color("#dff0ff"), Color("#24466e"), 3, 10), unit_info_confirm_rect)
	draw_string(font, unit_info_confirm_rect.position + Vector2(0, 26), "확인", HORIZONTAL_ALIGNMENT_CENTER, unit_info_confirm_rect.size.x, 19, Color("#17253a"))


func _draw_enemy_info_rows(font: Font, enemy: Dictionary, origin: Vector2, width: float) -> void:
	var hp_text := str(int(enemy.get("hp", 0))) + "/" + str(int(enemy.get("max_hp", 1)))
	var shield := int(enemy.get("shield", 0))
	_draw_info_row(font, origin + Vector2(0, 0), "HP", hp_text, width)
	_draw_info_row(font, origin + Vector2(0, 34), "방어", str(shield) if shield > 0 else "없음", width)
	_draw_info_row(font, origin + Vector2(0, 68), "공격", str(int(enemy.get("attack", 0))), width)
	_draw_info_row(font, origin + Vector2(0, 102), "약점", _enemy_relation_label(enemy, "weakness"), width)
	_draw_info_row(font, origin + Vector2(0, 136), "내성", _enemy_relation_label(enemy, "resistance"), width)


func _draw_party_info_rows(font: Font, actor: Dictionary, origin: Vector2, width: float) -> void:
	var hp_text := str(int(actor.get("hp", 0))) + "/" + str(int(actor.get("max_hp", 1)))
	var shield := int(actor.get("shield", 0))
	_draw_info_row(font, origin + Vector2(0, 0), "역할", String(actor.get("role", "-")), width)
	_draw_info_row(font, origin + Vector2(0, 34), "HP", hp_text, width)
	_draw_info_row(font, origin + Vector2(0, 68), "공격", str(int(actor.get("attack", 0))), width)
	_draw_info_row(font, origin + Vector2(0, 102), "마법", str(int(actor.get("magic", 0))), width)
	_draw_info_row(font, origin + Vector2(0, 136), "방어", str(shield) if shield > 0 else "없음", width)


func _draw_info_row(font: Font, position: Vector2, label: String, value: String, width: float) -> void:
	draw_string(font, position, label, HORIZONTAL_ALIGNMENT_LEFT, 110, 18, Color("#8a7b63"))
	draw_string(font, position + Vector2(116, 0), value, HORIZONTAL_ALIGNMENT_LEFT, width - 116, 20, Color("#17253a"))


func _enemy_relation_label(enemy: Dictionary, key: String) -> String:
	var value := String(enemy.get(key, "-"))
	return "없음" if value == "" or value == "-" else value


func _draw_popup_damage_sentence(font: Font, origin: Vector2, base_damage: int, damage_type: String, is_area: bool = false) -> void:
	var base_prefix := "기본 피해 "
	var damage_text := str(base_damage)
	var connector := " · "
	var target_prefix := "모든 적에게 " if is_area else "대상에게 "
	var suffix := " 공격을 합니다."
	draw_string(font, origin, base_prefix, HORIZONTAL_ALIGNMENT_LEFT, -1, 28, Color("#52616f"))
	var base_prefix_width := font.get_string_size(base_prefix, HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x
	draw_string(font, origin + Vector2(base_prefix_width, 0), damage_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 28, StudentDatabase.get_damage_type_text_color(damage_type))
	var damage_width := font.get_string_size(damage_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x
	draw_string(font, origin + Vector2(base_prefix_width + damage_width, 0), connector + target_prefix, HORIZONTAL_ALIGNMENT_LEFT, -1, 28, Color("#52616f"))
	var connector_target_width := font.get_string_size(connector + target_prefix, HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x
	var type_width := font.get_string_size(damage_type, HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x
	var type_x := base_prefix_width + damage_width + connector_target_width
	draw_string(font, origin + Vector2(type_x, 0), damage_type, HORIZONTAL_ALIGNMENT_LEFT, -1, 28, StudentDatabase.get_damage_type_text_color(damage_type))
	draw_string(font, origin + Vector2(type_x + type_width, 0), suffix, HORIZONTAL_ALIGNMENT_LEFT, -1, 28, Color("#52616f"))


func _draw_battle_status_banner(font: Font) -> void:
	var text := _battle_status_text()
	if text == "" or battle_over:
		return
	var text_width := font.get_string_size(text, HORIZONTAL_ALIGNMENT_CENTER, -1, 16).x
	var width := clampf(text_width + 48.0, 190.0, minf(430.0, size.x - 48.0))
	var rect := Rect2(Vector2((size.x - width) * 0.5, 18.0), Vector2(width, 36.0))
	var fill := Color(0.02, 0.03, 0.06, 0.70)
	var border := Color("#3d4050")
	if _all_living_party_planned() and not action_locked:
		fill = Color("#dff0ff", 0.92)
		border = Color("#24466e")
	var text_color := Color("#fff8ea") if fill.a < 0.9 else Color("#17253a")
	draw_style_box(_style(fill, border, 2, 14), rect)
	draw_string(font, rect.position + Vector2(0, 24), text, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 16, text_color)


func _draw_result(font: Font) -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.02, 0.03, 0.06, 0.56))
	var panel := Rect2((size - Vector2(480, 220)) * 0.5, Vector2(480, 220))
	draw_style_box(_style(Color("#fff8ea"), Color("#172033"), 5, 18), panel)
	draw_style_box(_style(Color("#fffdf6"), Color("#d6c49d"), 1, 12), panel.grow(-12))
	draw_string(font, panel.position + Vector2(0, 72), "전투 승리" if victory else "전투 패배", HORIZONTAL_ALIGNMENT_CENTER, panel.size.x, 34, Color("#17253a"))
	var result_message := "계속해서 지도를 진행합니다." if victory else "처음부터 다시 시작합니다."
	draw_string(font, panel.position + Vector2(0, 112), result_message, HORIZONTAL_ALIGNMENT_CENTER, panel.size.x, 15, Color("#52616f"))
	continue_rect = Rect2(panel.position + Vector2(130, 150), Vector2(220, 48))
	draw_style_box(_style(Color("#dff0ff"), Color("#24466e"), 3, 12), continue_rect)
	var continue_label := "계속" if victory else "처음으로"
	draw_string(font, continue_rect.position + Vector2(0, 32), continue_label, HORIZONTAL_ALIGNMENT_CENTER, continue_rect.size.x, 22, Color("#17253a"))


func _bottom_ui_rect() -> Rect2:
	return Rect2(0, size.y, size.x, 0)


func _battle_panel_rect() -> Rect2:
	var bottom := _bottom_ui_rect()
	return Rect2(Vector2(26, bottom.position.y), Vector2(size.x - 52, bottom.size.y))


func _enemy_position(slot: int, total: int) -> Vector2:
	var field_height: float = _bottom_ui_rect().position.y
	var x: float = size.x * (0.80 - slot * 0.14)
	if total == 1:
		x = size.x * 0.78
	var y: float = field_height * (0.62 + float(slot % 2) * 0.13)
	return Vector2(x, y)


func _party_position(index: int, total: int) -> Vector2:
	var field_height: float = _bottom_ui_rect().position.y
	if total <= 1:
		return Vector2(size.x * 0.24, field_height * 0.70)
	var safe_total: int = max(1, total)
	var safe_index: int = clampi(index, 0, safe_total - 1)
	var formation_span: float = minf(0.18, 0.075 * float(safe_total - 1))
	var step: float = formation_span / float(max(1, safe_total - 1))
	var y_ratio: float = 0.70 - formation_span * 0.5 + step * float(safe_index)
	var x: float = size.x * (0.22 + safe_index * 0.085)
	var y: float = field_height * y_ratio
	return Vector2(x, y)


func _party_sprite_height() -> float:
	return clampf(_bottom_ui_rect().position.y * 0.56, 230.0, 320.0)


func _party_draw_foot(base_foot: Vector2, party_index: int) -> Vector2:
	var attack_effect := _party_attack_effect_for(party_index)
	if _is_party_magic_attack_effect(attack_effect):
		return base_foot + _party_magic_cast_offset(base_foot, attack_effect)
	if not _is_party_melee_attack_effect(attack_effect):
		return base_foot

	var duration: float = max(float(attack_effect.get("duration", PARTY_MELEE_ATTACK_DURATION)), 0.01)
	var progress := clampf(float(attack_effect.get("age", 0.0)) / duration, 0.0, 1.0)
	var target_foot := _party_melee_attack_foot(base_foot, attack_effect)
	var amount := 0.0
	if progress < PARTY_MELEE_APPROACH_END:
		amount = _smooth_step(clampf(progress / PARTY_MELEE_APPROACH_END, 0.0, 1.0))
	elif progress < PARTY_MELEE_STRIKE_END:
		amount = 1.0
	else:
		var return_progress := clampf((progress - PARTY_MELEE_STRIKE_END) / max(1.0 - PARTY_MELEE_STRIKE_END, 0.01), 0.0, 1.0)
		amount = 1.0 - _smooth_step(return_progress)
	return base_foot.lerp(target_foot, amount)


func _party_melee_attack_foot(base_foot: Vector2, attack_effect: Dictionary) -> Vector2:
	var target: Vector2 = attack_effect.get("to", base_foot)
	var side := 1.0
	if target.x < base_foot.x:
		side = -1.0
	var attack_foot := Vector2(target.x - side * PARTY_MELEE_STOP_DISTANCE, target.y)
	var margin := 56.0
	attack_foot.x = clampf(attack_foot.x, margin, max(margin, size.x - margin))
	return attack_foot


func _party_magic_cast_offset(base_foot: Vector2, attack_effect: Dictionary) -> Vector2:
	var duration: float = max(float(attack_effect.get("duration", PARTY_MAGIC_ATTACK_DURATION)), 0.01)
	var progress := clampf(float(attack_effect.get("age", 0.0)) / duration, 0.0, 1.0)
	var target: Vector2 = attack_effect.get("to", base_foot)
	var side := _effect_side_toward_target(base_foot, target)
	if progress < PARTY_MAGIC_CAST_START:
		return Vector2.ZERO
	if progress < PARTY_MAGIC_PROJECTILE_START:
		var recoil_progress := clampf((progress - PARTY_MAGIC_CAST_START) / max(PARTY_MAGIC_PROJECTILE_START - PARTY_MAGIC_CAST_START, 0.01), 0.0, 1.0)
		return Vector2(-side * PARTY_MAGIC_RECOIL_DISTANCE * _smooth_step(recoil_progress), 0.0)
	if progress < PARTY_MAGIC_RELEASE_PEAK:
		var release_progress := clampf((progress - PARTY_MAGIC_PROJECTILE_START) / max(PARTY_MAGIC_RELEASE_PEAK - PARTY_MAGIC_PROJECTILE_START, 0.01), 0.0, 1.0)
		var start_x := -side * PARTY_MAGIC_RECOIL_DISTANCE
		var end_x := side * PARTY_MAGIC_RELEASE_DISTANCE
		return Vector2(lerpf(start_x, end_x, _smooth_step(release_progress)), 0.0)
	if progress < PARTY_MAGIC_CAST_END:
		var settle_progress := clampf((progress - PARTY_MAGIC_RELEASE_PEAK) / max(PARTY_MAGIC_CAST_END - PARTY_MAGIC_RELEASE_PEAK, 0.01), 0.0, 1.0)
		return Vector2(side * PARTY_MAGIC_RELEASE_DISTANCE * (1.0 - _smooth_step(settle_progress)), 0.0)
	return Vector2.ZERO


func _enemy_attack_draw_foot(base_foot: Vector2, attack_effect: Dictionary) -> Vector2:
	if not _is_enemy_attack_effect(attack_effect):
		return base_foot
	var duration: float = max(float(attack_effect.get("duration", ENEMY_ATTACK_ANIMATION_DURATION)), 0.01)
	var progress := clampf(float(attack_effect.get("age", 0.0)) / duration, 0.0, 1.0)
	var target: Vector2 = attack_effect.get("to", base_foot)
	var side := _effect_side_toward_target(base_foot, target)
	var amount := 0.0
	if progress < ENEMY_ATTACK_APPROACH_END:
		amount = _smooth_step(progress / ENEMY_ATTACK_APPROACH_END)
	elif progress < ENEMY_ATTACK_STRIKE_END:
		amount = 1.0
	else:
		var return_progress := clampf((progress - ENEMY_ATTACK_STRIKE_END) / max(1.0 - ENEMY_ATTACK_STRIKE_END, 0.01), 0.0, 1.0)
		amount = 1.0 - _smooth_step(return_progress)
	var bob := -sin(clampf(progress, 0.0, 1.0) * PI) * ENEMY_ATTACK_BOB_DISTANCE
	return base_foot + Vector2(side * ENEMY_ATTACK_LUNGE_DISTANCE * amount, bob)


func _effect_side_toward_target(from: Vector2, to: Vector2) -> float:
	if to.x < from.x:
		return -1.0
	return 1.0


func _enemy_hit_offset(effect: Dictionary) -> Vector2:
	var hit_progress := _enemy_hit_response_progress(effect)
	if hit_progress < 0.0:
		return Vector2.ZERO
	var from: Vector2 = effect.get("from", Vector2.ZERO)
	var to: Vector2 = effect.get("to", Vector2.ZERO)
	var side := _effect_side_toward_target(from, to)
	var distance := ENEMY_HIT_KNOCKBACK_DISTANCE
	if _is_party_magic_attack_effect(effect):
		distance = ENEMY_MAGIC_KNOCKBACK_DISTANCE
	var knockback := side * distance * (1.0 - _smooth_step(hit_progress))
	var shake := sin(hit_progress * TAU * 4.0) * ENEMY_HIT_SHAKE_DISTANCE * (1.0 - hit_progress)
	return Vector2(knockback + shake, 0.0)


func _enemy_hit_flash_alpha(effect: Dictionary) -> float:
	var hit_progress := _enemy_hit_response_progress(effect)
	if hit_progress < 0.0:
		return 0.0
	return ENEMY_HIT_FLASH_ALPHA * (1.0 - _smooth_step(hit_progress))


func _enemy_hit_response_progress(effect: Dictionary) -> float:
	if not _is_party_attack_effect(effect):
		return -1.0
	var duration: float = max(float(effect.get("duration", 0.48)), 0.01)
	var progress := clampf(float(effect.get("age", 0.0)) / duration, 0.0, 1.0)
	var hit_start := 0.0
	var response_window := ENEMY_HIT_RESPONSE_WINDOW
	if _is_party_magic_attack_effect(effect):
		hit_start = ENEMY_MAGIC_HIT_START
		response_window = 1.0
	elif _is_party_melee_attack_effect(effect):
		hit_start = PARTY_MELEE_STRIKE_START
	if progress < hit_start:
		return -1.0
	var raw_progress := clampf((progress - hit_start) / max(1.0 - hit_start, 0.01), 0.0, 1.0)
	return clampf(raw_progress / response_window, 0.0, 1.0)


func _smooth_step(value: float) -> float:
	var t := clampf(value, 0.0, 1.0)
	return t * t * (3.0 - 2.0 * t)


func _draw_party_plan_label(index: int, foot: Vector2, font: Font) -> void:
	if index < 0 or index >= party.size():
		return
	var actor: Dictionary = party[index]
	var plan := _plan_for_actor(index)
	var label := "선택"
	if int(actor.get("hp", 0)) <= 0:
		label = "전투불능"
	elif String(plan.get("action", "")) == "wait":
		label = "대기"
	elif String(plan.get("action", "")) == "skill":
		var skills: Array[Dictionary] = actor.get("skills", [])
		var skill_index := int(plan.get("skill_index", -1))
		if skill_index >= 0 and skill_index < skills.size():
			label = String(skills[skill_index].get("name", "스킬"))
	elif action_menu_open and index == action_menu_actor_index and selected_action == "skill":
		var selected_skills: Array[Dictionary] = actor.get("skills", [])
		if selected_skill_index >= 0 and selected_skill_index < min(selected_skills.size(), 4):
			label = String(selected_skills[selected_skill_index].get("name", "스킬"))
	var rect := Rect2(foot + Vector2(-58, 42), Vector2(116, 28))
	var selected := index == actor_index
	draw_style_box(_style(Color("#386bd9") if selected else Color("#fffaf0", 0.95), Color("#64bfff") if selected else Color("#172033"), 2, 10), rect)
	draw_string(font, rect.position + Vector2(0, 19), label, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 12, Color.WHITE if selected else Color("#17253a"))


func _draw_party_ground_shadow(actor: Dictionary, foot: Vector2, sprite_height: float) -> void:
	var shadow_radius: float = clampf(sprite_height * 0.22, 48.0, 72.0)
	var visual_foot_offset: float = sprite_height * clampf(float(actor.get("visual_foot_offset_ratio", 0.0)), 0.0, 0.35)
	draw_set_transform(foot + Vector2(0.0, -4.0 - visual_foot_offset), 0.0, Vector2(1.0, 0.18))
	draw_circle(Vector2.ZERO, shadow_radius, Color(0.0, 0.0, 0.0, 0.16))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


func _draw_party_sprite(actor: Dictionary, foot: Vector2, party_index: int) -> void:
	var texture_value: Variant = actor.get("texture", null)
	if texture_value is Texture2D:
		var texture: Texture2D = texture_value
		var source := Rect2(0, 0, texture.get_width(), texture.get_height())
		var region_value: Variant = actor.get("region", source)
		if typeof(region_value) == TYPE_RECT2:
			source = region_value
		var drawing_death_pose := false
		var death_effect := _party_death_effect_for(party_index)
		var death_texture_value: Variant = actor.get("death_sheet", null)
		if int(actor.get("hp", 1)) <= 0 and death_texture_value is Texture2D:
			texture = death_texture_value
			drawing_death_pose = true
			var death_progress := 0.999
			if not death_effect.is_empty():
				death_progress = clampf(float(death_effect.get("age", 0.0)) / max(float(death_effect.get("duration", PARTY_DEATH_ANIMATION_DURATION)), 0.01), 0.0, 0.999)
			source = _sheet_source_for(texture, int(actor.get("death_frame_count", 1)), death_progress)
		else:
			var hit_effect := _party_hit_effect_for(party_index)
			var hit_texture_value: Variant = actor.get("hit_pose_texture", null)
			if not hit_effect.is_empty() and hit_texture_value is Texture2D:
				texture = hit_texture_value
				source = Rect2(0, 0, texture.get_width(), texture.get_height())
			else:
				var attack_effect := _party_attack_effect_for(party_index)
				var attack_texture_value: Variant = actor.get("attack_sheet", null)
				var attack_pose_texture_value: Variant = actor.get("attack_pose_texture", null)
				var magic_pose_texture_value: Variant = actor.get("magic_pose_texture", null)
				var attack_progress := clampf(float(attack_effect.get("age", 0.0)) / max(float(attack_effect.get("duration", 0.48)), 0.01), 0.0, 0.999)
				if _is_party_magic_attack_effect(attack_effect):
					if _party_magic_cast_pose_active(attack_progress) and magic_pose_texture_value is Texture2D:
						texture = magic_pose_texture_value
						source = Rect2(0, 0, texture.get_width(), texture.get_height())
				elif _is_party_melee_attack_effect(attack_effect):
					if _party_attack_pose_active(attack_progress) and attack_pose_texture_value is Texture2D:
						texture = attack_pose_texture_value
						source = Rect2(0, 0, texture.get_width(), texture.get_height())
				elif not attack_effect.is_empty() and attack_texture_value is Texture2D:
					texture = attack_texture_value
					source = _sheet_source_for(texture, int(actor.get("attack_frame_count", 1)), attack_progress)
		var sprite_height: float = _party_sprite_height()
		var sprite_width: float = sprite_height * source.size.x / max(source.size.y, 1.0)
		if drawing_death_pose:
			var max_death_width: float = clampf(_bottom_ui_rect().position.y * 0.60, 260.0, 340.0)
			if sprite_width > max_death_width:
				var scale := max_death_width / sprite_width
				sprite_width = max_death_width
				sprite_height *= scale
		var dest := Rect2(foot - Vector2(sprite_width * 0.5, sprite_height + 4.0), Vector2(sprite_width, sprite_height))
		draw_texture_rect_region(texture, dest, source)
		return

	var body := Color("#e9edf6")
	var outline := Color("#172033")
	draw_line(foot + Vector2(-14, -54), foot + Vector2(-24, -2), outline, 5.0, true)
	draw_line(foot + Vector2(14, -54), foot + Vector2(24, -2), outline, 5.0, true)
	draw_rect(Rect2(foot + Vector2(-22, -96), Vector2(44, 54)), body)
	draw_circle(foot + Vector2(0, -116), 22.0, Color("#f4c89b"))
	draw_circle(foot + Vector2(0, -123), 24.0, Color("#20252e"))


func _sheet_source_for(texture: Texture2D, frame_count: int, progress: float) -> Rect2:
	var safe_frame_count: int = max(1, frame_count)
	var frame_width := float(texture.get_width()) / float(safe_frame_count)
	var frame_index := clampi(int(floor(clampf(progress, 0.0, 0.999) * float(safe_frame_count))), 0, safe_frame_count - 1)
	return Rect2(frame_width * float(frame_index), 0.0, frame_width, float(texture.get_height()))


func _is_party_melee_attack_effect(effect: Dictionary) -> bool:
	return _is_party_attack_effect(effect) and String(effect.get("damage_type", "")) != "마법"


func _is_party_magic_attack_effect(effect: Dictionary) -> bool:
	return _is_party_attack_effect(effect) and String(effect.get("damage_type", "")) == "마법"


func _is_party_attack_effect(effect: Dictionary) -> bool:
	return not effect.is_empty() and String(effect.get("kind", "attack")) == "attack" and int(effect.get("source_party_index", -1)) >= 0


func _is_enemy_attack_effect(effect: Dictionary) -> bool:
	return not effect.is_empty() and String(effect.get("kind", "attack")) == "attack" and int(effect.get("source_enemy_index", -1)) >= 0


func _party_attack_pose_active(progress: float) -> bool:
	return progress >= PARTY_MELEE_STRIKE_START and progress < PARTY_MELEE_STRIKE_END


func _enemy_attack_pose_active(progress: float) -> bool:
	return progress >= ENEMY_ATTACK_POSE_START and progress < ENEMY_ATTACK_POSE_END


func _party_magic_cast_pose_active(progress: float) -> bool:
	return progress >= PARTY_MAGIC_CAST_START and progress < PARTY_MAGIC_CAST_END


func _party_attack_effect_for(party_index: int) -> Dictionary:
	for effect: Dictionary in effects:
		if String(effect.get("kind", "attack")) == "attack" and int(effect.get("source_party_index", -1)) == party_index:
			return effect
	return {}


func _party_hit_effect_for(party_index: int) -> Dictionary:
	for effect: Dictionary in effects:
		if String(effect.get("kind", "attack")) == "attack" and int(effect.get("target_party_index", -1)) == party_index:
			return effect
	return {}


func _enemy_hit_effect_for(enemy_index: int) -> Dictionary:
	for effect: Dictionary in effects:
		if String(effect.get("kind", "attack")) == "attack" and int(effect.get("target_enemy_index", -1)) == enemy_index:
			return effect
	return {}


func _enemy_attack_effect_for(enemy_index: int) -> Dictionary:
	for effect: Dictionary in effects:
		if String(effect.get("kind", "attack")) == "attack" and int(effect.get("source_enemy_index", -1)) == enemy_index:
			return effect
	return {}


func _party_death_effect_for(party_index: int) -> Dictionary:
	for effect: Dictionary in effects:
		if String(effect.get("kind", "")) == "death" and int(effect.get("target_party_index", -1)) == party_index:
			return effect
	return {}


func _draw_cover_texture(texture: Texture2D, rect: Rect2) -> void:
	var texture_size := Vector2(texture.get_width(), texture.get_height())
	var scale: float = max(rect.size.x / texture_size.x, rect.size.y / texture_size.y)
	var draw_size := texture_size * scale
	var draw_pos := rect.position + (rect.size - draw_size) * 0.5
	draw_texture_rect(texture, Rect2(draw_pos, draw_size), false)


func _draw_sprite_region_at_feet(texture: Texture2D, source: Rect2, foot: Vector2, sprite_height: float, flip_h: bool = false, flash_alpha: float = 0.0, modulate: Color = Color(1, 1, 1, 1)) -> void:
	var sprite_width: float = sprite_height * source.size.x / max(source.size.y, 1.0)
	var dest := Rect2(foot - Vector2(sprite_width * 0.5, sprite_height), Vector2(sprite_width, sprite_height))
	if flip_h:
		draw_set_transform(Vector2(dest.position.x + dest.size.x, dest.position.y), 0.0, Vector2(-1.0, 1.0))
		var local_dest := Rect2(Vector2.ZERO, dest.size)
		draw_texture_rect_region(texture, local_dest, source, modulate)
		if flash_alpha > 0.0:
			draw_texture_rect_region(texture, local_dest, source, Color(2.4, 2.4, 2.4, flash_alpha))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	else:
		draw_texture_rect_region(texture, dest, source, modulate)
		if flash_alpha > 0.0:
			draw_texture_rect_region(texture, dest, source, Color(2.4, 2.4, 2.4, flash_alpha))


func _draw_enemy_hit_burst(foot: Vector2, sprite_height: float, alpha: float) -> void:
	if alpha <= 0.0:
		return
	var center := foot + Vector2(0.0, -sprite_height * 0.55)
	var white := Color("#ffffff", alpha * 0.92)
	var red := Color("#ff6b72", alpha * 0.55)
	draw_line(center + Vector2(-26, -15), center + Vector2(25, 16), white, 4.0, true)
	draw_line(center + Vector2(-18, 20), center + Vector2(22, -18), red, 3.0, true)
	draw_arc(center, 18.0 + (1.0 - alpha / max(ENEMY_HIT_FLASH_ALPHA, 0.01)) * 10.0, -0.4, PI + 0.4, 18, Color("#ffffff", alpha * 0.55), 2.0, true)


func _draw_effects(font: Font) -> void:
	for effect: Dictionary in effects:
		var kind := String(effect.get("kind", "attack"))
		match kind:
			"support":
				_draw_support_effect(effect, font)
			"death":
				if int(effect.get("target_enemy_index", -1)) >= 0:
					_draw_enemy_death_effect(effect)
			_:
				_draw_attack_effect(effect, font)


func _draw_enemy_death_effect(effect: Dictionary) -> void:
	var texture_value: Variant = effect.get("texture", null)
	if not texture_value is Texture2D:
		return
	var texture: Texture2D = texture_value
	var duration: float = max(float(effect.get("duration", ENEMY_DEATH_ANIMATION_DURATION)), 0.01)
	var progress: float = clampf(float(effect.get("age", 0.0)) / duration, 0.0, 1.0)
	var eased := _smooth_step(progress)
	var source := Rect2(0, 0, texture.get_width(), texture.get_height())
	var foot: Vector2 = effect.get("to", Vector2.ZERO)
	var sprite_height := float(effect.get("sprite_height", 150.0)) * lerpf(1.0, 0.86, eased)
	var draw_foot := foot + Vector2(0.0, 18.0 * eased)
	_draw_sprite_region_at_feet(texture, source, draw_foot, sprite_height, false, 0.0, Color(1.0, 1.0, 1.0, 1.0 - eased))


func _draw_attack_effect(effect: Dictionary, font: Font) -> void:
	var duration: float = max(float(effect.get("duration", 0.45)), 0.01)
	var progress: float = clampf(float(effect.get("age", 0.0)) / duration, 0.0, 1.0)
	var text_progress := progress
	var show_damage_text := true
	if _is_party_melee_attack_effect(effect):
		if progress < PARTY_MELEE_STRIKE_START:
			return
		progress = clampf((progress - PARTY_MELEE_STRIKE_START) / max(1.0 - PARTY_MELEE_STRIKE_START, 0.01), 0.0, 1.0)
		text_progress = progress
	elif _is_party_magic_attack_effect(effect):
		if progress < PARTY_MAGIC_PROJECTILE_START:
			return
		progress = clampf((progress - PARTY_MAGIC_PROJECTILE_START) / max(1.0 - PARTY_MAGIC_PROJECTILE_START, 0.01), 0.0, 1.0)
		show_damage_text = progress >= 0.68
		text_progress = clampf((progress - 0.68) / 0.32, 0.0, 1.0)
	var from: Vector2 = effect.get("from", Vector2.ZERO)
	var to: Vector2 = effect.get("to", Vector2.ZERO)
	var damage := int(effect.get("damage", 0))
	var damage_type := String(effect.get("damage_type", "고정"))
	var relation := String(effect.get("relation", "normal"))
	var color := _damage_type_color(damage_type)

	var hit_point := to + Vector2(0, -74)
	if damage_type == "마법":
		var projectile_start := from + Vector2(0, -80)
		if _is_party_magic_attack_effect(effect):
			var magic_side := _effect_side_toward_target(from, to)
			projectile_start += Vector2(magic_side * PARTY_MAGIC_RELEASE_DISTANCE, -4.0)
		var projectile_position := projectile_start.lerp(hit_point, min(progress * 1.45, 1.0))
		draw_line(projectile_start, projectile_position, Color(color, 0.22), 3.0, true)
		var projectile_amount: float = min(progress * 1.45, 1.0)
		for trail_index: int in range(1, 4):
			var trail_amount: float = max(projectile_amount - 0.07 * float(trail_index), 0.0)
			if trail_amount <= 0.0:
				continue
			var trail_position := projectile_start.lerp(hit_point, trail_amount)
			draw_circle(trail_position, max(1.5, 4.0 - float(trail_index)), Color(color, 0.18 * (4.0 - float(trail_index))))
		draw_circle(projectile_position, 5.0 + sin(progress * PI) * 2.0, color)
		if progress > 0.48:
			var burst: float = (progress - 0.48) / 0.52
			draw_arc(hit_point, 18.0 + burst * 20.0, 0.0, TAU, 28, Color(color, 1.0 - burst), 3.0, true)
	else:
		var slash_alpha: float = 1.0 - progress
		var slash_offset: float = 34.0 * sin(progress * PI)
		draw_line(hit_point + Vector2(-42, -24 + slash_offset), hit_point + Vector2(42, 26 - slash_offset), Color(color, slash_alpha), 7.0, true)
		draw_line(hit_point + Vector2(-28, 28 - slash_offset), hit_point + Vector2(48, -18 + slash_offset), Color("#ffffff", slash_alpha * 0.85), 3.0, true)
		if damage_type == "고정":
			draw_arc(hit_point, 28.0 + progress * 18.0, -0.6, PI + 0.6, 24, Color(color, slash_alpha), 4.0, true)

	if show_damage_text:
		var text_position := hit_point + Vector2(-42, -22 - text_progress * 30.0)
		var text_color := _damage_type_color(damage_type) if damage_type == "고정" else _damage_relation_text_color(relation)
		text_color.a = 1.0 - text_progress * 0.35
		draw_string(font, text_position + Vector2(2, 2), str(damage), HORIZONTAL_ALIGNMENT_CENTER, 84, 27, Color("#02050a", 0.78))
		draw_string(font, text_position, str(damage), HORIZONTAL_ALIGNMENT_CENTER, 84, 27, text_color)


func _draw_support_effect(effect: Dictionary, font: Font) -> void:
	var duration: float = max(float(effect.get("duration", 0.5)), 0.01)
	var progress: float = clampf(float(effect.get("age", 0.0)) / duration, 0.0, 1.0)
	var at: Vector2 = effect.get("to", Vector2.ZERO) + Vector2(0, -78)
	var label := String(effect.get("label", ""))
	var color := Color("#70d884") if label == "회복" else Color("#8eb6ff")
	draw_arc(at, 26.0 + progress * 22.0, 0.0, TAU, 28, Color(color, 1.0 - progress), 4.0, true)
	draw_circle(at, 10.0 + sin(progress * PI) * 4.0, Color(color, 0.55))
	if not label.is_empty():
		draw_string(font, at + Vector2(-42, -24 - progress * 20.0), label, HORIZONTAL_ALIGNMENT_CENTER, 84, 18, Color("#ffffff", 1.0 - progress * 0.35))


func _draw_enemy_intent(enemy_index: int, enemy: Dictionary, center: Vector2, font: Font) -> void:
	var intent := _enemy_intent_for_index(enemy_index, enemy)
	var value := int(intent.get("value", 0))
	var kind := String(intent.get("kind", "attack"))
	match kind:
		"guard":
			_draw_guard_intent_icon(center, value, font)
		"charge":
			_draw_charge_intent_icon(center, value, font)
		_:
			_draw_attack_intent_icon(center, value, font)


func _draw_attack_intent_icon(center: Vector2, damage: int, font: Font) -> void:
	var shadow := Vector2(2, 2)
	var blade_start := center + Vector2(-13, 14)
	var blade_end := center + Vector2(15, -17)
	var guard_a := center + Vector2(-15, 1)
	var guard_b := center + Vector2(0, 16)
	var handle_a := center + Vector2(-20, 20)
	var handle_b := center + Vector2(-11, 11)

	draw_line(blade_start + shadow, blade_end + shadow, Color(0, 0, 0, 0.38), 9.0, true)
	draw_line(guard_a + shadow, guard_b + shadow, Color(0, 0, 0, 0.38), 7.0, true)
	draw_line(handle_a + shadow, handle_b + shadow, Color(0, 0, 0, 0.38), 8.0, true)
	draw_line(blade_start, blade_end, Color("#f0524f"), 7.0, true)
	draw_line(blade_start + Vector2(3, -3), blade_end + Vector2(0, 0), Color("#ffb0a5"), 2.0, true)
	draw_line(guard_a, guard_b, Color("#f5cf76"), 5.0, true)
	draw_line(handle_a, handle_b, Color("#6b3d36"), 5.0, true)
	_draw_intent_value(font, center + Vector2(-24, 31), str(damage), 48)


func _draw_guard_intent_icon(center: Vector2, shield: int, font: Font) -> void:
	var points := PackedVector2Array([
		center + Vector2(0, -20),
		center + Vector2(18, -11),
		center + Vector2(14, 10),
		center + Vector2(0, 22),
		center + Vector2(-14, 10),
		center + Vector2(-18, -11)
	])
	var shadow := PackedVector2Array()
	for point: Vector2 in points:
		shadow.append(point + Vector2(2, 2))
	draw_colored_polygon(shadow, Color(0, 0, 0, 0.34))
	draw_colored_polygon(points, Color("#5aa6ff"))
	draw_polyline(PackedVector2Array([points[0], points[1], points[2], points[3], points[4], points[5], points[0]]), Color("#dff0ff"), 3.0, true)
	_draw_intent_value(font, center + Vector2(-24, 36), str(shield), 48)


func _draw_charge_intent_icon(center: Vector2, bonus: int, font: Font) -> void:
	draw_line(center + Vector2(0, 16), center + Vector2(0, -18), Color("#ffdf7a"), 6.0, true)
	draw_line(center + Vector2(0, -18), center + Vector2(-13, -4), Color("#ffdf7a"), 6.0, true)
	draw_line(center + Vector2(0, -18), center + Vector2(13, -4), Color("#ffdf7a"), 6.0, true)
	draw_line(center + Vector2(0, 16), center + Vector2(0, -18), Color("#8a6f20"), 2.0, true)
	_draw_intent_value(font, center + Vector2(-28, 36), "+" + str(bonus) + "%", 56)


func _draw_intent_value(font: Font, position: Vector2, text: String, width: float) -> void:
	draw_string(font, position + Vector2(2, 2), text, HORIZONTAL_ALIGNMENT_CENTER, width, 16, Color(0, 0, 0, 0.58))
	draw_string(font, position, text, HORIZONTAL_ALIGNMENT_CENTER, width, 16, Color("#fff8ea"))


func _draw_actor_portrait(actor: Dictionary, rect: Rect2, font: Font) -> void:
	draw_style_box(_style(Color("#f4ead5"), Color("#d6c49d"), 3, 18), rect)
	var texture_value: Variant = actor.get("texture", null)
	if texture_value is Texture2D:
		var texture: Texture2D = texture_value
		var source := Rect2(0, 0, texture.get_width(), texture.get_height())
		var region_value: Variant = actor.get("region", source)
		if typeof(region_value) == TYPE_RECT2:
			source = region_value
		var face_size := source.size.x * 0.62
		var face_source := Rect2(
			source.position + Vector2(source.size.x * 0.10, source.size.y * 0.00),
			Vector2(face_size, face_size)
		)
		var draw_rect := rect.grow(-7)
		var scale: float = max(draw_rect.size.x / face_source.size.x, draw_rect.size.y / face_source.size.y)
		var draw_size := face_source.size * scale
		var draw_pos := draw_rect.position + (draw_rect.size - draw_size) * 0.5
		draw_texture_rect_region(texture, Rect2(draw_pos, draw_size), face_source)
		draw_style_box(_style(Color(1, 1, 1, 0), Color("#d6c49d"), 3, 18), rect)
	else:
		draw_string(font, rect.position + Vector2(0, rect.size.y * 0.62), String(actor.get("name", "?")).substr(0, 1), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 42, Color("#17253a"))


func _draw_separator_line(origin: Vector2, width: float) -> void:
	draw_line(origin, origin + Vector2(width, 0), Color("#d6c49d"), 1.2, true)


func _draw_soft_bar(rect: Rect2, ratio: float, color: Color) -> void:
	draw_style_box(_style(Color("#e4dcc8"), Color("#c8b88f"), 0, 4), rect)
	draw_style_box(_style(color, color, 0, 4), Rect2(rect.position, Vector2(rect.size.x * clampf(ratio, 0.0, 1.0), rect.size.y)))


func _skill_cooldown_key(skill: Dictionary) -> String:
	var skill_id := String(skill.get("id", ""))
	if skill_id != "":
		return skill_id
	return String(skill.get("name", "skill"))


func _skill_cooldown_remaining(actor: Dictionary, skill: Dictionary) -> int:
	var cooldowns: Dictionary = actor.get("skill_cooldowns", {})
	return max(0, int(cooldowns.get(_skill_cooldown_key(skill), 0)))


func _skill_is_ready(actor: Dictionary, skill: Dictionary) -> bool:
	return _skill_cooldown_remaining(actor, skill) <= 0


func _set_skill_cooldown(actor_index_to_set: int, skill: Dictionary) -> void:
	if actor_index_to_set < 0 or actor_index_to_set >= party.size():
		return
	var cooldown := StudentDatabase.skill_cooldown(skill)
	if cooldown <= 0:
		return
	var actor: Dictionary = party[actor_index_to_set]
	cooldown = maxi(1, cooldown - int(actor.get("cooldown_reduction", 0)))
	var cooldowns: Dictionary = actor.get("skill_cooldowns", {}).duplicate(true)
	cooldowns[_skill_cooldown_key(skill)] = cooldown
	actor["skill_cooldowns"] = cooldowns
	party[actor_index_to_set] = actor


func _reduce_actor_cooldowns(actor_index_to_reduce: int, amount: int = 1, exclude_key: String = "") -> int:
	if actor_index_to_reduce < 0 or actor_index_to_reduce >= party.size() or amount <= 0:
		return 0
	var actor: Dictionary = party[actor_index_to_reduce]
	var cooldowns: Dictionary = actor.get("skill_cooldowns", {}).duplicate(true)
	var changed := 0
	for key: Variant in cooldowns.keys():
		var cooldown_key := String(key)
		if cooldown_key == exclude_key:
			continue
		var before: int = max(0, int(cooldowns[key]))
		if before <= 0:
			continue
		var after: int = max(0, before - amount)
		cooldowns[key] = after
		changed += before - after
	actor["skill_cooldowns"] = cooldowns
	party[actor_index_to_reduce] = actor
	return changed


func _tick_party_cooldowns() -> void:
	for index: int in range(party.size()):
		_reduce_actor_cooldowns(index, 1)


func _initialize_planned_actions() -> void:
	_close_action_menu()
	planned_actions.clear()
	planned_order.clear()
	for index: int in range(party.size()):
		if int(party[index].get("hp", 0)) > 0:
			planned_actions[index] = _empty_plan_for_actor(index)
	actor_index = _next_alive_party_index(0)
	if actor_index >= 0:
		_load_selected_actor_plan()


func _empty_plan_for_actor(index: int) -> Dictionary:
	return {"action": "", "skill_index": -1, "target_kind": "", "target_index": -1}


func _plan_for_actor(index: int) -> Dictionary:
	if not planned_actions.has(index):
		planned_actions[index] = _empty_plan_for_actor(index)
	return planned_actions[index]


func _select_actor(index: int) -> void:
	if index < 0 or index >= party.size():
		return
	if int(party[index].get("hp", 0)) <= 0:
		return
	actor_index = index
	_load_selected_actor_plan()


func _load_selected_actor_plan() -> void:
	if actor_index < 0 or actor_index >= party.size():
		return
	var plan := _plan_for_actor(actor_index)
	selected_action = String(plan.get("action", ""))
	var actor: Dictionary = party[actor_index]
	var skills: Array[Dictionary] = actor.get("skills", [])
	var skill_index := int(plan.get("skill_index", -1))
	if selected_action == "wait":
		selected_skill_index = -1
	elif selected_action == "skill" and skill_index >= 0 and skill_index < min(skills.size(), 4):
		selected_skill_index = skill_index
	else:
		selected_action = ""
		selected_skill_index = -1


func _mark_actor_in_order(index: int) -> void:
	if index < 0 or index >= party.size():
		return
	if planned_order.has(index):
		return
	planned_order.append(index)


func _set_planned_skill(skill_index: int) -> void:
	if actor_index < 0 or actor_index >= party.size():
		return
	var skill := _skill_for_actor(actor_index, skill_index)
	if skill.is_empty() or not _skill_is_ready(party[actor_index], skill):
		return
	if _is_support_skill(skill):
		_set_planned_skill_target(actor_index, skill_index, "party", actor_index)
	else:
		var current_plan := _plan_for_actor(actor_index)
		var target_index := int(current_plan.get("target_index", _first_alive_enemy_index()))
		if not _is_enemy_alive(target_index):
			target_index = _first_alive_enemy_index()
		_set_planned_skill_target(actor_index, skill_index, "enemy", target_index)


func _set_planned_skill_target(planning_actor_index: int, skill_index: int, target_kind: String, target_index: int) -> bool:
	if planning_actor_index < 0 or planning_actor_index >= party.size():
		return false
	if int(party[planning_actor_index].get("hp", 0)) <= 0:
		return false
	var skill := _skill_for_actor(planning_actor_index, skill_index)
	if skill.is_empty() or not _skill_is_ready(party[planning_actor_index], skill):
		return false
	if _is_support_skill(skill):
		if target_kind != "party" or not _is_party_alive(target_index):
			return false
	else:
		if target_kind != "enemy" or not _is_enemy_alive(target_index):
			return false

	_select_actor(planning_actor_index)
	selected_action = "skill"
	selected_skill_index = skill_index
	planned_actions[planning_actor_index] = {
		"action": "skill",
		"skill_index": skill_index,
		"target_kind": target_kind,
		"target_index": target_index
	}
	_mark_actor_in_order(planning_actor_index)
	_play_sfx("ui_select")
	return true


func _set_planned_wait(index: int) -> void:
	if index < 0 or index >= party.size():
		return
	selected_action = "wait"
	selected_skill_index = -1
	planned_actions[index] = {
		"action": "wait",
		"skill_index": -1,
		"target_kind": "",
		"target_index": -1
	}
	_mark_actor_in_order(index)
	_play_sfx("ui_select")


func _planned_target_for_actor(index: int) -> int:
	if index < 0 or index >= party.size():
		return _first_alive_enemy_index()
	var plan := _plan_for_actor(index)
	var target_index := int(plan.get("target_index", _first_alive_enemy_index()))
	if not _is_enemy_alive(target_index):
		return _first_alive_enemy_index()
	return target_index


func _planned_party_target_for_actor(index: int) -> int:
	if index < 0 or index >= party.size():
		return _first_alive_party_index()
	var plan := _plan_for_actor(index)
	var target_index := int(plan.get("target_index", index))
	if not _is_party_alive(target_index):
		if _is_party_alive(index):
			return index
		return _first_alive_party_index()
	return target_index


func _planned_skill_for_actor(index: int) -> Dictionary:
	if index < 0 or index >= party.size():
		return {}
	var plan := _plan_for_actor(index)
	if String(plan.get("action", "")) != "skill":
		return {}
	var actor: Dictionary = party[index]
	var skills: Array[Dictionary] = actor.get("skills", [])
	var skill_index := int(plan.get("skill_index", 0))
	if skill_index < 0 or skill_index >= min(skills.size(), 4):
		return {}
	return skills[skill_index]


func _turn_party_order() -> PackedInt32Array:
	var order := PackedInt32Array()
	for index: int in planned_order:
		if int(index) >= 0 and int(index) < party.size() and int(party[index].get("hp", 0)) > 0 and not order.has(index):
			order.append(index)
	return order


func _all_living_party_planned() -> bool:
	return _first_unplanned_party_index() < 0


func _living_party_count() -> int:
	var count := 0
	for actor: Dictionary in party:
		if int(actor.get("hp", 0)) > 0:
			count += 1
	return count


func _first_unplanned_party_index() -> int:
	for index: int in range(party.size()):
		if int(party[index].get("hp", 0)) <= 0:
			continue
		if not _actor_has_turn_plan(index):
			return index
	return -1


func _unplanned_party_count() -> int:
	var count := 0
	for index: int in range(party.size()):
		if int(party[index].get("hp", 0)) <= 0:
			continue
		if not _actor_has_turn_plan(index):
			count += 1
	return count


func _actor_has_turn_plan(index: int) -> bool:
	if index < 0 or index >= party.size():
		return false
	var plan := _plan_for_actor(index)
	var action := String(plan.get("action", ""))
	if action == "wait":
		return true
	if action != "skill":
		return false
	return not _planned_skill_for_actor(index).is_empty()


func _battle_status_text() -> String:
	if battle_over:
		return "전투 종료"
	if action_locked:
		return "행동 처리 중"
	if _target_select_active():
		var skill := _skill_for_actor(target_select_actor_index, target_select_skill_index)
		if StudentDatabase.is_area_skill(skill):
			return "전체 대상"
		return "대상 선택"

	var living_count := _living_party_count()
	if living_count <= 0:
		return "전투 불능"
	var planned_count := living_count - _unplanned_party_count()
	if _all_living_party_planned():
		return "턴 준비 완료"
	if action_menu_open and action_menu_actor_index >= 0 and action_menu_actor_index < party.size():
		return String(party[action_menu_actor_index].get("name", "학생")) + " 행동 예약"
	return "행동 예약 " + str(planned_count) + "/" + str(living_count)


func _refresh_enemy_intents() -> void:
	enemy_intents.clear()
	for enemy_index: int in _alive_enemy_indices():
		var enemy: Dictionary = enemies[enemy_index]
		enemy_intents[enemy_index] = _enemy_intent(enemy)


func _enemy_intent_for_index(enemy_index: int, enemy: Dictionary) -> Dictionary:
	if enemy_intents.has(enemy_index):
		var cached: Dictionary = enemy_intents[enemy_index]
		return cached.duplicate(true)
	return _enemy_intent(enemy)


func _enemy_intent(enemy: Dictionary) -> Dictionary:
	var options := _enemy_intent_options(enemy)
	var best_intent: Dictionary = options[0]
	var best_score := -99999.0
	for option: Dictionary in options:
		var intent := _normalized_enemy_intent(enemy, option)
		var score := _score_enemy_intent(enemy, intent)
		if score > best_score:
			best_score = score
			best_intent = intent
	return best_intent


func _enemy_intent_options(enemy: Dictionary) -> Array[Dictionary]:
	var pattern_value: Variant = enemy.get("pattern", [])
	var options: Array[Dictionary] = []
	if typeof(pattern_value) == TYPE_ARRAY:
		for item: Variant in pattern_value:
			if typeof(item) == TYPE_DICTIONARY:
				options.append((item as Dictionary).duplicate(true))
	if options.is_empty():
		options.append({"kind": "attack", "label": "공격", "damage_type": "물리", "multiplier": 1.0})
	return options


func _normalized_enemy_intent(enemy: Dictionary, raw_intent: Dictionary) -> Dictionary:
	var intent := raw_intent.duplicate(true)
	var kind := String(intent.get("kind", "attack"))
	if kind == "guard":
		intent["value"] = int(intent.get("shield", 6))
	elif kind == "charge":
		intent["value"] = int(intent.get("bonus", 50))
	else:
		var multiplier := float(intent.get("multiplier", 1.0))
		var damage: int = max(1, int(round(float(enemy.get("attack", 1)) * multiplier)))
		var bonus := int(enemy.get("next_attack_bonus_percent", 0))
		if bonus > 0:
			damage = max(1, int(ceil(float(damage) * (100.0 + float(bonus)) / 100.0)))
		var reduction := clampi(int(enemy.get("attack_reduction_percent", 0)), 0, 100)
		if reduction > 0:
			damage = max(0, int(ceil(float(damage) * (100.0 - float(reduction)) / 100.0)))
		intent["value"] = damage
	return intent


func _score_enemy_intent(enemy: Dictionary, intent: Dictionary) -> float:
	var kind := String(intent.get("kind", "attack"))
	var enemy_hp_ratio := _enemy_hp_ratio(enemy)
	var shield := int(enemy.get("shield", 0))
	var last_kind := String(enemy.get("last_intent_kind", ""))
	var charged := int(enemy.get("next_attack_bonus_percent", 0)) > 0
	var score := 0.0

	match kind:
		"guard":
			score = 18.0
			if enemy_hp_ratio <= 0.35:
				score += 34.0
			elif enemy_hp_ratio <= 0.60:
				score += 16.0
			if shield <= 0:
				score += 10.0
			else:
				score -= float(shield) * 3.0
			if charged:
				score -= 28.0
			if last_kind == "guard":
				score -= 36.0
		"charge":
			score = 16.0
			if charged:
				score -= 70.0
			if enemy_hp_ratio <= 0.35:
				score -= 24.0
			if last_kind == "charge":
				score -= 32.0
			if _alive_party_count() >= 2:
				score += 6.0
			if _best_enemy_attack_damage(enemy) >= _lowest_party_effective_hp():
				score -= 22.0
		_:
			var damage := int(intent.get("value", enemy.get("attack", 1)))
			score = 22.0 + float(damage) * 0.9
			if charged:
				score += 22.0
			if _can_enemy_kill_party_member(damage):
				score += 45.0
			if enemy_hp_ratio <= 0.35:
				score += 10.0
			if last_kind == "attack":
				score -= 3.0

	return score


func _enemy_hp_ratio(enemy: Dictionary) -> float:
	return float(enemy.get("hp", 0)) / float(max(int(enemy.get("max_hp", 1)), 1))


func _alive_party_count() -> int:
	var count := 0
	for actor: Dictionary in party:
		if int(actor.get("hp", 0)) > 0:
			count += 1
	return count


func _lowest_party_effective_hp() -> int:
	var best := 999999
	for actor: Dictionary in party:
		if int(actor.get("hp", 0)) <= 0:
			continue
		var effective_hp := int(actor.get("hp", 0)) + int(actor.get("shield", 0))
		best = min(best, effective_hp)
	return 0 if best == 999999 else best


func _can_enemy_kill_party_member(damage: int) -> bool:
	for actor: Dictionary in party:
		if int(actor.get("hp", 0)) <= 0:
			continue
		var effective_hp := int(actor.get("hp", 0)) + int(actor.get("shield", 0))
		if effective_hp <= damage:
			return true
	return false


func _best_enemy_attack_damage(enemy: Dictionary) -> int:
	var best := 0
	for option: Dictionary in _enemy_intent_options(enemy):
		if String(option.get("kind", "attack")) == "attack":
			var intent := _normalized_enemy_intent(enemy, option)
			best = max(best, int(intent.get("value", 0)))
	return best


func _commit_planned_turn() -> void:
	if action_locked or battle_over:
		return
	if not _all_living_party_planned():
		var waiting_actor := _first_unplanned_party_index()
		if waiting_actor >= 0:
			_open_action_menu(waiting_actor)
		queue_redraw()
		return
	if _turn_party_order().is_empty():
		return
	action_locked = true
	_close_action_menu()
	_reset_skill_press()
	_reset_target_select()
	_reset_unit_press()
	_close_skill_info()
	_close_unit_info()
	_tick_party_cooldowns()
	await _player_turn_sequence()
	if not active:
		action_locked = false
		return
	if _check_victory():
		_finish_battle(true)
		action_locked = false
		return
	_clear_enemy_shields()
	await _enemy_turn_sequence()
	if battle_over:
		action_locked = false
		return
	_initialize_planned_actions()
	action_locked = false
	queue_redraw()


func _player_turn_sequence() -> void:
	var order := _turn_party_order()
	for current_actor_index: int in order:
		if not active or battle_over:
			return
		if current_actor_index < 0 or current_actor_index >= party.size():
			continue
		if int(party[current_actor_index].get("hp", 0)) <= 0:
			continue
		if _first_alive_enemy_index() < 0:
			return

		actor_index = current_actor_index
		_load_selected_actor_plan()
		var plan := _plan_for_actor(current_actor_index)
		var planned_action := String(plan.get("action", ""))
		if planned_action == "":
			continue
		if planned_action == "wait":
			_apply_wait_action(current_actor_index)
		else:
			_apply_planned_skill(current_actor_index, plan)
		queue_redraw()
		await get_tree().create_timer(PLAYER_ACTION_PAUSE).timeout
		if _check_victory():
			return


func _apply_wait_action(user_index: int) -> void:
	if user_index < 0 or user_index >= party.size():
		return
	var reduced := _reduce_actor_cooldowns(user_index, WAIT_COOLDOWN_REDUCTION)
	var label := "쿨타임 -" + str(reduced) if reduced > 0 else "대기"
	_spawn_support_effect(_party_position(user_index, party.size()), label)
	_play_sfx("support")


func _apply_planned_skill(user_index: int, plan: Dictionary) -> void:
	if user_index < 0 or user_index >= party.size():
		return
	var actor: Dictionary = party[user_index]
	var skills: Array[Dictionary] = actor.get("skills", [])
	var skill_index := int(plan.get("skill_index", 0))
	if skill_index < 0 or skill_index >= min(skills.size(), 4):
		_apply_wait_action(user_index)
		return
	var skill: Dictionary = skills[skill_index]
	if not _skill_is_ready(actor, skill):
		_apply_wait_action(user_index)
		return

	_set_skill_cooldown(user_index, skill)

	if _is_support_skill(skill):
		_apply_support_skill(user_index, skill, int(plan.get("target_index", user_index)))
	else:
		_apply_attack_skill(user_index, skill, int(plan.get("target_index", -1)))


func _apply_attack_skill(user_index: int, skill: Dictionary, target_index: int = -1) -> void:
	if StudentDatabase.is_area_skill(skill):
		_apply_area_attack_skill(user_index, skill)
		return

	if not _is_enemy_alive(target_index):
		target_index = _first_alive_enemy_index()
	if target_index < 0:
		return

	var first_attack_flat_bonus := _consume_first_attack_bonus(user_index)
	var actor: Dictionary = party[user_index]
	var enemy: Dictionary = enemies[target_index]
	var alive_before := _alive_enemy_indices()
	var target_slot := _enemy_slot_for_index(target_index, alive_before)
	var from_position := _party_position(user_index, party.size())
	var target_position := _enemy_position(target_slot, max(alive_before.size(), 1))
	var damage_type := String(skill.get("damage_type", "고정"))
	var relation := StudentDatabase.damage_relation(skill, enemy)
	var damage_bonus := int(actor.get("damage_bonus_percent", 0))
	var passive_flat_damage := _passive_skill_flat_damage_bonus(actor, skill, enemy, first_attack_flat_bonus)
	var transient_flat_damage_per_hit := int(actor.get("flat_damage_per_hit_bonus", 0))
	var flat_damage_per_hit := transient_flat_damage_per_hit + int(actor.get("passive_flat_per_hit_bonus", 0))
	if int(actor.get("damage_bonus_percent", 0)) > 0 or transient_flat_damage_per_hit > 0:
		actor["damage_bonus_percent"] = 0
		actor["flat_damage_per_hit_bonus"] = 0
		party[user_index] = actor
	var total_damage := _apply_skill_damage_bonus(StudentDatabase.calculate_skill_damage(actor, skill, enemy), damage_bonus) + passive_flat_damage
	var hit_damages := _split_skill_damage_into_hits(total_damage, StudentDatabase.skill_hit_count(skill), flat_damage_per_hit)
	var resolved_skill := _skill_with_passive_shield_break(actor, skill)
	var outcome := _apply_skill_hits_to_enemy(target_index, resolved_skill, hit_damages)
	if outcome.is_empty():
		return
	var damage := int(outcome["damage"])
	var blocked_damage := int(outcome["shield_blocked"])
	_apply_attacker_skill_utilities(user_index, skill)
	_apply_kill_skill_utilities(user_index, skill, bool(outcome["was_alive"]) and not _is_enemy_alive(target_index))

	_play_sfx(_attack_sfx_name(damage_type))
	_play_sfx_delayed("guard" if blocked_damage > 0 else "hit", _hit_sfx_delay(damage_type, user_index, -1))
	_spawn_attack_effect(from_position, target_position, damage, damage_type, relation, user_index, -1, target_index)
	if bool(outcome["was_alive"]) and not _is_enemy_alive(target_index):
		_spawn_enemy_death_effect(target_index, target_position)


func _apply_area_attack_skill(user_index: int, skill: Dictionary) -> void:
	if _first_alive_enemy_index() < 0:
		return

	var first_attack_flat_bonus := _consume_first_attack_bonus(user_index)
	var actor: Dictionary = party[user_index]
	var alive_before := _alive_enemy_indices()
	var from_position := _party_position(user_index, party.size())
	var damage_type := String(skill.get("damage_type", "고정"))
	var transient_damage_bonus := int(actor.get("damage_bonus_percent", 0))
	var transient_flat_damage_per_hit := int(actor.get("flat_damage_per_hit_bonus", 0))
	var flat_damage_per_hit := transient_flat_damage_per_hit + int(actor.get("passive_flat_per_hit_bonus", 0))
	if transient_damage_bonus > 0 or transient_flat_damage_per_hit > 0:
		actor["damage_bonus_percent"] = 0
		actor["flat_damage_per_hit_bonus"] = 0
		party[user_index] = actor
	var resolved_skill := _skill_with_passive_shield_break(actor, skill)

	var total_damage := 0
	var successful_targets := 0
	var shield_blocked_total := 0
	var killed_any_enemy := false
	for slot: int in range(alive_before.size()):
		var current_target_index: int = alive_before[slot]
		if not _is_enemy_alive(current_target_index):
			continue
		var enemy: Dictionary = enemies[current_target_index]
		var relation := StudentDatabase.damage_relation(skill, enemy)
		var passive_flat_damage := _passive_skill_flat_damage_bonus(actor, skill, enemy, first_attack_flat_bonus)
		var target_total_damage := _apply_skill_damage_bonus(StudentDatabase.calculate_skill_damage(actor, skill, enemy), transient_damage_bonus) + passive_flat_damage
		var hit_damages := _split_skill_damage_into_hits(target_total_damage, StudentDatabase.skill_hit_count(skill), flat_damage_per_hit)
		var outcome := _apply_skill_hits_to_enemy(current_target_index, resolved_skill, hit_damages)
		if outcome.is_empty():
			continue
		var damage := int(outcome["damage"])
		total_damage += damage
		successful_targets += 1
		shield_blocked_total += int(outcome["shield_blocked"])

		var target_position := _enemy_position(slot, max(alive_before.size(), 1))
		_spawn_attack_effect(from_position, target_position, damage, damage_type, relation, user_index, -1, current_target_index)
		if bool(outcome["was_alive"]) and not _is_enemy_alive(current_target_index):
			killed_any_enemy = true
			_spawn_enemy_death_effect(current_target_index, target_position)

	if successful_targets <= 0:
		return

	_play_sfx(_attack_sfx_name(damage_type))
	_play_sfx_delayed("guard" if shield_blocked_total > 0 else "hit", _hit_sfx_delay(damage_type, user_index, -1))
	_consume_heemin_team_damage_echo(user_index, skill)
	_apply_attacker_skill_utilities(user_index, skill)
	_apply_kill_skill_utilities(user_index, skill, killed_any_enemy)


func _apply_skill_damage_bonus(damage: int, bonus_percent: int) -> int:
	if bonus_percent <= 0:
		return damage
	return max(1, int(ceil(float(damage) * (100.0 + float(bonus_percent)) / 100.0)))


func _consume_first_attack_bonus(actor_index_to_consume: int) -> int:
	if actor_index_to_consume < 0 or actor_index_to_consume >= party.size():
		return 0
	var actor: Dictionary = party[actor_index_to_consume]
	if bool(actor.get("first_attack_bonus_used", false)):
		return 0
	var bonus := int(actor.get("first_attack_flat_damage_bonus", 0))
	if bonus <= 0:
		return 0
	actor["first_attack_bonus_used"] = true
	party[actor_index_to_consume] = actor
	return bonus


func _passive_skill_flat_damage_bonus(actor: Dictionary, skill: Dictionary, enemy: Dictionary, first_attack_bonus: int) -> int:
	var bonus := int(actor.get("flat_damage_bonus", 0)) + first_attack_bonus
	match String(skill.get("damage_type", "고정")):
		"물리":
			bonus += int(actor.get("physical_flat_damage_bonus", 0))
		"마법":
			bonus += int(actor.get("magic_flat_damage_bonus", 0))
		"고정":
			bonus += int(actor.get("fixed_flat_damage_bonus", 0))
	if StudentDatabase.is_area_skill(skill):
		bonus += int(actor.get("area_flat_damage_bonus", 0))
	else:
		bonus += int(actor.get("single_flat_damage_bonus", 0))
	if StudentDatabase.is_near_death(actor):
		bonus += int(actor.get("low_hp_flat_damage_bonus", 0))
	elif int(actor.get("hp", 0)) >= int(actor.get("max_hp", 1)):
		bonus += int(actor.get("full_hp_flat_damage_bonus", 0))
	if not enemy.is_empty() and StudentDatabase.is_near_death(enemy):
		bonus += int(actor.get("execute_flat_damage_bonus", 0))
	return bonus


func _skill_with_passive_shield_break(actor: Dictionary, skill: Dictionary) -> Dictionary:
	var bonus := int(actor.get("shield_break_bonus", 0))
	if bonus <= 0:
		return skill
	var resolved := skill.duplicate(true)
	resolved["break_shield"] = int(StudentDatabase.skill_utility(skill, "break_shield", 0)) + bonus
	return resolved


func _split_skill_damage_into_hits(total_damage: int, hit_count: int, flat_damage_per_hit: int = 0) -> PackedInt32Array:
	var safe_hit_count: int = maxi(hit_count, 1)
	var safe_total: int = maxi(total_damage, 0)
	var base_damage: int = safe_total / safe_hit_count
	var remainder: int = safe_total % safe_hit_count
	var result: PackedInt32Array = PackedInt32Array()
	for hit_index: int in range(safe_hit_count):
		result.append(base_damage + (1 if hit_index < remainder else 0) + max(flat_damage_per_hit, 0))
	return result


func _apply_skill_hits_to_enemy(enemy_index: int, skill: Dictionary, hit_damages: PackedInt32Array) -> Dictionary:
	if not _is_enemy_alive(enemy_index):
		return {}
	var result := {
		"damage": 0,
		"shield_broken": 0,
		"shield_blocked": 0,
		"was_alive": true
	}
	for hit_index: int in range(hit_damages.size()):
		if not _is_enemy_alive(enemy_index):
			break
		var hit_skill := skill
		if hit_index > 0:
			hit_skill = skill.duplicate(true)
			hit_skill["break_shield"] = 0
		var outcome := _apply_damage_to_enemy(enemy_index, hit_skill, hit_damages[hit_index])
		if outcome.is_empty():
			continue
		result["damage"] = int(result["damage"]) + int(outcome["damage"])
		result["shield_broken"] = int(result["shield_broken"]) + int(outcome["shield_broken"])
		result["shield_blocked"] = int(result["shield_blocked"]) + int(outcome["shield_blocked"])
	return result


func _apply_damage_to_enemy(enemy_index: int, skill: Dictionary, incoming_damage: int) -> Dictionary:
	if not _is_enemy_alive(enemy_index):
		return {}

	var enemy: Dictionary = enemies[enemy_index]
	var shield_broken := 0
	var shield_blocked := 0
	var damage: int = maxi(0, incoming_damage)
	var shield := int(enemy.get("shield", 0))
	var shield_break := int(StudentDatabase.skill_utility(skill, "break_shield", 0))
	if shield_break > 0 and shield > 0:
		shield_broken = min(shield, shield_break)
		shield -= shield_broken
		enemy["shield"] = shield

	if shield > 0 and not bool(StudentDatabase.skill_utility(skill, "pierce_shield", false)):
		shield_blocked = min(shield, damage)
		damage -= shield_blocked
		enemy["shield"] = shield - shield_blocked

	var was_alive := int(enemy.get("hp", 0)) > 0
	enemy["hp"] = max(0, int(enemy["hp"]) - damage)
	enemies[enemy_index] = enemy
	return {
		"damage": damage,
		"shield_broken": shield_broken,
		"shield_blocked": shield_blocked,
		"was_alive": was_alive
	}


func _apply_attacker_skill_utilities(user_index: int, skill: Dictionary) -> void:
	if user_index < 0 or user_index >= party.size():
		return
	var actor: Dictionary = party[user_index]
	var self_shield := int(StudentDatabase.skill_utility(skill, "self_shield", 0))
	if self_shield > 0:
		actor["shield"] = int(actor.get("shield", 0)) + self_shield
		party[user_index] = actor

	var cooldown_reduction := int(StudentDatabase.skill_utility(
		skill,
		"cooldown_reduction_on_hit",
		StudentDatabase.skill_utility(skill, "restore_mp_on_hit", 0)
	))
	if cooldown_reduction > 0:
		_reduce_actor_cooldowns(user_index, cooldown_reduction, _skill_cooldown_key(skill))


func _apply_kill_skill_utilities(user_index: int, skill: Dictionary, killed_enemy: bool) -> void:
	if not killed_enemy or user_index < 0 or user_index >= party.size():
		return
	var actor: Dictionary = party[user_index]
	var messages := PackedStringArray()
	var heal := int(actor.get("heal_on_kill", 0))
	if heal > 0:
		var before_hp := int(actor.get("hp", 0))
		actor["hp"] = mini(int(actor.get("max_hp", 1)), before_hp + heal)
		if int(actor["hp"]) > before_hp:
			messages.append("HP +" + str(int(actor["hp"]) - before_hp))
	var shield := int(actor.get("shield_on_kill", 0))
	if shield > 0:
		actor["shield"] = int(actor.get("shield", 0)) + shield
		messages.append("보호막 +" + str(shield))
	if bool(StudentDatabase.skill_utility(skill, "reset_cooldown_on_kill", false)):
		var cooldowns: Dictionary = actor.get("skill_cooldowns", {}).duplicate(true)
		cooldowns[_skill_cooldown_key(skill)] = 0
		actor["skill_cooldowns"] = cooldowns
		messages.append("쿨 초기화")
	party[user_index] = actor
	if not messages.is_empty():
		_spawn_support_effect(_party_position(user_index, party.size()), "처치 · " + " · ".join(messages))



func _apply_support_skill(user_index: int, skill: Dictionary, target_index: int = -1) -> void:
	if not _is_party_alive(target_index):
		target_index = user_index
	if not _is_party_alive(target_index):
		return
	var target: Dictionary = party[target_index]
	_play_sfx("support")
	match String(skill.get("effect_type", "shield")):
		"heal":
			var heal := int(skill.get("heal", 14))
			target["hp"] = min(int(target["max_hp"]), int(target["hp"]) + heal)
			party[target_index] = target
			_spawn_support_effect(_party_position(target_index, party.size()), "회복")
		"mp_restore", "cooldown_reduction":
			var restore := int(skill.get("cooldown_reduction", skill.get("restore_mp", 0)))
			var exclude_key := _skill_cooldown_key(skill) if target_index == user_index else ""
			var reduced := _reduce_actor_cooldowns(target_index, restore, exclude_key)
			_spawn_support_effect(_party_position(target_index, party.size()), "쿨타임 -" + str(reduced))
		"damage_reduction":
			var reduction := int(skill.get("damage_reduction_percent", 0))
			target["damage_reduction_percent"] = max(int(target.get("damage_reduction_percent", 0)), reduction)
			party[target_index] = target
			_spawn_support_effect(_party_position(target_index, party.size()), "피해 -" + str(reduction) + "%")
		"party_damage_reduction":
			var reduction := int(skill.get("damage_reduction_percent", 0))
			for party_index: int in range(party.size()):
				if not _is_party_alive(party_index):
					continue
				var ally: Dictionary = party[party_index]
				ally["damage_reduction_percent"] = max(int(ally.get("damage_reduction_percent", 0)), reduction)
				party[party_index] = ally
			_spawn_support_effect(_party_position(user_index, party.size()), "아군 피해 -" + str(reduction) + "%")
		"enemy_attack_reduction":
			var reduction := clampi(int(skill.get("enemy_attack_reduction_percent", 0)), 0, 100)
			for enemy_index: int in _alive_enemy_indices():
				var enemy: Dictionary = enemies[enemy_index]
				enemy["attack_reduction_percent"] = max(int(enemy.get("attack_reduction_percent", 0)), reduction)
				enemies[enemy_index] = enemy
			_refresh_enemy_intents()
			_spawn_support_effect(_party_position(user_index, party.size()), "적 공격 -" + str(reduction) + "%")
		"damage_bonus":
			var bonus := int(skill.get("damage_bonus_percent", 0))
			target["damage_bonus_percent"] = max(int(target.get("damage_bonus_percent", 0)), bonus)
			party[target_index] = target
			_spawn_support_effect(_party_position(target_index, party.size()), "피해 +" + str(bonus) + "%")
		"per_hit_damage_bonus":
			var bonus := int(skill.get("flat_damage_per_hit", 0))
			target["flat_damage_per_hit_bonus"] = max(int(target.get("flat_damage_per_hit_bonus", 0)), bonus)
			party[target_index] = target
			_spawn_support_effect(_party_position(target_index, party.size()), "타격마다 +" + str(bonus))
		_:
			var shield := int(skill.get("shield", 6))
			target["shield"] = int(target.get("shield", 0)) + shield
			party[target_index] = target
			_spawn_support_effect(_party_position(target_index, party.size()), "방어 +" + str(shield))


func _enemy_turn_sequence() -> void:
	var alive_enemies := _alive_enemy_indices()
	for enemy_slot: int in range(alive_enemies.size()):
		var enemy_index: int = alive_enemies[enemy_slot]
		var enemy: Dictionary = enemies[enemy_index]
		var intent := _enemy_intent_for_index(enemy_index, enemy)
		var kind := String(intent.get("kind", "attack"))
		if kind == "guard":
			var guard_value := int(intent.get("value", 6))
			enemy["shield"] = int(enemy.get("shield", 0)) + guard_value
			enemy["turn_index"] = int(enemy.get("turn_index", 0)) + 1
			enemy["last_intent_kind"] = kind
			enemies[enemy_index] = enemy
			_spawn_support_effect(_enemy_position(enemy_slot, alive_enemies.size()), "방어 +" + str(guard_value))
			_play_sfx("guard")
		elif kind == "charge":
			var bonus := int(intent.get("value", 50))
			enemy["next_attack_bonus_percent"] = int(enemy.get("next_attack_bonus_percent", 0)) + bonus
			enemy["turn_index"] = int(enemy.get("turn_index", 0)) + 1
			enemy["last_intent_kind"] = kind
			enemies[enemy_index] = enemy
			_spawn_support_effect(_enemy_position(enemy_slot, alive_enemies.size()), "공격 +" + str(bonus) + "%")
			_play_sfx("support")
		else:
			var damage := int(intent.get("value", enemy.get("attack", 1)))
			var target_index := _enemy_target_index_for_damage(damage)
			if target_index < 0:
				_finish_battle(false)
				return
			var target: Dictionary = party[target_index]
			var was_alive := int(target.get("hp", 0)) > 0
			if int(enemy.get("next_attack_bonus_percent", 0)) > 0:
				enemy["next_attack_bonus_percent"] = 0
			var shield := int(target.get("shield", 0))
			var blocked_damage := 0
			if shield > 0:
				blocked_damage = min(shield, damage)
				damage -= blocked_damage
				target["shield"] = shield - blocked_damage
			var reduction := clampi(int(target.get("damage_reduction_percent", 0)), 0, 90)
			if reduction > 0:
				damage = max(0, int(ceil(float(damage) * (100.0 - float(reduction)) / 100.0)))
			var flat_reduction := int(target.get("flat_damage_reduction", 0))
			if StudentDatabase.is_near_death(target):
				flat_reduction += int(target.get("low_hp_flat_damage_reduction", 0))
			damage = maxi(0, damage - flat_reduction)
			target["hp"] = max(0, int(target["hp"]) - damage)
			var hp_damage_taken := int(party[target_index].get("hp", 0)) - int(target["hp"])
			party[target_index] = target
			_record_heemin_team_damage_echo(hp_damage_taken)
			enemy["turn_index"] = int(enemy.get("turn_index", 0)) + 1
			enemy["last_intent_kind"] = kind
			enemies[enemy_index] = enemy
			var damage_type := String(intent.get("damage_type", "물리"))
			_play_sfx(_attack_sfx_name(damage_type))
			_play_sfx_delayed("guard" if blocked_damage > 0 else "hit", _hit_sfx_delay(damage_type, -1, enemy_index))
			_spawn_attack_effect(_enemy_position(enemy_slot, alive_enemies.size()), _party_position(target_index, party.size()), damage, damage_type, "normal", -1, target_index, -1, enemy_index)
			if was_alive and int(target["hp"]) <= 0:
				_spawn_death_effect(target_index)
		queue_redraw()
		await get_tree().create_timer(ENEMY_ACTION_PAUSE).timeout
		if _first_alive_party_index() < 0:
			_finish_battle(false)
			return
	_clear_turn_damage_reductions()
	_clear_enemy_attack_reductions()
	_clear_party_shields()
	_refresh_enemy_intents()


func _clear_turn_damage_reductions() -> void:
	for index: int in range(party.size()):
		var actor: Dictionary = party[index]
		if int(actor.get("damage_reduction_percent", 0)) > 0:
			actor["damage_reduction_percent"] = 0
			party[index] = actor


func _record_heemin_team_damage_echo(hp_damage: int) -> void:
	if hp_damage <= 0:
		return
	for index: int in range(party.size()):
		var actor: Dictionary = party[index]
		if String(actor.get("id", "")) != HEEMIN_STUDENT_ID or int(actor.get("hp", 0)) <= 0:
			continue
		actor["team_damage_echo"] = mini(
			HEEMIN_TEAM_DAMAGE_ECHO_CAP,
			int(actor.get("team_damage_echo", 0)) + hp_damage
		)
		party[index] = actor


func _consume_heemin_team_damage_echo(user_index: int, skill: Dictionary) -> int:
	if user_index < 0 or user_index >= party.size():
		return 0
	if not bool(StudentDatabase.skill_utility(skill, "consume_team_damage_echo_for_damage", false)):
		return 0
	var actor: Dictionary = party[user_index]
	var echo := maxi(0, int(actor.get("team_damage_echo", 0)))
	actor["team_damage_echo"] = 0
	party[user_index] = actor
	if echo > 0:
		_spawn_support_effect(_party_position(user_index, party.size()), "잔향 " + str(echo) + " 방출")
	return echo


func _clear_enemy_attack_reductions() -> void:
	for index: int in range(enemies.size()):
		var enemy: Dictionary = enemies[index]
		if int(enemy.get("attack_reduction_percent", 0)) > 0:
			enemy["attack_reduction_percent"] = 0
			enemies[index] = enemy


func _clear_party_shields() -> void:
	for index: int in range(party.size()):
		var actor: Dictionary = party[index]
		if int(actor.get("shield", 0)) > 0:
			actor["shield"] = 0
			party[index] = actor


func _clear_enemy_shields() -> void:
	for index: int in range(enemies.size()):
		var enemy: Dictionary = enemies[index]
		if int(enemy.get("shield", 0)) > 0:
			enemy["shield"] = 0
			enemies[index] = enemy


func _finish_battle(result: bool) -> void:
	battle_over = true
	victory = result
	action_locked = false
	_play_sfx("victory" if result else "defeat")
	queue_redraw()


func _close_battle() -> void:
	active = false
	visible = false
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_reset_skill_press()
	_reset_unit_press()
	_close_skill_info()
	_close_unit_info()
	battle_finished.emit(victory)


func _build_party(party_ids: PackedStringArray, ayoung_skill_ids: PackedStringArray, student_states: Dictionary) -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	for student_id: String in party_ids:
		var student := StudentDatabase.get_student_by_id(student_id)
		if student.is_empty():
			continue
		result.append(_party_actor_from_student(student_id, student, ayoung_skill_ids, student_states))
	if result.is_empty():
		var fallback := StudentDatabase.get_student_by_id(ROOT_STUDENT_ID)
		result.append(_party_actor_from_student(ROOT_STUDENT_ID, fallback, ayoung_skill_ids, student_states))
	return result


func _party_actor_from_student(student_id: String, student: Dictionary, ayoung_skill_ids: PackedStringArray, student_states: Dictionary) -> Dictionary:
	var state: Dictionary = student_states.get(student_id, {})
	var actor_student := student
	var costume_id := String(state.get("costume_id", ""))
	if costume_id != "":
		actor_student = StudentDatabase.apply_costume_to_student(student, costume_id)
	var max_hp := int(state.get("max_hp", actor_student["max_hp"]))
	var max_mp := int(state.get("max_mp", actor_student["max_mp"]))
	var hp := clampi(int(state.get("hp", actor_student["hp"])), 0, max_hp)
	var mp := clampi(int(state.get("mp", actor_student["mp"])), 0, max_mp)
	return {
		"id": student_id,
		"name": String(actor_student["name"]),
		"role": String(actor_student["fantasy_class"]),
		"level": int(state.get("level", student["level"])),
		"hp": hp,
		"max_hp": max_hp,
		"mp": mp,
		"max_mp": max_mp,
		"attack": int(state.get("attack", actor_student.get("attack", 1))),
		"magic": int(state.get("magic", actor_student.get("magic", 1))),
		"shield": int(state.get("starting_shield", 0)),
		"damage_reduction_percent": 0,
		"damage_bonus_percent": 0,
		"flat_damage_per_hit_bonus": 0,
		"flat_damage_reduction": int(state.get("flat_damage_reduction", 0)),
		"flat_damage_bonus": int(state.get("flat_damage_bonus", 0)),
		"physical_flat_damage_bonus": int(state.get("physical_flat_damage_bonus", 0)),
		"magic_flat_damage_bonus": int(state.get("magic_flat_damage_bonus", 0)),
		"fixed_flat_damage_bonus": int(state.get("fixed_flat_damage_bonus", 0)),
		"passive_flat_per_hit_bonus": int(state.get("passive_flat_per_hit_bonus", 0)),
		"cooldown_reduction": int(state.get("cooldown_reduction", 0)),
		"low_hp_flat_damage_bonus": int(state.get("low_hp_flat_damage_bonus", 0)),
		"full_hp_flat_damage_bonus": int(state.get("full_hp_flat_damage_bonus", 0)),
		"execute_flat_damage_bonus": int(state.get("execute_flat_damage_bonus", 0)),
		"heal_on_kill": int(state.get("heal_on_kill", 0)),
		"shield_on_kill": int(state.get("shield_on_kill", 0)),
		"first_attack_flat_damage_bonus": int(state.get("first_attack_flat_damage_bonus", 0)),
		"first_attack_bonus_used": false,
		"area_flat_damage_bonus": int(state.get("area_flat_damage_bonus", 0)),
		"single_flat_damage_bonus": int(state.get("single_flat_damage_bonus", 0)),
		"shield_break_bonus": int(state.get("shield_break_bonus", 0)),
		"low_hp_flat_damage_reduction": int(state.get("low_hp_flat_damage_reduction", 0)),
		"team_damage_echo": 0,
		"skill_cooldowns": {},
		"texture": actor_student.get("texture", null),
		"region": actor_student.get("region", Rect2()),
		"visual_foot_offset_ratio": _texture_bottom_padding_ratio(actor_student.get("texture", null), actor_student.get("region", Rect2())),
		"attack_sheet": actor_student.get("attack_sheet", null),
		"attack_frame_count": int(actor_student.get("attack_frame_count", 0)),
		"attack_pose_texture": actor_student.get("attack_pose_texture", null),
		"magic_pose_texture": actor_student.get("magic_pose_texture", null),
		"magic_sheet": actor_student.get("magic_sheet", null),
		"magic_frame_count": int(actor_student.get("magic_frame_count", 0)),
		"hit_pose_texture": actor_student.get("hit_pose_texture", null),
		"death_sheet": actor_student.get("death_sheet", null),
		"death_frame_count": int(actor_student.get("death_frame_count", 0)),
		"skills": _equipped_skills(student, ayoung_skill_ids)
	}


func _texture_bottom_padding_ratio(texture_value: Variant, region_value: Variant) -> float:
	if not texture_value is Texture2D:
		return 0.0
	var texture: Texture2D = texture_value
	var source := Rect2(Vector2.ZERO, Vector2(texture.get_width(), texture.get_height()))
	if typeof(region_value) == TYPE_RECT2:
		var region: Rect2 = region_value
		if region.size.x > 0.0 and region.size.y > 0.0:
			source = region
	var image := texture.get_image()
	if image == null:
		return 0.0
	var used_rect_i := image.get_used_rect()
	if used_rect_i.size.x <= 0 or used_rect_i.size.y <= 0:
		return 0.0
	var used_rect := Rect2(used_rect_i.position, used_rect_i.size)
	var used_in_source := source.intersection(used_rect)
	if used_in_source.size.y <= 0.0:
		return 0.0
	return clampf((source.end.y - used_in_source.end.y) / max(source.size.y, 1.0), 0.0, 0.35)


func _equipped_skills(student: Dictionary, ayoung_skill_ids: PackedStringArray) -> Array[Dictionary]:
	var student_id := String(student.get("id", ""))
	if student_id != ROOT_STUDENT_ID or ayoung_skill_ids.is_empty():
		return StudentDatabase.get_equipped_skills(student)

	var skills: Array[Dictionary] = []
	for skill_id: String in ayoung_skill_ids:
		var skill := StudentDatabase.get_skill_by_id(student, skill_id)
		if not skill.is_empty():
			skills.append(skill)
	return skills if not skills.is_empty() else StudentDatabase.get_equipped_skills(student)


func _build_enemies(kind: String, floor: int) -> Array[Dictionary]:
	var routed := _build_enemy_set(kind, floor, encounter_battle_index)
	if not routed.is_empty():
		return routed

	var result: Array[Dictionary] = []
	var level_bonus: int = max(floor, 0)
	match kind:
		"boss":
			result.append(_enemy("균열 문지기", 150 + level_bonus * 7, 13 + level_bonus / 3, "마법", "-", [
				{"kind": "attack", "label": "균열타", "damage_type": "마법", "multiplier": 1.0},
				{"kind": "guard", "label": "보호막", "shield": 10},
				{"kind": "attack", "label": "붕괴", "damage_type": "마법", "multiplier": 1.6}
			], ENEMY_RIFT_GATEKEEPER_TEXTURE, 270.0))
		"elite":
			result.append(_enemy("검은 완장", 62 + level_bonus * 5, 9 + level_bonus / 4, "물리", "마법", [
				{"kind": "attack", "label": "공격", "damage_type": "물리", "multiplier": 1.0},
				{"kind": "guard", "label": "방어", "shield": 7},
				{"kind": "attack", "label": "강공격", "damage_type": "물리", "multiplier": 1.45}
			], ENEMY_BLACK_ARMBAND_TEXTURE, 235.0))
			result.append(_enemy("그림자 짐승", 48 + level_bonus * 4, 7 + level_bonus / 4, "마법", "물리", [
				{"kind": "attack", "label": "할퀴기", "damage_type": "물리", "multiplier": 1.0},
				{"kind": "charge", "label": "힘 모으기", "bonus": 50},
				{"kind": "attack", "label": "덮치기", "damage_type": "물리", "multiplier": 1.25}
			], ENEMY_SHADOW_BEAST_UNIQUE_TEXTURE, 150.0))
		_:
			var weakness := "물리" if floor % 2 == 0 else "마법"
			var resistance := "-" if floor % 3 == 0 else ("마법" if weakness == "물리" else "물리")
			result.append(_enemy("낯선 그림자", 34 + level_bonus * 4, 6 + level_bonus / 5, weakness, resistance, [
				{"kind": "attack", "label": "공격", "damage_type": "물리", "multiplier": 1.0},
				{"kind": "guard", "label": "웅크림", "shield": 4},
				{"kind": "attack", "label": "강공격", "damage_type": "물리", "multiplier": 1.3}
			], ENEMY_UNFAMILIAR_SHADOW_TEXTURE, 145.0))
			if floor >= 5:
				result.append(_enemy("작은 균열", 24 + level_bonus * 3, 5 + level_bonus / 5, "마법", "물리", [
					{"kind": "attack", "label": "마력탄", "damage_type": "마법", "multiplier": 1.0},
					{"kind": "attack", "label": "불안정 폭발", "damage_type": "마법", "multiplier": 1.35}
				], ENEMY_SMALL_RIFT_TEXTURE, 118.0))
	return result


func _build_enemy_set(kind: String, floor: int, battle_index: int) -> Array[Dictionary]:
	var level_bonus: int = max(floor, 0)
	if kind == "boss":
		return _boss_enemy_set(level_bonus)
	if kind == "elite":
		return _elite_enemy_set(level_bonus, _encounter_variant_index(kind, floor, battle_index, 3, 20))
	if battle_index < 3:
		var early_variant_count := 2 if battle_index <= 0 else 3
		return _easy_enemy_set(_encounter_variant_index(kind, floor, battle_index, early_variant_count, 10), level_bonus)
	return _normal_enemy_set(level_bonus, _encounter_variant_index(kind, floor, battle_index, _normal_enemy_set_count(level_bonus), 30))


func _default_encounter_seed(kind: String, floor: int, battle_index: int) -> int:
	return _positive_hash(kind + ":" + str(floor) + ":" + str(battle_index))


func _encounter_variant_index(kind: String, floor: int, battle_index: int, variant_count: int, salt: int) -> int:
	if variant_count <= 1:
		return 0
	var mixed_seed := int(encounter_seed)
	mixed_seed += _positive_hash(kind) * 17
	mixed_seed += max(floor, 0) * 73856093
	mixed_seed += max(battle_index, 0) * 19349663
	mixed_seed += salt * 83492791
	if mixed_seed < 0:
		mixed_seed = -mixed_seed
	return mixed_seed % variant_count


func _positive_hash(text: String) -> int:
	var hashed := int(text.hash())
	if hashed < 0:
		hashed = -hashed
	return 1 if hashed == 0 else hashed


func _normal_enemy_tier(level_bonus: int) -> int:
	if level_bonus >= 9:
		return 2
	if level_bonus >= 5:
		return 1
	return 0


func _normal_enemy_set_count(level_bonus: int) -> int:
	return 4 + _normal_enemy_tier(level_bonus)


func _easy_enemy_set(set_index: int, level_bonus: int) -> Array[Dictionary]:
	var variant_index := clampi(set_index, 0, 2)
	match variant_index:
		0:
			return [
				_enemy("흐릿한 그림자", 24 + level_bonus * 2, 4 + level_bonus / 6, "물리", "마법", [
					{"kind": "attack", "label": "툭 치기", "damage_type": "물리", "multiplier": 0.85},
					{"kind": "guard", "label": "웅크림", "shield": 2},
					{"kind": "attack", "label": "할퀴기", "damage_type": "물리", "multiplier": 1.0}
				], ENEMY_BLURRY_SHADOW_TEXTURE, 122.0)
			]
		1:
			return [
				_enemy("작은 균열", 22 + level_bonus * 2, 4 + level_bonus / 6, "마법", "물리", [
					{"kind": "attack", "label": "작은 빛", "damage_type": "마법", "multiplier": 0.85},
					{"kind": "attack", "label": "공격", "damage_type": "마법", "multiplier": 1.0}
				], ENEMY_SMALL_RIFT_TEXTURE, 112.0)
			]
		_:
			return [
				_enemy("희미한 그림자", 18 + level_bonus * 2, 3 + level_bonus / 7, "물리", "-", [
					{"kind": "attack", "label": "치기", "damage_type": "물리", "multiplier": 0.8},
					{"kind": "attack", "label": "공격", "damage_type": "물리", "multiplier": 1.0}
				], ENEMY_FAINT_SHADOW_TEXTURE, 104.0),
				_enemy("균열 조각", 16 + level_bonus * 2, 3 + level_bonus / 7, "마법", "-", [
					{"kind": "attack", "label": "마력 조각", "damage_type": "마법", "multiplier": 0.8},
					{"kind": "guard", "label": "방어", "shield": 1}
				], ENEMY_RIFT_FRAGMENT_SMALL_TEXTURE, 96.0)
			]


func _normal_enemy_set(level_bonus: int, set_index: int) -> Array[Dictionary]:
	var tier := _normal_enemy_tier(level_bonus)
	var variant_index := clampi(set_index, 0, _normal_enemy_set_count(level_bonus) - 1)
	match variant_index:
		0:
			return [
				_enemy("복도 그림자", 34 + level_bonus * 4, 6 + level_bonus / 5, "물리", "-", [
					{"kind": "attack", "label": "공격", "damage_type": "물리", "multiplier": 1.0},
					{"kind": "guard", "label": "웅크림", "shield": 4 + tier},
					{"kind": "attack", "label": "강공격", "damage_type": "물리", "multiplier": 1.25}
				], ENEMY_HALLWAY_SHADOW_TEXTURE, 145.0 + tier * 8.0)
			]
		1:
			return [
				_enemy("작은 균열", 24 + level_bonus * 3, 5 + level_bonus / 5, "마법", "물리", [
					{"kind": "attack", "label": "마력탄", "damage_type": "마법", "multiplier": 1.0},
					{"kind": "attack", "label": "불안정 폭발", "damage_type": "마법", "multiplier": 1.25}
				], ENEMY_SMALL_RIFT_TEXTURE, 118.0),
				_enemy("떠도는 그림자", 26 + level_bonus * 3, 5 + level_bonus / 5, "물리", "-", [
					{"kind": "attack", "label": "할퀴기", "damage_type": "물리", "multiplier": 0.95},
					{"kind": "guard", "label": "방어", "shield": 3 + tier}
				], ENEMY_WANDERING_SHADOW_TEXTURE, 126.0)
			]
		2:
			return [
				_enemy("뒤틀린 책상", 42 + level_bonus * 4, 5 + level_bonus / 6, "마법", "-", [
					{"kind": "guard", "label": "책상 방어", "shield": 7 + tier * 2},
					{"kind": "attack", "label": "밀치기", "damage_type": "물리", "multiplier": 1.05},
					{"kind": "attack", "label": "찍어누르기", "damage_type": "물리", "multiplier": 1.35}
				], ENEMY_TWISTED_DESK_TEXTURE, 154.0)
			]
		3:
			return [
				_enemy("검은 불빛", 30 + level_bonus * 4, 6 + level_bonus / 5, "물리", "-", [
					{"kind": "attack", "label": "마력 깜빡임", "damage_type": "마법", "multiplier": 1.0},
					{"kind": "charge", "label": "빛 모으기", "bonus": 35},
					{"kind": "attack", "label": "섬광", "damage_type": "마법", "multiplier": 1.2}
				], ENEMY_BLACK_LIGHT_TEXTURE, 136.0)
			]
		4:
			return [
				_enemy("균열 파편", 24 + level_bonus * 3, 5 + level_bonus / 5, "마법", "물리", [
					{"kind": "attack", "label": "마력탄", "damage_type": "마법", "multiplier": 1.0}
				], ENEMY_RIFT_SHARD_TEXTURE, 112.0),
				_enemy("복도 그림자", 32 + level_bonus * 3, 6 + level_bonus / 5, "물리", "마법", [
					{"kind": "attack", "label": "할퀴기", "damage_type": "물리", "multiplier": 1.0},
					{"kind": "attack", "label": "덮치기", "damage_type": "물리", "multiplier": 1.2}
				], ENEMY_HALLWAY_SHADOW_TEXTURE, 140.0)
			]
		_:
			return [
				_enemy("작은 균열", 22 + level_bonus * 3, 5 + level_bonus / 5, "마법", "물리", [
					{"kind": "attack", "label": "마력탄", "damage_type": "마법", "multiplier": 0.95}
				], ENEMY_SMALL_RIFT_TEXTURE, 108.0),
				_enemy("작은 그림자", 22 + level_bonus * 3, 5 + level_bonus / 5, "물리", "-", [
					{"kind": "attack", "label": "치기", "damage_type": "물리", "multiplier": 0.95}
				], ENEMY_SMALL_SHADOW_TEXTURE, 108.0),
				_enemy("검은 불빛", 25 + level_bonus * 3, 5 + level_bonus / 5, "물리", "-", [
					{"kind": "charge", "label": "빛 모으기", "bonus": 25},
					{"kind": "attack", "label": "섬광", "damage_type": "마법", "multiplier": 1.1}
				], ENEMY_BLACK_LIGHT_TEXTURE, 112.0)
			]


func _elite_enemy_set(level_bonus: int, set_index: int) -> Array[Dictionary]:
	var variant_index := clampi(set_index, 0, 2)
	match variant_index:
		0:
			return [
				_enemy("검은 완장", 62 + level_bonus * 5, 9 + level_bonus / 4, "물리", "-", [
					{"kind": "attack", "label": "공격", "damage_type": "물리", "multiplier": 1.0},
					{"kind": "guard", "label": "방어", "shield": 7},
					{"kind": "attack", "label": "강공격", "damage_type": "물리", "multiplier": 1.45}
				], ENEMY_BLACK_ARMBAND_TEXTURE, 235.0)
			]
		1:
			return [
				_enemy("검은 완장", 52 + level_bonus * 5, 8 + level_bonus / 4, "마법", "물리", [
					{"kind": "guard", "label": "지휘", "shield": 6},
					{"kind": "attack", "label": "제압", "damage_type": "물리", "multiplier": 1.35}
				], ENEMY_BLACK_ARMBAND_TEXTURE, 218.0),
				_enemy("그림자 짐승", 36 + level_bonus * 4, 7 + level_bonus / 4, "마법", "물리", [
					{"kind": "attack", "label": "할퀴기", "damage_type": "물리", "multiplier": 1.0},
					{"kind": "charge", "label": "힘 모으기", "bonus": 40}
				], ENEMY_SHADOW_BEAST_UNIQUE_TEXTURE, 142.0)
			]
		_:
			return [
				_enemy("균열 감시자", 58 + level_bonus * 5, 8 + level_bonus / 4, "물리", "-", [
					{"kind": "attack", "label": "마력타", "damage_type": "마법", "multiplier": 1.0},
					{"kind": "charge", "label": "균열 집중", "bonus": 50},
					{"kind": "attack", "label": "균열파", "damage_type": "마법", "multiplier": 1.5}
				], ENEMY_RIFT_WATCHER_TEXTURE, 222.0)
			]


func _boss_enemy_set(level_bonus: int) -> Array[Dictionary]:
	return [
		_enemy("균열 문지기", 150 + level_bonus * 7, 13 + level_bonus / 3, "마법", "-", [
			{"kind": "attack", "label": "균열타", "damage_type": "마법", "multiplier": 1.0},
			{"kind": "guard", "label": "보호막", "shield": 10},
			{"kind": "charge", "label": "문 개방", "bonus": 45},
			{"kind": "attack", "label": "붕괴", "damage_type": "마법", "multiplier": 1.6}
		], ENEMY_RIFT_GATEKEEPER_TEXTURE, 270.0)
	]


func _enemy(enemy_name: String, hp: int, attack: int, weakness: String, resistance: String, pattern: Array, texture: Texture2D, sprite_height: float) -> Dictionary:
	var enemy := {
		"name": enemy_name,
		"hp": hp,
		"max_hp": hp,
		"attack": attack,
		"weakness": weakness,
		"resistance": resistance,
		"pattern": pattern,
		"turn_index": 0,
		"shield": 0,
		"next_attack_bonus_percent": 0,
		"attack_reduction_percent": 0,
		"texture": texture,
		"sprite_height": sprite_height * ENEMY_SPRITE_SCALE
	}
	var pose_assets := _enemy_pose_assets(enemy_name)
	for key: Variant in pose_assets.keys():
		enemy[String(key)] = pose_assets[key]
	return enemy


func _enemy_pose_assets(enemy_name: String) -> Dictionary:
	match enemy_name:
		"흐릿한 그림자":
			return _enemy_pose_pair(ENEMY_BLURRY_SHADOW_ATTACK_POSE, ENEMY_BLURRY_SHADOW_DEATH_POSE)
		"작은 균열":
			return _enemy_pose_pair(ENEMY_SMALL_RIFT_ATTACK_POSE, ENEMY_SMALL_RIFT_DEATH_POSE)
		"희미한 그림자":
			return _enemy_pose_pair(ENEMY_FAINT_SHADOW_ATTACK_POSE, ENEMY_FAINT_SHADOW_DEATH_POSE)
		"균열 조각":
			return _enemy_pose_pair(ENEMY_RIFT_FRAGMENT_SMALL_ATTACK_POSE, ENEMY_RIFT_FRAGMENT_SMALL_DEATH_POSE)
		"작은 그림자":
			return _enemy_pose_pair(ENEMY_SMALL_SHADOW_ATTACK_POSE, ENEMY_SMALL_SHADOW_DEATH_POSE)
		"낯선 그림자":
			return _enemy_pose_pair(ENEMY_UNFAMILIAR_SHADOW_ATTACK_POSE, ENEMY_UNFAMILIAR_SHADOW_DEATH_POSE)
		"복도 그림자":
			return _enemy_pose_pair(ENEMY_HALLWAY_SHADOW_ATTACK_POSE, ENEMY_HALLWAY_SHADOW_DEATH_POSE)
		"떠도는 그림자":
			return _enemy_pose_pair(ENEMY_WANDERING_SHADOW_ATTACK_POSE, ENEMY_WANDERING_SHADOW_DEATH_POSE)
		"뒤틀린 책상":
			return _enemy_pose_pair(ENEMY_TWISTED_DESK_ATTACK_POSE, ENEMY_TWISTED_DESK_DEATH_POSE)
		"검은 불빛":
			return _enemy_pose_pair(ENEMY_BLACK_LIGHT_ATTACK_POSE, ENEMY_BLACK_LIGHT_DEATH_POSE)
		"균열 파편":
			return _enemy_pose_pair(ENEMY_RIFT_SHARD_ATTACK_POSE, ENEMY_RIFT_SHARD_DEATH_POSE)
		"검은 완장":
			return _enemy_pose_pair(ENEMY_BLACK_ARMBAND_ATTACK_POSE, ENEMY_BLACK_ARMBAND_DEATH_POSE)
		"그림자 짐승":
			return _enemy_pose_pair(ENEMY_SHADOW_BEAST_UNIQUE_ATTACK_POSE, ENEMY_SHADOW_BEAST_UNIQUE_DEATH_POSE)
		"균열 감시자":
			return _enemy_pose_pair(ENEMY_RIFT_WATCHER_ATTACK_POSE, ENEMY_RIFT_WATCHER_DEATH_POSE)
		"균열 문지기":
			return _enemy_pose_pair(ENEMY_RIFT_GATEKEEPER_ATTACK_POSE, ENEMY_RIFT_GATEKEEPER_DEATH_POSE)
	return {}


func _enemy_pose_pair(attack_pose: Texture2D, death_pose: Texture2D) -> Dictionary:
	return {
		"attack_pose_texture": attack_pose,
		"death_pose_texture": death_pose
	}


func _encounter_title() -> String:
	match encounter_kind:
		"boss":
			return "보스전"
		"elite":
			return "엘리트 전투"
		_:
			return "전투"


func _check_victory() -> bool:
	return _first_alive_enemy_index() < 0


func _alive_enemy_indices() -> PackedInt32Array:
	var result := PackedInt32Array()
	for index: int in range(enemies.size()):
		if int(enemies[index]["hp"]) > 0:
			result.append(index)
	return result


func _first_alive_enemy_index() -> int:
	for index: int in range(enemies.size()):
		if int(enemies[index]["hp"]) > 0:
			return index
	return -1


func _is_enemy_alive(index: int) -> bool:
	return index >= 0 and index < enemies.size() and int(enemies[index].get("hp", 0)) > 0


func _is_party_alive(index: int) -> bool:
	return index >= 0 and index < party.size() and int(party[index].get("hp", 0)) > 0


func _first_alive_party_index() -> int:
	return _next_alive_party_index(0)


func _next_alive_party_index(start_index: int) -> int:
	for index: int in range(start_index, party.size()):
		if int(party[index]["hp"]) > 0:
			return index
	return -1


func _enemy_target_index_for_damage(damage: int) -> int:
	var kill_index := -1
	var kill_hp := 999999
	var best_index := -1
	var best_ratio := 999.0
	for index: int in range(party.size()):
		var actor: Dictionary = party[index]
		if int(actor.get("hp", 0)) <= 0:
			continue
		var effective_hp := int(actor.get("hp", 0)) + int(actor.get("shield", 0))
		if effective_hp <= damage and effective_hp < kill_hp:
			kill_hp = effective_hp
			kill_index = index
		var ratio := float(actor.get("hp", 0)) / float(max(int(actor.get("max_hp", 1)), 1))
		if ratio < best_ratio:
			best_ratio = ratio
			best_index = index
	if kill_index >= 0:
		return kill_index
	return best_index


func _enemy_slot_for_index(enemy_index: int, alive_indices: PackedInt32Array) -> int:
	for slot: int in range(alive_indices.size()):
		if alive_indices[slot] == enemy_index:
			return slot
	return 0


func _spawn_attack_effect(from: Vector2, to: Vector2, damage: int, damage_type: String, relation: String = "normal", source_party_index: int = -1, target_party_index: int = -1, target_enemy_index: int = -1, source_enemy_index: int = -1) -> void:
	var duration: float = 0.48
	if source_party_index >= 0:
		if damage_type == "마법":
			duration = PARTY_MAGIC_ATTACK_DURATION
		else:
			duration = PARTY_MELEE_ATTACK_DURATION
	elif source_enemy_index >= 0:
		duration = ENEMY_ATTACK_ANIMATION_DURATION
	effects.append({
		"kind": "attack",
		"from": from,
		"to": to,
		"damage": damage,
		"damage_type": damage_type,
		"relation": relation,
		"source_party_index": source_party_index,
		"source_enemy_index": source_enemy_index,
		"target_party_index": target_party_index,
		"target_enemy_index": target_enemy_index,
		"age": 0.0,
		"duration": duration
	})
	set_process(true)
	queue_redraw()


func _spawn_enemy_death_effect(enemy_index: int, foot: Vector2) -> void:
	if enemy_index < 0 or enemy_index >= enemies.size():
		return
	var enemy: Dictionary = enemies[enemy_index]
	var death_pose_value: Variant = enemy.get("death_pose_texture", null)
	if not death_pose_value is Texture2D:
		return
	for index: int in range(effects.size() - 1, -1, -1):
		var effect: Dictionary = effects[index]
		if String(effect.get("kind", "")) == "death" and int(effect.get("target_enemy_index", -1)) == enemy_index:
			effects.remove_at(index)
	effects.append({
		"kind": "death",
		"target_enemy_index": enemy_index,
		"texture": death_pose_value,
		"sprite_height": float(enemy.get("sprite_height", 150.0)),
		"to": foot,
		"age": 0.0,
		"duration": ENEMY_DEATH_ANIMATION_DURATION
	})
	_play_sfx_delayed("death", 0.08)
	set_process(true)
	queue_redraw()


func _spawn_death_effect(party_index: int) -> void:
	for index: int in range(effects.size() - 1, -1, -1):
		var effect: Dictionary = effects[index]
		if String(effect.get("kind", "")) == "death" and int(effect.get("target_party_index", -1)) == party_index:
			effects.remove_at(index)
	effects.append({
		"kind": "death",
		"target_party_index": party_index,
		"age": 0.0,
		"duration": PARTY_DEATH_ANIMATION_DURATION
	})
	_play_sfx_delayed("death", 0.08)
	set_process(true)
	queue_redraw()


func _spawn_support_effect(to: Vector2, label: String) -> void:
	effects.append({
		"kind": "support",
		"to": to,
		"label": label,
		"age": 0.0,
		"duration": 0.56
	})
	set_process(true)
	queue_redraw()


func _draw_party_vitals_bar(rect: Rect2, actor: Dictionary, font: Font) -> void:
	_draw_combat_vitals_bar(rect, actor, font, Color("#62c66d"))


func _draw_heemin_echo(actor: Dictionary, foot: Vector2, font: Font) -> void:
	if String(actor.get("id", "")) != HEEMIN_STUDENT_ID or int(actor.get("hp", 0)) <= 0:
		return
	var echo := clampi(int(actor.get("team_damage_echo", 0)), 0, HEEMIN_TEAM_DAMAGE_ECHO_CAP)
	var label := "잔향 " + str(echo) + "/" + str(HEEMIN_TEAM_DAMAGE_ECHO_CAP)
	var rect := Rect2(foot + Vector2(-50.0, 1.0), Vector2(100.0, 14.0))
	draw_string(font, rect.position + Vector2(1, 11), label, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 11, Color(0, 0, 0, 0.72))
	draw_string(font, rect.position + Vector2(0, 10), label, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 11, Color("#9fe8ff"))


func _draw_enemy_vitals_bar(rect: Rect2, enemy: Dictionary, font: Font) -> void:
	var near_death := StudentDatabase.is_near_death(enemy)
	var hp_color := Color("#ff315a") if near_death else Color("#d85b5b")
	_draw_combat_vitals_bar(rect, enemy, font, hp_color, near_death)


func _draw_combat_vitals_bar(rect: Rect2, combatant: Dictionary, font: Font, hp_color: Color, emphasize: bool = false) -> void:
	var hp: int = maxi(0, int(combatant.get("hp", 0)))
	var max_hp: int = maxi(1, int(combatant.get("max_hp", 1)))
	var shield: int = maxi(0, int(combatant.get("shield", 0)))
	var scale_max: int = maxi(max_hp, hp + shield)
	var hp_width: float = rect.size.x * clampf(float(hp) / float(scale_max), 0.0, 1.0)
	var shield_width: float = rect.size.x * clampf(float(shield) / float(scale_max), 0.0, 1.0)

	draw_rect(rect, Color("#202733"))
	draw_rect(Rect2(rect.position, Vector2(hp_width, rect.size.y)), hp_color)
	if shield > 0:
		draw_rect(Rect2(rect.position + Vector2(hp_width, 0), Vector2(minf(shield_width, rect.size.x - hp_width), rect.size.y)), Color("#4f9ee8"))
	if emphasize:
		draw_rect(rect.grow(2.0), Color("#ffd166", 0.88), false, 2.0)
	draw_rect(rect, Color("#fff8ea", 0.24 if emphasize else 0.26), false, 1.0)

	var hp_text := str(hp) + "/" + str(max_hp)
	var text_pos := rect.position + Vector2(0, 12)
	draw_string(font, text_pos + Vector2(1, 1), hp_text, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 12, Color(0, 0, 0, 0.72))
	draw_string(font, text_pos, hp_text, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 12, Color("#fff8ea"))
	if shield > 0:
		var shield_text := "+" + str(shield)
		var shield_width_for_text := 40.0
		var shield_text_pos := rect.end + Vector2(4, 12)
		draw_string(font, shield_text_pos + Vector2(1, 1), shield_text, HORIZONTAL_ALIGNMENT_CENTER, shield_width_for_text, 12, Color(0, 0, 0, 0.72))
		draw_string(font, shield_text_pos, shield_text, HORIZONTAL_ALIGNMENT_CENTER, shield_width_for_text, 12, Color("#dff0ff"))


func _damage_type_color(damage_type: String) -> Color:
	match damage_type:
		"물리":
			return Color("#f2d06b")
		"마법":
			return Color("#66b7ff")
		"고정":
			return Color("#ff4fd8")
		_:
			return Color("#ffffff")


func _damage_relation_text_color(relation: String) -> Color:
	match relation:
		"strong":
			return Color("#ff3b30")
		"weak":
			return Color("#248aff")
		_:
			return Color("#fff0b8")


func _style(fill: Color, border: Color, border_width: int, radius: int) -> StyleBoxFlat:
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
