# Fisher installs plugins here, outside the repo; only fish_plugins is tracked.
set -g fisher_path ~/.local/share/fisher
if not contains -- $fisher_path/functions $fish_function_path
    set fish_function_path $fish_function_path[1] $fisher_path/functions $fish_function_path[2..]
    set fish_complete_path $fish_complete_path[1] $fisher_path/completions $fish_complete_path[2..]
    for file in $fisher_path/conf.d/*.fish
        source $file
    end
end

if status is-interactive
    bind up history-prefix-search-backward
    bind down history-prefix-search-forward
    bind ctrl-c cancel-commandline

    set -gx EDITOR nvim

    fish_add_path -g ~/.bin
    fish_add_path -g ~/.bin/neovim/bin
    fish_add_path -g ~/.cargo/bin
    fish_add_path -g ~/opt/pkg/bin
    fish_add_path -g ~/opt/pkg/sbin

    test -e /opt/homebrew/bin/brew && eval (/opt/homebrew/bin/brew shellenv fish)

    atuin init fish --disable-up-arrow | source
end
