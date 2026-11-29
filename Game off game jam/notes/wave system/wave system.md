##wave sys flexwave

The `obj_enemy_spawner` controls the waves. When `waves_enabled = true`, it spawns a set number of enemies, stops spawning once that count is reached, and waits for those spawned enemies to be defeated. After a pause, the next wave begins.

##wave cycle

1. During the first step, the spawner calculates the wave size and applies the configured initial delay.
2. It spawns enemies at the defined interval, while respecting the `max_alive` limit and the pre-existing route selection.
3. Upon spawning the final enemy of the wave, it stops spawning and waits for all enemies from that wave to either be defeated or reach their objective.
4. It then waits for `wave_intermission_frames` before starting the next wave.
5. If `wave_limit` is greater than zero, the system terminates after that number of waves. A value of `0` results in infinite progression.

Each enemy is assigned the ID of the spawner that created it. Consequently, different spawners track their own individual waves, even while sharing a global limit for the number of active enemies (`max_alive`).

## Settings

- `waves_enabled`: Enables the system. Disable this to use the legacy continuous spawning method.
- `wave_start_count`: The number of enemies in the first wave (used when no custom list is provided).
- `wave_growth`: The amount added to each subsequent wave.
- `wave_size_multiplier`: A growth multiplier. A value of `1` results in purely additive growth; higher values ​​cause waves to scale up more rapidly.
- `wave_plan`: An optional list of enemy counts, defined within the instance's Creation Code in the room. Example: `wave_plan = [4, 7, 11, 16];`. Once the list is exhausted, progression continues from the final listed value using `wave_growth` and `wave_size_multiplier`. A value of `0` creates an empty wave and proceeds to the intermission.
- `spawn_frames`: the base interval between enemy spawns, in frames.
- `wave_spawn_speedup`: the number of frames subtracted from this interval for each additional wave.
- `wave_min_spawn_frames`: the minimum limit for the interval, ensuring it does not accelerate beyond the desired threshold.
- `wave_start_delay_frames`: the delay before the first enemy of the first wave spawns.
- `wave_intermission_frames`: the pause between waves, in frames.
- `psychopath_every`: spawns a special enemy every N enemies created. A value of `0` disables this automatic occurrence.
- `max_alive`: the total limit of active enemies monitored by the spawner within the room. Once this limit is reached, the spawner waits for an available slot before continuing the wave.

Time values ​​are measured in frames; to convert seconds into frames, multiply by `room_speed`. For example, a default intermission of 300 frames is equivalent to 5 seconds in a room running at 60 FPS.