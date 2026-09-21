@tool
extends EditorPlugin
## Entry point: creates the restart button module and hands it this plugin.
## エントリーポイント：再起動ボタン本体を生成し、このプラグインを渡す。

const EditorRestart := preload("editor_restart.gd")

var _module: Node


func _enter_tree() -> void:
	_module = EditorRestart.new()
	_module.plugin_ref = self
	add_child(_module)


func _exit_tree() -> void:
	if is_instance_valid(_module):
		_module.queue_free()
	_module = null
