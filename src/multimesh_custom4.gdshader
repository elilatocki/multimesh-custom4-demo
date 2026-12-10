shader_type spatial;

varying vec4 instance_tint_roughness;
varying float instance_ao;

void vertex() {
	instance_tint_roughness = INSTANCE_CUSTOM_0;
	vec3 scale = INSTANCE_CUSTOM_1.xyz;
	float init_rotation = INSTANCE_CUSTOM_1.w;
	vec4 motion = INSTANCE_CUSTOM_2;
	vec3 position = INSTANCE_CUSTOM_3.xyz;
	instance_ao = INSTANCE_CUSTOM_3.w;

	float pulse = 1.0 + motion.z * sin(TIME * motion.x + motion.y);
	vec3 applied_scale = scale * pulse;

	VERTEX *= applied_scale;
	NORMAL = normalize(NORMAL / applied_scale);

	float rotation = init_rotation + TIME * motion.w;
	float c = cos(rotation);
	float s = sin(rotation);

	float vy = VERTEX.y;
	float vz = VERTEX.z;
	VERTEX.y = c * vy - s * vz;
	VERTEX.z = s * vy + c * vz;

	float ny = NORMAL.y;
	float nz = NORMAL.z;
	NORMAL.y = c * ny - s * nz;
	NORMAL.z = s * ny + c * nz;
	
	VERTEX += position;
}

void fragment() {
	ALBEDO = instance_tint_roughness.rgb;
	ROUGHNESS = instance_tint_roughness.a;
	AO = instance_ao;
}
