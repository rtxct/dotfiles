set -g fish_greeting

for file in ~/.config/fish/conf.d/env/*.fish
    source $file
end

set -g FISH_PROMPT starship

fish_add_path ~/.local/bin

if status is-interactive
    if test -z "$SSH_AUTH_SOCK"
        eval (ssh-agent -c) > /dev/null
    end

    if command -q mise
        mise activate fish | source
    end

    switch $FISH_PROMPT
        case starship
            starship init fish | source
    end

    for file in ~/.config/fish/functions/__*.fish
        source $file
    end
else if command -q mise
    mise activate fish --shims | source
end

source ~/.config/fish/.env
