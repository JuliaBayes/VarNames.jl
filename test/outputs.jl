module OutputsTests

using VarNames
using Test

params = VarNamedTuple(x=0.5, y=randn(3))
tqs = VarNamedTuple(z=2.0)
mo = ModelOutput(params, tqs, :retval, -1.0, -2.5)

@testset "outputs" begin
    @testset "ModelOutput" begin
        @testset "accessors" begin
            @test parameters(mo) == params
            @test tracked_quantities(mo) == tqs
            @test return_value(mo) == :retval
            @test logprior(mo) == -1.0
            @test loglikelihood(mo) == -2.5
            @test logjoint(mo) == -3.5
        end

        @testset "equality" begin
            @test mo == ModelOutput(params, tqs, :retval, -1.0, -2.5)
            @test mo != ModelOutput(VarNamedTuple(x=1.0), tqs, :retval, -1.0, -2.5)
            @test isequal(mo, ModelOutput(params, tqs, :retval, -1.0, -2.5))
            @test hash(mo) == hash(ModelOutput(params, tqs, :retval, -1.0, -2.5))

            missing_vnt = VarNamedTuple(x=missing)
            mo_missing = ModelOutput(missing_vnt, tqs, nothing, 0.0, 0.0)
            @test ismissing(mo_missing == mo_missing)
            @test (mo_missing == ModelOutput(missing_vnt, tqs, nothing, 1.0, 0.0)) === false
            @test isequal(mo_missing, mo_missing)
        end

        @testset "behaviour when log-probs are missing" begin
            mo_nolp = ModelOutput(params, tqs, :retval, missing, missing)
            @test ismissing(logprior(mo_nolp))
            @test ismissing(loglikelihood(mo_nolp))
            @test ismissing(logjoint(mo_nolp))
            @test ismissing(logjoint(ModelOutput(params, tqs, :retval, -1.0, missing)))
            @test ismissing(mo_nolp == mo_nolp)
            @test isequal(mo_nolp, ModelOutput(params, tqs, :retval, missing, missing))
            @test hash(mo_nolp) == hash(ModelOutput(params, tqs, :retval, missing, missing))
            @test repr(MIME"text/plain"(), mo_nolp) isa String
        end

        @testset "printing" begin
            @test repr(MIME"text/plain"(), mo) isa String
            empty_mo = ModelOutput(VarNamedTuple(), VarNamedTuple(), nothing, 0.0, 0.0)
            @test repr(MIME"text/plain"(), empty_mo) isa String
        end
    end

    @testset "InferenceOutput" begin
        nt = (a=:hello, step_size=0.1)
        io = InferenceOutput(mo, nt)

        @testset "accessors" begin
            @test model_output(io) == mo
            @test extras(io) == nt
            @test parameters(io) == params
            @test tracked_quantities(io) == tqs
            @test return_value(io) == :retval
            @test logprior(io) == -1.0
            @test loglikelihood(io) == -2.5
            @test logjoint(io) == -3.5
        end

        @testset "equality" begin
            @test io == InferenceOutput(mo, nt)
            @test io != InferenceOutput(mo, (a=:bye, step_size=0.1))
            @test isequal(io, InferenceOutput(mo, nt))
            @test hash(io) == hash(InferenceOutput(mo, nt))

            missing_mo = ModelOutput(VarNamedTuple(x=missing), tqs, nothing, 0.0, 0.0)
            @test ismissing(
                InferenceOutput(missing_mo, nt) == InferenceOutput(missing_mo, nt),
            )
            @test (
                InferenceOutput(missing_mo, (a=1,)) == InferenceOutput(missing_mo, (a=2,))
            ) === false
        end

        @testset "printing" begin
            @test repr(MIME"text/plain"(), io) isa String
            @test repr(MIME"text/plain"(), InferenceOutput(mo, (;))) isa String
        end
    end
end

end # module OutputsTests
