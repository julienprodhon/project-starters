#!/usr/bin/env julia
#
# Julia Project Setup Script
# Creates a Julia project with modern tooling
#
# Usage: julia setup_julia_template.jl
#

using Pkg

# Install PkgTemplates if needed
if !haskey(Pkg.project().dependencies, "PkgTemplates")
    println("Installing PkgTemplates.jl...")
    Pkg.add("PkgTemplates")
end

using PkgTemplates

println("=== Julia Project Template Setup ===\n")

print("Enter your name: ")
author_name = readline()

print("Enter your email: ")
author_email = readline()

print("Enter project name: ")
project_name = readline()

println("\n=== Creating project ===")
println("Tools included:")
println("  ✓ JuliaFormatter.jl (BlueStyle)")
println("  ✓ Aqua.jl (quality tests)")
println("  ✓ JET.jl (type analysis)")
println()

# Create template
template = Template(;
    authors="$author_name <$author_email>",
    julia=v"1.11",
    dir=".",
    plugins=[
        License(; name="MIT"),
        Git(; manifest=false, gpgsign=false),
        Tests(; project=true, aqua=true, jet=true),
        Formatter(; style="blue"),
    ],
)

# Generate project
template(project_name)

println("\n✓ Project created!\n")
println("Next steps:")
println("  1. cd $project_name")
println("  2. julia --project=. -e 'using Pkg; Pkg.instantiate()'")
println("  3. pip install pre-commit && pre-commit install")
println("\nCommands:")
println("  julia --project=. -e 'using JuliaFormatter; format(\".\")'  # Format")
println("  julia --project=. -e 'using Pkg; Pkg.test()'               # Test")
