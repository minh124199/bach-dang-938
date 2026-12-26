# Performance and migration evidence
## Workflow
Set a player-facing performance target from actual hardware and requirements (e.g. 60 FPS implies ~16.67 ms/frame, a budget not a measured result). Use Godot profiler/monitors for CPU/physics/frame time, native profiler for extension code and visual profiler where available for rendering. Fix the largest measured bottleneck first. Do not optimize based on language preference alone.

Benchmark a reproducible scene and fixed seed/inputs, hardware, OS, engine version, renderer, resolution, build mode, dependency revision and workload. Record warmup, repeated runs and sample count. Compare baseline and candidate under equivalent conditions with the same results and workload. Use median and p95/p99 frame or kernel duration, allocations/memory and actual frame rate; report noise, failures and limitations. Include script/native call and conversion overhead. Do not use synthetic microbenchmarks as evidence of full-game speed. Check cold startup, repeated resets and target exports.

Before migration, record the minimum meaningful improvement and acceptable regression thresholds in the task contract. If an algorithm is not a hotspot or improvement is inside measurement noise, keep the simplest implementation. If output diverges or target export fails, reject until fixed. Use sanitizers for portable core when supported, not as a substitute for actual engine tests. Never invent results or universal speedup claims.

## Evidence record
Use [performance template](../evidence/performance/TEMPLATE.md) and store raw outputs in task-specific evidence folders (redact secrets). Update `AI_SHOWCASE.md` only with verified measurements.

Sources: [CPU optimization](https://docs.godotengine.org/en/stable/tutorials/performance/cpu_optimization.html), [thread-safe APIs](https://docs.godotengine.org/en/stable/tutorials/performance/thread_safe_apis.html).

## Research-derived initial threshold
For a 60 FPS target (16.67 ms/frame), investigate a hotspot taking >=10% of CPU budget or causing target-breaking spikes. A native candidate should improve its measured kernel by ~2x or achieve meaningful end-to-end frame improvement; include bridge overhead, parity, memory and platform cost. These are adjustable project heuristics, not official Godot limits or measured results.
