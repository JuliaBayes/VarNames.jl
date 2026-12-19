"""
    ModelOutput

A struct containing the parameters, tracked quantities, return value, log-prior, and
log-likelihood, obtained by evaluating a probabilistic model.

You can access these fields with [`parameters`](@ref), [`tracked_quantities`](@ref),
[`return_value`](@ref), [`logprior`](@ref), and [`loglikelihood`](@ref). The log-joint can
be obtained with [`logjoint`](@ref).

If the log-prior or log-likelihood were not calculated during model evaluation, they should
be set to `missing`.
"""
struct ModelOutput{
    V<:VarNamedTuple,
    G<:VarNamedTuple,
    R,
    LP<:Union{Number,Missing},
    LL<:Union{Number,Missing},
}
    parameters::V
    tracked_quantities::G
    return_value::R
    logprior::LP
    loglikelihood::LL
end

"""
    parameters(output::ModelOutput)::VarNamedTuple

Get the parameters from a [`ModelOutput`](@ref).
"""
parameters(output::ModelOutput) = output.parameters

"""
    tracked_quantities(output::ModelOutput)::VarNamedTuple

Get the tracked quantities from a [`ModelOutput`](@ref).
"""
tracked_quantities(output::ModelOutput) = output.tracked_quantities

"""
    return_value(output::ModelOutput)

Get the return value from a [`ModelOutput`](@ref).
"""
return_value(output::ModelOutput) = output.return_value

"""
    logprior(output::ModelOutput)

Get the log-prior from a [`ModelOutput`](@ref). This is `missing` if it was not
calculated.
"""
logprior(output::ModelOutput) = output.logprior

"""
    loglikelihood(output::ModelOutput)

Get the log-likelihood from a [`ModelOutput`](@ref). This is `missing` if it was not
calculated.
"""
StatsAPI.loglikelihood(output::ModelOutput) = output.loglikelihood

"""
    logjoint(output::ModelOutput)

Get the log-joint (log-prior plus log-likelihood) from a [`ModelOutput`](@ref). This is
`missing` if either the log-prior or the log-likelihood is `missing`.
"""
logjoint(output::ModelOutput) = logprior(output) + loglikelihood(output)

function Base.:(==)(a::ModelOutput, b::ModelOutput)
    fields = fieldnames(ModelOutput)
    return mapreduce(x -> getfield(a, x) == getfield(b, x), &, fields)
end
function Base.isequal(a::ModelOutput, b::ModelOutput)
    fields = fieldnames(ModelOutput)
    return all(x -> isequal(getfield(a, x), getfield(b, x)), fields)
end
function Base.hash(output::ModelOutput, h::UInt)
    fields = ntuple(i -> getfield(output, i), fieldcount(ModelOutput))
    return hash((ModelOutput, fields), h)
end

function Base.show(io::IO, ::MIME"text/plain", output::ModelOutput)
    println(io, "ModelOutput")
    _show_model_output_fields(io, output, "", 0)
    return nothing
end

function _show_model_output_fields(io::IO, output::ModelOutput, prefix::String, depth::Int)
    vnt_fields =
        (parameters=output.parameters, tracked_quantities=output.tracked_quantities)
    for (name, vnt) in pairs(vnt_fields)
        print(io, prefix * "├─ ")
        printstyled(io, string(name); color=color_at_depth(depth))
        print(io, " => ")
        if isempty(vnt)
            print(io, "VarNamedTuple()")
        else
            vnt_pretty_print(io, vnt, prefix * "│  ", depth + 1)
        end
        println(io)
    end
    other_fields = (
        return_value=output.return_value,
        logprior=output.logprior,
        loglikelihood=output.loglikelihood,
    )
    for (i, (name, value)) in enumerate(pairs(other_fields))
        print(io, prefix * (i == length(other_fields) ? "└─ " : "├─ "))
        printstyled(io, string(name); color=color_at_depth(depth))
        print(io, " => ")
        show(io, value)
        i < length(other_fields) && println(io)
    end
    return nothing
end
