# Enemy Model

This folder contains an enemy and route model that can be tested in a room made by the team. It does not add or change any room.

## Objects

- `obj_enemy_model_parent` contains shared movement, health, goal damage, tower damage, and rewards. It inherits from the existing `obj_dudes_parent`, so the project's current tower targeting and bullets can see these enemies. No existing object code is changed.
- `obj_dude_enemy_regular`, `obj_dude_enemy_fastandeweak`, `obj_dude_enemy_tank`, and `obj_dude_enemy_dps` inherit the shared behavior and override their stats. Their Create events call `event_inherited()` before changing the tint.
- `obj_enemy_spawner` creates enemies on its own room layer. It scores routes by tower coverage and active traffic, with editable weights. It can spawn a selected enemy type or randomize among the four types.
- `obj_flexiblepath` is one visible waypoint. Place several instances to draw routes in the Room Editor.

## Drawing routes

1. Place `obj_flexiblepath` instances along each route.
2. Give all points in one route the same `route_id`.
3. Set `point_order` from `0` upward along the route. Each route needs at least two points.
4. Set the spawner's `first_route_id` and `route_count` to cover the route IDs in the room. For IDs `1` through `6`, use `first_route_id = 1` and `route_count = 6`.
5. Put the final point near the ship. Enemies prefer `obj_ship` as their goal and fall back to `obj_base`.

The path markers draw a line to the next point with the same route ID. Change the `spriteId` for `obj_flexiblepath` in the Object Editor if the route should use another marker sprite.

## Flexible waves

`obj_enemy_spawner` runs waves by default. Its Object Editor properties control the starting enemy count, added count per wave, optional multiplier, spawn pacing, break between waves, special-enemy interval, and optional wave limit. Set `wave_limit` to `0` for endless progression. Set `waves_enabled` to `false` to return to endless spawning without wave breaks.

For a hand-authored sequence, set `wave_plan` in the room instance's Creation Code, for example `wave_plan = [4, 7, 11, 16];`. Listed sizes override the formula; waves after the list continue with the configured growth and multiplier. A zero in the list creates a pause-only wave. The spawner tracks enemies it created, so multiple spawners can run separate wave schedules.

## Enemy stats

| Object | Speed | Health | Goal damage | Turret damage |
| --- | ---: | ---: | ---: | ---: |
| `obj_dude_enemy_regular` | 1.2 | 4 | 1 | 0 |
| `obj_dude_enemy_fastandeweak` | 2.8 | 1 | 1 | 0 |
| `obj_dude_enemy_tank` | 0.7 | 12 | 4 | 0 |
| `obj_dude_enemy_dps` | 1.0 | 5 | 5 | 1 every 30 frames |

To add another enemy, create a child of `obj_enemy_model_parent` and override the stats in the Object Editor. If the child has its own Create event, start it with `event_inherited()` so the shared setup still runs.

## Damage and integration

Enemies use `hp` for compatibility with existing bullets. When a tower has an `hp` variable, the DPS enemy lowers it. At the goal, enemies lower `hp` or `health` when available; otherwise they add the damage amount to the goal instance's `enemy_damage_received` variable. The current `obj_ship` has no health variable, so the coordinator can connect that field to the ship's health system during integration.

All GML comments and this note are in English for the team.
