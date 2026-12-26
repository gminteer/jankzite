function ls --wraps='eza --group-directories-first' --description 'alias ls eza --group-directories-first'
    command eza --group-directories-first $argv
end
