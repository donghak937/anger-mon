class_name StudentDatabase
extends RefCounted


const SKILL_UTILITY_DEFAULTS := {
	"pencil_case_throw": {"pierce_shield": true},
	"chalk_dust": {"restore_mp_on_hit": 1},
	"book_corner": {"break_shield": 4},
	"chair_push": {"self_shield": 3},
	"weak_spot_poke": {"near_death_bonus_damage": 5},
	"fire_extinguisher": {"target_scope": "all_enemies", "area_damage_percent": 45},
	"tray_bounce": {"pierce_shield": true},
	"locker_shove": {"break_shield": 10},
	"hallway_dash": {"self_shield": 4},
	"test_paper_flurry": {"target_scope": "all_enemies", "area_damage_percent": 45},
	"window_reflection": {"restore_mp_on_hit": 2},
	"chalk_storm": {"target_scope": "all_enemies", "area_damage_percent": 45},
	"extinguisher_burst": {"target_scope": "all_enemies", "area_damage_percent": 50},
	"weak_spot_combo": {"near_death_bonus_damage": 12},
	"resolve_strike": {"near_death_bonus_damage": 14},
	"heemin_chalk_line": {"restore_mp_on_hit": 1},
	"heemin_pen_throw": {"pierce_shield": true},
	"heemin_eraser_toss": {"break_shield": 3},
	"heemin_bag_push": {"self_shield": 3},
	"heemin_water_cup": {"break_shield": 5},
	"heemin_textbook_push": {"break_shield": 4},
	"heemin_fluorescent_flicker": {"target_scope": "all_enemies", "area_damage_percent": 45},
	"heemin_chalk_dust": {"target_scope": "all_enemies", "area_damage_percent": 45},
	"heemin_careful_throw": {"pierce_shield": true},
	"heemin_curtain_wave": {"target_scope": "all_enemies", "area_damage_percent": 45},
	"heemin_stationery_scatter": {"target_scope": "all_enemies", "area_damage_percent": 45},
	"heemin_broom_poke": {"break_shield": 8},
	"heemin_blind_throw": {"near_death_bonus_damage": 5},
	"heemin_classroom_dust": {"target_scope": "all_enemies", "area_damage_percent": 50},
	"heemin_emergency_light": {"target_scope": "all_enemies", "area_damage_percent": 55},
	"heemin_desperate_push": {"near_death_bonus_damage": 10},
	"heemin_final_throw": {"pierce_shield": true}
}

const AYOUNG_SKILL_BALANCE_OVERRIDES := {
	"bag_swing": {"power": 0.80, "cooldown": 0},
	"pencil_case_throw": {"power": 0.80, "cooldown": 1, "pierce_shield": true},
	"chalk_dust": {"power": 0.80, "cooldown": 1, "cooldown_reduction_on_hit": 1},
	"backpack_guard": {"shield": 7, "cooldown": 1},
	"book_corner": {"power": 1.00, "cooldown": 1, "break_shield": 4},
	"catch_breath": {"effect_type": "cooldown_reduction", "cooldown_reduction": 1, "cooldown": 3, "description": "호흡을 가다듬어 다른 스킬의 쿨타임을 1 줄인다."},
	"chair_push": {"power": 0.90, "cooldown": 1, "self_shield": 3},
	"weak_spot_poke": {"power": 0.85, "cooldown": 1, "near_death_bonus_damage": 7},
	"escape_opening": {"damage_reduction_percent": 50, "cooldown": 2},
	"brace_up": {"damage_bonus_percent": 50, "cooldown": 2},
	"fire_extinguisher": {"power": 1.10, "cooldown": 2, "target_scope": "all_enemies", "area_damage_percent": 55},
	"desk_push": {"power": 1.40, "cooldown": 2, "break_shield": 6},
	"eraser_throw": {"power": 1.10, "cooldown": 1},
	"sneaker_kick": {"power": 1.25, "cooldown": 1},
	"tray_bounce": {"power": 1.20, "cooldown": 2, "pierce_shield": true},
	"wet_mop_swing": {"power": 1.35, "cooldown": 2},
	"locker_shove": {"power": 1.50, "cooldown": 2, "break_shield": 10},
	"hallway_dash": {"power": 1.35, "cooldown": 2, "self_shield": 5},
	"test_paper_flurry": {"power": 1.45, "cooldown": 2, "target_scope": "all_enemies", "area_damage_percent": 55},
	"window_reflection": {"power": 1.35, "cooldown": 2, "cooldown_reduction_on_hit": 1},
	"classroom_barricade": {"shield": 14, "cooldown": 2},
	"broom_smash": {"power": 1.60, "cooldown": 2},
	"chalk_storm": {"power": 1.60, "cooldown": 3, "target_scope": "all_enemies", "area_damage_percent": 60},
	"opening_calculation": {"damage_bonus_percent": 70, "cooldown": 3},
	"weak_spot_combo": {"power": 1.65, "cooldown": 3, "near_death_bonus_damage": 12},
	"book_pile_throw": {"power": 2.10, "cooldown": 3},
	"extinguisher_burst": {"power": 1.90, "cooldown": 4, "target_scope": "all_enemies", "area_damage_percent": 60},
	"hold_ground": {"damage_reduction_percent": 70, "cooldown": 3},
	"resolve_strike": {"power": 2.60, "cooldown": 4, "near_death_bonus_damage": 14},
	"nadeulmok_finish": {"power": 3.20, "cooldown": 4, "break_shield": 999},
	"kunoichi_shuriken_throw": {"power": 0.85, "cooldown": 0, "kunoichi_mark_gain": 1, "description": "수리검으로 단일 적을 공격하고 표식 1개를 남긴다."},
	"kunoichi_shadow_mark": {"damage_type": "고정", "power": 0.75, "cooldown": 1, "kunoichi_mark_gain": 2, "description": "그림자를 새겨 고정 피해를 주고 표식 2개를 남긴다."},
	"kunoichi_smoke_screen": {"effect_type": "flat_damage_reduction", "flat_damage_reduction": 6, "cooldown": 2, "description": "연막에 숨어 이번 적 턴에 받는 피해를 6 줄인다."},
	"kunoichi_vital_cut": {"power": 1.25, "cooldown": 2, "near_death_bonus_damage": 0, "execute_threshold_percent": 0, "kunoichi_mark_consume_power": 0.35, "reset_cooldown_on_mark_kill": true, "description": "표식을 전부 회수해 큰 피해를 주고 회수 처치 시 쿨타임이 초기화된다."},
	"kunoichi_low_sweep": {"power": 0.95, "cooldown": 1, "break_shield": 4, "kunoichi_mark_gain": 1, "description": "낮게 베어 방어 4를 제거하고 표식 1개를 남긴다."},
	"kunoichi_afterimage_step": {"effect_type": "kunoichi_mark_focus", "kunoichi_next_mark_gain": 1, "damage_bonus_percent": 0, "cooldown": 2, "description": "잔상을 남겨 다음 부여 스킬의 표식을 1개 늘린다."},
	"kunoichi_shadow_needle": {"damage_type": "고정", "power": 0.90, "cooldown": 1, "pierce_shield": true, "kunoichi_mark_gain": 1, "description": "방어를 무시하는 그림자침으로 표식 1개를 남긴다."},
	"kunoichi_mist_rush": {"power": 1.10, "cooldown": 1, "self_shield": 4, "kunoichi_mark_consume_power": 0.22, "description": "표식을 전부 회수해 공격하고 사용 후 방어 4를 얻는다."},
	"dimension_blade": {"power": 0.90, "cooldown": 0, "hit_count": 2},
	"coordinate_spark": {"damage_type": "고정", "power": 0.80, "cooldown": 1, "hit_count": 2, "cooldown_reduction_on_hit": 1},
	"phase_guard": {"effect_type": "party_damage_reduction", "damage_reduction_percent": 35, "cooldown": 3, "description": "아군 전체의 위상을 비틀어 이번 적 턴 피해를 35% 줄인다."},
	"fifty_two_slash": {"power": 1.35, "cooldown": 2, "hit_count": 6},
	"axis_pierce": {"power": 1.00, "cooldown": 1, "hit_count": 2, "pierce_shield": true},
	"dimension_step": {"effect_type": "per_hit_damage_bonus", "flat_damage_per_hit": 2, "damage_bonus_percent": 0, "cooldown": 2, "description": "다음 공격의 각 타격에 추가 피해 2를 더한다."},
	"branch_cut": {"power": 1.05, "cooldown": 2, "hit_count": 2, "target_scope": "all_enemies", "area_damage_percent": 60},
	"last_coordinate": {"damage_type": "고정", "power": 1.15, "cooldown": 2, "near_death_bonus_damage": 0, "execute_threshold_percent": 35, "execute_damage_multiplier": 1.60},
	"shadow_step": {"cooldown": 1},
	"aimed_shot": {"cooldown": 0},
	"wind_arrow": {"cooldown": 2},
	"hawk_eye": {"cooldown": 1},
	"shadow_mark": {"cooldown": 2},
	"rapid_shot": {"cooldown": 2},
	"crow_feather": {"cooldown": 3},
	"gust_shot": {"cooldown": 3},
	"ambush_arrow": {"cooldown": 3},
	"night_crow": {"cooldown": 4}
}

