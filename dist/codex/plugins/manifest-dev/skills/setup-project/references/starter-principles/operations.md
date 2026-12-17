# Starter principles: Operations and reliability

- Skill: `operations-principles`
- Offered when: the project operates a live service, pipeline, or scheduled or background automation whose availability or failure affects users.

## Lines

- **Alert on user-impacting symptoms with a clear action.** Page or interrupt an operator only on conditions that directly affect users or threaten imminent failure and carry a concrete next step, routing noisy internal signals to dashboards or logs — unactionable alerts train operators and agents to ignore real outages. Yields for short-lived diagnostic watches deployed during an active investigation with an explicit expiry.
- Only where the system runs scheduled jobs, queues, webhooks, or async pipelines: **Monitor expected work completing, not just errors thrown.** Pair error monitoring with freshness, throughput, or dead-man checks on critical pipelines, scheduled jobs, and async workflows — silent stalls, unscheduled runs, dropped webhooks, and broken telemetry produce zero exceptions while failing customers completely. Yields for purely synchronous paths already covered by availability or traffic-drop and error-rate alerts.
- **Stabilize live impact before diagnosing root cause.** During an active customer-facing incident, stop ongoing harm first (roll back, disable the failing path, shed load, or restore service) before investigating root causes or writing a permanent fix, capturing minimal forensic state needed to diagnose after — live debugging extends customer impact and risks compounding damage. Yields when stopping the harm cannot be done safely without first identifying its mechanism.
- Only where the service faces bursty, shared, or untrusted traffic: **Shed excess load explicitly.** Reject or queue excess load with explicit limits and clear backpressure responses at entry rather than letting queues and pools grow to timeout collapse — unbounded admission degrades every caller at once instead of protecting active work. Yields where an upstream gateway or bounded queue already enforces an explicit admission, rate, or concurrency limit.
