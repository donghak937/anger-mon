extends Control

@export var state_source_path: NodePath

var menu_open := false
var selected_owned_index := 0
var selected_skill_index := 0
var state_source_node: Node
var skill_button_rects: Array[Rect2] = []
var student_row_rects: Array[Rect2] = []
var student_costume_arrow_rects: Array[Rect2] = []
var costume_list_open := false
var costume_row_rects: Array[Rect2] = []
var costume_row_ids := PackedStringArray()
var costume_list_back_rect := Rect2()
var close_button_rect := Rect2()
var skill_popup_open := false
var skill_popup_rect := Rect2()
var skill_popup_close_rect := Rect2()
var skill_popup_confirm_rect := Rect2()


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_add_input_action("open_student_menu", [KEY_C, KEY_M, KEY_TAB])
	_resolve_state_source()
	queue_redraw()


func _gui_input(event: InputEvent) -> void:
	if not menu_open or not (event is InputEventMouseButton):
		return

	var mouse_event := event as InputEventMouseButton
	if not mouse_event.pressed or mouse_event.button_index != MOUSE_BUTTON_LEFT:
		return

	if skill_popup_open:
		if skill_popup_close_rect.has_point(mouse_event.position) or skill_popup_confirm_rect.has_point(mouse_event.position) or not skill_popup_rect.has_point(mouse_event.position):
			skill_popup_open = false
			accept_event()
			queue_redraw()
			return
		accept_event()
		return

	if close_button_rect.has_point(mouse_event.position):
		_set_menu_open(false)
		accept_event()
		return

	if costume_list_open:
		if costume_list_back_rect.has_point(mouse_event.position):
			costume_list_open = false
			accept_event()
			queue_redraw()
			return
		for index in costume_row_rects.size():
			if costume_row_rects[index].has_point(mouse_event.position):
				_equip_costume_for_selected_student(String(costume_row_ids[index]))
				accept_event()
				queue_redraw()
				return

	for index in skill_button_rects.size():
		if skill_button_rects[index].has_point(mouse_event.position):
			selected_skill_index = index
			skill_popup_open = true
			accept_event()
			queue_redraw()
			return

	for index in student_costume_arrow_rects.size():
		if student_costume_arrow_rects[index].has_point(mouse_event.position):
			selected_owned_index = index
			selected_skill_index = 0
			skill_popup_open = false
			costume_list_open = true
			accept_event()
			queue_redraw()
			return

	for index in student_row_rects.size():
		if student_row_rects[index].has_point(mouse_event.position):
			selected_owned_index = index
			selected_skill_index = 0
			skill_popup_open = false
			costume_list_open = false
			accept_event()
			queue_redraw()
			return


func _unhandled_input(event: InputEvent) -> void:
	if not visible or not (event is InputEventKey):
		return

	var key_event := event as InputEventKey
	if not key_event.pressed or key_event.echo:
		return

	var code := _event_keycode(key_event)
	var consumed := false
	if menu_open:
		if skill_popup_open and (code == KEY_ESCAPE or code == KEY_ENTER or code == KEY_SPACE):
			skill_popup_open = false
			consumed = true
		elif code == KEY_C or code == KEY_M or code == KEY_TAB or code == KEY_ESCAPE:
			_set_menu_open(false)
			consumed = true
		elif code == KEY_UP or code == KEY_W or code == KEY_LEFT or code == KEY_A:
			_move_menu_selection(-1)
			consumed = true
		elif code == KEY_DOWN or code == KEY_S or code == KEY_RIGHT or code == KEY_D:
			_move_menu_selection(1)
			consumed = true
	else:
		if code == KEY_C or code == KEY_M or code == KEY_TAB:
			_set_menu_open(true)
			consumed = true

	if consumed:
		get_viewport().set_input_as_handled()
		queue_redraw()


func _draw() -> void:
	if menu_open:
		_draw_student_menu(ThemeDB.fallback_font)


func _draw_student_menu(font: Font) -> void:
	var students := _owned_students()
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.03, 0.05, 0.08, 0.54))

	var panel := Rect2(Vector2(24, 22), size - Vector2(48, 44))
	draw_style_box(_rounded_style(Color("#fff9ea"), Color("#26354f"), 3, 14), panel)
	draw_style_box(_rounded_style(Color(1, 0.95, 0.82, 0.36), Color("#d6c49d"), 1, 11), panel.grow(-9))

	_draw_header(panel, font)
	close_button_rect = Rect2(panel.end - Vector2(58, panel.size.y - 28), Vector2(36, 36))
	_draw_close_button(close_button_rect, font)

	var list_rect := Rect2(panel.position + Vector2(24, 132), Vector2(330, panel.size.y - 164))
	var art_rect := Rect2(panel.position + Vector2(382, 132), Vector2(360, panel.size.y - 164))
	var detail_rect := Rect2(panel.position + Vector2(764, 132), Vector2(panel.size.x - 790, panel.size.y - 164))

	_draw_list_panel(list_rect, students, font)
	draw_style_box(_rounded_style(Color("#fffdf6"), Color("#b8ad98"), 2, 10), art_rect)
	draw_style_box(_rounded_style(Color("#fffdf6"), Color("#b8ad98"), 2, 10), detail_rect)

	if students.is_empty():
		draw_string(font, list_rect.position + Vector2(22, 88), "아직 동료가 없습니다.", HORIZONTAL_ALIGNMENT_LEFT, -1, 17, Color("#273047"))
		return

	selected_owned_index = clampi(selected_owned_index, 0, students.size() - 1)
	var selected_student: Dictionary = students[selected_owned_index]
	_draw_art_card(selected_student, art_rect, font)
	_draw_detail_card(selected_student, detail_rect, font)
	if skill_popup_open:
		_draw_skill_popup(selected_student, font)