const HEEMIN_SKILL_BALANCE_OVERRIDES := {
	# 희민은 아군이 받은 피해를 잔향으로 저장하고 광역 마법으로 되돌려준다.
	"heemin_book_tap": {"power": 0.75, "cooldown": 0},
	"heemin_chalk_line": {"power": 0.85, "cooldown": 1, "cooldown_reduction_on_hit": 1},
	"heemin_pen_throw": {"power": 0.90, "cooldown": 1, "pierce_shield": true},
	"heemin_hide_desk": {
		"effect_type": "enemy_attack_reduction",
		"enemy_attack_reduction_percent": 50,
		"cooldown": 3,
		"description": "책상 밑으로 숨어 이번 적 턴의 모든 적 공격 피해를 절반으로 줄인다."
	},
	"heemin_eraser_toss": {"power": 0.95, "cooldown": 1, "break_shield": 3},
	"heemin_bag_push": {"power": 1.00, "cooldown": 1, "self_shield": 3},
	"heemin_fluorescent_flicker": {
		"power": 1.05,
		"cooldown": 2,
		"target_scope": "all_enemies",
		"area_damage_percent": 55,
		"consume_team_damage_echo_for_damage": true,
		"description": "형광등을 불안정하게 깜빡여 모든 적을 공격한다. 잔향을 전부 소비해 저장한 피해만큼 추가 피해를 준다."
	},
	"heemin_water_cup": {"power": 1.10, "cooldown": 2, "break_shield": 5},
	"heemin_textbook_push": {"power": 1.30, "cooldown": 1, "break_shield": 4},
	"heemin_watch_mood": {"damage_reduction_percent": 55, "cooldown": 2},
	"heemin_desk_corner": {"power": 1.55, "cooldown": 2, "break_shield": 6},
	"heemin_chalk_dust": {
		"power": 1.35,
		"cooldown": 2,
		"target_scope": "all_enemies",
		"area_damage_percent": 55,
		"consume_team_damage_echo_for_damage": true
	},
	"heemin_breath": {
		"effect_type": "cooldown_reduction",
		"cooldown_reduction": 2,
		"cooldown": 3,
		"description": "심호흡으로 이 스킬을 제외한 쿨타임을 2 줄인다."
	},
	"heemin_careful_throw": {"power": 1.25, "cooldown": 2, "pierce_shield": true},
	"heemin_wet_mop": {"power": 1.90, "cooldown": 2, "self_shield": 4},
	"heemin_curtain_wave": {
		"power": 1.65,
		"cooldown": 3,
		"target_scope": "all_enemies",
		"area_damage_percent": 60,
		"consume_team_damage_echo_for_damage": true
	},
	"heemin_desk_barricade": {"shield": 12, "cooldown": 2},
	"heemin_locker_door": {"power": 2.20, "cooldown": 2, "break_shield": 10},
	"heemin_window_reflect": {"power": 1.80, "cooldown": 2, "cooldown_reduction_on_hit": 1},
	"heemin_stationery_scatter": {
		"power": 1.70,
		"cooldown": 3,
		"hit_count": 3,
		"target_scope": "all_enemies",
		"area_damage_percent": 60,
		"consume_team_damage_echo_for_damage": true
	},
	"heemin_small_nod": {"damage_bonus_percent": 60, "cooldown": 3},
	"heemin_broom_poke": {"power": 2.80, "cooldown": 2, "break_shield": 12},
	"heemin_static_touch": {"power": 2.10, "cooldown": 3, "hit_count": 2},
	"heemin_blind_throw": {
		"power": 2.20,
		"cooldown": 3
	},
	"heemin_classroom_dust": {
		"power": 2.25,
		"cooldown": 3,
		"target_scope": "all_enemies",
		"area_damage_percent": 65,
		"consume_team_damage_echo_for_damage": true
	},
	"heemin_chair_hide": {"damage_reduction_percent": 70, "cooldown": 3},
	"heemin_notebook_corner": {"power": 3.00, "cooldown": 3, "pierce_shield": true},
	"heemin_emergency_light": {
		"power": 2.65,
		"cooldown": 4,
		"target_scope": "all_enemies",
		"area_damage_percent": 65,
		"consume_team_damage_echo_for_damage": true
	},
	"heemin_desperate_push": {
		"power": 2.80,
		"cooldown": 3
	},
	"heemin_final_throw": {
		"power": 3.30,
		"cooldown": 4,
		"pierce_shield": true,
		"reset_cooldown_on_kill": true,
		"description": "마지막이라는 마음으로 던진다. 방어를 무시하고 처치 시 쿨타임이 초기화된다."
	}
}

const NEAR_DEATH_THRESHOLD_PERCENT := 40
const SKILL_RARITY_ORDER := ["일반", "레어", "에픽", "신화", "전설"]
const WEAKNESS_DAMAGE_MULTIPLIER := 1.5
const RESISTANCE_DAMAGE_MULTIPLIER := 0.75


