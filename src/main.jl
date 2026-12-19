# The body of the entry point, shared by both definitions of `main` below.
function _main(args)
    try
        launch(args...)
    catch e
        if !(e isa PhysiCellModelManager.PCMMMissingProject)
            rethrow(e)
        end
    end
end

# On Julia 1.11 and later, `main` is also the package's `@main` entry point, so
# `julia -m ModelManagerStudio` runs it. `@main` does not exist on Julia 1.10 (LTS), where
# `main` is an ordinary function. `@static` keeps the `@main` branch from being expanded there.
@static if VERSION >= v"1.11"
    function (@main)(args)
        return _main(args)
    end
else
    function main(args)
        return _main(args)
    end
end

"""
    main(args)

Entry point for ModelManagerStudio application.
Calls [`launch`](@ref) to start the application.
See [`launch`](@ref) for argument details.
"""
main
