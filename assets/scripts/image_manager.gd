extends TextureRect

@onready var image_material: ShaderMaterial = material as ShaderMaterial

func _on_radius_slider_value_changed(value: float) -> void:
	image_material.set_shader_parameter("radius", value)
	