static func get_all_students() -> Array[Dictionary]:
	return [
		{
			"id": "go_ayoung",
			"name": "고아영",
			"school_role": "나들목고 학생",
			"fantasy_class": "기본 폼",
			"level": 5,
			"hp": 42,
			"max_hp": 42,
			"mp": 7,
			"max_mp": 7,
			"attack": 11,
			"magic": 8,
			"texture": preload("res://assets/고아영.png"),
			"region": Rect2(410, 240, 700, 1660),
			"attack_pose_texture": preload("res://assets/battle/ayoung_attack_pose.png"),
			"magic_pose_texture": preload("res://assets/battle/ayoung_magic_pose.png"),
			"hit_pose_texture": preload("res://assets/battle/ayoung_hit_pose.png"),
			"death_sheet": preload("res://assets/battle/ayoung_death_sheet.png"),
			"death_frame_count": 6,
			"battle_role": "기본형",
			"owned_costume_ids": PackedStringArray(["basic_uniform"]),
			"equipped_skill_ids": PackedStringArray(["bag_swing", "chalk_dust", "backpack_guard", "weak_spot_poke"]),
			"learnable_skills": [
				{
					"id": "bag_swing",
					"name": "가방 휘두르기",
					"icon": "▰",
					"costume_id": "basic_uniform",
					"damage_type": "물리",
					"rarity": "일반",
					"damage": 0,
					"power": 0.80,
					"mp_cost": 0,
					"description": "책가방을 휘둘러 공격한다."
				},
				{
					"id": "pencil_case_throw",
					"name": "필통 던지기",
					"icon": "◇",
					"costume_id": "basic_uniform",
					"damage_type": "고정",
					"rarity": "일반",
					"damage": 0,
					"power": 0.70,
					"mp_cost": 3,
					"description": "필통을 던져 확실한 피해를 준다."
				},
				{
					"id": "chalk_dust",
					"name": "분필 가루",
					"icon": "✦",
					"costume_id": "basic_uniform",
					"damage_type": "마법",
					"rarity": "일반",
					"damage": 0,
					"power": 0.85,
					"mp_cost": 3,
					"description": "분필 가루를 흩뿌려 마력 피해를 준다."
				},
				{
					"id": "backpack_guard",
					"name": "책가방 방어",
					"icon": "▣",
					"costume_id": "basic_uniform",
					"damage_type": "보조",
					"effect_type": "shield",
					"shield": 6,
					"rarity": "일반",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 2,
					"description": "책가방을 들어 다음 피해를 최대 6 줄인다."
				},
				{
					"id": "book_corner",
					"name": "책 모서리 찍기",
					"icon": "▰",
					"costume_id": "basic_uniform",
					"damage_type": "물리",
					"rarity": "일반",
					"damage": 0,
					"power": 1.00,
					"mp_cost": 2,
					"description": "두꺼운 책 모서리로 내려친다."
				},
				{
					"id": "catch_breath",
					"name": "숨 고르기",
					"icon": "↻",
					"costume_id": "basic_uniform",
					"damage_type": "보조",
					"effect_type": "mp_restore",
					"restore_mp": 3,
					"rarity": "일반",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 0,
					"description": "호흡을 가다듬어 쿨타임을 3 줄인다."
				},
				{
					"id": "chair_push",
					"name": "의자 밀치기",
					"icon": "»",
					"costume_id": "basic_uniform",
					"damage_type": "물리",
					"rarity": "일반",
					"damage": 0,
					"power": 0.90,
					"mp_cost": 2,
					"description": "주변 의자를 밀어 적을 공격한다."
				},
				{
					"id": "weak_spot_poke",
					"name": "급소 찌르기",
					"icon": "◇",
					"costume_id": "basic_uniform",
					"damage_type": "고정",
					"rarity": "일반",
					"damage": 0,
					"power": 0.95,
					"mp_cost": 3,
					"description": "빈틈을 보고 급하게 찌른다."
				},
				{
					"id": "kunoichi_shuriken_throw",
					"name": "수리검 던지기",
					"icon": "✦",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "물리",
					"rarity": "일반",
					"damage": 0,
					"power": 0.85,
					"mp_cost": 0,
					"description": "작은 수리검을 던져 단일 적을 공격한다."
				},
				{
					"id": "kunoichi_shadow_mark",
					"name": "그림자 표식",
					"icon": "◆",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "마법",
					"rarity": "일반",
					"damage": 0,
					"power": 0.75,
					"mp_cost": 2,
					"restore_mp_on_hit": 1,
					"description": "그림자 기척을 남겨 마력 피해를 주고 쿨타임을 조금 줄인다."
				},
				{
					"id": "kunoichi_smoke_screen",
					"name": "연막",
					"icon": "▣",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "보조",
					"effect_type": "damage_reduction",
					"damage_reduction_percent": 45,
					"rarity": "일반",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 2,
					"description": "짧게 몸을 숨겨 이번 적 턴의 피해를 줄인다."
				},
				{
					"id": "kunoichi_vital_cut",
					"name": "급소 베기",
					"icon": "◇",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "물리",
					"rarity": "일반",
					"damage": 0,
					"power": 1.15,
					"mp_cost": 4,
					"near_death_bonus_damage": 8,
					"description": "빈사 적에게 더 깊게 들어가는 단일 베기."
				},
				{
					"id": "kunoichi_low_sweep",
					"name": "하단 베기",
					"icon": "⌁",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "물리",
					"rarity": "일반",
					"damage": 0,
					"power": 0.95,
					"mp_cost": 2,
					"break_shield": 3,
					"description": "낮게 베어 적의 방어를 조금 깎는다."
				},
				{
					"id": "kunoichi_afterimage_step",
					"name": "잔상 밟기",
					"icon": "⋯",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "보조",
					"effect_type": "damage_bonus",
					"damage_bonus_percent": 35,
					"rarity": "일반",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 2,
					"description": "다음 공격을 더 깊게 넣을 자세를 잡는다."
				},
				{
					"id": "kunoichi_shadow_needle",
					"name": "그림자침",
					"icon": "◆",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "마법",
					"rarity": "일반",
					"damage": 0,
					"power": 0.95,
					"mp_cost": 3,
					"pierce_shield": true,
					"description": "그림자처럼 박히는 침으로 방어를 무시한다."
				},
				{
					"id": "kunoichi_mist_rush",
					"name": "안개 돌진",
					"icon": "∕",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "물리",
					"rarity": "레어",
					"damage": 0,
					"power": 1.05,
					"mp_cost": 3,
					"self_shield": 3,
					"description": "치고 빠지며 공격 후 방어를 조금 얻는다."
				},
				{
					"id": "kunoichi_wire_flick",
					"name": "강선 튕기기",
					"icon": "⌁",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "고정",
					"rarity": "일반",
					"damage": 0,
					"power": 0.72,
					"cooldown": 1,
					"kunoichi_mark_gain": 1,
					"description": "가는 강선을 튕겨 상처에 표식을 남긴다."
				},
				{
					"id": "kunoichi_twin_fang",
					"name": "쌍아 찌르기",
					"icon": "∨",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "물리",
					"rarity": "레어",
					"damage": 0,
					"power": 1.15,
					"cooldown": 1,
					"kunoichi_mark_gain": 1,
					"description": "두 자루의 쿠나이를 한 점에 꽂아 표식을 남긴다."
				},
				{
					"id": "kunoichi_wire_snare",
					"name": "강선 포박",
					"icon": "⌁",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "고정",
					"rarity": "레어",
					"damage": 0,
					"power": 0.95,
					"cooldown": 1,
					"break_shield": 6,
					"kunoichi_mark_gain": 1,
					"description": "강선으로 방어를 찢고 표식을 새긴다."
				},
				{
					"id": "kunoichi_backstab",
					"name": "배후 찌르기",
					"icon": "◇",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "물리",
					"rarity": "레어",
					"damage": 0,
					"power": 1.25,
					"cooldown": 2,
					"kunoichi_mark_consume_power": 0.24,
					"description": "배후로 파고들어 쌓인 표식을 가볍게 회수한다."
				},
				{
					"id": "kunoichi_smoke_needle",
					"name": "연막침",
					"icon": "·",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "고정",
					"rarity": "레어",
					"damage": 0,
					"power": 1.00,
					"cooldown": 1,
					"kunoichi_mark_gain": 2,
					"description": "연막 속에서 침을 꽂아 표식 두 개를 남긴다."
				},
				{
					"id": "kunoichi_wall_step",
					"name": "벽차기",
					"icon": "∕",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "물리",
					"rarity": "레어",
					"damage": 0,
					"power": 1.10,
					"cooldown": 1,
					"self_shield": 4,
					"kunoichi_mark_gain": 1,
					"description": "벽을 차고 비스듬히 덮치며 표식과 방어를 얻는다."
				},
				{
					"id": "kunoichi_decoy_guard",
					"name": "바꿔치기",
					"icon": "▣",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "보조",
					"effect_type": "flat_damage_reduction",
					"flat_damage_reduction": 6,
					"rarity": "레어",
					"damage": 0,
					"power": 0.0,
					"cooldown": 3,
					"description": "허상을 남겨 이번 적 턴에 받는 피해를 6 줄인다."
				},
				{
					"id": "kunoichi_mark_harvest",
					"name": "표식 당기기",
					"icon": "◆",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "고정",
					"rarity": "레어",
					"damage": 0,
					"power": 1.05,
					"cooldown": 2,
					"kunoichi_mark_consume_power": 0.22,
					"description": "그림자 실을 당겨 모든 표식을 안전하게 회수한다."
				},
				{
					"id": "kunoichi_crescent_kunai",
					"name": "초승달 쿠나이",
					"icon": "☾",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "물리",
					"rarity": "에픽",
					"damage": 0,
					"power": 1.45,
					"cooldown": 2,
					"pierce_shield": true,
					"kunoichi_mark_gain": 1,
					"description": "초승달 궤적으로 방어를 지나 표식을 남긴다."
				},
				{
					"id": "kunoichi_shadow_cross",
					"name": "그림자 십자",
					"icon": "×",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "고정",
					"rarity": "에픽",
					"damage": 0,
					"power": 1.35,
					"cooldown": 2,
					"kunoichi_mark_gain": 2,
					"description": "두 그림자를 교차시켜 표식 두 개를 새긴다."
				},
				{
					"id": "kunoichi_wire_execution",
					"name": "강선 절단",
					"icon": "⌁",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "물리",
					"rarity": "에픽",
					"damage": 0,
					"power": 1.55,
					"cooldown": 3,
					"break_shield": 8,
					"kunoichi_mark_consume_power": 0.32,
					"description": "강선을 조여 방어와 표식을 함께 끊어낸다."
				},
				{
					"id": "kunoichi_three_seal",
					"name": "삼중 낙인",
					"icon": "∴",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "고정",
					"rarity": "에픽",
					"damage": 0,
					"power": 0.90,
					"cooldown": 3,
					"kunoichi_mark_gain": 3,
					"description": "세 방향에서 그림자침을 꽂아 표식을 즉시 완성한다."
				},
				{
					"id": "kunoichi_silent_exchange",
					"name": "무음 교대",
					"icon": "⋯",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "보조",
					"effect_type": "kunoichi_mark_focus",
					"kunoichi_next_mark_gain": 2,
					"rarity": "에픽",
					"damage": 0,
					"power": 0.0,
					"cooldown": 2,
					"description": "자리를 바꿔 다음 부여 스킬의 표식을 2개 늘린다."
				},
				{
					"id": "kunoichi_counter_step",
					"name": "반격 보법",
					"icon": "▣",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "보조",
					"effect_type": "shield",
					"shield": 10,
					"rarity": "에픽",
					"damage": 0,
					"power": 0.0,
					"cooldown": 2,
					"description": "반격할 거리를 남기며 방어 10을 얻는다."
				},
				{
					"id": "kunoichi_vanishing_point",
					"name": "소실점 찌르기",
					"icon": "◇",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "고정",
					"rarity": "에픽",
					"damage": 0,
					"power": 1.60,
					"cooldown": 3,
					"pierce_shield": true,
					"kunoichi_mark_consume_power": 0.30,
					"description": "시야의 소실점으로 파고들어 방어와 표식을 관통한다."
				},
				{
					"id": "kunoichi_black_moon",
					"name": "흑월",
					"icon": "●",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "물리",
					"rarity": "신화",
					"damage": 0,
					"power": 1.85,
					"cooldown": 3,
					"kunoichi_mark_gain": 2,
					"description": "검은 달의 궤적을 남겨 강한 피해와 표식 둘을 준다."
				},
				{
					"id": "kunoichi_shadow_prison",
					"name": "그림자 감옥",
					"icon": "▦",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "고정",
					"rarity": "신화",
					"damage": 0,
					"power": 1.45,
					"cooldown": 3,
					"break_shield": 10,
					"kunoichi_mark_gain": 3,
					"description": "그림자 감옥으로 방어를 깨고 표식을 최대치로 만든다."
				},
				{
					"id": "kunoichi_returning_shuriken",
					"name": "회귀 수리검",
					"icon": "↶",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "물리",
					"rarity": "신화",
					"damage": 0,
					"power": 1.60,
					"cooldown": 2,
					"cooldown_reduction_on_hit": 1,
					"kunoichi_mark_gain": 2,
					"description": "되돌아오는 수리검이 표식 둘을 남기고 쿨타임을 줄인다."
				},
				{
					"id": "kunoichi_mist_body",
					"name": "무형의 안개",
					"icon": "▣",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "보조",
					"effect_type": "flat_damage_reduction",
					"flat_damage_reduction": 10,
					"rarity": "신화",
					"damage": 0,
					"power": 0.0,
					"cooldown": 3,
					"description": "몸을 안개로 흩어 이번 적 턴에 받는 피해를 10 줄인다."
				},
				{
					"id": "kunoichi_heart_reap",
					"name": "심장 회수",
					"icon": "◆",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "고정",
					"rarity": "신화",
					"damage": 0,
					"power": 2.05,
					"cooldown": 4,
					"kunoichi_mark_consume_power": 0.38,
					"reset_cooldown_on_mark_kill": true,
					"description": "모든 표식을 심장으로 끌어당겨 큰 고정 피해를 준다."
				},
				{
					"id": "kunoichi_three_mark_execution",
					"name": "삼흔 처형",
					"icon": "◇",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "물리",
					"rarity": "전설",
					"damage": 0,
					"power": 2.45,
					"cooldown": 4,
					"pierce_shield": true,
					"kunoichi_mark_consume_power": 0.50,
					"reset_cooldown_on_mark_kill": true,
					"description": "세 표식을 한 번에 회수해 방어를 무시하는 처형을 완성한다."
				},
				{
					"id": "kunoichi_empty_shadow",
					"name": "무영",
					"icon": "●",
					"costume_id": "ayoung_kunoichi",
					"damage_type": "고정",
					"rarity": "전설",
					"damage": 0,
					"power": 2.20,
					"cooldown": 4,
					"self_shield": 6,
					"cooldown_reduction_on_hit": 1,
					"kunoichi_mark_gain": 3,
					"description": "그림자조차 남기지 않고 표식을 완성한 뒤 거리를 벌린다."
				},
				{
					"id": "dimension_blade",
					"name": "차원검",
					"icon": "╱",
					"costume_id": "ayoung_52dimension",
					"damage_type": "물리",
					"rarity": "일반",
					"damage": 0,
					"power": 0.90,
					"mp_cost": 0,
					"description": "차원검을 가볍게 휘둘러 단일 적을 벤다."
				},
				{
					"id": "coordinate_spark",
					"name": "좌표 스파크",
					"icon": "✦",
					"costume_id": "ayoung_52dimension",
					"damage_type": "마법",
					"rarity": "일반",
					"damage": 0,
					"power": 0.85,
					"mp_cost": 2,
					"restore_mp_on_hit": 1,
					"description": "검 끝의 좌표를 비틀어 마력 피해를 주고 쿨타임을 조금 줄인다."
				},
				{
					"id": "phase_guard",
					"name": "위상 회피",
					"icon": "▣",
					"costume_id": "ayoung_52dimension",
					"damage_type": "보조",
					"effect_type": "damage_reduction",
					"damage_reduction_percent": 45,
					"rarity": "일반",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 2,
					"description": "몸의 위상을 잠깐 어긋나게 해 이번 적 턴의 피해를 줄인다."
				},
				{
					"id": "fifty_two_slash",
					"name": "52연 절단",
					"icon": "◇",
					"costume_id": "ayoung_52dimension",
					"damage_type": "물리",
					"rarity": "일반",
					"damage": 0,
					"power": 1.20,
					"mp_cost": 4,
					"description": "여러 좌표를 겹쳐 단일 적에게 강한 연속 베기를 넣는다."
				},
				{
					"id": "axis_pierce",
					"name": "축 관통",
					"icon": "∕",
					"costume_id": "ayoung_52dimension",
					"damage_type": "물리",
					"rarity": "일반",
					"damage": 0,
					"power": 0.95,
					"mp_cost": 2,
					"pierce_shield": true,
					"description": "방어 축을 피해 찌르는 검격."
				},
				{
					"id": "dimension_step",
					"name": "차원 스텝",
					"icon": "⋯",
					"costume_id": "ayoung_52dimension",
					"damage_type": "보조",
					"effect_type": "damage_bonus",
					"damage_bonus_percent": 35,
					"rarity": "일반",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 2,
					"description": "다음 공격이 더 깊게 들어가도록 위치를 다시 잡는다."
				},
				{
					"id": "branch_cut",
					"name": "분기 베기",
					"icon": "╳",
					"costume_id": "ayoung_52dimension",
					"damage_type": "물리",
					"rarity": "일반",
					"damage": 0,
					"power": 1.00,
					"mp_cost": 3,
					"target_scope": "all_enemies",
					"area_damage_percent": 55,
					"description": "갈라진 궤적으로 모든 적을 얕게 벤다."
				},
				{
					"id": "last_coordinate",
					"name": "마지막 좌표",
					"icon": "◆",
					"costume_id": "ayoung_52dimension",
					"damage_type": "마법",
					"rarity": "레어",
					"damage": 0,
					"power": 1.05,
					"mp_cost": 3,
					"near_death_bonus_damage": 7,
					"description": "빈사 적의 남은 좌표를 끊어 더 큰 피해를 준다."
				},
				{
					"id": "dimension_echo",
					"name": "차원 잔향",
					"icon": "≋",
					"costume_id": "ayoung_52dimension",
					"damage_type": "고정",
					"rarity": "일반",
					"power": 0.80,
					"cooldown": 1,
					"hit_count": 3,
					"description": "같은 좌표를 세 번 스쳐 고정 피해를 남긴다."
				},
				{
					"id": "parallel_edge",
					"name": "평행선 베기",
					"icon": "∥",
					"costume_id": "ayoung_52dimension",
					"damage_type": "물리",
					"rarity": "레어",
					"power": 1.15,
					"cooldown": 1,
					"hit_count": 3,
					"description": "평행한 세 궤도에서 동시에 검격을 겹친다."
				},
				{
					"id": "phase_skewer",
					"name": "위상 관통",
					"icon": "⇥",
					"costume_id": "ayoung_52dimension",
					"damage_type": "고정",
					"rarity": "레어",
					"power": 1.10,
					"cooldown": 2,
					"hit_count": 3,
					"pierce_shield": true,
					"description": "방어와 어긋난 위상에서 세 번 찔러 들어간다."
				},
				{
					"id": "axis_breaker",
					"name": "축 붕괴",
					"icon": "⌁",
					"costume_id": "ayoung_52dimension",
					"damage_type": "물리",
					"rarity": "레어",
					"power": 1.20,
					"cooldown": 2,
					"hit_count": 4,
					"break_shield": 6,
					"description": "방어를 지탱하는 축을 네 번 끊어낸다."
				},
				{
					"id": "coordinate_rain",
					"name": "좌표우",
					"icon": "⋮",
					"costume_id": "ayoung_52dimension",
					"damage_type": "마법",
					"rarity": "레어",
					"power": 1.10,
					"cooldown": 2,
					"hit_count": 3,
					"target_scope": "all_enemies",
					"area_damage_percent": 55,
					"description": "적진 위에 세 겹의 좌표 칼날을 떨어뜨린다."
				},
				{
					"id": "folded_guard",
					"name": "접힌 방벽",
					"icon": "▱",
					"costume_id": "ayoung_52dimension",
					"damage_type": "보조",
					"rarity": "레어",
					"effect_type": "shield",
					"shield": 10,
					"cooldown": 2,
					"description": "공간을 접어 다음 피해를 막는 방벽을 세운다."
				},
				{
					"id": "coordinate_overclock",
					"name": "좌표 과속",
					"icon": "≫",
					"costume_id": "ayoung_52dimension",
					"damage_type": "보조",
					"rarity": "레어",
					"effect_type": "dimension_overclock",
					"extra_hits": 2,
					"flat_damage_per_hit": 1,
					"cooldown": 3,
					"description": "다음 공격의 좌표를 늘려 2타와 타격당 피해 1을 더한다."
				},
				{
					"id": "returning_vector",
					"name": "회귀 벡터",
					"icon": "↶",
					"costume_id": "ayoung_52dimension",
					"damage_type": "고정",
					"rarity": "레어",
					"power": 1.25,
					"cooldown": 2,
					"hit_count": 4,
					"self_shield": 3,
					"description": "되돌아오는 네 궤도로 베고 안전한 좌표로 복귀한다."
				},
				{
					"id": "cross_axis_slash",
					"name": "교차축 연참",
					"icon": "※",
					"costume_id": "ayoung_52dimension",
					"damage_type": "물리",
					"rarity": "에픽",
					"power": 1.45,
					"cooldown": 2,
					"hit_count": 5,
					"description": "교차하는 다섯 축에서 연속으로 베어낸다."
				},
				{
					"id": "phase_accelerator",
					"name": "위상 가속",
					"icon": "⌬",
					"costume_id": "ayoung_52dimension",
					"damage_type": "보조",
					"rarity": "에픽",
					"effect_type": "dimension_overclock",
					"extra_hits": 3,
					"flat_damage_per_hit": 2,
					"cooldown": 3,
					"description": "다음 공격에 3타를 겹치고 각 타격 피해를 2 높인다."
				},
				{
					"id": "split_horizon",
					"name": "분할 지평선",
					"icon": "≠",
					"costume_id": "ayoung_52dimension",
					"damage_type": "마법",
					"rarity": "에픽",
					"power": 1.45,
					"cooldown": 3,
					"hit_count": 6,
					"target_scope": "all_enemies",
					"area_damage_percent": 60,
					"description": "지평선을 여섯 갈래로 분할해 모든 적을 가른다."
				},
				{
					"id": "zero_point_barrage",
					"name": "영점 난무",
					"icon": "⊙",
					"costume_id": "ayoung_52dimension",
					"damage_type": "고정",
					"rarity": "에픽",
					"power": 1.55,
					"cooldown": 3,
					"hit_count": 7,
					"pierce_shield": true,
					"description": "영점에 겹친 일곱 검격으로 방어를 통과한다."
				},
				{
					"id": "broken_coordinate",
					"name": "파손 좌표",
					"icon": "⌗",
					"costume_id": "ayoung_52dimension",
					"damage_type": "물리",
					"rarity": "에픽",
					"power": 1.60,
					"cooldown": 3,
					"hit_count": 4,
					"break_shield": 10,
					"description": "깨진 좌표 파편 네 개로 적의 방어를 무너뜨린다."
				},
				{
					"id": "recursive_blade",
					"name": "재귀검",
					"icon": "↻",
					"costume_id": "ayoung_52dimension",
					"damage_type": "물리",
					"rarity": "에픽",
					"power": 1.50,
					"cooldown": 3,
					"hit_count": 5,
					"cooldown_reduction_on_hit": 1,
					"description": "다섯 번 반복되는 검격으로 다른 좌표를 빠르게 복구한다."
				},
				{
					"id": "phase_resonance",
					"name": "위상 공명",
					"icon": "◈",
					"costume_id": "ayoung_52dimension",
					"damage_type": "마법",
					"rarity": "에픽",
					"power": 1.45,
					"cooldown": 2,
					"hit_count": 4,
					"self_shield": 6,
					"description": "네 번 공명하는 위상파를 쏘고 잔류 위상으로 몸을 지킨다."
				},
				{
					"id": "thirteen_fold_cut",
					"name": "13중 절단",
					"icon": "≡",
					"costume_id": "ayoung_52dimension",
					"damage_type": "물리",
					"rarity": "신화",
					"power": 2.00,
					"cooldown": 3,
					"hit_count": 13,
					"description": "열세 개 차원을 포개 한 호흡에 모두 절단한다."
				},
				{
					"id": "closed_loop",
					"name": "폐곡선",
					"icon": "∞",
					"costume_id": "ayoung_52dimension",
					"damage_type": "고정",
					"rarity": "신화",
					"power": 1.85,
					"cooldown": 3,
					"hit_count": 8,
					"cooldown_reduction_on_hit": 1,
					"description": "닫힌 궤도를 여덟 번 순환하며 좌표를 회복한다."
				},
				{
					"id": "coordinate_collapse",
					"name": "좌표 붕괴",
					"icon": "⊛",
					"costume_id": "ayoung_52dimension",
					"damage_type": "마법",
					"rarity": "신화",
					"power": 1.85,
					"cooldown": 4,
					"hit_count": 7,
					"target_scope": "all_enemies",
					"area_damage_percent": 65,
					"description": "전장의 좌표를 일곱 번 붕괴시켜 모든 적을 휩쓴다."
				},
				{
					"id": "infinite_refraction",
					"name": "무한 굴절",
					"icon": "⧖",
					"costume_id": "ayoung_52dimension",
					"damage_type": "보조",
					"rarity": "신화",
					"effect_type": "dimension_overclock",
					"extra_hits": 4,
					"flat_damage_per_hit": 3,
					"cooldown": 4,
					"description": "다음 공격을 무한 굴절시켜 4타와 타격당 피해 3을 더한다."
				},
				{
					"id": "outside_axis",
					"name": "축외 참격",
					"icon": "⟋",
					"costume_id": "ayoung_52dimension",
					"damage_type": "고정",
					"rarity": "신화",
					"power": 2.25,
					"cooldown": 4,
					"hit_count": 6,
					"pierce_shield": true,
					"break_shield": 12,
					"description": "존재하지 않는 축에서 여섯 번 베어 방어를 지운다."
				},
				{
					"id": "open_52nd_dimension",
					"name": "제52차원 개방",
					"icon": "52",
					"costume_id": "ayoung_52dimension",
					"damage_type": "물리",
					"rarity": "전설",
					"power": 2.80,
					"cooldown": 4,
					"hit_count": 16,
					"self_shield": 8,
					"description": "제52차원의 문을 열어 열여섯 검격을 쏟고 위상을 두른다."
				},
				{
					"id": "worldline_severance",
					"name": "세계선 절단",
					"icon": "〆",
					"costume_id": "ayoung_52dimension",
					"damage_type": "고정",
					"rarity": "전설",
					"power": 2.80,
					"cooldown": 5,
					"hit_count": 20,
					"pierce_shield": true,
					"cooldown_reduction_on_kill": 2,
					"description": "스무 개 세계선을 한 점에 모아 끊고 처치하면 쿨타임이 2 줄어든다."
				},
				{
					"id": "escape_opening",
					"name": "도망칠 틈",
					"icon": "↘",
					"costume_id": "basic_uniform",
					"damage_type": "보조",
					"effect_type": "damage_reduction",
					"damage_reduction_percent": 50,
					"rarity": "레어",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 3,
					"description": "이번 적 턴 동안 받는 피해를 50% 줄인다."
				},
				{
					"id": "brace_up",
					"name": "각오 다지기",
					"icon": "▲",
					"costume_id": "basic_uniform",
					"damage_type": "보조",
					"effect_type": "damage_bonus",
					"damage_bonus_percent": 40,
					"rarity": "레어",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 3,
					"description": "다음 공격 스킬 피해가 40% 증가한다."
				},
				{
					"id": "fire_extinguisher",
					"name": "소화기 분사",
					"icon": "✦",
					"costume_id": "basic_uniform",
					"damage_type": "마법",
					"rarity": "레어",
					"damage": 0,
					"power": 1.15,
					"mp_cost": 4,
					"description": "소화기를 분사해 적을 밀어낸다."
				},
				{
					"id": "desk_push",
					"name": "책상 밀기",
					"icon": "»",
					"costume_id": "basic_uniform",
					"damage_type": "물리",
					"rarity": "레어",
					"damage": 0,
					"power": 1.25,
					"mp_cost": 5,
					"description": "책상을 강하게 밀어 충돌시킨다."
				},
				{
					"id": "eraser_throw",
					"name": "지우개 던지기",
					"icon": "◇",
					"costume_id": "basic_uniform",
					"damage_type": "고정",
					"rarity": "레어",
					"damage": 0,
					"power": 1.15,
					"mp_cost": 3,
					"description": "지우개를 빠르게 던져 확실한 피해를 준다."
				},
				{
					"id": "sneaker_kick",
					"name": "운동화 걷어차기",
					"icon": "▰",
					"costume_id": "basic_uniform",
					"damage_type": "물리",
					"rarity": "레어",
					"damage": 0,
					"power": 1.15,
					"mp_cost": 4,
					"description": "운동화 끝으로 힘껏 걷어찬다."
				},
				{
					"id": "tray_bounce",
					"name": "급식판 튕기기",
					"icon": "◇",
					"costume_id": "basic_uniform",
					"damage_type": "고정",
					"rarity": "레어",
					"damage": 0,
					"power": 1.25,
					"mp_cost": 4,
					"description": "급식판을 튕겨 흔들림 없는 피해를 준다."
				},
				{
					"id": "wet_mop_swing",
					"name": "젖은 걸레 휘두르기",
					"icon": "✦",
					"costume_id": "basic_uniform",
					"damage_type": "마법",
					"rarity": "레어",
					"damage": 0,
					"power": 1.30,
					"mp_cost": 5,
					"description": "젖은 걸레를 휘둘러 묘한 마력 피해를 준다."
				},
				{
					"id": "locker_shove",
					"name": "사물함 밀치기",
					"icon": "▰",
					"costume_id": "basic_uniform",
					"damage_type": "물리",
					"rarity": "에픽",
					"damage": 0,
					"power": 1.45,
					"mp_cost": 5,
					"description": "사물함 문을 거칠게 밀어붙인다."
				},
				{
					"id": "hallway_dash",
					"name": "복도 질주",
					"icon": "»",
					"costume_id": "basic_uniform",
					"damage_type": "물리",
					"rarity": "에픽",
					"damage": 0,
					"power": 1.35,
					"mp_cost": 4,
					"description": "복도를 뛰던 기세로 그대로 들이받는다."
				},
				{
					"id": "test_paper_flurry",
					"name": "시험지 난사",
					"icon": "◇",
					"costume_id": "basic_uniform",
					"damage_type": "고정",
					"rarity": "에픽",
					"damage": 0,
					"power": 1.45,
					"mp_cost": 5,
					"description": "시험지를 흩뿌려 시야를 흔들고 찌른다."
				},
				{
					"id": "window_reflection",
					"name": "창문 반사광",
					"icon": "✦",
					"costume_id": "basic_uniform",
					"damage_type": "마법",
					"rarity": "에픽",
					"damage": 0,
					"power": 1.55,
					"mp_cost": 6,
					"description": "창문에 비친 빛을 모아 마력 피해를 준다."
				},
				{
					"id": "classroom_barricade",
					"name": "교실 바리케이드",
					"icon": "▣",
					"costume_id": "basic_uniform",
					"damage_type": "보조",
					"effect_type": "shield",
					"shield": 12,
					"rarity": "에픽",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 5,
					"description": "책상과 의자로 급히 바리케이드를 만든다."
				},
				{
					"id": "broom_smash",
					"name": "빗자루 스매시",
					"icon": "▰",
					"costume_id": "basic_uniform",
					"damage_type": "물리",
					"rarity": "에픽",
					"damage": 0,
					"power": 1.70,
					"mp_cost": 6,
					"description": "빗자루를 크게 휘둘러 내려친다."
				},
				{
					"id": "chalk_storm",
					"name": "분필 폭풍",
					"icon": "✦",
					"costume_id": "basic_uniform",
					"damage_type": "마법",
					"rarity": "에픽",
					"damage": 0,
					"power": 1.75,
					"mp_cost": 7,
					"description": "분필 가루를 폭풍처럼 일으켜 공격한다."
				},
				{
					"id": "opening_calculation",
					"name": "빈틈 계산",
					"icon": "▲",
					"costume_id": "basic_uniform",
					"damage_type": "보조",
					"effect_type": "damage_bonus",
					"damage_bonus_percent": 55,
					"rarity": "신화",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 5,
					"description": "적의 빈틈을 계산해 다음 공격 피해를 55% 올린다."
				},
				{
					"id": "weak_spot_combo",
					"name": "급소 연타",
					"icon": "◇",
					"costume_id": "basic_uniform",
					"damage_type": "고정",
					"rarity": "신화",
					"damage": 0,
					"power": 1.75,
					"mp_cost": 7,
					"description": "짧게 파고들어 급소를 연속으로 찌른다."
				},
				{
					"id": "book_pile_throw",
					"name": "책더미 투척",
					"icon": "▰",
					"costume_id": "basic_uniform",
					"damage_type": "물리",
					"rarity": "신화",
					"damage": 0,
					"power": 2.00,
					"mp_cost": 8,
					"description": "쌓인 책더미를 한꺼번에 던진다."
				},
				{
					"id": "extinguisher_burst",
					"name": "소화기 난사",
					"icon": "✦",
					"costume_id": "basic_uniform",
					"damage_type": "마법",
					"rarity": "신화",
					"damage": 0,
					"power": 2.10,
					"mp_cost": 9,
					"description": "소화기를 난사해 거센 압력 피해를 준다."
				},
				{
					"id": "hold_ground",
					"name": "버티기",
					"icon": "▣",
					"costume_id": "basic_uniform",
					"damage_type": "보조",
					"effect_type": "damage_reduction",
					"damage_reduction_percent": 65,
					"rarity": "신화",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 6,
					"description": "이번 적 턴에 받는 피해를 65% 줄인다."
				},
				{
					"id": "resolve_strike",
					"name": "결심의 일격",
					"icon": "◇",
					"costume_id": "basic_uniform",
					"damage_type": "고정",
					"rarity": "전설",
					"damage": 0,
					"power": 2.45,
					"mp_cost": 10,
					"description": "망설임 없이 찔러 확정적인 큰 피해를 준다."
				},
				{
					"id": "nadeulmok_finish",
					"name": "나들목식 마무리",
					"icon": "▰",
					"costume_id": "basic_uniform",
					"damage_type": "물리",
					"rarity": "전설",
					"damage": 0,
					"power": 3.00,
					"mp_cost": 13,
					"description": "가방과 책상을 모두 써서 끝장을 낸다."
				},
				{
					"id": "shadow_step",
					"name": "그림자걸음",
					"icon": "◐",
					"damage_type": "고정",
					"rarity": "일반",
					"damage": 8,
					"power": 0.85,
					"mp_cost": 3,
					"description": "그림자 속으로 빠르게 파고들어 찌른다."
				},
				{
					"id": "aimed_shot",
					"name": "조준 사격",
					"icon": "⌖",
					"damage_type": "물리",
					"rarity": "일반",
					"damage": 8,
					"power": 0.75,
					"mp_cost": 0,
					"description": "숨을 고르고 단일 적을 정확히 맞힌다."
				},
				{
					"id": "wind_arrow",
					"name": "바람 화살",
					"icon": "➤",
					"damage_type": "마법",
					"rarity": "레어",
					"damage": 12,
					"power": 1.20,
					"mp_cost": 4,
					"description": "바람을 감은 화살로 약한 충격을 준다."
				},
				{
					"id": "hawk_eye",
					"name": "매의 눈",
					"icon": "◉",
					"damage_type": "보조",
					"rarity": "레어",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 2,
					"description": "다음 공격을 위해 적의 빈틈을 읽는다."
				},
				{
					"id": "shadow_mark",
					"name": "그림자 표식",
					"icon": "◇",
					"damage_type": "고정",
					"rarity": "에픽",
					"damage": 10,
					"power": 1.05,
					"mp_cost": 5,
					"description": "적에게 그림자 표식을 새겨 방어를 무시한다."
				},
				{
					"id": "rapid_shot",
					"name": "연속 사격",
					"icon": "≫",
					"damage_type": "물리",
					"rarity": "에픽",
					"damage": 16,
					"power": 1.45,
					"mp_cost": 6,
					"description": "빠르게 두 발을 이어 쏜다."
				},
				{
					"id": "crow_feather",
					"name": "까마귀 깃털",
					"icon": "✦",
					"damage_type": "마법",
					"rarity": "신화",
					"damage": 18,
					"power": 1.70,
					"mp_cost": 7,
					"description": "검은 깃털을 날려 마력 피해를 준다."
				},
				{
					"id": "gust_shot",
					"name": "질풍 사격",
					"icon": "➤",
					"damage_type": "물리",
					"rarity": "신화",
					"damage": 22,
					"power": 2.00,
					"mp_cost": 8,
					"description": "질풍처럼 빠른 화살을 날린다."
				},
				{
					"id": "ambush_arrow",
					"name": "암습 화살",
					"icon": "◐",
					"damage_type": "고정",
					"rarity": "전설",
					"damage": 26,
					"power": 2.65,
					"mp_cost": 9,
					"description": "어둠 속에서 급소를 노린다."
				},
				{
					"id": "night_crow",
					"name": "밤까마귀 강림",
					"icon": "♛",
					"damage_type": "고정",
					"rarity": "전설",
					"damage": 36,
					"power": 3.70,
					"mp_cost": 14,
					"description": "밤까마귀의 힘으로 방어를 뚫는 일격을 날린다."
				}
			],
			"profile": "특별한 능력 없이 코스튬에 의존해 싸우는 평범한 학생."
		},
		{
			"id": "oh_heemin",
			"name": "오희민",
			"school_role": "나들목고 학생",
			"fantasy_class": "소심한 마도 학생",
			"level": 5,
			"hp": 38,
			"max_hp": 38,
			"mp": 8,
			"max_mp": 8,
			"attack": 4,
			"magic": 15,
			"texture": preload("res://assets/오희민.png"),
			"region": Rect2(430, 300, 650, 1580),
			"attack_pose_texture": preload("res://assets/battle/heemin_attack_pose.png"),
			"magic_pose_texture": preload("res://assets/battle/heemin_magic_pose.png"),
			"hit_pose_texture": preload("res://assets/battle/heemin_hit_pose.png"),
			"death_sheet": preload("res://assets/battle/heemin_death_sheet.png"),
			"death_frame_count": 5,
			"battle_role": "광역 공명 마법사",
			"equipped_skill_ids": PackedStringArray(["heemin_book_tap", "heemin_chalk_line", "heemin_hide_desk", "heemin_fluorescent_flicker"]),
			"learnable_skills": [
				{
					"id": "heemin_book_tap",
					"name": "책 모서리 톡",
					"icon": "·",
					"damage_type": "물리",
					"rarity": "일반",
					"damage": 0,
					"power": 0.65,
					"mp_cost": 0,
					"description": "들고 있던 책 모서리로 조심스럽게 친다."
				},
				{
					"id": "heemin_chalk_line",
					"name": "분필선 긋기",
					"icon": "·",
					"damage_type": "마법",
					"rarity": "일반",
					"damage": 0,
					"power": 0.75,
					"mp_cost": 3,
					"description": "분필로 급히 선을 그어 작은 마력 피해를 준다."
				},
				{
					"id": "heemin_pen_throw",
					"name": "펜 던지기",
					"icon": "·",
					"damage_type": "고정",
					"rarity": "일반",
					"damage": 0,
					"power": 0.65,
					"mp_cost": 3,
					"description": "당황해서 쥔 펜을 그대로 던진다."
				},
				{
					"id": "heemin_hide_desk",
					"name": "책상 밑 숨기",
					"icon": "·",
					"damage_type": "보조",
					"rarity": "일반",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 2,
					"effect_type": "enemy_attack_reduction",
					"enemy_attack_reduction_percent": 50,
					"cooldown": 3,
					"description": "책상 밑으로 숨어 이번 적 턴의 적 공격 피해를 50% 줄인다."
				},
				{
					"id": "heemin_eraser_toss",
					"name": "지우개 던지기",
					"icon": "·",
					"damage_type": "고정",
					"rarity": "일반",
					"damage": 0,
					"power": 0.80,
					"mp_cost": 2,
					"description": "작은 지우개를 던져 확실한 피해를 준다."
				},
				{
					"id": "heemin_bag_push",
					"name": "가방 밀치기",
					"icon": "·",
					"damage_type": "물리",
					"rarity": "일반",
					"damage": 0,
					"power": 0.85,
					"mp_cost": 2,
					"description": "가방을 앞으로 내밀어 밀쳐낸다."
				},
				{
					"id": "heemin_fluorescent_flicker",
					"name": "형광등 깜빡임",
					"icon": "·",
					"damage_type": "마법",
					"rarity": "일반",
					"damage": 0,
					"power": 0.95,
					"mp_cost": 3,
					"description": "겁먹은 순간 형광등이 깜빡이며 적을 흔든다."
				},
				{
					"id": "heemin_water_cup",
					"name": "물컵 튀기기",
					"icon": "·",
					"damage_type": "마법",
					"rarity": "일반",
					"damage": 0,
					"power": 1.05,
					"mp_cost": 5,
					"description": "물컵을 엎질러 튄 물에 마력이 섞인다."
				},
				{
					"id": "heemin_textbook_push",
					"name": "교과서 밀기",
					"icon": "·",
					"damage_type": "물리",
					"rarity": "레어",
					"damage": 0,
					"power": 1.05,
					"mp_cost": 3,
					"description": "두꺼운 교과서를 양손으로 밀어붙인다."
				},
				{
					"id": "heemin_watch_mood",
					"name": "눈치 보기",
					"icon": "·",
					"damage_type": "보조",
					"rarity": "레어",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 4,
					"effect_type": "damage_reduction",
					"damage_reduction_percent": 45,
					"description": "상대 움직임을 살펴 이번 적 턴 피해를 45% 줄인다."
				},
				{
					"id": "heemin_desk_corner",
					"name": "책상 모서리 밀기",
					"icon": "·",
					"damage_type": "물리",
					"rarity": "레어",
					"damage": 0,
					"power": 1.20,
					"mp_cost": 4,
					"description": "책상 모서리를 잡고 짧게 밀어친다."
				},
				{
					"id": "heemin_chalk_dust",
					"name": "분필가루 털기",
					"icon": "·",
					"damage_type": "마법",
					"rarity": "레어",
					"damage": 0,
					"power": 1.20,
					"mp_cost": 7,
					"description": "분필가루를 털어 작은 마력 먼지를 일으킨다."
				},
				{
					"id": "heemin_breath",
					"name": "심호흡",
					"icon": "·",
					"damage_type": "보조",
					"rarity": "레어",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 0,
					"effect_type": "mp_restore",
					"restore_mp": 4,
					"description": "심호흡으로 쿨타임을 4 줄인다."
				},
				{
					"id": "heemin_careful_throw",
					"name": "조심히 던지기",
					"icon": "·",
					"damage_type": "고정",
					"rarity": "레어",
					"damage": 0,
					"power": 1.10,
					"mp_cost": 4,
					"description": "거리와 타이밍을 보고 조심히 물건을 던진다."
				},
				{
					"id": "heemin_wet_mop",
					"name": "젖은 걸레 툭",
					"icon": "·",
					"damage_type": "물리",
					"rarity": "에픽",
					"damage": 0,
					"power": 1.35,
					"mp_cost": 5,
					"description": "젖은 걸레를 들고 짧게 휘두른다."
				},
				{
					"id": "heemin_curtain_wave",
					"name": "커튼 흔들기",
					"icon": "·",
					"damage_type": "마법",
					"rarity": "에픽",
					"damage": 0,
					"power": 1.45,
					"mp_cost": 8,
					"description": "커튼을 흔들어 그림자와 먼지로 적을 흐트러뜨린다."
				},
				{
					"id": "heemin_desk_barricade",
					"name": "책상 뒤 숨기",
					"icon": "·",
					"damage_type": "보조",
					"rarity": "에픽",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 5,
					"effect_type": "shield",
					"shield": 10,
					"description": "책상 뒤에 숨어 다음 피해를 최대 10 줄인다."
				},
				{
					"id": "heemin_locker_door",
					"name": "사물함 문치기",
					"icon": "·",
					"damage_type": "물리",
					"rarity": "에픽",
					"damage": 0,
					"power": 1.55,
					"mp_cost": 6,
					"description": "사물함 문을 밀어 금속음과 함께 부딪힌다."
				},
				{
					"id": "heemin_window_reflect",
					"name": "창문 반사",
					"icon": "·",
					"damage_type": "마법",
					"rarity": "에픽",
					"damage": 0,
					"power": 1.70,
					"mp_cost": 11,
					"description": "창문에 비친 빛을 적 쪽으로 돌린다."
				},
				{
					"id": "heemin_stationery_scatter",
					"name": "필기구 흩뿌리기",
					"icon": "·",
					"damage_type": "고정",
					"rarity": "에픽",
					"damage": 0,
					"power": 1.55,
					"mp_cost": 6,
					"description": "필기구를 흩뿌려 방향을 예측하기 어렵게 만든다."
				},
				{
					"id": "heemin_small_nod",
					"name": "작게 끄덕이기",
					"icon": "·",
					"damage_type": "보조",
					"rarity": "에픽",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 5,
					"effect_type": "damage_bonus",
					"damage_bonus_percent": 50,
					"description": "스스로 작게 끄덕이며 다음 공격 피해를 50% 올린다."
				},
				{
					"id": "heemin_broom_poke",
					"name": "빗자루 콕",
					"icon": "·",
					"damage_type": "물리",
					"rarity": "신화",
					"damage": 0,
					"power": 1.80,
					"mp_cost": 7,
					"description": "빗자루 끝으로 멀리서 콕 찌른다."
				},
				{
					"id": "heemin_static_touch",
					"name": "정전기 손끝",
					"icon": "·",
					"damage_type": "마법",
					"rarity": "신화",
					"damage": 0,
					"power": 1.90,
					"mp_cost": 12,
					"description": "손끝에 모인 정전기로 적을 찌릿하게 만든다."
				},
				{
					"id": "heemin_blind_throw",
					"name": "눈감고 던지기",
					"icon": "·",
					"damage_type": "고정",
					"rarity": "신화",
					"damage": 0,
					"power": 1.85,
					"mp_cost": 7,
					"description": "무서워서 눈을 감고 던졌는데 이상하게 맞는다."
				},
				{
					"id": "heemin_classroom_dust",
					"name": "교실 먼지",
					"icon": "·",
					"damage_type": "마법",
					"rarity": "신화",
					"damage": 0,
					"power": 2.10,
					"mp_cost": 13,
					"description": "교실 먼지를 일으켜 마력과 함께 퍼뜨린다."
				},
				{
					"id": "heemin_chair_hide",
					"name": "의자 뒤 숨기",
					"icon": "·",
					"damage_type": "보조",
					"rarity": "신화",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 7,
					"effect_type": "damage_reduction",
					"damage_reduction_percent": 65,
					"description": "의자 뒤에 숨어 이번 적 턴 피해를 65% 줄인다."
				},
				{
					"id": "heemin_notebook_corner",
					"name": "노트 모서리",
					"icon": "·",
					"damage_type": "물리",
					"rarity": "신화",
					"damage": 0,
					"power": 2.10,
					"mp_cost": 9,
					"description": "노트 모서리를 세워 짧게 찌른다."
				},
				{
					"id": "heemin_emergency_light",
					"name": "비상등 깜빡임",
					"icon": "·",
					"damage_type": "마법",
					"rarity": "신화",
					"damage": 0,
					"power": 2.45,
					"mp_cost": 16,
					"description": "비상등이 깜빡이며 적의 감각을 흔든다."
				},
				{
					"id": "heemin_desperate_push",
					"name": "필사적으로 밀기",
					"icon": "·",
					"damage_type": "고정",
					"rarity": "전설",
					"damage": 0,
					"power": 2.35,
					"mp_cost": 10,
					"description": "겁에 질린 채 온 힘을 다해 밀쳐낸다."
				},
				{
					"id": "heemin_final_throw",
					"name": "마지막 던지기",
					"icon": "·",
					"damage_type": "고정",
					"rarity": "전설",
					"damage": 0,
					"power": 2.80,
					"mp_cost": 15,
					"description": "손에 잡힌 것을 마지막이라는 마음으로 던진다."
				}
			],
			"profile": "아군이 받은 피해의 잔향을 모아 광역 마법으로 되돌려주는 학생."
		},
		{
			"id": "jeong_donghyeon",
			"name": "정동현",
			"school_role": "나들목고 학생",
			"fantasy_class": "철권 기사",
			"level": 5,
			"hp": 55,
			"max_hp": 55,
			"mp": 6,
			"max_mp": 6,
			"attack": 13,
			"magic": 5,
			"texture": preload("res://assets/정동현.png"),
			"region": Rect2(390, 130, 720, 1710),
			"battle_role": "전열 탱커",
			"equipped_skill_ids": PackedStringArray(["iron_punch", "flame_fist", "guard_stance", "taunt"]),
			"learnable_skills": [
				{
					"id": "iron_punch",
					"name": "책상 밀치기",
					"icon": "▰",
					"damage_type": "물리",
					"rarity": "일반",
					"damage": 8,
					"power": 0.65,
					"mp_cost": 0,
					"description": "앞자리 책상을 밀어 단일 적을 친다."
				},
				{
					"id": "taunt",
					"name": "앞장서기",
					"icon": "!",
					"damage_type": "보조",
					"rarity": "일반",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 3,
					"effect_type": "damage_reduction",
					"damage_reduction_percent": 45,
					"description": "괜히 앞으로 나서 이번 적 턴의 피해를 줄인다."
				},
				{
					"id": "flame_fist",
					"name": "분필가루 날리기",
					"icon": "·",
					"damage_type": "마법",
					"rarity": "레어",
					"damage": 11,
					"power": 1.35,
					"mp_cost": 3,
					"description": "분필가루를 흩뿌려 작은 마력 피해를 준다."
				},
				{
					"id": "guard_stance",
					"name": "가방 막기",
					"icon": "▣",
					"damage_type": "보조",
					"rarity": "레어",
					"damage": 0,
					"power": 0.0,
					"mp_cost": 2,
					"effect_type": "shield",
					"shield": 6,
					"description": "가방을 들어 다음 피해를 막는다."
				}
			],
			"profile": "전열에서 버티며 강하게 밀어붙이는 근접 탱커."
		}
	]


