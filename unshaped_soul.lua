
mobs:register_mob("ftsmobs:unshaped_soul", {
	type = "monster",
	passive = false,
	hp_min = 35,
	hp_max = 40,
	armor = 100,
	walk_velocity = 2,
	run_velocity = 4,
	fly = true,
	fly_in = {"air"},
	damage = 2,
	water_damage = 0,
	light_damage = 8,
	attack_chance = 5,
	attack_npcs = true,
	attack_players = true,
	attack_type = "dogfight",
	reach = 2,
	view_range = 15,
	--Visual--
	visual = "mesh",
	rotate = 180,
	visual_size = {x = 8, y = 8, z = 8},
	collisionbox = {-0.35, -0.35, -0.35, 0.35, 0.35, 0.35},
	selectionbox = {-0.5, -0.5, -0.5, 0.5, 0.5, 0.5},
	textures = {"ftsmobs_unshaped_soul.png"},
	mesh = "ftsmobs_unshaped_soul.b3d",
	animation = {
		stand_start = 15, stand_end = 75,
		punch_start = 85, punch_end = 100
	}
})

mobs:register_egg("ftsmobs:unshaped_soul", "Unshaped soul egg")

mobs:spawn({
	name = "ftsmobs:unshaped_soul",
	nodes = {"group:choppy", "group:cracky"},
	max_light = 7,
	interval = 15,
	chance = 2000,
	min_height = 0,
	day_toggle = nil
})