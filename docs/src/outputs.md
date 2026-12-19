# Output types

This package additionally defines two structs, `ModelOutput` and `InferencePoint`.
Conceptually, `ModelOutput` is the output from evaluating a probabilistic model, and `InferencePoint` is a single point in the inference process on a probabilistic model.

Because inference (as far as we know...) involves evaluating a model, an `InferencePoint` wraps a `ModelOutput`, but additionally contains information about the inference process itself.

```@docs
ModelOutput
InferencePoint
```

These structs don't have any special behaviour defined in VarNames.jl; we leave it to higher-level packages to decide what to do with them.
However, we do define (or re-export, in the case of `StatsAPI.loglikelihood`) some simple accessor functions here.

```@docs
parameters
tracked_quantities
return_value
logprior
loglikelihood
logjoint
model_output
extras
```