static func get_student_by_id(student_id: String) -> Dictionary:
	var students := get_all_students()
	for student: Dictionary in students:
		if String(student["id"]) == student_id:
			return student
	return {}


static func get_costumes_for_student(student_id: String) -> Array[Dictionary]:
	if student_id != "go_ayoung":
		return []
	return [
		{
			"id": "basic_uniform",
			"name": "학생",
			"rarity": "기본",
			"fantasy_class": "기본 폼",
			"battle_role": "기본형",
			"description": "가방과 교실 물건으로 버티는 기본 전투복.",
			"texture": preload("res://assets/고아영.png"),
			"region": Rect2(410, 240, 700, 1660),
			"hp": 42,
			"max_hp": 42,
			"mp": 7,
			"max_mp": 7,
			"attack": 11,
			"magic": 8,
			"attack_pose_texture": preload("res://assets/battle/ayoung_attack_pose.png"),
			"magic_pose_texture": preload("res://assets/battle/ayoung_magic_pose.png"),
			"hit_pose_texture": preload("res://assets/battle/ayoung_hit_pose.png"),
			"death_sheet": preload("res://assets/battle/ayoung_death_sheet.png"),
			"death_frame_count": 6,
			"equipped_skill_ids": PackedStringArray(["bag_swing", "chalk_dust", "backpack_guard", "weak_spot_poke"])
		},
		{
			"id": "ayoung_kunoichi",
			"name": "쿠노이치",
			"rarity": "레어",
			"fantasy_class": "쿠노이치",
			"battle_role": "표식 축적·회수 암살",
			"description": "표식을 최대 3개까지 쌓아 공격력을 높이고 원하는 순간 회수해 단일 적을 끝내는 암살형 코스튬.",
			"hp": 36,
			"max_hp": 36,
			"mp": 5,
			"max_mp": 5,
			"attack": 14,
			"magic": 6,
			"texture": preload("res://assets/costumes/ayoung_kunoichi/idle.png"),
			"region": Rect2(0, 0, 1024, 1536),
			"attack_pose_texture": preload("res://assets/costumes/ayoung_kunoichi/attack_pose.png"),
			"magic_pose_texture": preload("res://assets/costumes/ayoung_kunoichi/magic_pose.png"),
			"hit_pose_texture": preload("res://assets/costumes/ayoung_kunoichi/hit_pose.png"),
			"death_sheet": preload("res://assets/costumes/ayoung_kunoichi/death_pose.png"),
			"death_frame_count": 1,
			"equipped_skill_ids": PackedStringArray(["kunoichi_shuriken_throw", "kunoichi_shadow_mark", "kunoichi_smoke_screen", "kunoichi_vital_cut"])
		},
		{
			"id": "ayoung_52dimension",
			"name": "52차원 아영",
			"rarity": "영웅",
			"fantasy_class": "52차원 아영",
			"battle_role": "차원검 연타",
			"description": "차원 좌표를 겹쳐 검격을 넣는 고속 검사 코스튬.",
			"hp": 40,
			"max_hp": 40,
			"mp": 6,
			"max_mp": 6,
			"attack": 14,
			"magic": 11,
			"texture": preload("res://assets/costumes/ayoung_52dimension/idle.png"),
			"region": Rect2(0, 0, 1024, 1536),
			"attack_pose_texture": preload("res://assets/costumes/ayoung_52dimension/attack_pose.png"),
			"magic_pose_texture": preload("res://assets/costumes/ayoung_52dimension/magic_pose.png"),
			"hit_pose_texture": preload("res://assets/costumes/ayoung_52dimension/hit_pose.png"),
			"death_sheet": preload("res://assets/costumes/ayoung_52dimension/death_pose.png"),
			"death_frame_count": 1,
			"equipped_skill_ids": PackedStringArray(["dimension_blade", "coordinate_spark", "phase_guard", "fifty_two_slash"])
		}
	]


