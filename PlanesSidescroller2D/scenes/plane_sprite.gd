@tool

extends Sprite3D

var debug_label: Label


func _ready() -> void:
    if has_node("Label3D"):
        debug_label = $Label3D/SubViewport/Label


func _process(_delta: float) -> void:
    if debug_label:
        debug_label.text = name

    var rot := global_rotation
    var rx := rad_to_deg(-rot.z)
    var ry := rad_to_deg(-rot.y)
    var rz := rad_to_deg(rot.x)

    if debug_label:
        debug_label.text += "\n%.2f, %.2f, %.2f" % [rx, ry, rz]

    var sx := snappedi(rx + 180, 45) - 180
    var sy := snappedi(ry + 180, 45) - 180
    var sz := snappedi(rz + 180, 45) - 180

    if debug_label:
        debug_label.text += "\n%d, %d, %d" % [sx, sy, sz]

    sx = wrapi(sx, -179, 181)
    sy = wrapi(sy, -179, 181)
    sz = wrapi(sz, -179, 181)

    if debug_label:
        debug_label.text += "\n%d, %d, %d" % [sx, sy, sz]

    frame_coords = Vector2i(
        ((sy + 180) / 45 - 1) * 8 + ((sx + 180) / 45 - 1),
        (sz + 180) / 45 - 1
    )
