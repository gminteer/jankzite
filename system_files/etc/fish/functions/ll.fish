function ll --wraps='eza -l --group-directories-first' --wraps='eza --group-directories-first -l' --description 'alias ll eza --group-directories-first -l'
    command eza --group-directories-first -l $argv
end
