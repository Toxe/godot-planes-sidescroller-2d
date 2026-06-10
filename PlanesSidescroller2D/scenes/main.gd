class_name Main extends Node2D

@onready var sub_viewport: SubViewport = $SubViewportContainer/SubViewport
@onready var resolution_button: Button = $VBoxContainer/ResolutionButton
@onready var camera_button: Button = $VBoxContainer/CameraButton


func _ready() -> void:
    create_window_title_update_timer()
    update_window_title()


func _process(_delta: float) -> void:
    camera_button.text = "Camera (C)\n%s" % [get_world().camera_manager.get_camera_type()]

    if has_node("SubViewportContainer/SubViewport/World"):
        resolution_button.text = "Resolution (R)\nSubViewport %s, stretched ×%d" % [Format.format_size(sub_viewport.size), get_viewport_transform().x.x]
    else:
        resolution_button.text = "Resolution (R)\nViewport %s" % [Format.format_size(get_viewport_transform().x.x * Vector2(sub_viewport.size))]


func _unhandled_key_input(event: InputEvent) -> void:
    if event.is_action_pressed("toggle_fullscreen"):
        toggle_fullscreen()
    elif event.is_action_pressed("toggle_resolution"):
        toggle_resolution()
    elif event.is_action_pressed("quit"):
        get_tree().quit()
    elif event.is_action_pressed("next_camera", false, true):
        get_world().camera_manager.next_camera()
    elif event.is_action_pressed("previous_camera", false, true):
        get_world().camera_manager.previous_camera()


func create_window_title_update_timer() -> void:
    var timer := Timer.new()
    add_child(timer)
    timer.timeout.connect(update_window_title)
    timer.start(1.0)


func update_window_title() -> void:
    get_window().title = "%s [%d FPS]" % [ProjectSettings.get_setting("application/config/name"), Performance.get_monitor(Performance.TIME_FPS)]


func get_world() -> World:
    if has_node("SubViewportContainer/SubViewport/World"):
        return get_node("SubViewportContainer/SubViewport/World")
    else:
        return get_node("World")


func toggle_fullscreen() -> void:
    if DisplayServer.window_get_mode() != DisplayServer.WindowMode.WINDOW_MODE_WINDOWED:
        DisplayServer.window_set_mode(DisplayServer.WindowMode.WINDOW_MODE_WINDOWED)
    else:
        DisplayServer.window_set_mode(DisplayServer.WindowMode.WINDOW_MODE_FULLSCREEN)


func toggle_resolution() -> void:
    if has_node("SubViewportContainer/SubViewport/World"):
        var world: World = get_node("SubViewportContainer/SubViewport/World")
        $SubViewportContainer/SubViewport.remove_child(world)
        ($SubViewportContainer as CanvasItem).visible = false
        add_child(world)
    else:
        var world: World = get_node("World")
        remove_child(world)
        $SubViewportContainer/SubViewport.add_child(world)
        ($SubViewportContainer as CanvasItem).visible = true


func _on_camera_button_pressed() -> void:
    get_world().camera_manager.next_camera()
