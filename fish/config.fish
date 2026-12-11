if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Set CUDA and cuDNN paths
set -gx PATH /usr/lib/cuda/bin $PATH
set -gx LD_LIBRARY_PATH /usr/lib/cuda/lib64 $LD_LIBRARY_PATH
set -gx CUDNN_INCLUDE_DIR /usr/lib/cuda/include
set -gx CUDNN_LIB_DIR /usr/lib/cuda/lib64
set -x XLA_FLAGS "--xla_gpu_cuda_data_dir=/usr/lib/cuda"

set -g fish_greeting ""
set -Ux EDITOR nvim

# fedora stuff
alias open="xdg-open"

alias g="git"
alias gs="git status"
alias gc="git commit"
alias gp="git push"
alias gpo="git push origin"
alias gd="git diff"
alias ghi="gh issue list"
alias ghic="gh issue create"

alias v="nvim"

# init zoxide
zoxide init fish | source

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv fish)"

if not set -q SSH_AUTH_SOCK
    eval (ssh-agent -c) > /dev/null
end
