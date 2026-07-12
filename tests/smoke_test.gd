extends SceneTree


func _init() -> void:
	call_deferred("_run")


func _run() -> void:
	var packed_scene := load("res://scenes/main.tscn") as PackedScene
	if packed_scene == null:
		push_error("main.tscn could not be loaded")
		quit(1)
		return

	var main := packed_scene.instantiate()
	root.add_child(main)
	await process_frame
	await physics_frame

	var route_map := main.get_node_or_null("Interface/ProgressionMap")
	if route_map == null:
		push_error("ProgressionMap was not instantiated")
		quit(1)
		return

	var battle_view := main.get_node_or_null("Interface/BattleView")
	if battle_view == null:
		push_error("BattleView was not instantiated")
		quit(1)
		return

	var character_view := main.get_node_or_null("Interface/CharacterView")
	if character_view == null:
		push_error("CharacterView was not instantiated")
		quit(1)
		return

	var near_death_skill := {
		"damage_type": "물리",
		"power": 1.0,
		"near_death_bonus_damage": 5
	}
	var near_death_actor := {"attack": 10, "magic": 10}
	var healthy_target := {"hp": 5, "max_hp": 10}
	var near_death_target := {"hp": 4, "max_hp": 10}
	if StudentDatabase.is_near_death(healthy_target):
		push_error("StudentDatabase marked a healthy target as near death")
		quit(1)
		return
	if not StudentDatabase.is_near_death(near_death_target):
		push_error("StudentDatabase did not mark low HP target as near death")
		quit(1)
		return
	if StudentDatabase.calculate_skill_damage(near_death_actor, near_death_skill, healthy_target) != 10:
		push_error("StudentDatabase applied near death bonus to a healthy target")
		quit(1)
		return
	if StudentDatabase.calculate_skill_damage(near_death_actor, near_death_skill, near_death_target) != 15:
		push_error("StudentDatabase did not apply fixed near death damage")
		quit(1)
		return
	var relation_actor := {"attack": 10, "magic": 10}
	var physical_skill := {"damage_type": "물리", "power": 1.0}
	var weak_target := {"hp": 10, "max_hp": 10, "weakness": "물리", "resistance": "-"}
	var resistant_target := {"hp": 10, "max_hp": 10, "weakness": "-", "resistance": "물리"}
	var neutral_target := {"hp": 10, "max_hp": 10, "weakness": "마법", "resistance": "-"}
	if StudentDatabase.calculate_skill_damage(relation_actor, physical_skill, weak_target) != 15:
		push_error("StudentDatabase weakness damage multiplier changed")
		quit(1)
		return
	if StudentDatabase.calculate_skill_damage(relation_actor, physical_skill, resistant_target) != 8:
		push_error("StudentDatabase resistance damage multiplier is too punishing")
		quit(1)
		return
	if StudentDatabase.calculate_skill_damage(relation_actor, physical_skill, neutral_target) != 10:
		push_error("StudentDatabase neutral damage should stay at base damage")
		quit(1)
		return
	if not route_map.has_method("passive_pool_count_for_tests") or int(route_map.call("passive_pool_count_for_tests")) < 30:
		push_error("ProgressionMap relic pool did not expand to thirty relics")
		quit(1)
		return
	var relic_pool: Array = route_map.call("passive_pool_for_tests")
	for relic_entry: Dictionary in relic_pool:
		if String(relic_entry.get("detail", "")).contains("%") or String(relic_entry.get("effect", "")).contains("percent"):
			push_error("ProgressionMap relic still uses percentage math: " + String(relic_entry.get("id", "")))
			quit(1)
			return
	var relic_state := {"hp": 10, "max_hp": 10, "attack": 5, "magic": 5}
	for relic_id: String in ["desk_corner", "broken_metronome", "shortcut_note", "final_answer_sheet"]:
		var relic: Dictionary = route_map.call("passive_for_tests", relic_id)
		if relic.is_empty():
			push_error("ProgressionMap relic is missing: " + relic_id)
			quit(1)
			return
		route_map.call("_apply_passive_to_state", relic, relic_state)
	if int(relic_state.get("starting_shield", 0)) != 6 or int(relic_state.get("passive_flat_per_hit_bonus", 0)) != 1 or int(relic_state.get("cooldown_reduction", 0)) != 1 or int(relic_state.get("execute_flat_damage_bonus", 0)) != 4:
		push_error("ProgressionMap combat relic effects did not attach to student state")
		quit(1)
		return
	var relic_damage_actor := {
		"hp": 10,
		"max_hp": 10,
		"flat_damage_bonus": 1,
		"physical_flat_damage_bonus": 2,
		"single_flat_damage_bonus": 2
	}
	var relic_damage_bonus := int(battle_view.call("_passive_skill_flat_damage_bonus", relic_damage_actor, physical_skill, neutral_target, 0))
	if relic_damage_bonus != 5:
		push_error("BattleView did not combine relic damage bonuses")
		quit(1)
		return
	var shield_break_skill: Dictionary = battle_view.call("_skill_with_passive_shield_break", {"shield_break_bonus": 4}, physical_skill)
	if int(shield_break_skill.get("break_shield", 0)) != 4:
		push_error("BattleView relic shield break bonus was not applied")
		quit(1)
		return
	var relic_party: Array[Dictionary] = [{
		"hp": 5,
		"max_hp": 10,
		"shield": 0,
		"heal_on_kill": 3,
		"shield_on_kill": 4,
		"cooldown_reduction": 1,
		"skill_cooldowns": {}
	}]
	battle_view.set("party", relic_party)
	battle_view.call("_apply_kill_skill_utilities", 0, physical_skill, true)
	relic_party = battle_view.get("party")
	if int(relic_party[0].get("hp", 0)) != 8 or int(relic_party[0].get("shield", 0)) != 4:
		push_error("BattleView kill relics did not heal and shield the attacker")
		quit(1)
		return
	battle_view.call("_set_skill_cooldown", 0, {"id": "relic_test_cooldown", "cooldown": 3})
	relic_party = battle_view.get("party")
	var relic_cooldowns: Dictionary = relic_party[0].get("skill_cooldowns", {})
	if int(relic_cooldowns.get("relic_test_cooldown", -1)) != 2:
		push_error("BattleView cooldown relic did not reduce applied cooldown")
		quit(1)
		return
	var near_death_text := StudentDatabase.skill_effect_text(near_death_skill)
	if not near_death_text.contains("빈사") or near_death_text.contains("%"):
		push_error("StudentDatabase near death skill text is not player-readable")
		quit(1)
		return
	var heemin := StudentDatabase.get_student_by_id("oh_heemin")
	var hide_desk := StudentDatabase.get_skill_by_id(heemin, "heemin_hide_desk")
	if String(hide_desk.get("effect_type", "")) != "enemy_attack_reduction":
		push_error("Heemin hide desk does not reduce enemy attacks")
		quit(1)
		return
	if int(hide_desk.get("enemy_attack_reduction_percent", 0)) != 50:
		push_error("Heemin hide desk enemy attack reduction is not 50 percent")
		quit(1)
		return
	if StudentDatabase.skill_cooldown(hide_desk) != 3:
		push_error("Heemin hide desk cooldown is not three turns")
		quit(1)
		return
	var heemin_book_tap := StudentDatabase.get_skill_by_id(heemin, "heemin_book_tap")
	var heemin_chalk_line := StudentDatabase.get_skill_by_id(heemin, "heemin_chalk_line")
	var heemin_fluorescent := StudentDatabase.get_skill_by_id(heemin, "heemin_fluorescent_flicker")
	for custom_icon_skill_id: String in [
		"heemin_pen_throw",
		"heemin_eraser_toss",
		"heemin_bag_push",
		"heemin_water_cup",
		"heemin_textbook_push",
		"heemin_watch_mood",
		"heemin_desk_corner",
		"heemin_chalk_dust",
		"heemin_breath",
		"heemin_careful_throw",
		"heemin_broom_poke",
		"heemin_static_touch",
		"heemin_blind_throw",
		"heemin_classroom_dust",
		"heemin_chair_hide",
		"heemin_notebook_corner",
		"heemin_emergency_light",
		"heemin_desperate_push",
		"heemin_final_throw"
	]:
		var custom_icon_skill := StudentDatabase.get_skill_by_id(heemin, custom_icon_skill_id)
		if battle_view.call("_skill_custom_icon", custom_icon_skill) == null:
			push_error("Heemin common skill icon was not mapped: " + custom_icon_skill_id)
			quit(1)
			return
	if StudentDatabase.calculate_skill_damage(heemin, heemin_book_tap) != 3:
		push_error("Heemin basic physical fallback damage changed")
		quit(1)
		return
	if StudentDatabase.calculate_skill_damage(heemin, heemin_chalk_line) != 13:
		push_error("Heemin chalk line magic damage changed")
		quit(1)
		return
	if int(StudentDatabase.skill_utility(heemin_chalk_line, "cooldown_reduction_on_hit", 0)) != 1:
		push_error("Heemin chalk line does not advance her cooldown cycle")
		quit(1)
		return
	if StudentDatabase.calculate_skill_damage(heemin, heemin_fluorescent) != 9:
		push_error("Heemin fluorescent flicker area damage changed")
		quit(1)
		return
	var echoing_heemin := heemin.duplicate(true)
	echoing_heemin["team_damage_echo"] = 7
	if StudentDatabase.calculate_skill_damage(echoing_heemin, heemin_fluorescent) != 16:
		push_error("Heemin team damage echo was not added after area scaling")
		quit(1)
		return
	if not StudentDatabase.skill_effect_text(heemin_fluorescent).contains("잔향 전부 소비"):
		push_error("Heemin echo skill text is missing")
		quit(1)
		return
	var echo_party: Array[Dictionary] = [
		{"id": "go_ayoung", "hp": 30, "max_hp": 42},
		{"id": "oh_heemin", "hp": 38, "max_hp": 38, "team_damage_echo": 0}
	]
	battle_view.set("party", echo_party)
	battle_view.call("_record_heemin_team_damage_echo", 8)
	battle_view.call("_record_heemin_team_damage_echo", 7)
	echo_party = battle_view.get("party")
	if int(echo_party[1].get("team_damage_echo", 0)) != 12:
		push_error("Heemin team damage echo did not accumulate or respect its cap")
		quit(1)
		return
	if int(battle_view.call("_consume_heemin_team_damage_echo", 1, heemin_fluorescent)) != 12:
		push_error("Heemin area spell did not consume the stored team damage echo")
		quit(1)
		return
	echo_party = battle_view.get("party")
	if int(echo_party[1].get("team_damage_echo", -1)) != 0:
		push_error("Heemin team damage echo remained after an area spell")
		quit(1)
		return
	var heemin_breath := StudentDatabase.get_skill_by_id(heemin, "heemin_breath")
	if String(heemin_breath.get("effect_type", "")) != "cooldown_reduction" or int(heemin_breath.get("cooldown_reduction", 0)) != 2:
		push_error("Heemin breath still depends on MP instead of cooldowns")
		quit(1)
		return
	var heemin_final_throw := StudentDatabase.get_skill_by_id(heemin, "heemin_final_throw")
	if StudentDatabase.skill_rarity_rank(StudentDatabase.skill_rarity(heemin_final_throw)) != 4:
		push_error("Heemin final throw is not legendary")
		quit(1)
		return
	if StudentDatabase.calculate_skill_damage(heemin, heemin_final_throw) <= StudentDatabase.calculate_skill_damage(heemin, heemin_chalk_line):
		push_error("Heemin legendary damage does not exceed her basic magic attack")
		quit(1)
		return
	var ayoung_balance_student := StudentDatabase.get_student_by_id("go_ayoung")
	for ayoung_icon_skill_id: String in [
		"pencil_case_throw",
		"book_corner",
		"catch_breath",
		"chair_push",
		"escape_opening",
		"brace_up",
		"fire_extinguisher",
		"desk_push",
		"eraser_throw",
		"sneaker_kick",
		"tray_bounce",
		"wet_mop_swing",
		"locker_shove",
		"hallway_dash",
		"test_paper_flurry",
		"window_reflection",
		"classroom_barricade",
		"broom_smash",
		"chalk_storm",
		"opening_calculation",
		"weak_spot_combo",
		"book_pile_throw",
		"extinguisher_burst",
		"hold_ground",
		"resolve_strike",
		"nadeulmok_finish",
		"kunoichi_shuriken_throw",
		"kunoichi_shadow_mark",
		"kunoichi_smoke_screen",
		"kunoichi_vital_cut",
		"kunoichi_low_sweep",
		"kunoichi_afterimage_step",
		"kunoichi_shadow_needle",
		"kunoichi_mist_rush",
		"kunoichi_wire_flick",
		"kunoichi_twin_fang",
		"kunoichi_wire_snare",
		"kunoichi_backstab",
		"kunoichi_smoke_needle",
		"kunoichi_wall_step",
		"kunoichi_decoy_guard",
		"kunoichi_mark_harvest",
		"kunoichi_crescent_kunai",
		"kunoichi_shadow_cross",
		"kunoichi_wire_execution",
		"kunoichi_three_seal",
		"kunoichi_silent_exchange",
		"kunoichi_counter_step",
		"kunoichi_vanishing_point",
		"kunoichi_black_moon",
		"kunoichi_shadow_prison",
		"kunoichi_returning_shuriken",
		"kunoichi_mist_body",
		"kunoichi_heart_reap",
		"kunoichi_three_mark_execution",
		"kunoichi_empty_shadow",
		"dimension_blade",
		"coordinate_spark",
		"phase_guard",
		"fifty_two_slash",
		"axis_pierce",
		"dimension_step",
		"branch_cut",
		"last_coordinate",
		"dimension_echo",
		"parallel_edge",
		"phase_skewer",
		"axis_breaker",
		"coordinate_rain",
		"folded_guard",
		"coordinate_overclock",
		"returning_vector",
		"cross_axis_slash",
		"phase_accelerator",
		"split_horizon",
		"zero_point_barrage",
		"broken_coordinate",
		"recursive_blade",
		"phase_resonance",
		"thirteen_fold_cut",
		"closed_loop",
		"coordinate_collapse",
		"infinite_refraction",
		"outside_axis",
		"open_52nd_dimension",
		"worldline_severance",
	]:
		var ayoung_icon_skill := StudentDatabase.get_skill_by_id(ayoung_balance_student, ayoung_icon_skill_id)
		if battle_view.call("_skill_custom_icon", ayoung_icon_skill) == null:
			push_error("Ayoung skill icon was not mapped: " + ayoung_icon_skill_id)
			quit(1)
			return
	var basic_actor := StudentDatabase.apply_costume_to_student(ayoung_balance_student, "basic_uniform")
	var kunoichi_actor := StudentDatabase.apply_costume_to_student(ayoung_balance_student, "ayoung_kunoichi")
	var dimension_actor := StudentDatabase.apply_costume_to_student(ayoung_balance_student, "ayoung_52dimension")
	for pose_key: String in ["attack_pose_texture", "magic_pose_texture", "hit_pose_texture"]:
		var basic_pose := basic_actor.get(pose_key) as Texture2D
		if basic_pose == null or basic_pose.get_width() != 1024 or basic_pose.get_height() != 1536:
			push_error("Basic Ayoung battle pose does not use the standard 1024x1536 canvas: " + pose_key)
			quit(1)
			return
	var basic_death_sheet := basic_actor.get("death_sheet") as Texture2D
	if basic_death_sheet == null or basic_death_sheet.get_width() != 6144 or basic_death_sheet.get_height() != 1536 or int(basic_actor.get("death_frame_count", 0)) != 6:
		push_error("Basic Ayoung death animation is not a six-frame standard canvas sheet")
		quit(1)
		return
	for costume_actor: Dictionary in [kunoichi_actor, dimension_actor]:
		var costume_region: Rect2 = costume_actor.get("region", Rect2())
		if costume_region.size != Vector2(1024, 1536):
			push_error("Ayoung costume idle region does not use the standard canvas")
			quit(1)
			return
		for pose_key: String in ["texture", "attack_pose_texture", "magic_pose_texture", "hit_pose_texture", "death_sheet"]:
			var costume_pose := costume_actor.get(pose_key) as Texture2D
			if costume_pose == null or costume_pose.get_width() != 1024 or costume_pose.get_height() != 1536:
				push_error("Ayoung costume pose does not use the standard 1024x1536 canvas: " + pose_key)
				quit(1)
				return
	var basic_costume_skills := StudentDatabase.get_costume_skills(ayoung_balance_student, PackedStringArray(["basic_uniform"]))
	var kunoichi_costume_skills := StudentDatabase.get_costume_skills(ayoung_balance_student, PackedStringArray(["ayoung_kunoichi"]))
	var dimension_costume_skills := StudentDatabase.get_costume_skills(ayoung_balance_student, PackedStringArray(["ayoung_52dimension"]))
	if basic_costume_skills.size() != 30 or kunoichi_costume_skills.size() != basic_costume_skills.size():
		push_error("Kunoichi skill pool does not match the 30-skill basic costume pool")
		quit(1)
		return
	if dimension_costume_skills.size() != basic_costume_skills.size():
		push_error("52 Dimension skill pool does not match the 30-skill basic costume pool")
		quit(1)
		return
	var basic_rarity_counts := {}
	var kunoichi_rarity_counts := {}
	var dimension_rarity_counts := {}
	for skill: Dictionary in basic_costume_skills:
		var rarity := StudentDatabase.skill_rarity(skill)
		basic_rarity_counts[rarity] = int(basic_rarity_counts.get(rarity, 0)) + 1
	for skill: Dictionary in kunoichi_costume_skills:
		var rarity := StudentDatabase.skill_rarity(skill)
		kunoichi_rarity_counts[rarity] = int(kunoichi_rarity_counts.get(rarity, 0)) + 1
	for skill: Dictionary in dimension_costume_skills:
		var rarity := StudentDatabase.skill_rarity(skill)
		dimension_rarity_counts[rarity] = int(dimension_rarity_counts.get(rarity, 0)) + 1
	if kunoichi_rarity_counts != basic_rarity_counts:
		push_error("Kunoichi skill rarity distribution does not match the basic costume")
		quit(1)
		return
	if dimension_rarity_counts != basic_rarity_counts:
		push_error("52 Dimension skill rarity distribution does not match the basic costume")
		quit(1)
		return

	var saved_party: Array = battle_view.get("party")
	var saved_enemies: Array = battle_view.get("enemies")
	var mark_test_actor := kunoichi_actor.duplicate(true)
	mark_test_actor["costume_id"] = "ayoung_kunoichi"
	mark_test_actor["skill_cooldowns"] = {"kunoichi_vital_cut": 2, "kunoichi_shadow_mark": 1}
	mark_test_actor["kunoichi_next_mark_gain_bonus"] = 1
	var mark_test_enemy := {"name": "표식 대상", "hp": 50, "max_hp": 50, "shield": 0, "kunoichi_marks": 2}
	var transfer_enemy := {"name": "이전 대상", "hp": 20, "max_hp": 50, "shield": 0, "kunoichi_marks": 0}
	var shuriken_skill := StudentDatabase.get_skill_by_id(ayoung_balance_student, "kunoichi_shuriken_throw")
	var vital_mark_skill := StudentDatabase.get_skill_by_id(ayoung_balance_student, "kunoichi_vital_cut")
	if int(battle_view.call("_kunoichi_mark_damage_bonus", mark_test_actor, shuriken_skill, mark_test_enemy)) != 4:
		push_error("Kunoichi maintained marks did not scale regular damage from attack")
		quit(1)
		return
	if int(battle_view.call("_kunoichi_mark_damage_bonus", mark_test_actor, vital_mark_skill, mark_test_enemy)) != 10:
		push_error("Kunoichi mark recovery did not use its stronger attack scaling")
		quit(1)
		return
	var stronger_mark_actor := mark_test_actor.duplicate(true)
	stronger_mark_actor["attack"] = int(mark_test_actor.get("attack", 1)) * 2
	if int(battle_view.call("_kunoichi_mark_damage_bonus", stronger_mark_actor, vital_mark_skill, mark_test_enemy)) <= 10:
		push_error("Kunoichi mark recovery damage did not grow with attack")
		quit(1)
		return
	var mark_test_party: Array[Dictionary] = [mark_test_actor]
	var mark_test_enemies: Array[Dictionary] = [mark_test_enemy, transfer_enemy]
	battle_view.set("party", mark_test_party)
	battle_view.set("enemies", mark_test_enemies)
	var mark_skill := StudentDatabase.get_skill_by_id(ayoung_balance_student, "kunoichi_shadow_mark")
	battle_view.call("_resolve_kunoichi_marks", 0, 0, mark_skill, false)
	var marked_enemies: Array = battle_view.get("enemies")
	if int((marked_enemies[0] as Dictionary).get("kunoichi_marks", 0)) != 3:
		push_error("Kunoichi marks exceeded or missed the three-stack cap")
		quit(1)
		return
	var defeated_marked_enemy := (marked_enemies[0] as Dictionary).duplicate(true)
	defeated_marked_enemy["hp"] = 0
	var recovery_test_enemies: Array[Dictionary] = [defeated_marked_enemy, transfer_enemy]
	battle_view.set("enemies", recovery_test_enemies)
	battle_view.call("_resolve_kunoichi_marks", 0, 0, vital_mark_skill, true)
	var recovered_enemies: Array = battle_view.get("enemies")
	var recovered_party: Array = battle_view.get("party")
	if int((recovered_enemies[0] as Dictionary).get("kunoichi_marks", -1)) != 0 or int((recovered_enemies[1] as Dictionary).get("kunoichi_marks", 0)) != 1:
		push_error("Kunoichi recovery did not consume and transfer marks on kill")
		quit(1)
		return
	if int(((recovered_party[0] as Dictionary).get("skill_cooldowns", {}) as Dictionary).get("kunoichi_vital_cut", -1)) != 0:
		push_error("Kunoichi mark recovery kill did not reset its recovery skill")
		quit(1)
		return
	var smoke_skill := StudentDatabase.get_skill_by_id(ayoung_balance_student, "kunoichi_smoke_screen")
	battle_view.call("_apply_support_skill", 0, smoke_skill, 0)
	var kunoichi_guarded_party: Array = battle_view.get("party")
	if int((kunoichi_guarded_party[0] as Dictionary).get("turn_flat_damage_reduction", 0)) != 6:
		push_error("Kunoichi smoke screen did not grant flat turn damage reduction")
		quit(1)
		return
	battle_view.call("_clear_turn_damage_reductions")
	kunoichi_guarded_party = battle_view.get("party")
	if int((kunoichi_guarded_party[0] as Dictionary).get("turn_flat_damage_reduction", -1)) != 0:
		push_error("Kunoichi flat turn damage reduction did not expire")
		quit(1)
		return
	battle_view.set("party", saved_party)
	battle_view.set("enemies", saved_enemies)
	var basic_attack_skill := StudentDatabase.get_skill_by_id(ayoung_balance_student, "bag_swing")
	var kunoichi_attack_skill := StudentDatabase.get_skill_by_id(ayoung_balance_student, "kunoichi_shuriken_throw")
	var dimension_attack_skill := StudentDatabase.get_skill_by_id(ayoung_balance_student, "dimension_blade")
	var basic_attack_damage := StudentDatabase.calculate_skill_damage(basic_actor, basic_attack_skill)
	var kunoichi_attack_damage := StudentDatabase.calculate_skill_damage(kunoichi_actor, kunoichi_attack_skill)
	var dimension_attack_damage := StudentDatabase.calculate_skill_damage(dimension_actor, dimension_attack_skill)
	if not (basic_attack_damage < kunoichi_attack_damage and kunoichi_attack_damage < dimension_attack_damage):
		push_error("Ayoung costume rarity does not increase baseline attack damage")
		quit(1)
		return
	var vital_cut := StudentDatabase.get_skill_by_id(ayoung_balance_student, "kunoichi_vital_cut")
	var healthy_execute_target := {"hp": 50, "max_hp": 100}
	var low_execute_target := {"hp": 35, "max_hp": 100}
	if StudentDatabase.calculate_skill_damage(kunoichi_actor, vital_cut, healthy_execute_target) != 18:
		push_error("Kunoichi vital cut base damage changed")
		quit(1)
		return
	if StudentDatabase.calculate_skill_damage(kunoichi_actor, vital_cut, low_execute_target) != 18:
		push_error("Kunoichi vital cut still overlaps with near-death damage")
		quit(1)
		return
	if not StudentDatabase.skill_effect_text(vital_cut).contains("표식 전부 회수"):
		push_error("Kunoichi vital cut does not advertise mark recovery")
		quit(1)
		return
	var fifty_two_slash := StudentDatabase.get_skill_by_id(ayoung_balance_student, "fifty_two_slash")
	if StudentDatabase.skill_hit_count(fifty_two_slash) != 6 or not StudentDatabase.skill_effect_text(fifty_two_slash).contains("6연타"):
		push_error("52 Dimension slash is not configured as a six-hit skill")
		quit(1)
		return
	var dimension_step := StudentDatabase.get_skill_by_id(ayoung_balance_student, "dimension_step")
	if String(dimension_step.get("effect_type", "")) != "per_hit_damage_bonus" or StudentDatabase.skill_cooldown(dimension_step) != 2:
		push_error("52 Dimension step does not provide the per-hit combo bonus")
		quit(1)
		return
	var infinite_refraction := StudentDatabase.get_skill_by_id(ayoung_balance_student, "infinite_refraction")
	if String(infinite_refraction.get("effect_type", "")) != "dimension_overclock" or int(infinite_refraction.get("extra_hits", 0)) != 4 or int(infinite_refraction.get("flat_damage_per_hit", 0)) != 3:
		push_error("52 Dimension mythic support does not overclock the next attack")
		quit(1)
		return
	if not StudentDatabase.skill_effect_text(infinite_refraction).contains("다음 공격 +4타"):
		push_error("52 Dimension overclock effect text does not expose extra hits")
		quit(1)
		return
	var worldline_severance := StudentDatabase.get_skill_by_id(ayoung_balance_student, "worldline_severance")
	if StudentDatabase.skill_hit_count(worldline_severance) != 20 or not bool(worldline_severance.get("pierce_shield", false)) or int(worldline_severance.get("cooldown_reduction_on_kill", 0)) != 2:
		push_error("52 Dimension legendary finisher is not a twenty-hit shield-piercing attack")
		quit(1)
		return
	var phase_guard := StudentDatabase.get_skill_by_id(ayoung_balance_student, "phase_guard")
	if String(phase_guard.get("effect_type", "")) != "party_damage_reduction" or int(phase_guard.get("damage_reduction_percent", 0)) != 35:
		push_error("52 Dimension phase guard is not a party-wide defense")
		quit(1)
		return
	var reduced_intent_value: Variant = battle_view.call(
		"_normalized_enemy_intent",
		{"attack": 10, "attack_reduction_percent": 50},
		{"kind": "attack", "damage_type": "물리", "multiplier": 1.0}
	)
	if typeof(reduced_intent_value) != TYPE_DICTIONARY or int((reduced_intent_value as Dictionary).get("value", 0)) != 5:
		push_error("Enemy attack reduction did not halve intent damage")
		quit(1)
		return
	var early_skill_weights := StudentDatabase.skill_rarity_weights_for_floor(1)
	var late_skill_weights := StudentDatabase.skill_rarity_weights_for_floor(21)
	if int(early_skill_weights.get("레어", 0)) <= 0 or int(early_skill_weights.get("전설", 0)) <= 0:
		push_error("StudentDatabase early skill rewards do not allow higher rarity spikes")
		quit(1)
		return
	if int(late_skill_weights.get("전설", 0)) <= int(early_skill_weights.get("전설", 0)):
		push_error("StudentDatabase late skill rewards do not improve legendary odds")
		quit(1)
		return

	var start_flow := main.get_node_or_null("Interface/StartFlow")
	if start_flow != null and start_flow.has_method("force_complete_for_tests"):
		start_flow.call("force_complete_for_tests")
		await process_frame
	elif route_map.has_method("force_open_for_tests"):
		route_map.call("force_open_for_tests")
		await process_frame

	if route_map is CanvasItem and not (route_map as CanvasItem).visible:
		push_error("ProgressionMap did not open")
		quit(1)
		return

	if route_map.has_method("available_node_count_for_tests") and int(route_map.call("available_node_count_for_tests")) <= 0:
		push_error("ProgressionMap has no available starting nodes")
		quit(1)
		return

	if route_map.has_method("map_node_count_for_tests") and int(route_map.call("map_node_count_for_tests")) < 20:
		push_error("ProgressionMap generated too few nodes")
		quit(1)
		return

	if route_map.has_method("map_kind_count_for_tests") and int(route_map.call("map_kind_count_for_tests", "mystery")) <= 0:
		push_error("ProgressionMap did not generate mystery nodes")
		quit(1)
		return

	if route_map.has_method("force_mystery_event_for_tests"):
		route_map.call("force_mystery_event_for_tests", "treasure")
		await process_frame
		if route_map.has_method("reward_mode_for_tests") and String(route_map.call("reward_mode_for_tests")) != "mystery_event":
			push_error("ProgressionMap did not open mystery event view")
			quit(1)
			return
		if route_map.has_method("reward_option_count_for_tests") and int(route_map.call("reward_option_count_for_tests")) <= 0:
			push_error("ProgressionMap mystery event has no options")
			quit(1)
			return
		var test_option_rects: Array[Rect2] = [Rect2(40, 40, 180, 70)]
		route_map.set("option_rects", test_option_rects)
		var reward_hover_event := InputEventMouseMotion.new()
		reward_hover_event.position = Vector2(80, 70)
		route_map.call("_handle_mouse_motion", reward_hover_event)
		if int(route_map.get("hovered_reward_option")) != 0:
			push_error("ProgressionMap reward option hover did not activate")
			quit(1)
			return
		reward_hover_event.position = Vector2(400, 400)
		route_map.call("_handle_mouse_motion", reward_hover_event)
		if int(route_map.get("hovered_reward_option")) != -1:
			push_error("ProgressionMap reward option hover did not clear")
			quit(1)
			return

	if route_map.has_method("force_treasure_reward_for_tests"):
		route_map.call("force_treasure_reward_for_tests")
		await process_frame
		if route_map.has_method("reward_mode_for_tests") and String(route_map.call("reward_mode_for_tests")) != "treasure_reward":
			push_error("ProgressionMap did not open treasure reward view")
			quit(1)
			return
		var treasure_option_count := int(route_map.call("reward_option_count_for_tests")) if route_map.has_method("reward_option_count_for_tests") else 0
		if treasure_option_count <= 0:
			push_error("ProgressionMap treasure reward has no options")
			quit(1)
			return
		var saw_gold := false
		if route_map.has_method("reward_option_action_for_tests"):
			for option_index: int in range(treasure_option_count):
				var action := String(route_map.call("reward_option_action_for_tests", option_index))
				if action == "skill" or action == "open_skill":
					push_error("ProgressionMap treasure reward included a skill option")
					quit(1)
					return
				if action == "gold":
					saw_gold = true
		if not saw_gold:
			push_error("ProgressionMap treasure reward did not include gold")
			quit(1)
			return
		if route_map.has_method("apply_reward_option_for_tests") and treasure_option_count > 1:
			route_map.call("apply_reward_option_for_tests", 0)
			await process_frame
			if route_map.has_method("reward_mode_for_tests") and String(route_map.call("reward_mode_for_tests")) != "treasure_reward":
				push_error("ProgressionMap treasure reward closed before all rewards were claimed")
				quit(1)
				return

	if route_map.has_method("_shop_options"):
		var starting_shop_options: Array = route_map.call("_shop_options", 1)
		var starting_shop_skill_count := 0
		var starting_shop_passive_count := 0
		var starting_shop_costume_count := 0
		for starting_shop_option: Dictionary in starting_shop_options:
			var starting_action := String(starting_shop_option.get("action", ""))
			var starting_cost := int(starting_shop_option.get("cost", 0))
			match starting_action:
				"shop_skill":
					starting_shop_skill_count += 1
					if not route_map.has_method("_skill_custom_icon") or route_map.call("_skill_custom_icon", starting_shop_option) == null:
						push_error("ProgressionMap shop skill did not use its custom artwork")
						quit(1)
						return
					if starting_cost < 41:
						push_error("ProgressionMap shop skill price was not increased")
						quit(1)
						return
					if String(starting_shop_option.get("student_name", "")) == "" or String(starting_shop_option.get("costume_name", "")) == "":
						push_error("ProgressionMap shop skill has no student or costume label")
						quit(1)
						return
				"shop_passive":
					starting_shop_passive_count += 1
					if starting_cost < 61:
						push_error("ProgressionMap shop relic price was not increased")
						quit(1)
						return
				"shop_costume_gacha":
					starting_shop_costume_count += 1
					if starting_cost < 99:
						push_error("ProgressionMap costume box price was not increased")
						quit(1)
						return
		if starting_shop_skill_count != 5:
			push_error("ProgressionMap starting shop did not stock five skills: " + str(starting_shop_skill_count))
			quit(1)
			return
		if starting_shop_options.size() != 9 or starting_shop_passive_count != 3 or starting_shop_costume_count != 1:
			push_error("ProgressionMap starting shop stock layout is not five skills, three relics, and one costume box")
			quit(1)
			return

	if route_map.has_method("force_skill_reward_for_tests"):
		var old_first_skill := ""
		if route_map.has_method("equipped_skill_id_for_tests"):
			old_first_skill = String(route_map.call("equipped_skill_id_for_tests", 0))

		route_map.call("force_skill_reward_for_tests")
		await process_frame
		if route_map.has_method("reward_option_count_for_tests") and int(route_map.call("reward_option_count_for_tests")) <= 0:
			push_error("ProgressionMap has no skill reward options")
			quit(1)
			return

		if route_map.has_method("apply_reward_option_for_tests"):
			var skill_choice_count := int(route_map.call("reward_option_count_for_tests"))
			route_map.call("apply_reward_option_for_tests", 0)
			await process_frame
			if route_map.has_method("reward_mode_for_tests") and String(route_map.call("reward_mode_for_tests")) != "skill_replace":
				push_error("ProgressionMap did not enter skill replace mode")
				quit(1)
				return
			if route_map.has_method("reward_option_count_for_tests") and int(route_map.call("reward_option_count_for_tests")) != 4:
				push_error("ProgressionMap did not show four replace slots")
				quit(1)
				return
			route_map.call("_skip_reward")
			await process_frame
			if String(route_map.call("reward_mode_for_tests")) != "skill" or int(route_map.call("reward_option_count_for_tests")) != skill_choice_count:
				push_error("ProgressionMap skill replacement cancel did not return to skill choices")
				quit(1)
				return
			route_map.call("apply_reward_option_for_tests", 0)
			await process_frame

			route_map.call("apply_reward_option_for_tests", 0)
			await process_frame
			if route_map.has_method("reward_mode_for_tests") and String(route_map.call("reward_mode_for_tests")) != "":
				push_error("ProgressionMap did not close skill replacement")
				quit(1)
				return
			if route_map.has_method("equipped_skill_id_for_tests") and String(route_map.call("equipped_skill_id_for_tests", 0)) == old_first_skill:
				push_error("ProgressionMap did not replace selected skill slot")
				quit(1)
				return
		route_map.call("force_skill_reward_for_tests")
		await process_frame
		route_map.call("_skip_reward")
		await process_frame
		if String(route_map.call("reward_mode_for_tests")) != "":
			push_error("ProgressionMap did not allow the initial skill reward to be declined")
			quit(1)
			return

	if route_map.has_method("force_costume_gacha_for_tests"):
		var fitted_costume_rect: Rect2 = route_map.call(
			"_fit_texture_region_rect",
			Rect2(Vector2.ZERO, Vector2(609, 1237)),
			Rect2(Vector2(8, 8), Vector2(234, 334))
		)
		if not is_equal_approx(fitted_costume_rect.size.x / fitted_costume_rect.size.y, 609.0 / 1237.0):
			push_error("ProgressionMap costume reveal distorted the portrait aspect ratio")
			quit(1)
			return
		if not is_equal_approx(fitted_costume_rect.end.y, 342.0) or fitted_costume_rect.position.x < 8.0 or fitted_costume_rect.end.x > 242.0:
			push_error("ProgressionMap costume reveal did not contain and bottom-align the portrait")
			quit(1)
			return
		for roll_index: int in range(2):
			route_map.call("force_costume_gacha_for_tests")
			await process_frame
			if route_map.has_method("reward_option_count_for_tests") and int(route_map.call("reward_option_count_for_tests")) <= 0:
				push_error("ProgressionMap has no costume gacha options")
				quit(1)
				return
			if route_map.has_method("apply_reward_option_for_tests"):
				route_map.call("apply_reward_option_for_tests", 0)
				await process_frame
				if route_map.has_method("reward_mode_for_tests") and String(route_map.call("reward_mode_for_tests")) != "shop":
					push_error("ProgressionMap left the shop after costume gacha")
					quit(1)
					return
				var reveal_costume: Dictionary = route_map.get("shop_costume_reveal")
				if reveal_costume.is_empty() or String(reveal_costume.get("name", "")) == "" or String(reveal_costume.get("student_name", "")) == "":
					push_error("ProgressionMap costume gacha did not expose its result")
					quit(1)
					return
				route_map.call("_dismiss_shop_costume_reveal")
				route_map.call("_skip_reward")
				await process_frame
		if route_map.has_method("owned_costume_ids_for_tests"):
			var costume_ids_value: Variant = route_map.call("owned_costume_ids_for_tests")
			var costume_ids := PackedStringArray()
			if typeof(costume_ids_value) == TYPE_PACKED_STRING_ARRAY:
				costume_ids = costume_ids_value
			elif typeof(costume_ids_value) == TYPE_ARRAY:
				for item: Variant in costume_ids_value:
					costume_ids.append(String(item))
			if not costume_ids.has("ayoung_kunoichi"):
				push_error("ProgressionMap did not add Kunoichi costume from gacha")
				quit(1)
				return
			if not costume_ids.has("ayoung_52dimension"):
				push_error("ProgressionMap did not add 52 Dimension costume from gacha")
				quit(1)
				return
		if route_map.has_method("equipped_skill_id_for_costume_for_tests"):
			route_map.call("equip_costume_for_tests", "basic_uniform")
			var basic_slot_before := String(route_map.call("equipped_skill_id_for_costume_for_tests", "basic_uniform", 0))
			var kunoichi_replacement := StudentDatabase.get_skill_by_id(ayoung_balance_student, "kunoichi_low_sweep")
			route_map.set("pending_skill_reward", kunoichi_replacement.duplicate(true))
			var replacement_options: Array = route_map.call("_equipped_skill_replace_options")
			if replacement_options.is_empty() or String((replacement_options[0] as Dictionary).get("id", "")) != "kunoichi_shuriken_throw":
				push_error("ProgressionMap did not show the purchased skill's costume loadout")
				quit(1)
				return
			route_map.call("_equip_ayoung_skill_at", "kunoichi_low_sweep", 0, "ayoung_kunoichi")
			route_map.set("pending_skill_reward", {})
			if String(route_map.call("equipped_skill_id_for_costume_for_tests", "basic_uniform", 0)) != basic_slot_before:
				push_error("ProgressionMap replaced the basic loadout with a Kunoichi skill")
				quit(1)
				return
			if String(route_map.call("equipped_skill_id_for_costume_for_tests", "ayoung_kunoichi", 0)) != "kunoichi_low_sweep":
				push_error("ProgressionMap did not replace the Kunoichi loadout")
				quit(1)
				return
			route_map.call("equip_costume_for_tests", "ayoung_kunoichi")
			if String(route_map.call("equipped_skill_id_for_tests", 0)) != "kunoichi_low_sweep":
				push_error("ProgressionMap lost the Kunoichi loadout after costume switching")
				quit(1)
				return
			route_map.call("equip_costume_for_tests", "basic_uniform")
			if String(route_map.call("equipped_skill_id_for_tests", 0)) != basic_slot_before:
				push_error("ProgressionMap lost the basic loadout after costume switching")
				quit(1)
				return
		if route_map.has_method("equip_costume_for_tests"):
			route_map.call("equip_costume_for_tests", "basic_uniform")
			route_map.call("set_student_health_for_tests", "go_ayoung", 21)
			route_map.call("equip_costume_for_tests", "ayoung_kunoichi")
			var ratio_kunoichi: Dictionary = route_map.call("student_data_for_hud", "go_ayoung")
			if int(ratio_kunoichi.get("hp", 0)) != 18 or int(ratio_kunoichi.get("max_hp", 0)) != 36:
				push_error("Costume switching did not preserve the wounded HP ratio")
				quit(1)
				return
			route_map.call("_heal_owned_students_by_amount", 4)
			route_map.call("equip_costume_for_tests", "basic_uniform")
			var healed_basic: Dictionary = route_map.call("student_data_for_hud", "go_ayoung")
			if int(healed_basic.get("hp", 0)) != 25 or int(healed_basic.get("max_hp", 0)) != 42:
				push_error("Fixed healing was amplified or lost by costume switching")
				quit(1)
				return
			route_map.call("set_student_health_for_tests", "go_ayoung", 21)
			route_map.call("equip_costume_for_tests", "ayoung_kunoichi")
			await process_frame
			if route_map.has_method("equipped_costume_id_for_tests") and String(route_map.call("equipped_costume_id_for_tests")) != "ayoung_kunoichi":
				push_error("ProgressionMap did not equip Kunoichi costume")
				quit(1)
				return
			if route_map.has_method("equipped_skill_id_for_tests") and String(route_map.call("equipped_skill_id_for_tests", 0)) != "kunoichi_low_sweep":
				push_error("ProgressionMap did not preserve the Kunoichi loadout")
				quit(1)
				return
			if route_map.has_method("student_data_for_hud"):
				var kunoichi_student: Dictionary = route_map.call("student_data_for_hud", "go_ayoung")
				if int(kunoichi_student.get("attack", 0)) <= 11 or int(kunoichi_student.get("max_mp", 0)) >= 7:
					push_error("Kunoichi costume stats did not override base stats")
					quit(1)
					return
			route_map.call("equip_costume_for_tests", "ayoung_52dimension")
			await process_frame
			if route_map.has_method("equipped_costume_id_for_tests") and String(route_map.call("equipped_costume_id_for_tests")) != "ayoung_52dimension":
				push_error("ProgressionMap did not equip 52 Dimension costume")
				quit(1)
				return
			if route_map.has_method("equipped_skill_id_for_tests") and String(route_map.call("equipped_skill_id_for_tests", 0)) != "dimension_blade":
				push_error("ProgressionMap did not switch to 52 Dimension skills")
				quit(1)
				return
			if route_map.has_method("student_data_for_hud"):
				var dimension_student: Dictionary = route_map.call("student_data_for_hud", "go_ayoung")
				if int(dimension_student.get("magic", 0)) <= 8 or int(dimension_student.get("max_hp", 0)) == 42:
					push_error("52 Dimension costume stats did not override base stats")
					quit(1)
					return

	if route_map.has_method("grant_passive_for_tests"):
		route_map.call("grant_passive_for_tests", "sturdy_charm")
		await process_frame

	if character_view.has_method("open_menu_for_tests"):
		character_view.call("open_menu_for_tests")
		await process_frame
		if character_view.has_method("menu_open_for_tests") and not bool(character_view.call("menu_open_for_tests")):
			push_error("CharacterView did not open")
			quit(1)
			return
		if character_view.has_method("passive_list_count_for_tests") and int(character_view.call("passive_list_count_for_tests")) <= 0:
			push_error("CharacterView did not expose owned passive list")
			quit(1)
			return
		if character_view.has_method("open_costume_list_for_tests"):
			character_view.call("open_costume_list_for_tests")
			await process_frame
			if character_view.has_method("costume_list_open_for_tests") and not bool(character_view.call("costume_list_open_for_tests")):
				push_error("CharacterView did not open costume list")
				quit(1)
				return
			if character_view.has_method("costume_list_count_for_tests") and int(character_view.call("costume_list_count_for_tests")) < 3:
				push_error("CharacterView did not expose owned costume list")
				quit(1)
				return
		if character_view.has_method("close_menu_for_tests"):
			character_view.call("close_menu_for_tests")
			await process_frame

	if route_map.has_method("student_level_for_tests") and route_map.has_method("grant_xp_for_tests"):
		var old_level := int(route_map.call("student_level_for_tests", "go_ayoung"))
		route_map.call("grant_xp_for_tests", 200)
		await process_frame
		if int(route_map.call("student_level_for_tests", "go_ayoung")) <= old_level:
			push_error("ProgressionMap XP did not level up the student")
			quit(1)
			return
		if route_map.has_method("student_xp_for_tests") and int(route_map.call("student_xp_for_tests", "go_ayoung")) < 0:
			push_error("ProgressionMap stored invalid XP")
			quit(1)
			return

	if route_map.has_method("gold_for_tests") and route_map.has_method("add_gold_for_tests") and route_map.has_method("force_shop_for_tests"):
		route_map.call("add_gold_for_tests", 300)
		var gold_before_shop := int(route_map.call("gold_for_tests"))
		route_map.call("force_shop_for_tests")
		await process_frame
		var shop_option_count := int(route_map.call("reward_option_count_for_tests"))
		if shop_option_count <= 0:
			push_error("ProgressionMap shop did not show purchasable options")
			quit(1)
			return
		var shop_skill_count := 0
		for option_index: int in range(shop_option_count):
			if String(route_map.call("reward_option_action_for_tests", option_index)) == "shop_skill":
				shop_skill_count += 1
		if shop_skill_count != 5:
			push_error("ProgressionMap shop did not stock five individual skills: " + str(shop_skill_count))
			quit(1)
			return
		var common_physical_color: Color = route_map.call("_skill_rarity_color", {"rarity": "일반", "damage_type": "물리"})
		var common_magic_color: Color = route_map.call("_skill_rarity_color", {"rarity": "일반", "damage_type": "마법"})
		var rare_physical_color: Color = route_map.call("_skill_rarity_color", {"rarity": "레어", "damage_type": "물리"})
		if common_physical_color != common_magic_color or common_physical_color == rare_physical_color:
			push_error("ProgressionMap skill cards are not colored strictly by rarity")
			quit(1)
			return
		if route_map.has_method("apply_reward_option_for_tests"):
			route_map.call("_start_shop_skill_press", 0)
			route_map.set("shop_skill_press_started_msec", Time.get_ticks_msec() - 600)
			if not bool(route_map.call("_update_shop_skill_hold")) or not bool(route_map.get("shop_skill_info_open")):
				push_error("ProgressionMap shop skill hold did not open details")
				quit(1)
				return
			var held_skill: Dictionary = route_map.get("shop_skill_info_option")
			if String(held_skill.get("student_name", "")) == "" or String(held_skill.get("costume_name", "")) == "":
				push_error("ProgressionMap shop skill details lost student or costume ownership")
				quit(1)
				return
			route_map.call("_close_shop_skill_info")
			var shop_passive_index := -1
			for option_index: int in range(shop_option_count):
				if String(route_map.call("reward_option_action_for_tests", option_index)) == "shop_passive":
					shop_passive_index = option_index
					break
			if shop_passive_index < 0:
				push_error("ProgressionMap shop did not stock relics")
				quit(1)
				return
			route_map.call("apply_reward_option_for_tests", shop_passive_index)
			await process_frame
			if int(route_map.call("gold_for_tests")) >= gold_before_shop:
				push_error("ProgressionMap shop relic purchase did not spend gold")
				quit(1)
				return
			if String(route_map.call("reward_mode_for_tests")) != "shop" or int(route_map.call("reward_option_count_for_tests")) != shop_option_count - 1:
				push_error("ProgressionMap shop closed or kept a purchased item")
				quit(1)
				return
			var shop_skill_index := -1
			for option_index: int in range(int(route_map.call("reward_option_count_for_tests"))):
				if String(route_map.call("reward_option_action_for_tests", option_index)) == "shop_skill":
					shop_skill_index = option_index
					break
			if shop_skill_index < 0:
				push_error("ProgressionMap shop lost all skill stock")
				quit(1)
				return
			var shop_options_before_skill: Array = route_map.get("reward_options")
			var purchased_shop_skill: Dictionary = shop_options_before_skill[shop_skill_index]
			var purchased_shop_skill_id := String(purchased_shop_skill.get("id", ""))
			var purchased_shop_costume_id := String(purchased_shop_skill.get("costume_id", ""))
			var current_shop_costume_id := String(route_map.call("equipped_costume_id_for_tests"))
			var current_shop_slot_before := String(route_map.call("equipped_skill_id_for_costume_for_tests", current_shop_costume_id, 0))
			var gold_before_skill_preview := int(route_map.call("gold_for_tests"))
			route_map.call("apply_reward_option_for_tests", shop_skill_index)
			await process_frame
			if String(route_map.call("reward_mode_for_tests")) != "skill_replace" or int(route_map.call("gold_for_tests")) != gold_before_skill_preview:
				push_error("ProgressionMap charged for a shop skill before replacement confirmation")
				quit(1)
				return
			route_map.call("_skip_reward")
			await process_frame
			if String(route_map.call("reward_mode_for_tests")) != "shop" or int(route_map.call("gold_for_tests")) != gold_before_skill_preview:
				push_error("ProgressionMap shop skill cancel did not return without charging")
				quit(1)
				return
			route_map.call("apply_reward_option_for_tests", shop_skill_index)
			await process_frame
			route_map.call("apply_reward_option_for_tests", 0)
			await process_frame
			if String(route_map.call("reward_mode_for_tests")) != "shop" or int(route_map.call("gold_for_tests")) >= gold_before_skill_preview:
				push_error("ProgressionMap shop skill purchase did not return to the shop after charging")
				quit(1)
				return
			if String(route_map.call("equipped_skill_id_for_costume_for_tests", purchased_shop_costume_id, 0)) != purchased_shop_skill_id:
				push_error("ProgressionMap shop purchase did not update the skill's costume loadout")
				quit(1)
				return
			if purchased_shop_costume_id != current_shop_costume_id and String(route_map.call("equipped_skill_id_for_costume_for_tests", current_shop_costume_id, 0)) != current_shop_slot_before:
				push_error("ProgressionMap shop purchase replaced a different costume loadout")
				quit(1)
				return

	if route_map.has_method("force_defeat_reset_for_tests"):
		route_map.call("force_defeat_reset_for_tests")
		await process_frame
		if route_map.has_method("available_node_count_for_tests") and int(route_map.call("available_node_count_for_tests")) <= 0:
			push_error("ProgressionMap did not restore start nodes after defeat")
			quit(1)
			return
		if route_map.has_method("battle_win_count_for_tests") and int(route_map.call("battle_win_count_for_tests")) != 0:
			push_error("ProgressionMap did not reset battle win count after defeat")
			quit(1)
			return
		if route_map.has_method("gold_for_tests") and int(route_map.call("gold_for_tests")) != 0:
			push_error("ProgressionMap did not reset gold after defeat")
			quit(1)
			return
		if route_map.has_method("equipped_costume_id_for_tests") and String(route_map.call("equipped_costume_id_for_tests")) != "basic_uniform":
			push_error("ProgressionMap did not reset equipped costume after defeat")
			quit(1)
			return
		if route_map.has_method("student_data_for_hud"):
			var reset_student: Dictionary = route_map.call("student_data_for_hud", "go_ayoung")
			if int(reset_student.get("hp", 0)) <= 0:
				push_error("ProgressionMap kept defeated HP after reset")
				quit(1)
				return

	if route_map.has_method("force_boss_clear_for_tests"):
		route_map.call("force_boss_clear_for_tests")
		await process_frame
		if route_map.has_method("run_completed_for_tests") and not bool(route_map.call("run_completed_for_tests")):
			push_error("ProgressionMap did not enter run-complete state after boss")
			quit(1)
			return
		if route_map.has_method("reset_run_from_clear_for_tests"):
			route_map.call("reset_run_from_clear_for_tests")
			await process_frame
			if route_map.has_method("run_completed_for_tests") and bool(route_map.call("run_completed_for_tests")):
				push_error("ProgressionMap did not leave run-complete state after restart")
				quit(1)
				return
			if route_map.has_method("available_node_count_for_tests") and int(route_map.call("available_node_count_for_tests")) <= 0:
				push_error("ProgressionMap did not restore start nodes after clear restart")
				quit(1)
				return

	var ayoung := StudentDatabase.get_student_by_id("go_ayoung")
	var shadow_step := StudentDatabase.get_skill_by_id(ayoung, "shadow_step")
	var expected_fixed_damage := int(round((float(ayoung["attack"]) * float(shadow_step["power"]) + float(ayoung["magic"]) * float(shadow_step["power"])) * 0.5))
	if StudentDatabase.calculate_skill_damage(ayoung, shadow_step) != expected_fixed_damage:
		push_error("Skill damage formula is not using attack/magic power")
		quit(1)
		return

	if battle_view.has_method("start_battle"):
		var battle_states := {
			"go_ayoung": {
				"level": 6,
				"hp": 17,
				"max_hp": 45,
				"mp": 7,
				"max_mp": 8,
				"attack": 12,
				"magic": 9
			}
		}
		battle_view.call(
			"start_battle",
			{"kind": "enemy", "floor": 1},
			PackedStringArray(["go_ayoung"]),
			PackedStringArray(["shadow_step", "aimed_shot", "wind_arrow", "hawk_eye"]),
			battle_states
		)
		await process_frame

		if battle_view.has_method("battle_active_for_tests") and not bool(battle_view.call("battle_active_for_tests")):
			push_error("BattleView did not start")
			quit(1)
			return

		if battle_view.has_method("sfx_stream_count_for_tests") and int(battle_view.call("sfx_stream_count_for_tests")) < 9:
			push_error("BattleView did not load the expected SFX streams")
			quit(1)
			return

		if battle_view.has_method("sfx_player_count_for_tests") and int(battle_view.call("sfx_player_count_for_tests")) < 4:
			push_error("BattleView did not prepare enough SFX players")
			quit(1)
			return

		if battle_view.has_method("party_count_for_tests") and int(battle_view.call("party_count_for_tests")) < 1:
			push_error("BattleView has no party")
			quit(1)
			return

		if battle_view.has_method("enemy_count_for_tests") and int(battle_view.call("enemy_count_for_tests")) < 1:
			push_error("BattleView has no enemies")
			quit(1)
			return

		battle_view.call("_apply_support_skill", 0, hide_desk, 0)
		var reduced_enemies: Array = battle_view.get("enemies")
		for enemy: Dictionary in reduced_enemies:
			if int(enemy.get("hp", 0)) > 0 and int(enemy.get("attack_reduction_percent", 0)) != 50:
				push_error("Heemin hide desk did not reduce every living enemy attack")
				quit(1)
				return
		battle_view.call("_clear_enemy_attack_reductions")
		var cleared_enemies: Array = battle_view.get("enemies")
		for enemy: Dictionary in cleared_enemies:
			if int(enemy.get("attack_reduction_percent", 0)) != 0:
				push_error("Heemin hide desk reduction did not expire after the enemy turn")
				quit(1)
				return

		battle_view.call("_apply_support_skill", 0, dimension_step, 0)
		var combo_party: Array = battle_view.get("party")
		if combo_party.is_empty() or int((combo_party[0] as Dictionary).get("flat_damage_per_hit_bonus", 0)) != 2:
			push_error("Per-hit damage support did not attach to the target")
			quit(1)
			return
		var combo_hits_value: Variant = battle_view.call("_split_skill_damage_into_hits", 18, 6, 2)
		if typeof(combo_hits_value) != TYPE_PACKED_INT32_ARRAY:
			push_error("Multi-hit damage did not produce hit values")
			quit(1)
			return
		var combo_hits: PackedInt32Array = combo_hits_value
		var combo_total := 0
		for hit_damage: int in combo_hits:
			combo_total += hit_damage
		if combo_hits.size() != 6 or combo_total != 30:
			push_error("Per-hit bonus was not applied to every 52 Dimension hit")
			quit(1)
			return
		battle_view.call("_apply_support_skill", 0, infinite_refraction, 0)
		combo_party = battle_view.get("party")
		var overclock_actor := combo_party[0] as Dictionary
		if int(overclock_actor.get("dimension_extra_hit_bonus", 0)) != 4 or int(overclock_actor.get("flat_damage_per_hit_bonus", 0)) != 3:
			push_error("52 Dimension overclock did not attach extra hits and per-hit damage")
			quit(1)
			return
		var overclock_hits_value: Variant = battle_view.call("_split_skill_damage_into_hits", 18, 6 + int(overclock_actor.get("dimension_extra_hit_bonus", 0)), int(overclock_actor.get("flat_damage_per_hit_bonus", 0)))
		if typeof(overclock_hits_value) != TYPE_PACKED_INT32_ARRAY:
			push_error("52 Dimension overclock did not produce hit values")
			quit(1)
			return
		var overclock_hits: PackedInt32Array = overclock_hits_value
		var overclock_total := 0
		for hit_damage: int in overclock_hits:
			overclock_total += hit_damage
		if overclock_hits.size() != 10 or overclock_total != 48:
			push_error("52 Dimension overclock did not add four empowered hits")
			quit(1)
			return
		overclock_actor["skill_cooldowns"] = {"worldline_severance": 5}
		combo_party[0] = overclock_actor
		battle_view.set("party", combo_party)
		battle_view.call("_apply_kill_skill_utilities", 0, worldline_severance, true)
		combo_party = battle_view.get("party")
		overclock_actor = combo_party[0] as Dictionary
		var worldline_cooldowns: Dictionary = overclock_actor.get("skill_cooldowns", {})
		if int(worldline_cooldowns.get("worldline_severance", -1)) != 3:
			push_error("52 Dimension legendary kill did not reduce its cooldown by two")
			quit(1)
			return
		overclock_actor["dimension_extra_hit_bonus"] = 0
		overclock_actor["flat_damage_per_hit_bonus"] = 0
		overclock_actor["skill_cooldowns"] = {}
		combo_party[0] = overclock_actor
		battle_view.set("party", combo_party)
		combo_party.append((combo_party[0] as Dictionary).duplicate(true))
		battle_view.set("party", combo_party)
		var overlapping_actor_rect := Rect2(Vector2(100, 100), Vector2(120, 220))
		battle_view.set("party_actor_rects", {0: overlapping_actor_rect, 1: overlapping_actor_rect})
		battle_view.set("action_menu_open", false)
		if int(battle_view.call("_party_actor_index_at", Vector2(150, 150))) != 1:
			push_error("Overlapping party hitboxes did not prefer the front-drawn actor")
			quit(1)
			return
		battle_view.call("_initialize_planned_actions")
		battle_view.set("action_menu_open", false)
		var party_press := InputEventMouseButton.new()
		party_press.button_index = MOUSE_BUTTON_LEFT
		party_press.pressed = true
		party_press.position = Vector2(150, 150)
		battle_view.call("_gui_input", party_press)
		if bool(battle_view.get("action_menu_open")):
			push_error("Party action menu opened before click release")
			quit(1)
			return
		party_press.pressed = false
		battle_view.call("_gui_input", party_press)
		if int(battle_view.get("action_menu_actor_index")) != 1:
			push_error("Party click release did not open the front actor menu")
			quit(1)
			return
		battle_view.call("_close_action_menu")
		battle_view.call("_start_unit_press", "party", 1)
		battle_view.set("unit_press_started_msec", Time.get_ticks_msec() - 600)
		if not bool(battle_view.call("_update_unit_hold")) or not bool(battle_view.get("unit_info_popup_open")):
			push_error("Holding a party character did not open character information")
			quit(1)
			return
		if String(battle_view.get("unit_info_kind")) != "party" or int(battle_view.get("unit_info_index")) != 1:
			push_error("Party character information opened for the wrong actor")
			quit(1)
			return
		battle_view.call("_close_unit_info")
		battle_view.call("_reset_unit_press")
		battle_view.call("_open_action_menu", 0)
		if String(battle_view.get("selected_action")) != "" or int(battle_view.get("selected_skill_index")) != -1:
			push_error("Party action menu implicitly selected the first skill")
			quit(1)
			return
		battle_view.call("_open_action_menu", 1)
		if int(battle_view.get("action_menu_actor_index")) != 1:
			push_error("Party input could not switch actors while choosing skills")
			quit(1)
			return
		battle_view.call("_initialize_planned_actions")
		battle_view.call("_start_unit_press", "party", 0)
		battle_view.call("_start_party_action_drag", 0, Vector2(150, 150))
		var action_drag_motion := InputEventMouseMotion.new()
		action_drag_motion.button_mask = MOUSE_BUTTON_MASK_LEFT
		action_drag_motion.position = Vector2(190, 150)
		battle_view.call("_handle_party_action_drag_motion", action_drag_motion)
		if String(battle_view.get("unit_press_kind")) != "":
			push_error("Party drag did not cancel the character information hold")
			quit(1)
			return
		if int(battle_view.get("target_select_actor_index")) >= 0:
			push_error("Party drag implicitly selected a skill")
			quit(1)
			return
		battle_view.call("_select_skill_for_actor", 0, 0)
		battle_view.call("_start_party_action_drag", 0, Vector2(150, 150))
		battle_view.call("_handle_party_action_drag_motion", action_drag_motion)
		if int(battle_view.get("target_select_actor_index")) != 0:
			push_error("Party drag did not start targeting with the explicitly selected skill")
			quit(1)
			return
		battle_view.call("_reset_target_select")
		battle_view.call("_reset_party_action_drag")
		var target_rects: Dictionary = battle_view.get("enemy_target_rects")
		if target_rects.has(0):
			var target_rect: Rect2 = target_rects[0]
			var target_point: Vector2 = target_rect.get_center()
			for planning_actor: int in [0, 1]:
				battle_view.call("_start_target_select", planning_actor, 0, target_point)
				var release_event := InputEventMouseButton.new()
				release_event.button_index = MOUSE_BUTTON_LEFT
				release_event.pressed = false
				release_event.position = target_point
				battle_view.call("_gui_input", release_event)
			if not bool(battle_view.call("_all_living_party_planned")) or bool(battle_view.get("action_locked")):
				push_error("Completed party plans executed before the turn-end button")
				quit(1)
				return
		battle_view.set("party_order_rects", {
			0: Rect2(Vector2(100, 100), Vector2(60, 60)),
			1: Rect2(Vector2(200, 100), Vector2(60, 60))
		})
		battle_view.set("planned_order", PackedInt32Array([0, 1]))
		battle_view.call("_start_party_order_drag", 1, Vector2(230, 130))
		var order_drag_motion := InputEventMouseMotion.new()
		order_drag_motion.button_mask = MOUSE_BUTTON_MASK_LEFT
		order_drag_motion.position = Vector2(80, 130)
		battle_view.call("_handle_party_order_drag_motion", order_drag_motion)
		var order_before_drop: PackedInt32Array = battle_view.get("planned_order")
		if order_before_drop[0] != 0:
			push_error("Party portrait order changed before drop")
			quit(1)
			return
		battle_view.call("_reorder_party_order_by_point", 1, Vector2(80, 130))
		var reordered_plan: PackedInt32Array = battle_view.get("planned_order")
		if reordered_plan.is_empty() or reordered_plan[0] != 1:
			push_error("Party portrait drag did not reorder planned actions")
			quit(1)
			return
		battle_view.call("_reset_party_order_drag")
		battle_view.call("_apply_support_skill", 0, phase_guard, 0)
		var guarded_party: Array = battle_view.get("party")
		for guarded_actor: Dictionary in guarded_party:
			if int(guarded_actor.get("damage_reduction_percent", 0)) != 35:
				push_error("52 Dimension phase guard did not protect the whole party")
				quit(1)
				return

		var execute_enemies: Array = battle_view.get("enemies")
		if not execute_enemies.is_empty():
			var execute_enemy: Dictionary = execute_enemies[0]
			execute_enemy["hp"] = 1
			execute_enemy["shield"] = 0
			execute_enemy["kunoichi_marks"] = 2
			execute_enemies[0] = execute_enemy
			battle_view.set("enemies", execute_enemies)
			var execute_party: Array = battle_view.get("party")
			var execute_actor: Dictionary = execute_party[0]
			execute_actor["costume_id"] = "ayoung_kunoichi"
			execute_actor["flat_damage_per_hit_bonus"] = 0
			execute_actor["skill_cooldowns"] = {"kunoichi_vital_cut": 2}
			execute_party[0] = execute_actor
			battle_view.set("party", execute_party)
			battle_view.call("_apply_attack_skill", 0, vital_cut, 0)
			var executed_party: Array = battle_view.get("party")
			var executed_actor: Dictionary = executed_party[0]
			var executed_cooldowns: Dictionary = executed_actor.get("skill_cooldowns", {})
			if int(executed_cooldowns.get("kunoichi_vital_cut", -1)) != 0:
				push_error("Kunoichi execute did not reset its cooldown on kill")
				quit(1)
				return

		if battle_view.has_method("enemy_names_for_tests"):
			var enemy_set_keys := {}
			for seed: int in [101, 202, 303, 404, 505, 606]:
				battle_view.call(
					"start_battle",
					{"kind": "enemy", "floor": 6, "battle_index": 4, "encounter_seed": seed},
					PackedStringArray(["go_ayoung"]),
					PackedStringArray(["shadow_step", "aimed_shot", "wind_arrow", "hawk_eye"]),
					battle_states
				)
				await process_frame
				var enemy_names_value: Variant = battle_view.call("enemy_names_for_tests")
				var enemy_names := PackedStringArray()
				if typeof(enemy_names_value) == TYPE_PACKED_STRING_ARRAY:
					enemy_names = enemy_names_value
				elif typeof(enemy_names_value) == TYPE_ARRAY:
					for item: Variant in enemy_names_value:
						enemy_names.append(String(item))
				enemy_set_keys["|".join(enemy_names)] = true
			if enemy_set_keys.size() < 2:
				push_error("BattleView enemy encounters did not vary by encounter seed")
				quit(1)
				return

		if battle_view.has_method("skill_count_for_tests") and int(battle_view.call("skill_count_for_tests")) < 4:
			push_error("BattleView did not load four skills")
			quit(1)
			return

		if battle_view.has_method("selected_action_for_tests") and String(battle_view.call("selected_action_for_tests")) != "":
			push_error("BattleView preselected an action")
			quit(1)
			return

		if battle_view.has_method("selected_skill_index_for_tests") and int(battle_view.call("selected_skill_index_for_tests")) != -1:
			push_error("BattleView preselected a skill")
			quit(1)
			return

		if battle_view.has_method("battle_status_text_for_tests") and String(battle_view.call("battle_status_text_for_tests")) == "":
			push_error("BattleView did not expose a battle status prompt")
			quit(1)
			return

		if battle_view.has_method("open_action_menu_for_tests") and battle_view.has_method("select_skill_for_tests"):
			battle_view.call("open_action_menu_for_tests", 0)
			battle_view.call("select_skill_for_tests", 2, 0)
			battle_view.call("open_action_menu_for_tests", 0)
			await process_frame
			if battle_view.has_method("selected_skill_index_for_tests") and int(battle_view.call("selected_skill_index_for_tests")) != 2:
				push_error("BattleView reset the selected skill when reopening the same actor")
				quit(1)
				return

		if battle_view.has_method("party_snapshots_after_battle"):
			var snapshots: Dictionary = battle_view.call("party_snapshots_after_battle")
			var snapshot: Dictionary = snapshots.get("go_ayoung", {})
			if int(snapshot.get("hp", 0)) != 17 or int(snapshot.get("level", 0)) != 6:
				push_error("BattleView did not load persisted HP/level state")
				quit(1)
				return

		if battle_view.has_method("set_shields_for_tests") and battle_view.has_method("expire_shields_for_tests"):
			battle_view.call("set_shields_for_tests", 5, 7)
			await process_frame
			if battle_view.has_method("party_shield_for_tests") and int(battle_view.call("party_shield_for_tests")) != 5:
				push_error("BattleView did not set party shield")
				quit(1)
				return
			if battle_view.has_method("enemy_shield_for_tests") and int(battle_view.call("enemy_shield_for_tests")) != 7:
				push_error("BattleView did not set enemy shield")
				quit(1)
				return
			if battle_view.has_method("_apply_damage_to_enemy"):
				var damage_outcome_value: Variant = battle_view.call(
					"_apply_damage_to_enemy",
					0,
					{"id": "test_shield_break", "break_shield": 4},
					10
				)
				if typeof(damage_outcome_value) != TYPE_DICTIONARY:
					push_error("BattleView did not return shield damage outcome")
					quit(1)
					return
				var damage_outcome: Dictionary = damage_outcome_value
				if int(damage_outcome.get("shield_broken", -1)) != 4 or int(damage_outcome.get("shield_blocked", -1)) != 3 or int(damage_outcome.get("damage", -1)) != 7:
					push_error("BattleView shield damage resolution changed")
					quit(1)
					return
			battle_view.call("expire_shields_for_tests")
			await process_frame
			if battle_view.has_method("party_shield_for_tests") and int(battle_view.call("party_shield_for_tests")) != 0:
				push_error("BattleView did not expire party shield")
				quit(1)
				return
			if battle_view.has_method("enemy_shield_for_tests") and int(battle_view.call("enemy_shield_for_tests")) != 0:
				push_error("BattleView did not expire enemy shield")
				quit(1)
				return

		if battle_view.has_method("use_first_skill_for_tests"):
			battle_view.call("use_first_skill_for_tests")
			await process_frame
			if battle_view.has_method("effect_count_for_tests") and int(battle_view.call("effect_count_for_tests")) <= 0:
				push_error("BattleView did not spawn attack effects")
				quit(1)
				return

	print("SMOKE_TEST_OK map_open=true character_view=true battle_view=true battle_start=true available_nodes=", route_map.call("available_node_count_for_tests"), " map_nodes=", route_map.call("map_node_count_for_tests"))
	quit(0)