static func get_costume_by_id(student_id: String, costume_id: String) -> Dictionary:
	for costume: Dictionary in get_costumes_for_student(student_id):
		if String(costume.get("id", "")) == costume_id:
			return costume
	return {}


static func apply_costume_to_student(student: Dictionary, costume_id: String) -> Dictionary:
	var applied := student.duplicate(true)
	var student_id := String(student.get("id", ""))
	var costume := get_costume_by_id(student_id, costume_id)
	if costume.is_empty():
		return applied

	for key: String in PackedStringArray([
		"fantasy_class",
		"battle_role",
		"hp",
		"max_hp",
		"mp",
		"max_mp",
		"attack",
		"magic",
		"texture",
		"region",
		"attack_pose_texture",
		"magic_pose_texture",
		"hit_pose_texture",
		"death_sheet",
		"death_frame_count"
	]):
		if costume.has(key):
			applied[key] = costume[key]
	applied["equipped_costume_id"] = String(costume["id"])
	applied["costume_name"] = String(costume["name"])
	return applied


static func get_costume_default_skill_ids(student_id: String, costume_id: String) -> PackedStringArray:
	var costume := get_costume_by_id(student_id, costume_id)
	var skill_ids := PackedStringArray()
	if costume.is_empty():
		return skill_ids
	var value: Variant = costume.get("equipped_skill_ids", PackedStringArray())
	if typeof(value) == TYPE_PACKED_STRING_ARRAY:
		return value
	if typeof(value) == TYPE_ARRAY:
		for item: Variant in value:
			skill_ids.append(String(item))
	return skill_ids


