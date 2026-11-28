Enemy and spawner

Enemies that i did

- `obj_enemy_model_parent` holds the shared movement, health, goal damage, rewards, and tower attack logic.
- `obj_dude_enemy_regular`, `obj_dude_enemy_fastandeweak`, `obj_dude_enemy_tank`, and `obj_dude_enemy_dps` are stat variants.
- `obj_dude_enemy_psychopath` is the tower-focused variant. It still follows its assigned waypoint route. It attacks a tower only when it comes within its attack range, then keeps moving along the route.

FLEXIBLE PATHHHHHHHHHHHHHHHHHHHHHH my child

Each `obj_flexiblepath` instance is one waypoint. Set its instance creation code like this:

```gml
route_id = 1;
point_order = 0;
```

Use the same `route_id` for every waypoint in one route. Number their `point_order` values from `0` upward in travel order. A route needs at least two points; give each separate route a different ID.

Spawner behavior

`obj_enemy_spawner` creates enemies at its position and on its room layer. Each spawner runs its own spawn counter and its own composition sequence:

1. Two normal enemies spawn.
2. One psychopath spawns.
3. The sequence repeats.

The default normal enemy is `obj_dude_enemy_regular`. If `random_enemy_type` is enabled, the two normal slots can instead be filled by random regular, fast and weak, tank, or DPS enemies. Psychopath slots remain fixed so the two-to-one ratio is preserved. Each successful spawn advances the sequence; a full `max_alive` limit or missing route does not.

Normal enemies choose a valid route using tower coverage and current traffic, favoring routes with less tower pressure and fewer enemies. Psychopaths choose the valid route that passes within the range of the greatest number of living towers. If multiple routes pass the same number of towers, the route with fewer enemies is preferred. Once assigned, the psychopath follows that route like the other enemies and attacks nearby towers without leaving it to chase them.

Spawner settings include:

- `spawn_frames`: frames between spawns; default `90` (1.5 seconds at 60 FPS).
- `max_alive`: maximum living enemies; default `60`.
- `first_route_id` and `route_count`: route IDs considered by the spawner; defaults are `1` through `4`.
- `enemy_object`: normal enemy used when random normal types are off; default `obj_dude_enemy_regular`.
- `random_enemy_type`: randomizes only the normal slots; off by default.

## Towers and HP

Tower HP is defined by `obj_tower_parent`; tower variants can override it. `obj_tower_cannon` has `5` HP. The parent Step event destroys a tower when HP reaches `0`, and the parent Draw event displays its HP above it. Enemies only damage a tower when their `tower_damage` is above `0` and the tower is within their attack range.
