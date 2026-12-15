@tool
extends Node
## Adds an editor restart button to the main toolbar.
## If there are unsaved changes, a warning lists them and restarts only on confirmation.
## メインツールバーへエディター再起動ボタンを追加する。
## 未保存の変更がある場合は警告し、ユーザーが選んだときだけ保存せず再起動する。

var plugin_ref: EditorPlugin

const TOOLTIP_TEXT: String = "Restart the editor without saving"
const ICON_NAME: StringName = &"Reload"
const RUN_PROJECT_ICON_NAME: StringName = &"MainPlay"
const ICON_TYPE: StringName = &"EditorIcons"
const MAX_DISPLAYED_ITEMS: int = 12
const NEW_SCENE_LABEL: String = "(new scene)"

var restart_button: Button
var unsaved_dialog: ConfirmationDialog
var unsaved_list: ItemList


func _enter_tree() -> void:
	restart_button = Button.new()
	restart_button.name = "EditorRestartButton"
	restart_button.tooltip_text = TOOLTIP_TEXT
	restart_button.focus_mode = Control.FOCUS_NONE
	restart_button.flat = true
	restart_button.pressed.connect(_on_restart_pressed)

	var editor_base: Control = plugin_ref.get_editor_interface().get_base_control()

	unsaved_dialog = ConfirmationDialog.new()
	unsaved_dialog.title = "Unsaved Changes"
	unsaved_dialog.ok_button_text = "Restart Without Saving"
	unsaved_dialog.cancel_button_text = "Cancel"
	unsaved_dialog.min_size = Vector2i(560, 0)
	unsaved_dialog.confirmed.connect(_restart_without_saving)
	editor_base.add_child(unsaved_dialog)

	unsaved_list = ItemList.new()
	unsaved_list.custom_minimum_size = Vector2(520, 180)
	unsaved_list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	unsaved_list.allow_reselect = true
	unsaved_list.item_clicked.connect(_on_unsaved_item_clicked)
	unsaved_dialog.add_child(unsaved_list)

	if editor_base.has_theme_icon(ICON_NAME, ICON_TYPE):
		restart_button.icon = editor_base.get_theme_icon(ICON_NAME, ICON_TYPE)
	else:
		restart_button.text = "Restart"

	plugin_ref.add_control_to_container(EditorPlugin.CONTAINER_TOOLBAR, restart_button)
	call_deferred("_place_next_to_run_project")


func _exit_tree() -> void:
	if is_instance_valid(restart_button):
		restart_button.queue_free()
	if is_instance_valid(unsaved_dialog):
		unsaved_dialog.queue_free()

	restart_button = null
	unsaved_dialog = null
	unsaved_list = null


func _on_restart_pressed() -> void:
	var unsaved_items := _get_unsaved_items()
	if not unsaved_items.is_empty():
		_show_unsaved_warning(unsaved_items)
		return
	_restart_without_saving()


func _restart_without_saving() -> void:
	restart_button.disabled = true
	plugin_ref.get_editor_interface().restart_editor(false)


func _place_next_to_run_project() -> void:
	if not is_instance_valid(restart_button):
		return

	var editor_base: Control = plugin_ref.get_editor_interface().get_base_control()
	if not editor_base.has_theme_icon(RUN_PROJECT_ICON_NAME, ICON_TYPE):
		return

	var run_icon: Texture2D = editor_base.get_theme_icon(RUN_PROJECT_ICON_NAME, ICON_TYPE)
	var run_project_button: Button = _find_button_with_icon(editor_base, run_icon)
	if run_project_button == null or run_project_button.get_parent() == null:
		return

	var run_bar: Node = run_project_button.get_parent()
	if restart_button.get_parent() != run_bar:
		restart_button.reparent(run_bar)

	# ScreenDraw (DrawTool) ボタンがあればその右隣、無ければ MainPlay の左側に配置
	var draw_button: Button = run_bar.get_node_or_null("ScreenDrawToolbarToggleButton") as Button
	if draw_button != null and draw_button.is_inside_tree():
		run_bar.move_child(restart_button, draw_button.get_index() + 1)
	else:
		var run_index := run_project_button.get_index()
		run_bar.move_child(restart_button, max(0, run_index))


