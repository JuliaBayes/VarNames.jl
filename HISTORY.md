# 0.2.0

## Breaking changes

Replace `Draw` with `ModelOutput` and `InferencePoint`.
Please see the docs for more information on these structs.

# 0.1.11

Fix hashing of equal partial arrays that use different backing types or index styles.

# 0.1.10

Add missing `Bash.hash` methods for `Iden` and `Property`.

# 0.1.9

Add the convenience method `getindex(::VarNamedTuple, ::Symbol)`.

# 0.1.8

Make `hasvalue` and `getvalue` work for `Tuple`s and `Ref`s.

Improve the performance of `hasvalue` and `getvalue` by deferring to `checkbounds` in more cases (specifically with keyword indices).

# 0.1.7

Fix a bug in `Base.:(==)` for `VarNames.Draw`.

# 0.1.6

Add more convenient ways to construct simple `VarNamedTuple`s through the `@vnt` macro, such as `@vnt(x := xval, y := yval)` and `@vnt(x, y)`.

# 0.1.5

Add `Base.view(::VarNamedTuple, vn::VarName)`, which attempts to return a view of the corresponding value.
This usually only makes a difference if `vn` is a slice of an array, e.g. `@vn(x[1:100])`.

# 0.1.4

Add a `show_header` keyword argument to `vnt_pretty_print` to allow for callers to control whether or not to print the `VarNamedTuple` header.

# 0.1.3

Add `==`, `isequal`, and `show` methods for `Draw`.

# 0.1.2

Export the `vnt_pretty_print` function and `MustNotOverWriteError` struct.

# 0.1.1

Added the `Draw` struct, which bundles a `VarNamedTuple` of parameter values with a `NamedTuple` of extra information, as well as the accessor functions `parameters` and `extras`.
This is intended to represent a single MCMC sample.

`Draw` is structurally the same as what used to be called `ParamsWithStats` in DynamicPPL.

# 0.1.0

Initial release.
This is a direct port of code from AbstractPPL and DynamicPPL, with one major change: `@vn` is now an alias for `@varname`, which is hopefully helpful since it gets used quite a lot.
