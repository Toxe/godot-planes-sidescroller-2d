class_name World extends Node3D

@export var camera_manager: CameraManager

@onready var spitfire_path_follow_3d: PathFollow3D = $Spitfire_Path3D/PathFollow3D
@onready var camera_orthographic: Camera3D = $Orthographic/Camera3D_Orthographic
@onready var camera_perspective: Camera3D = $Perspective/Camera3D_Perspective
@onready var spitfire: Node3D = $Spitfire_Path3D/PathFollow3D/Sprite3D
@onready var perspective: Node3D = $Perspective
@onready var orthographic: Node3D = $Orthographic
@onready var sprite_3d: Sprite3D = $Spitfire_Path3D/PathFollow3D/Sprite3D

@onready var camera_orthographic_min_y_limit := camera_orthographic.global_position.y
@onready var camera_perspective_min_y_limit := camera_perspective.global_position.y


func _process(delta: float) -> void:
    check_clouds_visibility()

    spitfire_path_follow_3d.progress += 25 * delta
    camera_manager.current_camera.global_position.y = maxf(spitfire.global_position.y, get_current_camera_min_y_limit())


func get_current_camera_min_y_limit() -> float:
    return camera_orthographic_min_y_limit if camera_manager.current_camera == camera_orthographic else camera_perspective_min_y_limit


func check_clouds_visibility() -> void:
    if camera_manager.current_camera == camera_orthographic:
        if !orthographic.visible:
            orthographic.visible = true
        if perspective.visible:
            perspective.visible = false
    elif camera_manager.current_camera == camera_perspective:
        if orthographic.visible:
            orthographic.visible = false
        if !perspective.visible:
            perspective.visible = true
