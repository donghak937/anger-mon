extends RefCounted

const SKILL_ICON_PATHS := {
	"bag_swing": "res://assets/ui/skill_icons/ayoung_basic/bag_swing.png",
	"chalk_dust": "res://assets/ui/skill_icons/ayoung_basic/chalk_dust.png",
	"backpack_guard": "res://assets/ui/skill_icons/ayoung_basic/backpack_guard.png",
	"weak_spot_poke": "res://assets/ui/skill_icons/ayoung_basic/weak_spot_poke.png",
	"pencil_case_throw": "res://assets/ui/skill_icons/ayoung_common/pencil_case_throw.png",
	"book_corner": "res://assets/ui/skill_icons/ayoung_common/book_corner.png",
	"catch_breath": "res://assets/ui/skill_icons/ayoung_common/catch_breath.png",
	"chair_push": "res://assets/ui/skill_icons/ayoung_common/chair_push.png",
	"escape_opening": "res://assets/ui/skill_icons/ayoung_rare/escape_opening.png",
	"brace_up": "res://assets/ui/skill_icons/ayoung_rare/brace_up.png",
	"fire_extinguisher": "res://assets/ui/skill_icons/ayoung_rare/fire_extinguisher.png",
	"desk_push": "res://assets/ui/skill_icons/ayoung_rare/desk_push.png",
	"eraser_throw": "res://assets/ui/skill_icons/ayoung_rare/eraser_throw.png",
	"sneaker_kick": "res://assets/ui/skill_icons/ayoung_rare/sneaker_kick.png",
	"tray_bounce": "res://assets/ui/skill_icons/ayoung_rare/tray_bounce.png",
	"wet_mop_swing": "res://assets/ui/skill_icons/ayoung_rare/wet_mop_swing.png",
	"locker_shove": "res://assets/ui/skill_icons/ayoung_epic/locker_shove.png",
	"hallway_dash": "res://assets/ui/skill_icons/ayoung_epic/hallway_dash.png",
	"test_paper_flurry": "res://assets/ui/skill_icons/ayoung_epic/test_paper_flurry.png",
	"window_reflection": "res://assets/ui/skill_icons/ayoung_epic/window_reflection.png",
	"classroom_barricade": "res://assets/ui/skill_icons/ayoung_epic/classroom_barricade.png",
	"broom_smash": "res://assets/ui/skill_icons/ayoung_epic/broom_smash.png",
	"chalk_storm": "res://assets/ui/skill_icons/ayoung_epic/chalk_storm.png",
	"opening_calculation": "res://assets/ui/skill_icons/ayoung_mythic/opening_calculation.png",
	"weak_spot_combo": "res://assets/ui/skill_icons/ayoung_mythic/weak_spot_combo.png",
	"book_pile_throw": "res://assets/ui/skill_icons/ayoung_mythic/book_pile_throw.png",
	"extinguisher_burst": "res://assets/ui/skill_icons/ayoung_mythic/extinguisher_burst.png",
	"hold_ground": "res://assets/ui/skill_icons/ayoung_mythic/hold_ground.png",
	"resolve_strike": "res://assets/ui/skill_icons/ayoung_legendary/resolve_strike.png",
	"nadeulmok_finish": "res://assets/ui/skill_icons/ayoung_legendary/nadeulmok_finish.png",
	"kunoichi_shuriken_throw": "res://assets/ui/skill_icons/ayoung_kunoichi/kunoichi_shuriken_throw.png",
	"kunoichi_shadow_mark": "res://assets/ui/skill_icons/ayoung_kunoichi/kunoichi_shadow_mark.png",
	"kunoichi_smoke_screen": "res://assets/ui/skill_icons/ayoung_kunoichi/kunoichi_smoke_screen.png",
	"kunoichi_vital_cut": "res://assets/ui/skill_icons/ayoung_kunoichi/kunoichi_vital_cut.png",
	"kunoichi_low_sweep": "res://assets/ui/skill_icons/ayoung_kunoichi/kunoichi_low_sweep.png",
	"kunoichi_afterimage_step": "res://assets/ui/skill_icons/ayoung_kunoichi/kunoichi_afterimage_step.png",
	"kunoichi_shadow_needle": "res://assets/ui/skill_icons/ayoung_kunoichi/kunoichi_shadow_needle.png",
	"kunoichi_mist_rush": "res://assets/ui/skill_icons/ayoung_kunoichi/kunoichi_mist_rush.png",
	"heemin_book_tap": "res://assets/ui/skill_icons/heemin_basic/book_tap.png",
	"heemin_chalk_line": "res://assets/ui/skill_icons/heemin_basic/chalk_line.png",
	"heemin_hide_desk": "res://assets/ui/skill_icons/heemin_basic/hide_desk.png",
	"heemin_fluorescent_flicker": "res://assets/ui/skill_icons/heemin_basic/fluorescent_flicker.png",
	"heemin_pen_throw": "res://assets/ui/skill_icons/heemin_common/pen_throw.png",
	"heemin_eraser_toss": "res://assets/ui/skill_icons/heemin_common/eraser_toss.png",
	"heemin_bag_push": "res://assets/ui/skill_icons/heemin_common/bag_push.png",
	"heemin_water_cup": "res://assets/ui/skill_icons/heemin_common/water_cup.png",
	"heemin_textbook_push": "res://assets/ui/skill_icons/heemin_rare/textbook_push.png",
	"heemin_watch_mood": "res://assets/ui/skill_icons/heemin_rare/watch_mood.png",
	"heemin_desk_corner": "res://assets/ui/skill_icons/heemin_rare/desk_corner.png",
	"heemin_chalk_dust": "res://assets/ui/skill_icons/heemin_rare/chalk_dust.png",
	"heemin_breath": "res://assets/ui/skill_icons/heemin_rare/breath.png",
	"heemin_careful_throw": "res://assets/ui/skill_icons/heemin_rare/careful_throw.png",
	"heemin_broom_poke": "res://assets/ui/skill_icons/heemin_mythic/broom_poke.png",
	"heemin_static_touch": "res://assets/ui/skill_icons/heemin_mythic/static_touch.png",
	"heemin_blind_throw": "res://assets/ui/skill_icons/heemin_mythic/blind_throw.png",
	"heemin_classroom_dust": "res://assets/ui/skill_icons/heemin_mythic/classroom_dust.png",
	"heemin_chair_hide": "res://assets/ui/skill_icons/heemin_mythic/chair_hide.png",
	"heemin_notebook_corner": "res://assets/ui/skill_icons/heemin_mythic/notebook_corner.png",
	"heemin_emergency_light": "res://assets/ui/skill_icons/heemin_mythic/emergency_light.png",
	"heemin_desperate_push": "res://assets/ui/skill_icons/heemin_legendary/desperate_push.png",
	"heemin_final_throw": "res://assets/ui/skill_icons/heemin_legendary/final_throw.png",
}

static var _texture_cache: Dictionary = {}


static func texture_for_skill(skill: Dictionary) -> Texture2D:
	var skill_id := String(skill.get("id", ""))
	if skill_id == "" or not SKILL_ICON_PATHS.has(skill_id):
		return null
	if _texture_cache.has(skill_id):
		return _texture_cache[skill_id] as Texture2D
	var texture := load(String(SKILL_ICON_PATHS[skill_id])) as Texture2D
	if texture != null:
		_texture_cache[skill_id] = texture
	return texture