func _find_button_with_icon(node: Node, target_icon: Texture2D) -> Button:
	if node is Button:
		var button := node as Button
		if button.icon == target_icon and button.is_visible_in_tree():
			return button

	for child: Node in node.get_children():
		var found_button: Button = _find_button_with_icon(child, target_icon)
		if found_button != null:
			return found_button

	return null


func _get_unsaved_items() -> PackedStringArray:
	var items := PackedStringArray()
	var found_paths: Dictionary = {}
	var editor_interface := plugin_ref.get_editor_interface()

	for path: String in editor_interface.get_unsaved_scenes():
		var display_path := path if not path.is_empty() else NEW_SCENE_LABEL
		items.append("Scene: %s" % display_path)
		found_paths[path] = true

	var script_editor := editor_interface.get_script_editor()
	for path: String in script_editor.get_unsaved_files():
		if not found_paths.has(path):
			items.append("Script: %s" % path)
			found_paths[path] = true

	var filesystem_root := editor_interface.get_resource_filesystem().get_filesystem()
	_collect_unsaved_resources(filesystem_root, items, found_paths)
	return items


func _collect_unsaved_resources(
	directory: EditorFileSystemDirectory,
	items: PackedStringArray,
	found_paths: Dictionary
) -> void:
	if directory == null:
		return

	for file_index: int in directory.get_file_count():
		var path := directory.get_file_path(file_index)
		if found_paths.has(path) or not ResourceLoader.has_cached(path):
			continue
		var resource := ResourceLoader.get_cached_ref(path)
		if resource != null and _resource_has_unsaved_changes(resource, path):
			items.append("Resource: %s" % path)
			found_paths[path] = true

	for directory_index: int in directory.get_subdir_count():
		_collect_unsaved_resources(directory.get_subdir(directory_index), items, found_paths)


func _resource_has_unsaved_changes(resource: Resource, path: String) -> bool:
	if not plugin_ref.get_editor_interface().is_object_edited(resource):
		return false
	# Shader Editorの復元時に、内容が変わっていない.gdshaderへ編集済みフラグだけが
	# 付く場合がある。実データを比較し、同一なら未保存警告から除外する。
	if resource is Shader and path.get_extension().to_lower() == "gdshader":
		var disk_code := FileAccess.get_file_as_string(path)
		return (resource as Shader).code.replace("\r\n", "\n") != disk_code.replace("\r\n", "\n")
	return true


func _show_unsaved_warning(unsaved_items: PackedStringArray) -> void:
	var visible_items := unsaved_items.slice(0, MAX_DISPLAYED_ITEMS)
	var message := "There are unsaved changes. Restarting will discard them.\n"
	message += "Click an item to jump to it."
	if unsaved_items.size() > MAX_DISPLAYED_ITEMS:
		message += "\n... and %d more" % (unsaved_items.size() - MAX_DISPLAYED_ITEMS)
	unsaved_dialog.dialog_text = message
	unsaved_list.clear()
	for item_text: String in visible_items:
		var path := item_text.get_slice(": ", 1)
		var kind := item_text.get_slice(":", 0)
		unsaved_list.add_item(item_text)
		var index := unsaved_list.item_count - 1
		unsaved_list.set_item_metadata(index, {"kind": kind, "path": path})
		unsaved_list.set_item_tooltip(index, "Click to open %s" % path)
	unsaved_dialog.popup_centered()


func _on_unsaved_item_clicked(
	index: int,
	_at_position: Vector2,
	_mouse_button_index: int
) -> void:
	if index < 0 or index >= unsaved_list.item_count:
		return
	var metadata: Variant = unsaved_list.get_item_metadata(index)
	if metadata is not Dictionary:
		return
	var path := str(metadata.get("path", ""))
	var kind := str(metadata.get("kind", ""))
	if path.is_empty() or path == NEW_SCENE_LABEL:
		return

	unsaved_dialog.hide()
	var editor_interface := plugin_ref.get_editor_interface()
	editor_interface.get_file_system_dock().navigate_to_path(path)
	editor_interface.select_file(path)
	match kind:
		"Scene":
			editor_interface.open_scene_from_path(path)
		"Script":
			var script := ResourceLoader.load(path) as Script
			if script != null:
				editor_interface.edit_script(script)
		"Resource":
			var resource := ResourceLoader.load(path)
			if resource != null:
				editor_interface.edit_resource(resource)
