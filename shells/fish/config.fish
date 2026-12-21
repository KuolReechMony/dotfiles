fish_add_path -g ~/.local/bin ~/.cargo/bin
set -gx EDITOR nvim

if status is-interactive
    fish_config  theme choose catppuccin-frappe --color-theme=dark

    # Set fish greeting to empty
    set -g fish_greeting

    function fish_title
        # Always return fish application window title as `fish`
        echo fish
    end

    # Initialize starship & zoxide on each shell
    starship init fish | source
    zoxide init fish | source
end
