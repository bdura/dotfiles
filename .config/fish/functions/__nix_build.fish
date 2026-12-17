function __nix_build -d "Build installables without linking, with rom when available"
    if command -q rom
        rom build $argv -- --no-link
    else
        nix build --no-link $argv
    end
end
