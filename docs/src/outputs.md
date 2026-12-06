# Output types

This package additionally defines two structs, `ModelOutput` and `InferenceOutput`.
Conceptually, `ModelOutput` is the output from evaluating a probabilistic model, and `InferenceOutput` is the output from performing inference on a probabilistic model.

Because inference (as far as we know...) involves evaluating a model, an `InferenceOutput` wraps a `ModelOutput`, but additionally contains information about the inference process itself.

```@docs
ModelOutput
InferenceOutput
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