func _draw_header(panel: Rect2, font: Font) -> void:
	_draw_badge(panel.position + Vector2(32, 28))
	draw_string(font, panel.position + Vector2(106, 66), "내 정보", HORIZONTAL_ALIGNMENT_LEFT, -1, 32, Color("#17253a"))
	draw_string(font, panel.position + Vector2(108, 96), "보유 동료와 유물을 확인합니다.", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("#52616f"))
	draw_string(font, panel.position + Vector2(382, 56), "✦", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color("#d0bd91"))
	draw_string(font, panel.position + Vector2(405, 48), "✧", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#d0bd91"))


func _draw_badge(origin: Vector2) -> void:
	var shield := PackedVector2Array([
		origin + Vector2(10, 0),
		origin + Vector2(54, 0),
		origin + Vector2(62, 10),
		origin + Vector2(62, 54),
		origin + Vector2(32, 72),
		origin + Vector2(2, 54),
		origin + Vector2(2, 10)
	])
	draw_colored_polygon(shield, Color("#26354f"))
	draw_polyline(shield + PackedVector2Array([shield[0]]), Color("#d6c49d"), 3.0, true)
	draw_line(origin + Vector2(23, 47), origin + Vector2(43, 18), Color("#fff9ea"), 5.0, true)
	draw_line(origin + Vector2(28, 35), origin + Vector2(45, 30), Color("#fff9ea"), 2.0, true)
	draw_line(origin + Vector2(22, 51), origin + Vector2(39, 48), Color("#d6c49d"), 2.0, true)


func _draw_close_button(rect: Rect2, font: Font) -> void:
	draw_style_box(_rounded_style(Color("#f3ead8"), Color("#9b8663"), 2, 8), rect)
	draw_string(font, rect.position + Vector2(0, 28), "×", HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 28, Color("#7d6848"))


func _draw_list_panel(rect: Rect2, students: Array[Dictionary], font: Font) -> void:
	student_row_rects.clear()
	student_costume_arrow_rects.clear()
	costume_row_rects.clear()
	costume_row_ids.clear()
	if costume_list_open and not students.is_empty():
		selected_owned_index = clampi(selected_owned_index, 0, students.size() - 1)
		_draw_costume_list_panel(rect, students[selected_owned_index], font)
		return
	draw_style_box(_rounded_style(Color("#fffdf6"), Color("#9aa7b5"), 2, 10), rect)
	var ribbon := Rect2(rect.position + Vector2(72, 16), Vector2(rect.size.x - 144, 34))
	draw_style_box(_rounded_style(Color("#4d7da6"), Color("#d6c49d"), 1, 6), ribbon)
	draw_string(font, ribbon.position + Vector2(0, 25), "✦  내 정보  ✦", HORIZONTAL_ALIGNMENT_CENTER, ribbon.size.x, 17, Color("#fff9ea"))

	var passives: Array[Dictionary] = _owned_passives()
	var content := Rect2(rect.position + Vector2(14, 66), Vector2(rect.size.x - 28, rect.size.y - 84))
	var section_gap: float = 16.0
	var title_height: float = 24.0
	var student_row_height: float = 68.0
	var passive_row_height: float = 60.0
	var row_gap: float = 10.0
	var passive_rows_needed: int = maxi(1, mini(passives.size(), 3))
	var reserved_passive_height: float = title_height + float(passive_rows_needed) * passive_row_height + float(passive_rows_needed - 1) * row_gap + section_gap
	var available_student_height: float = maxf(student_row_height, content.size.y - reserved_passive_height)
	var student_capacity: int = maxi(1, int(floor((available_student_height + row_gap) / (student_row_height + row_gap))))
	var visible_students: int = mini(students.size(), student_capacity)
	var y: float = content.position.y

	_draw_list_section_title(Rect2(Vector2(content.position.x, y), Vector2(content.size.x, title_height)), "동료", font)
	y += title_height + 8.0
	for index: int in range(visible_students):
		var row := Rect2(Vector2(content.position.x, y), Vector2(content.size.x, student_row_height))
		student_row_rects.append(row)
		student_costume_arrow_rects.append(Rect2(row.end - Vector2(54, 56), Vector2(44, 44)))
		_draw_student_row(students[index], row, index == selected_owned_index, font)
		y += student_row_height + row_gap
	if students.size() > visible_students:
		var hidden_students := students.size() - visible_students
		var overflow_row := Rect2(Vector2(content.position.x, y), Vector2(content.size.x, 34.0))
		_draw_list_overflow_row(overflow_row, "+" + str(hidden_students) + "명", font)
		y += overflow_row.size.y + row_gap

	y += section_gap
	_draw_list_section_title(Rect2(Vector2(content.position.x, y), Vector2(content.size.x, title_height)), "유물", font)
	y += title_height + 8.0
	var passive_area_height: float = maxf(passive_row_height, content.end.y - y)
	var passive_capacity: int = maxi(1, int(floor((passive_area_height + row_gap) / (passive_row_height + row_gap))))
	if passives.is_empty():
		_draw_empty_passive_row(Rect2(Vector2(content.position.x, y), Vector2(content.size.x, passive_row_height)), font)
		return

	var visible_passives: int = mini(passives.size(), passive_capacity)
	if passives.size() > passive_capacity:
		visible_passives = maxi(0, passive_capacity - 1)
	for index: int in range(visible_passives):
		var passive_row := Rect2(Vector2(content.position.x, y), Vector2(content.size.x, passive_row_height))
		_draw_passive_row(passives[index], passive_row, font)
		y += passive_row_height + row_gap
	var hidden_passives: int = passives.size() - visible_passives
	if hidden_passives > 0:
		_draw_list_overflow_row(Rect2(Vector2(content.position.x, y), Vector2(content.size.x, passive_row_height)), "+" + str(hidden_passives) + "개", font)


func _draw_list_section_title(rect: Rect2, label: String, font: Font) -> void:
	draw_string(font, rect.position + Vector2(4, 19), "✦ " + label, HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 8, 15, Color("#52616f"))
	draw_line(rect.position + Vector2(78, rect.size.y - 6), rect.end - Vector2(4, 6), Color("#d6c49d"), 2.0, true)


func _draw_passive_row(passive: Dictionary, rect: Rect2, font: Font) -> void:
	draw_style_box(_rounded_style(Color("#fffdf6"), Color("#e1d5bd"), 1, 8), rect)
	_draw_passive_icon(passive, Rect2(rect.position + Vector2(14, 9), Vector2(42, 42)), true)
	draw_string(font, rect.position + Vector2(74, 27), String(passive.get("name", "유물")), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 92, 17, Color("#17253a"))
	draw_string(font, rect.position + Vector2(74, 48), String(passive.get("detail", "")), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 92, 12, Color("#52616f"))


func _draw_empty_passive_row(rect: Rect2, font: Font) -> void:
	draw_style_box(_rounded_style(Color("#f6f1e6"), Color("#e1d5bd"), 1, 8), rect)
	draw_style_box(_rounded_style(Color("#efe6d4"), Color("#d8ccb6"), 1, 7), Rect2(rect.position + Vector2(14, 12), Vector2(36, 36)))
	draw_string(font, rect.position + Vector2(14, 39), "✦", HORIZONTAL_ALIGNMENT_CENTER, 36, 16, Color("#b7a98e"))
	draw_string(font, rect.position + Vector2(70, 37), "보유 유물 없음", HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 88, 15, Color("#8a806f"))


func _draw_list_overflow_row(rect: Rect2, label: String, font: Font) -> void:
	draw_style_box(_rounded_style(Color("#edf7ff"), Color("#9aa7b5"), 1, 8), rect)
	draw_string(font, rect.position + Vector2(0, rect.size.y * 0.5 + 6.0), label, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 15, Color("#38587d"))


func _draw_student_row(student: Dictionary, rect: Rect2, selected: bool, font: Font) -> void:
	var fill := Color("#fffdf6") if selected else Color("#f6f1e6")
	var border := Color("#65bcff") if selected else Color("#e1d5bd")
	draw_style_box(_rounded_style(fill, border, 3 if selected else 1, 8), rect)
	_draw_student_art(student, Rect2(rect.position + Vector2(14, 8), Vector2(52, 52)))
	draw_string(font, rect.position + Vector2(82, 31), String(student["name"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 19, Color("#17253a"))
	draw_string(font, rect.position + Vector2(82, 53), String(student["fantasy_class"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#52616f"))
	if selected:
		draw_string(font, rect.position + Vector2(rect.size.x - 36, 44), "›", HORIZONTAL_ALIGNMENT_LEFT, -1, 32, Color("#26354f"))


func _draw_costume_list_panel(rect: Rect2, student: Dictionary, font: Font) -> void:
	draw_style_box(_rounded_style(Color("#fffdf6"), Color("#9aa7b5"), 2, 10), rect)
	var ribbon := Rect2(rect.position + Vector2(72, 16), Vector2(rect.size.x - 144, 34))
	draw_style_box(_rounded_style(Color("#4d7da6"), Color("#d6c49d"), 1, 6), ribbon)
	draw_string(font, ribbon.position + Vector2(0, 25), "코스튬 목록", HORIZONTAL_ALIGNMENT_CENTER, ribbon.size.x, 17, Color("#fff9ea"))

	costume_list_back_rect = Rect2(rect.position + Vector2(16, 18), Vector2(44, 30))
	draw_style_box(_rounded_style(Color("#f6f1e6"), Color("#d6c49d"), 1, 7), costume_list_back_rect)
	draw_string(font, costume_list_back_rect.position + Vector2(0, 22), "<", HORIZONTAL_ALIGNMENT_CENTER, costume_list_back_rect.size.x, 18, Color("#26354f"))

	var costumes := _owned_costumes_for_student(student)
	if costumes.is_empty():
		draw_string(font, rect.position + Vector2(22, 88), "보유 코스튬 없음", HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 44, 17, Color("#52616f"))
		return

	var equipped_costume_id := _equipped_costume_id_for_student(student)
	for index: int in range(costumes.size()):
		var row := Rect2(rect.position + Vector2(14, 72 + index * 88), Vector2(rect.size.x - 28, 76))
		var costume: Dictionary = costumes[index]
		var costume_id := String(costume.get("id", ""))
		costume_row_rects.append(row)
		costume_row_ids.append(costume_id)
		_draw_costume_row(student, costume, row, costume_id == equipped_costume_id, font)


func _draw_costume_row(student: Dictionary, costume: Dictionary, rect: Rect2, equipped: bool, font: Font) -> void:
	var fill := Color("#fffdf6") if equipped else Color("#f6f1e6")
	var border := Color("#65bcff") if equipped else Color("#e1d5bd")
	draw_style_box(_rounded_style(fill, border, 3 if equipped else 1, 8), rect)
	_draw_costume_thumb(costume, Rect2(rect.position + Vector2(12, 8), Vector2(48, 58)))
	draw_string(font, rect.position + Vector2(74, 27), String(costume.get("name", "코스튬")), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 150, 18, Color("#17253a"))
	draw_string(font, rect.position + Vector2(74, 48), String(costume.get("rarity", "")), HORIZONTAL_ALIGNMENT_LEFT, 80, 13, Color("#52616f"))

	var preview := _costume_preview_for_student(student, String(costume.get("id", "")))
	draw_string(font, rect.position + Vector2(74, 66), _costume_stat_text(preview), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 94, 12, Color("#52616f"))
	var action_label := "장착중" if equipped else "장착"
	draw_string(font, rect.position + Vector2(rect.size.x - 72, 43), action_label, HORIZONTAL_ALIGNMENT_CENTER, 62, 14, Color("#26354f"))


func _draw_art_card(student: Dictionary, rect: Rect2, font: Font) -> void:
	var inner := rect.grow(-20)
	draw_style_box(_rounded_style(Color("#fff9ea"), Color("#e0d0ad"), 2, 8), inner)
	draw_string(font, inner.position + Vector2(12, 25), "✦", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("#d0bd91"))
	draw_string(font, inner.end - Vector2(34, 16), "✦", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("#d0bd91"))
	_draw_student_art(student, Rect2(inner.position + Vector2(32, 30), inner.size - Vector2(64, 48)))


func _draw_detail_card(student: Dictionary, rect: Rect2, font: Font) -> void:
	var name := String(student["name"])
	draw_string(font, rect.position + Vector2(34, 60), name, HORIZONTAL_ALIGNMENT_LEFT, -1, 34, Color("#17253a"))
	_draw_separator(rect.position + Vector2(34, 78), rect.size.x - 68)
	draw_string(font, rect.position + Vector2(36, 103), "🎓  Lv. " + str(int(student["level"])) + "  " + String(student["school_role"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#52616f"))

	draw_string(font, rect.position + Vector2(36, 132), "◇ 전직 클래스", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("#52616f"))
	draw_string(font, rect.position + Vector2(56, 166), String(student["fantasy_class"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("#17253a"))

	_draw_vitals(student, rect.position + Vector2(36, 208), rect.size.x - 72, font)

	draw_string(font, rect.position + Vector2(36, 292), "공격 " + str(int(student.get("attack", 1))) + "   마력 " + str(int(student.get("magic", 1))), HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("#52616f"))
	_draw_separator(rect.position + Vector2(34, 314), rect.size.x - 68)
	draw_string(font, rect.position + Vector2(36, 340), "▣ 스킬", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#52616f"))
	_draw_skill_buttons(student, Rect2(rect.position + Vector2(36, 362), Vector2(rect.size.x - 72, 72)), font)


func _draw_vitals(student: Dictionary, origin: Vector2, width: float, font: Font) -> void:
	_draw_vital_bar(origin, width, "HP", int(student["hp"]), int(student["max_hp"]), Color("#78c96d"), font)
	var xp_to_next := int(student.get("xp_to_next", 0))
	if xp_to_next > 0:
		_draw_vital_bar(origin + Vector2(0, 28), width, "EXP", int(student.get("xp", 0)), xp_to_next, Color("#e7be55"), font)


func _draw_vital_bar(origin: Vector2, width: float, label: String, value: int, max_value: int, color: Color, font: Font) -> void:
	draw_string(font, origin + Vector2(0, 19), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#273047"))
	draw_string(font, origin + Vector2(width - 96, 19), str(value) + " / " + str(max_value), HORIZONTAL_ALIGNMENT_RIGHT, 96, 14, Color("#273047"))
	var bar := Rect2(origin + Vector2(48, 7), Vector2(width - 154, 12))
	draw_rect(bar, Color("#e4dcc8"))
	var ratio := 0.0
	if max_value > 0:
		ratio = clampf(float(value) / float(max_value), 0.0, 1.0)
	draw_rect(Rect2(bar.position, Vector2(bar.size.x * ratio, bar.size.y)), color)


func _draw_skill_buttons(student: Dictionary, rect: Rect2, font: Font) -> Array[Dictionary]:
	skill_button_rects.clear()
	var skills := _equipped_skills_for_student(student)
	if skills.is_empty():
		selected_skill_index = 0
		draw_string(font, rect.position + Vector2(0, 24), "장착한 스킬이 없습니다.", HORIZONTAL_ALIGNMENT_LEFT, rect.size.x, 15, Color("#52616f"))
		return skills

	selected_skill_index = clampi(selected_skill_index, 0, skills.size() - 1)
	var button_width := (rect.size.x - 14.0) * 0.5
	var button_count: int = min(skills.size(), 4)
	for index: int in range(button_count):
		var skill: Dictionary = skills[index]
		var column: int = index % 2
		var row: int = index / 2
		var button := Rect2(rect.position + Vector2(column * (button_width + 14.0), row * 38.0), Vector2(button_width, 32))
		var selected: bool = index == selected_skill_index
		var fill := Color("#fffdf6") if selected else Color("#edf7ff")
		var border := Color("#65bcff") if selected else Color("#38587d")
		draw_style_box(_rounded_style(fill, border, 3 if selected else 2, 8), button)
		var label := String(skill.get("icon", "")) + "  " + String(skill.get("name", "스킬")) + " · " + StudentDatabase.skill_rarity(skill)
		var text_color := StudentDatabase.get_damage_type_text_color(String(skill.get("damage_type", "보조")))
		draw_string(font, button.position + Vector2(0, 23), label, HORIZONTAL_ALIGNMENT_CENTER, button.size.x, 14, text_color)
		skill_button_rects.append(button)
	return skills


func _draw_passive_list(rect: Rect2, font: Font) -> void:
	if rect.size.y <= 0.0:
		return
	var passives: Array[Dictionary] = _owned_passives()
	var gap: float = 8.0
	var slot_min_width: float = 128.0
	var slot_height: float = 46.0
	var columns: int = maxi(1, int(floor((rect.size.x + gap) / (slot_min_width + gap))))
	var rows: int = maxi(1, int(floor((rect.size.y + gap) / (slot_height + gap))))
	var slot_capacity: int = columns * rows
	var card_width: float = (rect.size.x - gap * float(columns - 1)) / float(columns)
	if slot_capacity <= 0:
		return
	var overflow_count: int = maxi(0, passives.size() - slot_capacity)
	var visible_passive_count: int = mini(passives.size(), slot_capacity)
	if overflow_count > 0:
		visible_passive_count = maxi(0, slot_capacity - 1)
	var hidden_passive_count: int = maxi(0, passives.size() - visible_passive_count)

	for slot_index: int in range(slot_capacity):
		var column: int = slot_index % columns
		var row: int = slot_index / columns
		var slot := Rect2(rect.position + Vector2(column * (card_width + gap), row * (slot_height + gap)), Vector2(card_width, slot_height))
		if slot.end.y > rect.end.y:
			continue
		if slot_index < visible_passive_count:
			_draw_passive_slot(passives[slot_index], slot, font)
		elif hidden_passive_count > 0 and slot_index == slot_capacity - 1:
			_draw_passive_overflow_slot(hidden_passive_count, slot, font)
		else:
			_draw_empty_passive_slot(slot, font, passives.is_empty() and slot_index == 0)


func _draw_passive_slot(passive: Dictionary, rect: Rect2, font: Font) -> void:
	draw_style_box(_rounded_style(Color("#fffaf0"), Color("#d6c49d"), 1, 8), rect)
	var icon_size: float = clampf(rect.size.y - 14.0, 24.0, 34.0)
	_draw_passive_icon(passive, Rect2(rect.position + Vector2(8, (rect.size.y - icon_size) * 0.5), Vector2(icon_size, icon_size)), true)
	var text_x: float = icon_size + 18.0
	draw_string(font, rect.position + Vector2(text_x, 28), String(passive.get("name", "유물")), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - text_x - 8.0, 13, Color("#17253a"))


func _draw_empty_passive_slot(rect: Rect2, font: Font, show_label: bool) -> void:
	draw_style_box(_rounded_style(Color("#f6f1e6"), Color("#e1d5bd"), 1, 8), rect)
	var icon_rect := Rect2(rect.position + Vector2(8, 8), Vector2(30, 30))
	draw_style_box(_rounded_style(Color("#efe6d4"), Color("#d8ccb6"), 1, 7), icon_rect)
	draw_string(font, icon_rect.position + Vector2(0, 23), "✦", HORIZONTAL_ALIGNMENT_CENTER, icon_rect.size.x, 13, Color("#b7a98e"))
	if show_label:
		draw_string(font, rect.position + Vector2(48, 28), "보유 유물 없음", HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 56, 13, Color("#8a806f"))


func _draw_passive_overflow_slot(hidden_count: int, rect: Rect2, font: Font) -> void:
	draw_style_box(_rounded_style(Color("#eef6ff"), Color("#7aa4c4"), 1, 8), rect)
	draw_string(font, rect.position + Vector2(0, 28), "+" + str(hidden_count), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 15, Color("#24466e"))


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
		_:
			draw_circle(center, radius, accent)
			draw_circle(center, radius * 0.46, Color.WHITE)


func _passive_icon_color(passive: Dictionary, enabled: bool) -> Color:
	if not enabled:
		return Color("#8f8778")
	return Color(String(passive.get("accent", "#b88a2d")))


func _draw_costume_thumb(costume: Dictionary, rect: Rect2) -> void:
	var texture_value: Variant = costume.get("texture", null)
	if not (texture_value is Texture2D):
		return
	var texture := texture_value as Texture2D
	var source: Rect2 = costume.get("region", Rect2(0, 0, texture.get_width(), texture.get_height()))
	var scale: float = min(rect.size.x / source.size.x, rect.size.y / source.size.y)
	var draw_size := source.size * scale
	var draw_pos := Vector2(
		rect.position.x + (rect.size.x - draw_size.x) * 0.5,
		rect.position.y + rect.size.y - draw_size.y
	)
	draw_texture_rect_region(texture, Rect2(draw_pos, draw_size), source)


func _costume_preview_for_student(student: Dictionary, costume_id: String) -> Dictionary:
	var student_id := String(student.get("id", ""))
	var base_student := StudentDatabase.get_student_by_id(student_id)
	if base_student.is_empty():
		return student
	var preview := StudentDatabase.apply_costume_to_student(base_student, costume_id)
	if preview.is_empty():
		return student

	var current_level := int(student.get("level", preview.get("level", 1)))
	var level_delta: int = max(current_level - int(base_student.get("level", current_level)), 0)
	preview["level"] = current_level
	preview["max_hp"] = int(preview.get("max_hp", base_student.get("max_hp", 1))) + level_delta * 3
	preview["max_mp"] = int(preview.get("max_mp", base_student.get("max_mp", 0))) + level_delta
	preview["attack"] = int(preview.get("attack", base_student.get("attack", 1))) + level_delta
	preview["magic"] = int(preview.get("magic", base_student.get("magic", 1))) + level_delta
	preview["hp"] = int(preview["max_hp"])
	preview["mp"] = int(preview["max_mp"])
	return preview


func _costume_stat_text(student: Dictionary) -> String:
	return "HP " + str(int(student.get("max_hp", 0))) + "  공격 " + str(int(student.get("attack", 0))) + "  마력 " + str(int(student.get("magic", 0)))


func _draw_skill_popup(student: Dictionary, font: Font) -> void:
	var skills := _equipped_skills_for_student(student)
	if skills.is_empty():
		skill_popup_open = false
		return

	var skill: Dictionary = skills[clampi(selected_skill_index, 0, skills.size() - 1)]
	var damage := StudentDatabase.calculate_skill_damage(student, skill)
	var cooldown := StudentDatabase.skill_cooldown(skill)
	var cost_label := "쿨타임: " if cooldown > 0 else "쿨타임 없음"
	var damage_type := String(skill.get("damage_type", "보조"))
	var description := String(skill.get("description", "보조 효과를 사용합니다."))

	draw_rect(Rect2(Vector2.ZERO, size), Color(0.02, 0.03, 0.06, 0.66))

	skill_popup_rect = Rect2((size - Vector2(730, 500)) * 0.5, Vector2(730, 500))
	skill_popup_close_rect = Rect2(skill_popup_rect.position + Vector2(skill_popup_rect.size.x - 74, 30), Vector2(50, 50))
	skill_popup_confirm_rect = Rect2(skill_popup_rect.position + Vector2((skill_popup_rect.size.x - 300) * 0.5, skill_popup_rect.size.y - 92), Vector2(300, 58))

	draw_style_box(_rounded_style(Color("#071526"), Color("#071526"), 0, 18), skill_popup_rect.grow(6))
	draw_style_box(_rounded_style(Color("#fff9ea"), Color("#26354f"), 4, 15), skill_popup_rect)
	draw_style_box(_rounded_style(Color("#fffdf6"), Color("#d6c49d"), 2, 11), skill_popup_rect.grow(-10))
	draw_style_box(_rounded_style(Color(1, 0.96, 0.84, 0.38), Color("#eadcc2"), 1, 8), skill_popup_rect.grow(-20))

	var icon_center := skill_popup_rect.position + Vector2(145, 134)
	draw_circle(icon_center, 64, Color("#d6c49d"))
	draw_circle(icon_center, 55, StudentDatabase.get_damage_type_color(damage_type))
	draw_circle(icon_center, 44, Color("#51368f"))
	draw_string(font, icon_center - Vector2(55, -21), String(skill.get("icon", "✦")), HORIZONTAL_ALIGNMENT_CENTER, 110, 46, Color.WHITE)

	var title_pos := skill_popup_rect.position + Vector2(286, 154)
	var title_color := StudentDatabase.get_damage_type_text_color(damage_type)
	draw_string(font, title_pos, String(skill.get("name", "스킬")), HORIZONTAL_ALIGNMENT_LEFT, 250, 44, title_color)
	_draw_damage_type_chip(Rect2(title_pos + Vector2(236, -34), Vector2(92, 36)), damage_type, font)
	draw_string(font, title_pos + Vector2(236, 20), StudentDatabase.skill_rarity(skill), HORIZONTAL_ALIGNMENT_CENTER, 92, 15, Color("#596070"))
	draw_string(font, skill_popup_rect.position + Vector2(244, 148), "✦", HORIZONTAL_ALIGNMENT_LEFT, -1, 28, Color("#d0bd91"))
	draw_string(font, skill_popup_rect.position + Vector2(skill_popup_rect.size.x - 108, 148), "✦", HORIZONTAL_ALIGNMENT_LEFT, -1, 28, Color("#d0bd91"))
	_draw_close_button(skill_popup_close_rect, font)

	var divider_y := skill_popup_rect.position.y + 235
	_draw_separator(Vector2(skill_popup_rect.position.x + 54, divider_y), skill_popup_rect.size.x - 108)
	draw_string(font, Vector2(skill_popup_rect.get_center().x - 9, divider_y + 8), "✦", HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color("#d0bd91"))

	var effect_origin := skill_popup_rect.position + Vector2(88, 302)
	if damage > 0:
		_draw_damage_sentence(font, effect_origin, damage, damage_type)
		draw_string(font, effect_origin + Vector2(0, 38), description, HORIZONTAL_ALIGNMENT_LEFT, skill_popup_rect.size.x - 176, 18, Color("#52616f"))
	else:
		draw_string(font, effect_origin, description, HORIZONTAL_ALIGNMENT_LEFT, skill_popup_rect.size.x - 176, 22, Color("#52616f"))

	var cooldown_origin := skill_popup_rect.position + Vector2(88, 374)
	draw_string(font, cooldown_origin, "↻  " + cost_label, HORIZONTAL_ALIGNMENT_LEFT, 240, 24, Color("#52616f"))
	if cooldown > 0:
		var cooldown_prefix := "↻  쿨타임: "
		var cooldown_width := font.get_string_size(cooldown_prefix, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x
		draw_string(font, cooldown_origin + Vector2(cooldown_width, 0), str(cooldown) + "턴", HORIZONTAL_ALIGNMENT_LEFT, 90, 24, Color("#248aff"))

	draw_style_box(_rounded_style(Color("#dff0ff"), Color("#24466e"), 3, 11), skill_popup_confirm_rect)
	draw_string(font, skill_popup_confirm_rect.position + Vector2(0, 39), "✦   확인   ✦", HORIZONTAL_ALIGNMENT_CENTER, skill_popup_confirm_rect.size.x, 30, Color("#17253a"))


func _draw_damage_sentence(font: Font, origin: Vector2, damage: int, damage_type: String) -> void:
	var prefix := "기본 피해 "
	var damage_text := str(damage)
	var connector := " · 대상에게 "
	var suffix := " 공격을 합니다."
	draw_string(font, origin, prefix, HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("#52616f"))
	var prefix_width := font.get_string_size(prefix, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x
	draw_string(font, origin + Vector2(prefix_width, 0), damage_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 24, StudentDatabase.get_damage_type_text_color(damage_type))
	var damage_width := font.get_string_size(damage_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x
	var connector_width := font.get_string_size(connector, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x
	var type_width := font.get_string_size(damage_type, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x
	var suffix_x := prefix_width + damage_width
	draw_string(font, origin + Vector2(suffix_x, 0), connector, HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("#52616f"))
	draw_string(font, origin + Vector2(suffix_x + connector_width, 0), damage_type, HORIZONTAL_ALIGNMENT_LEFT, -1, 24, StudentDatabase.get_damage_type_text_color(damage_type))
	draw_string(font, origin + Vector2(suffix_x + connector_width + type_width, 0), suffix, HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("#52616f"))


func _draw_damage_type_chip(chip: Rect2, damage_type: String, font: Font) -> void:
	draw_style_box(_rounded_style(StudentDatabase.get_damage_type_color(damage_type), Color("#273047"), 2, 14), chip)
	draw_string(font, chip.position + Vector2(0, 25), damage_type, HORIZONTAL_ALIGNMENT_CENTER, chip.size.x, 16, Color.WHITE)


func _draw_separator(origin: Vector2, width: float) -> void:
	draw_line(origin, origin + Vector2(width, 0), Color("#d6c49d"), 1.5, true)


func _draw_student_art(student: Dictionary, target_rect: Rect2) -> void:
	var texture: Texture2D = student["texture"]
	var source_rect: Rect2 = student["region"]
	var scale_x: float = target_rect.size.x / source_rect.size.x
	var scale_y: float = target_rect.size.y / source_rect.size.y
	var scale: float = min(scale_x, scale_y)
	var draw_size: Vector2 = source_rect.size * scale
	var draw_position := Vector2(
		target_rect.position.x + (target_rect.size.x - draw_size.x) * 0.5,
		target_rect.position.y + target_rect.size.y - draw_size.y
	)
	draw_texture_rect_region(texture, Rect2(draw_position, draw_size), source_rect)


func _owned_students() -> Array[Dictionary]:
	var students: Array[Dictionary] = []
	for student_id: String in _owned_student_ids():
		var student := _student_data_for_hud(student_id)
		if not student.is_empty():
			var live_student := student.duplicate(true)
			if not (state_source_node != null and state_source_node.has_method("student_data_for_hud")) and state_source_node != null and state_source_node.has_method("student_runtime_state_for_hud"):
				var state_value: Variant = state_source_node.call("student_runtime_state_for_hud", student_id)
				if typeof(state_value) == TYPE_DICTIONARY:
					var state: Dictionary = state_value
					for key: Variant in state.keys():
						live_student[key] = state[key]
			students.append(live_student)
	return students


func _student_data_for_hud(student_id: String) -> Dictionary:
	_resolve_state_source()
	if state_source_node != null and state_source_node.has_method("student_data_for_hud"):
		var value: Variant = state_source_node.call("student_data_for_hud", student_id)
		if typeof(value) == TYPE_DICTIONARY:
			return value
	return StudentDatabase.get_student_by_id(student_id)


func _owned_student_ids() -> PackedStringArray:
	_resolve_state_source()
	var ids := PackedStringArray()
	if state_source_node == null:
		return ids

	if state_source_node.has_method("owned_student_ids_for_hud"):
		var method_value: Variant = state_source_node.call("owned_student_ids_for_hud")
		if typeof(method_value) == TYPE_PACKED_STRING_ARRAY:
			return method_value
		if typeof(method_value) == TYPE_ARRAY:
			for item: Variant in method_value:
				ids.append(String(item))
			return ids

	if state_source_node.has_meta("owned_student_ids"):
		var owned_value: Variant = state_source_node.get_meta("owned_student_ids")
		if typeof(owned_value) == TYPE_PACKED_STRING_ARRAY:
			return owned_value
		if typeof(owned_value) == TYPE_ARRAY:
			for item: Variant in owned_value:
				ids.append(String(item))

	if ids.is_empty() and state_source_node.has_meta("selected_student_id"):
		var selected_value: Variant = state_source_node.get_meta("selected_student_id")
		var selected_id := String(selected_value)
		if selected_id != "":
			ids.append(selected_id)
	return ids


func _owned_costumes_for_student(student: Dictionary) -> Array[Dictionary]:
	_resolve_state_source()
	var student_id := String(student.get("id", ""))
	var costume_ids := PackedStringArray()
	if state_source_node != null and state_source_node.has_method("owned_costume_ids_for_hud"):
		var value: Variant = state_source_node.call("owned_costume_ids_for_hud", student_id)
		if typeof(value) == TYPE_PACKED_STRING_ARRAY:
			costume_ids = value
		elif typeof(value) == TYPE_ARRAY:
			for item: Variant in value:
				costume_ids.append(String(item))
	if costume_ids.is_empty() and student.has("owned_costume_ids"):
		var owned_value: Variant = student["owned_costume_ids"]
		if typeof(owned_value) == TYPE_PACKED_STRING_ARRAY:
			costume_ids = owned_value
		elif typeof(owned_value) == TYPE_ARRAY:
			for item: Variant in owned_value:
				costume_ids.append(String(item))

	var costumes: Array[Dictionary] = []
	for costume_id: String in costume_ids:
		var costume := StudentDatabase.get_costume_by_id(student_id, costume_id)
		if not costume.is_empty():
			costumes.append(costume)
	return costumes


func _owned_passives() -> Array[Dictionary]:
	_resolve_state_source()
	var passives: Array[Dictionary] = []
	if state_source_node == null:
		return passives

	if state_source_node.has_method("owned_passives_for_hud"):
		var value: Variant = state_source_node.call("owned_passives_for_hud")
		if typeof(value) == TYPE_ARRAY:
			for item: Variant in value:
				if typeof(item) == TYPE_DICTIONARY:
					var passive_dict: Dictionary = item
					passives.append(passive_dict)
			return passives

	if state_source_node.has_meta("owned_passives"):
		var meta_value: Variant = state_source_node.get_meta("owned_passives")
		if typeof(meta_value) == TYPE_ARRAY:
			for item: Variant in meta_value:
				if typeof(item) == TYPE_DICTIONARY:
					var meta_passive: Dictionary = item
					passives.append(meta_passive)
	return passives


func _equipped_costume_id_for_student(student: Dictionary) -> String:
	_resolve_state_source()
	var student_id := String(student.get("id", ""))
	if state_source_node != null and state_source_node.has_method("equipped_costume_id_for_hud"):
		var value: Variant = state_source_node.call("equipped_costume_id_for_hud", student_id)
		var costume_id := String(value)
		if costume_id != "":
			return costume_id
	return String(student.get("equipped_costume_id", "basic_uniform"))


func _equip_costume_for_selected_student(costume_id: String) -> void:
	var students := _owned_students()
	if selected_owned_index < 0 or selected_owned_index >= students.size():
		return
	var student_id := String(students[selected_owned_index].get("id", ""))
	if state_source_node != null and state_source_node.has_method("equip_costume_for_hud"):
		state_source_node.call("equip_costume_for_hud", student_id, costume_id)
	selected_skill_index = 0
	skill_popup_open = false


func _equipped_skills_for_student(student: Dictionary) -> Array[Dictionary]:
	_resolve_state_source()
	var student_id := String(student.get("id", ""))
	if state_source_node == null or student_id == "":
		return StudentDatabase.get_equipped_skills(student)

	if state_source_node.has_method("equipped_skill_ids_for_hud"):
		var method_value: Variant = state_source_node.call("equipped_skill_ids_for_hud", student_id)
		var method_skill_ids := PackedStringArray()
		if typeof(method_value) == TYPE_PACKED_STRING_ARRAY:
			method_skill_ids = method_value
		elif typeof(method_value) == TYPE_ARRAY:
			for item: Variant in method_value:
				method_skill_ids.append(String(item))
		if not method_skill_ids.is_empty():
			var method_skills: Array[Dictionary] = []
			for skill_id: String in method_skill_ids:
				var method_skill := StudentDatabase.get_skill_by_id(student, skill_id)
				if not method_skill.is_empty():
					method_skills.append(method_skill)
			return method_skills if not method_skills.is_empty() else StudentDatabase.get_equipped_skills(student)

	var override_key := "equipped_skill_ids_" + student_id
	if not state_source_node.has_meta(override_key):
		return StudentDatabase.get_equipped_skills(student)

	var skill_ids := PackedStringArray()
	var override_value: Variant = state_source_node.get_meta(override_key)
	if typeof(override_value) == TYPE_PACKED_STRING_ARRAY:
		skill_ids = override_value
	elif typeof(override_value) == TYPE_ARRAY:
		for item: Variant in override_value:
			skill_ids.append(String(item))

	var skills: Array[Dictionary] = []
	for skill_id: String in skill_ids:
		var skill := StudentDatabase.get_skill_by_id(student, skill_id)
		if not skill.is_empty():
			skills.append(skill)
	return skills if not skills.is_empty() else StudentDatabase.get_equipped_skills(student)


func _set_menu_open(open: bool) -> void:
	menu_open = open
	mouse_filter = Control.MOUSE_FILTER_STOP if open else Control.MOUSE_FILTER_IGNORE
	selected_owned_index = clampi(selected_owned_index, 0, max(_owned_students().size() - 1, 0))
	selected_skill_index = 0
	costume_list_open = false
	skill_popup_open = false
	queue_redraw()


func open_menu_for_tests() -> void:
	_set_menu_open(true)


func close_menu_for_tests() -> void:
	_set_menu_open(false)


func menu_open_for_tests() -> bool:
	return menu_open


func open_costume_list_for_tests() -> void:
	var students := _owned_students()
	if students.is_empty():
		costume_list_open = false
		return
	selected_owned_index = clampi(selected_owned_index, 0, students.size() - 1)
	costume_list_open = true
	skill_popup_open = false
	queue_redraw()


func costume_list_open_for_tests() -> bool:
	return costume_list_open


func costume_list_count_for_tests() -> int:
	var students := _owned_students()
	if students.is_empty():
		return 0
	selected_owned_index = clampi(selected_owned_index, 0, students.size() - 1)
	return _owned_costumes_for_student(students[selected_owned_index]).size()


func passive_list_count_for_tests() -> int:
	return _owned_passives().size()


func _move_menu_selection(direction: int) -> void:
	var count := _owned_students().size()
	if count <= 0:
		selected_owned_index = 0
		return
	selected_owned_index += direction
	if selected_owned_index < 0:
		selected_owned_index = count - 1
	elif selected_owned_index >= count:
		selected_owned_index = 0
	selected_skill_index = 0
	costume_list_open = false
	skill_popup_open = false


func _resolve_state_source() -> void:
	if state_source_node == null and str(state_source_path) != "":
		state_source_node = get_node_or_null(state_source_path)


func _add_input_action(action_name: StringName, keys: Array) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)
	if not InputMap.action_get_events(action_name).is_empty():
		return
	for key in keys:
		var event := InputEventKey.new()
		event.physical_keycode = key
		InputMap.action_add_event(action_name, event)


func _event_keycode(key_event: InputEventKey) -> int:
	if key_event.keycode != KEY_NONE:
		return key_event.keycode
	return key_event.physical_keycode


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
