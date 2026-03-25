# .bashrc

# User specific aliases and functions

alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'
alias df='df -h'
alias du='du -skh'
alias grep='grep --color'
alias ls='ls -hF --color=tty'                 # classify files in colour
alias dir='ls --color=auto --format=vertical'
alias ll='ls -lh --file-type'                              # long list
alias l='ls -CF'                              #
alias lla='ls -a -l'
alias e='exit'
alias le='less -S'
alias d='display'
alias t='top -u $USER'
export PATH="$PATH:/usr/bin:"
export PATH="$PATH:/ifs1/Software/bin/:"
export PATH="$PATH:/ifs1/Software/miniforge3/bin/:"
export PATH="$PATH:/ifs1/User/zhanghongying/bin/"

# Source global definitions
if [ -f /etc/bashrc ]; then
        . /etc/bashrc
        fi


export PS1="\[\e[31;1m\]\u\[\e[0m\] \[\e[32;1m\]\t \[\e[0m\]\[\e[34;1m\]\w\[\e[0m\]\n\[\e[31;1m\]$ \[\e[0m\]"
export PS2="\[\e[31;1m\]\u\[\e[0m\] \[\e[32;1m\]\t \[\e[0m\]\[\e[34;1m\]\w\[\e[0m\]\n\[\e[31;1m\]$ \[\e[0m\]"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/ifs1/User/zhanghongying/miniforge3/bin/conda' 'shell.bash' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/ifs1/User/zhanghongying/miniforge3/etc/profile.d/conda.sh" ]; then
        . "/ifs1/User/zhanghongying/miniforge3/etc/profile.d/conda.sh"
    else
        export PATH="/ifs1/User/zhanghongying/miniforge3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<


# >>> mamba initialize >>>
# !! Contents within this block are managed by 'mamba shell init' !!
export MAMBA_EXE='/ifs1/User/zhanghongying/miniforge3/bin/mamba';
export MAMBA_ROOT_PREFIX='/ifs1/User/zhanghongying/miniforge3';
__mamba_setup="$("$MAMBA_EXE" shell hook --shell bash --root-prefix "$MAMBA_ROOT_PREFIX" 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__mamba_setup"
else
    alias mamba="$MAMBA_EXE"  # Fallback on help from mamba activate
fi
unset __mamba_setup
# <<< mamba initialize <<<
