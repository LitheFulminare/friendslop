class_name NetworkTesterUI extends Control

func _on_server_button_pressed() -> void:
	Server.start_server()

func _on_client_button_pressed() -> void:
	Server.start_client()
