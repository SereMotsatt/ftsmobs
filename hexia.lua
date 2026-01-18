
mobs:register_mob("ftsmobs:hexia", {
	type = "monster",
	hp_min = 35,
	hp_max = 40,
	armor = 100,
	walk_velocity = 2,
	run_velocity = 4,
	damage = 2,
	water_damage = 0,
	light_damage = 0,
	attack_npcs = true,
	attack_players = true,
	attack_type = "shoot",
	reach = 2,
	shoot_interval = 1.6,
	arrow = "ftsmobs:hexia_arrow",
	shoot_offset = 1.75,
	jump = true,
	jump_height = 1,
	view_range = 15,
	pathfinding = 1,
	--Visual--
	visual = "mesh",
	rotate = 180,
	visual_size = {x = 4, y = 4, z = 4},
	collisionbox = {-0.45, -0.45, -0.45, 0.45, 0.45, 0.45},
	selectionbox = {-0.45, -0.45, -0.45, 0.45, 0.45, 0.45},
	textures = {"ftsmobs_hexia.png"},
	mesh = "ftsmobs_hexia.b3d",
	animation = {
		stand_start = 20, stand_end = 160,
		shoot_start = 20, shoot_end = 160, shoot_speed = 30
	},
	--Functions--
	do_punch = function(self)
		if self.state == "attack" then
			mobs:effect(
				self.object:get_pos()+{x=0,y=0.5,z=0}, 
				8, 
				"ftsmobs_hexia_laser.png", 
				1, 
				3, 
				1, 
				0,
				10, 
				false
			)
		end
	end
})

mobs:register_arrow("ftsmobs:hexia_arrow", {
	visual = "sprite",
	visual_size = {x = 1, y = 1},
	textures = {"ftsmobs_hexia_laser.png"},
	collisionbox = {-0.1, -0.1, -0.1, 0.1, 0.1, 0.1},
	velocity = 9,
	tail = 1,
	tail_texture = "ftsmobs_hexia_laser.png",
	tail_size = 10,
	glow = 5,
	expire = 0.1,
	hit_player = function(self, player)
		player:punch(self.object, 1.0, {
			full_punch_interval = 1.0,
			damage_groups = {fleshy = 8}
		}, nil)
	end,
	hit_mob = function(self, mob)
		mob:punch(self.object, 1.0, {
			full_punch_interval = 1.0,
			damage_groups = {fleshy = 8}
		}, nil)
	end,
	hit_node = function(self, pos, node)
		self.object:remove()
	end
})

mobs:register_egg("ftsmobs:hexia", "Hexia egg")

mobs:spawn({
	name = "ftsmobs:hexia",
	nodes = { "group:cracky"},
	max_light = 7,
	interval = 15,
	chance = 2000,
	day_toggle = nil
})