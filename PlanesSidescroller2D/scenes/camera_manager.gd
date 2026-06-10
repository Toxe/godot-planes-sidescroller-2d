class_name CameraManager extends Node

@export var cameras: Array[Camera3D]

@onready var current_camera: Camera3D = _get_first_enabled_camera()


func next_camera() -> void:
    var next_index := wrapi(_get_current_camera_index() + 1, 0, cameras.size())
    _switch_to_camera(next_index)


func previous_camera() -> void:
    var previous_index := wrapi(_get_current_camera_index() - 1, 0, cameras.size())
    _switch_to_camera(previous_index)


func get_camera_type() -> String:
    return "Orthographic" if current_camera.projection == Camera3D.ProjectionType.PROJECTION_ORTHOGONAL else "Perspective"

func _get_first_enabled_camera() -> Camera3D:
    return cameras.get(cameras.find_custom(func(c: Camera3D) -> bool: return c.current))


func _get_current_camera_index() -> int:
    return cameras.find(current_camera)


func _switch_to_camera(index: int) -> void:
    assert(index >= 0 && index < cameras.size())
    current_camera = cameras[index]
    current_camera.make_current()
