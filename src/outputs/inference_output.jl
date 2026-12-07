"""
    InferenceOutput{M<:ModelOutput,S<:NamedTuple}

A struct that conceptually represents a [`ModelOutput`](@ref) (obtained from evaluating some
probabilistic model), along with a `NamedTuple` of extra information associated with _how_
this output was obtained. For example, the latter field may contain e.g. sampler statistics,
or other metadata associated with the inference process.

As a concrete example: in NUTS sampling, the `ModelOutput` may contain the samples obtained
by evaluating the model at the chosen point in one iteration of the sampler, while the
`NamedTuple` may contain information such as the step size and tree depth. The latter are
not associated with the model evaluation itself, but are instead some other artefact arising
from the setting in which the model was evaluated.

The accessor functions for `ModelOutput` ([`parameters`](@ref),
[`tracked_quantities`](@ref), [`return_value`](@ref), [`logprior`](@ref),
[`loglikelihood`](@ref), and [`logjoint`](@ref)) are forwarded to the wrapped `ModelOutput`.
The extra information can be obtained with [`extras`](@ref).
"""
struct InferenceOutput{M<:ModelOutput,S<:NamedTuple}
    model_output::M
    extras::S
end

"""
    model_output(output::InferenceOutput)::ModelOutput

Get the [`ModelOutput`](@ref) wrapped by an [`InferenceOutput`](@ref).
"""
model_output(output::InferenceOutput) = output.model_output

"""
    extras(output::InferenceOutput)::NamedTuple

Get the extra information from an [`InferenceOutput`](@ref).
"""
extras(output::InferenceOutput) = output.extras

"""
    parameters(output::InferenceOutput)::VarNamedTuple

Get the parameters from the [`ModelOutput`](@ref) wrapped by an [`InferenceOutput`](@ref).
"""
parameters(output::InferenceOutput) = parameters(output.model_output)

"""
    tracked_quantities(output::InferenceOutput)::VarNamedTuple

Get the tracked quantities from the [`ModelOutput`](@ref) wrapped by an
[`InferenceOutput`](@ref).
"""
tracked_quantities(output::InferenceOutput) = tracked_quantities(output.model_output)

"""
    return_value(output::InferenceOutput)

Get the return value from the [`ModelOutput`](@ref) wrapped by an
[`InferenceOutput`](@ref).
"""
return_value(output::InferenceOutput) = return_value(output.model_output)

"""
    logprior(output::InferenceOutput)

Get the log-prior from the [`ModelOutput`](@ref) wrapped by an [`InferenceOutput`](@ref).
This is `missing` if it was not calculated.
"""
logprior(output::InferenceOutput) = logprior(output.model_output)

"""
    loglikelihood(output::InferenceOutput)

Get the log-likelihood from the [`ModelOutput`](@ref) wrapped by an
[`InferenceOutput`](@ref). This is `missing` if it was not calculated.
"""
StatsAPI.loglikelihood(output::InferenceOutput) = loglikelihood(output.model_output)

"""
    logjoint(output::InferenceOutput)

Get the log-joint (log-prior plus log-likelihood) from the [`ModelOutput`](@ref) wrapped by
an [`InferenceOutput`](@ref). This is `missing` if either the log-prior or the
log-likelihood is `missing`.
"""
logjoint(output::InferenceOutput) = logjoint(output.model_output)

function Base.:(==)(a::InferenceOutput, b::InferenceOutput)
    return (a.model_output == b.model_output) & (a.extras == b.extras)
end
function Base.isequal(a::InferenceOutput, b::InferenceOutput)
    return isequal(a.model_output, b.model_output) && isequal(a.extras, b.extras)
end
function Base.hash(output::InferenceOutput, h::UInt)
    return hash((InferenceOutput, output.model_output, output.extras), h)
end

function Base.show(io::IO, ::MIME"text/plain", output::InferenceOutput)
    println(io, "InferenceOutput")
    print(io, "├─ ")
    printstyled(io, "model_output"; color=color_at_depth(0))
    println(io, " => ModelOutput")
    _show_model_output_fields(io, output.model_output, "│  ", 1)
    println(io)
    print(io, "└─ ")
    printstyled(io, "extras"; color=color_at_depth(0))
    if isempty(output.extras)
        print(io, " => (;)")
    else
        print(io, " => NamedTuple")
        nextras = length(output.extras)
        for (i, (name, value)) in enumerate(pairs(output.extras))
            print(io, i == nextras ? "\n   └─ " : "\n   ├─ ")
            printstyled(io, string(name); color=color_at_depth(1))
            print(io, " => ")
            show(io, value)
        end
    end
    return nothing
end
