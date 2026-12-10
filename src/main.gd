extends Node3D

func _ready():
	var mesh := TorusMesh.new()
	mesh.material = preload("uid://bv0sf7vbsdhe7")
	
	var multimesh := MultiMesh.new()
	multimesh.transform_format = MultiMesh.TRANSFORM_3D
	multimesh.custom_data_count = 4
	multimesh.mesh = mesh
	multimesh.instance_count = 16
	
	for x in 4:
		for z in 4:
			var i := x * 4 + z
			var hue := float(i) / 15.0
			var tint := Color.from_hsv(hue, 1.0, 1.0)
			
			# INSTANCE_CUSTOM_0: tint RGB, roughness A
			var roughness := float(i) / 15.0
			var tint_roughness := Color(tint.r, tint.g, tint.b, roughness)
			multimesh.set_instance_custom_data(i, tint_roughness, 0)
			
			# INSTANCE_CUSTOM_1: scale XYZ, pitch rotation W
			var scale_rot := Color(1.0 - 0.2 * x, 0.5 * z, 1.0 - 0.2 * x, TAU * float(i) / 15.0)
			multimesh.set_instance_custom_data(i, scale_rot, 1)
			
			# INSTANCE_CUSTOM_2: pulse speed X, phase Y, amplitude Z, spin speed W
			var spin_direction := -1.0 if (x + z) % 2 == 0 else 1.0
			var pulse_phase_ampl_spin := Color(
				0.8 + 0.25 * (x + z), 
				float(x) * 0.7 + float(z) * 1.3, 
				0.04 + 0.025 * ((x + z) % 4), 
				spin_direction * (0.15 + 0.08 * ((x + z) % 4)))
			multimesh.set_instance_custom_data(i, pulse_phase_ampl_spin, 2
			)
			
			# INSTANCE_CUSTOM_3: position XYZ, AO W
			var position_ao := Color(0.0, 0.5 * (x + z), 0.0, (x + z) * 0.5)
			multimesh.set_instance_custom_data(i, position_ao, 3)
			
			var pos := Vector3(-1.5 + x, 0.0, -1.5 + z) * 2.0
			multimesh.set_instance_transform(i, Transform3D(Basis(), pos))
	
	$MultiMeshInstance3D.multimesh = multimesh

func _process(delta: float) -> void:
	$Camera3D.rotate(Vector3.UP, delta * 0.5)
	$Camera3D.position = $Camera3D.basis.z * 10.0