static func get_equipped_skills(student: Dictionary) -> Array[Dictionary]:
	var equipped: Array[Dictionary] = []
	var skill_ids := PackedStringArray()
	if student.has("equipped_skill_ids"):
		var equipped_value: Variant = student["equipped_skill_ids"]
		if typeof(equipped_value) == TYPE_PACKED_STRING_ARRAY:
			skill_ids = equipped_value
		elif typeof(equipped_value) == TYPE_ARRAY:
			for item: Variant in equipped_value:
				skill_ids.append(String(item))

	for skill_id: String in skill_ids:
		var skill := get_skill_by_id(student, skill_id)
		if not skill.is_empty():
			equipped.append(skill)
	return equipped


static func get_costume_skills(student: Dictionary, costume_ids: PackedStringArray) -> Array[Dictionary]:
	var skills: Array[Dictionary] = []
	for skill: Dictionary in _skill_pool(student):
		var costume_id := String(skill.get("costume_id", ""))
		if costume_id != "" and costume_ids.has(costume_id):
			skills.append(skill)
	return skills


static func get_skill_by_id(student: Dictionary, skill_id: String) -> Dictionary:
	for skill: Dictionary in _skill_pool(student):
		if String(skill.get("id", "")) == skill_id:
			return skill
	return {}


