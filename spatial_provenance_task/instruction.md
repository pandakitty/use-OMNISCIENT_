## Issue: Broken Provenance Chain in Multi-Stage Transformations

The spatial provenance engine is failing to maintain a complete [C2PA manifest](https://github.com/pandakitty/use-OMNISCIENT_#:~:text=C2PA%20compliant%20archival%20registries) when a coordinate set undergoes more than three recursive transformations. 

### Actual Behavior
Currently, the engine only signs the **initial** coordinate state and the **final** output state. Any intermediate "hops" or transformation stages are lost, which violates the requirement for a full immutable audit trail.

### Expected Behavior
Every discrete transformation stage must generate its own entry in the provenance manifest. If a coordinate is moved four times, there should be four distinct signed records linked in the final archival manifest.

### Requirements
1. Modify the recursive logic within the `src/` directory to ensure that each stage of a transformation triggers a manifest update.
2. The final generated archive (e.g., `omnisient_final.zip`) must pass a full manifest verification check for the entire chain.
3. **Constraint:** Do not modify any glassmorphic UI components or dashboard styling; the fix must be strictly logic-based within the transformation engine.