class_name ParticleManager
extends Node2D

enum particle_shape{ROUND, STAR}

func spawn_particles(size: int, covers_screen: bool, shape: particle_shape, color: )-> GPUParticles2D:
	var particle = CPUParticles2D.new()
	
	
	
	return particle