static func _skill_pool(student: Dictionary) -> Array[Dictionary]:
	var pool: Array[Dictionary] = []
	if not student.has("learnable_skills"):
		return pool

	var pool_value: Variant = student["learnable_skills"]
	if typeof(pool_value) != TYPE_ARRAY:
		return pool

	for item: Variant in pool_value:
		if typeof(item) == TYPE_DICTIONARY:
			var skill := (item as Dictionary).duplicate(true)
			var skill_id := String(skill.get("id", ""))
			for override_map: Dictionary in [AYOUNG_SKILL_BALANCE_OVERRIDES, HEEMIN_SKILL_BALANCE_OVERRIDES]:
				var override_value: Variant = override_map.get(skill_id, {})
				if typeof(override_value) != TYPE_DICTIONARY:
					continue
				for key: Variant in (override_value as Dictionary).keys():
					skill[key] = (override_value as Dictionary)[key]
			pool.append(skill)
	return pool


static func skill_power(skill: Dictionary) -> float:
	if skill.has("power"):
		return float(skill["power"])
	return float(skill.get("damage", 0)) / 10.0


static func skill_rarity(skill: Dictionary) -> String:
	var rarity := String(skill.get("rarity", "일반"))
	if SKILL_RARITY_ORDER.has(rarity):
		return rarity
	return "일반"


static func skill_rarity_rank(rarity: String) -> int:
	var index := SKILL_RARITY_ORDER.find(rarity)
	if index < 0:
		return 0
	return index


static func skill_rarity_weights_for_floor(floor: int) -> Dictionary:
	var safe_floor := maxi(floor, 1)
	if safe_floor <= 1:
		return _skill_rarity_weight_map(72, 20, 6, 1, 1)
	if safe_floor == 2:
		return _skill_rarity_weight_map(68, 22, 8, 1, 1)
	if safe_floor == 3:
		return _skill_rarity_weight_map(64, 24, 10, 1, 1)
	if safe_floor == 4:
		return _skill_rarity_weight_map(56, 30, 10, 3, 1)
	if safe_floor == 5:
		return _skill_rarity_weight_map(51, 31, 13, 4, 1)
	if safe_floor == 6:
		return _skill_rarity_weight_map(46, 32, 15, 5, 2)
	if safe_floor == 7:
		return _skill_rarity_weight_map(41, 33, 18, 6, 2)
	if safe_floor == 8:
		return _skill_rarity_weight_map(35, 34, 21, 7, 3)
	if safe_floor == 9:
		return _skill_rarity_weight_map(31, 33, 23, 9, 4)
	if safe_floor == 10:
		return _skill_rarity_weight_map(27, 32, 25, 11, 5)
	if safe_floor == 11:
		return _skill_rarity_weight_map(24, 30, 27, 13, 6)
	if safe_floor == 12:
		return _skill_rarity_weight_map(21, 29, 28, 15, 7)
	if safe_floor == 13:
		return _skill_rarity_weight_map(18, 27, 30, 17, 8)
	if safe_floor == 14:
		return _skill_rarity_weight_map(15, 24, 31, 20, 10)
	if safe_floor == 15:
		return _skill_rarity_weight_map(13, 22, 31, 22, 12)
	if safe_floor == 16:
		return _skill_rarity_weight_map(11, 20, 31, 24, 14)
	if safe_floor == 17:
		return _skill_rarity_weight_map(10, 18, 30, 26, 16)
	if safe_floor == 18:
		return _skill_rarity_weight_map(8, 16, 30, 28, 18)
	if safe_floor == 19:
		return _skill_rarity_weight_map(7, 14, 29, 30, 20)
	if safe_floor == 20:
		return _skill_rarity_weight_map(6, 12, 28, 32, 22)
	var late_floor_bonus: int = mini(safe_floor - 21, 9)
	return _skill_rarity_weight_map(
		maxi(2, 5 - late_floor_bonus / 2),
		maxi(6, 10 - late_floor_bonus / 2),
		maxi(18, 25 - late_floor_bonus),
		mini(40, 35 + late_floor_bonus / 2),
		mini(34, 25 + late_floor_bonus)
	)


static func _skill_rarity_weight_map(common: int, rare: int, epic: int, mythic: int, legendary: int) -> Dictionary:
	return {
		"일반": common,
		"레어": rare,
		"에픽": epic,
		"신화": mythic,
		"전설": legendary
	}


static func skill_utility(skill: Dictionary, key: String, default_value: Variant = null) -> Variant:
	if skill.has(key):
		return skill[key]
	var skill_id := String(skill.get("id", ""))
	var defaults: Dictionary = SKILL_UTILITY_DEFAULTS.get(skill_id, {})
	return defaults.get(key, default_value)


static func skill_target_scope(skill: Dictionary) -> String:
	return String(skill_utility(skill, "target_scope", "single"))


static func is_area_skill(skill: Dictionary) -> bool:
	return skill_target_scope(skill) == "all_enemies"


static func is_near_death(target: Dictionary) -> bool:
	if target.is_empty():
		return false
	var target_max_hp: int = max(int(target.get("max_hp", 1)), 1)
	var target_hp: int = clampi(int(target.get("hp", 0)), 0, target_max_hp)
	return target_hp > 0 and target_hp * 100 <= target_max_hp * NEAR_DEATH_THRESHOLD_PERCENT


static func calculate_skill_damage(actor: Dictionary, skill: Dictionary, target: Dictionary = {}) -> int:
	var damage_type := String(skill.get("damage_type", "보조"))
	if damage_type == "보조":
		return 0

	var power := skill_power(skill)
	var attack := float(actor.get("attack", skill.get("damage", 0)))
	var magic := float(actor.get("magic", skill.get("damage", 0)))
	var raw_damage := 0.0
	match damage_type:
		"물리":
			raw_damage = attack * power
		"마법":
			raw_damage = magic * power
		"고정":
			raw_damage = ((attack * power) + (magic * power)) * 0.5
		_:
			raw_damage = float(skill.get("damage", 0))

	var damage: int = max(1, int(round(raw_damage)))
	match damage_relation(skill, target):
		"strong":
			damage = int(ceil(float(damage) * WEAKNESS_DAMAGE_MULTIPLIER))
		"weak":
			damage = max(1, int(round(float(damage) * RESISTANCE_DAMAGE_MULTIPLIER)))
	var near_death_bonus := int(skill_utility(skill, "near_death_bonus_damage", 0))
	if near_death_bonus > 0 and is_near_death(target):
		damage += near_death_bonus
	var execute_threshold := clampi(int(skill_utility(skill, "execute_threshold_percent", 0)), 0, 100)
	if execute_threshold > 0 and _target_hp_percent_at_most(target, execute_threshold):
		var execute_multiplier: float = maxf(float(skill_utility(skill, "execute_damage_multiplier", 1.0)), 1.0)
		damage = max(1, int(ceil(float(damage) * execute_multiplier)))
	if is_area_skill(skill):
		var area_damage_percent := int(skill_utility(skill, "area_damage_percent", 70))
		damage = max(1, int(round(float(damage) * float(area_damage_percent) / 100.0)))
	if bool(skill_utility(skill, "consume_team_damage_echo_for_damage", false)):
		damage += maxi(0, int(actor.get("team_damage_echo", 0)))
	return damage


static func skill_hit_count(skill: Dictionary) -> int:
	return max(1, int(skill_utility(skill, "hit_count", 1)))


static func _target_hp_percent_at_most(target: Dictionary, threshold_percent: int) -> bool:
	if target.is_empty():
		return false
	var max_hp: int = maxi(int(target.get("max_hp", 1)), 1)
	var hp: int = clampi(int(target.get("hp", 0)), 0, max_hp)
	return hp > 0 and hp * 100 <= max_hp * threshold_percent


static func damage_relation(skill: Dictionary, target: Dictionary = {}) -> String:
	var damage_type := String(skill.get("damage_type", "보조"))
	if damage_type == "보조" or damage_type == "고정" or target.is_empty():
		return "normal"
	if damage_type == String(target.get("weakness", "")):
		return "strong"
	if damage_type == String(target.get("resistance", "")):
		return "weak"
	return "normal"


static func skill_effect_text(skill: Dictionary) -> String:
	if String(skill.get("damage_type", "보조")) != "보조":
		var parts := PackedStringArray()
		var hit_count := skill_hit_count(skill)
		if hit_count > 1:
			parts.append(str(hit_count) + "연타")
		if is_area_skill(skill):
			parts.append("전체 공격")
		if bool(skill_utility(skill, "pierce_shield", false)):
			parts.append("방어 무시")
		if int(skill_utility(skill, "break_shield", 0)) > 0:
			parts.append("방어 " + str(int(skill_utility(skill, "break_shield", 0))) + " 제거")
		if int(skill_utility(skill, "self_shield", 0)) > 0:
			parts.append("사용 후 방어 +" + str(int(skill_utility(skill, "self_shield", 0))))
		var cooldown_reduction := int(skill_utility(skill, "cooldown_reduction_on_hit", skill_utility(skill, "restore_mp_on_hit", 0)))
		if cooldown_reduction > 0:
			parts.append("명중 후 쿨타임 " + str(cooldown_reduction) + " 감소")
		if int(skill_utility(skill, "near_death_bonus_damage", 0)) > 0:
			parts.append("빈사 적에게 피해 +" + str(int(skill_utility(skill, "near_death_bonus_damage", 0))))
		if bool(skill_utility(skill, "consume_team_damage_echo_for_damage", false)):
			parts.append("잔향 전부 소비 · 피해 +잔향")
		var execute_threshold := int(skill_utility(skill, "execute_threshold_percent", 0))
		if execute_threshold > 0:
			parts.append("HP " + str(execute_threshold) + "% 이하 처형")
		if bool(skill_utility(skill, "reset_cooldown_on_kill", false)):
			parts.append("처치 시 쿨타임 초기화")
		var kill_cooldown_reduction := int(skill_utility(skill, "cooldown_reduction_on_kill", 0))
		if kill_cooldown_reduction > 0:
			parts.append("처치 시 쿨타임 " + str(kill_cooldown_reduction) + " 감소")
		if bool(skill_utility(skill, "reset_cooldown_on_mark_kill", false)):
			parts.append("회수 처치 시 쿨타임 초기화")
		var mark_gain := int(skill_utility(skill, "kunoichi_mark_gain", 0))
		if mark_gain > 0:
			parts.append("표식 +" + str(mark_gain))
		var mark_consume_power := float(skill_utility(skill, "kunoichi_mark_consume_power", 0.0))
		if mark_consume_power > 0.0:
			parts.append("표식 전부 회수")
		return " · ".join(parts)

	match String(skill.get("effect_type", "shield")):
		"shield":
			return "다음 피해 최대 " + str(int(skill.get("shield", 6))) + " 감소"
		"damage_reduction":
			return "이번 적 턴 피해 " + str(int(skill.get("damage_reduction_percent", 0))) + "% 감소"
		"party_damage_reduction":
			return "아군 전체 이번 적 턴 피해 " + str(int(skill.get("damage_reduction_percent", 0))) + "% 감소"
		"enemy_attack_reduction":
			return "이번 적 턴 적 공격 피해 " + str(int(skill.get("enemy_attack_reduction_percent", 0))) + "% 감소"
		"damage_bonus":
			return "다음 공격 피해 " + str(int(skill.get("damage_bonus_percent", 0))) + "% 증가"
		"flat_damage_reduction":
			return "이번 적 턴 받는 피해 " + str(int(skill.get("flat_damage_reduction", 0))) + " 감소"
		"kunoichi_mark_focus":
			return "다음 부여 스킬의 표식 +" + str(int(skill.get("kunoichi_next_mark_gain", 0)))
		"per_hit_damage_bonus":
			return "다음 공격 각 타격 피해 +" + str(int(skill.get("flat_damage_per_hit", 0)))
		"dimension_overclock":
			return "다음 공격 +" + str(int(skill.get("extra_hits", 0))) + "타 · 각 타격 피해 +" + str(int(skill.get("flat_damage_per_hit", 0)))
		"cooldown_reduction":
			return "다른 스킬 쿨타임 " + str(int(skill.get("cooldown_reduction", 0))) + " 감소"
		"mp_restore":
			return "쿨타임 " + str(int(skill.get("restore_mp", 0))) + " 감소"
		"heal":
			return "HP " + str(int(skill.get("heal", 14))) + " 회복"
		_:
			return "보조 효과"


static func skill_cooldown(skill: Dictionary) -> int:
	if skill.has("cooldown"):
		return max(0, int(skill["cooldown"]))
	if String(skill.get("effect_type", "")) == "mp_restore":
		return 2
	var mp_cost := int(skill.get("mp_cost", 0))
	if mp_cost <= 0:
		return 0
	if mp_cost <= 3:
		return 1
	if mp_cost <= 6:
		return 2
	if mp_cost <= 9:
		return 3
	return 4


static func get_damage_type_color(damage_type: String) -> Color:
	match damage_type:
		"물리":
			return Color("#d38a42")
		"마법":
			return Color("#647ee8")
		"고정":
			return Color("#d94ecf")
		"보조":
			return Color("#8b9aaa")
		_:
			return Color("#9aa7b5")


static func get_damage_type_text_color(damage_type: String) -> Color:
	match damage_type:
		"물리":
			return Color("#a85f22")
		"마법":
			return Color("#4262d6")
		"고정":
			return Color("#b823ad")
		"보조":
			return Color("#536273")
		_:
			return Color("#596070")
