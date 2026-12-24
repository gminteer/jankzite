function l. --wraps='eza -d --group-directories-first .*' --wraps='eza --group-directories-first -d .*' --description 'alias l. eza --group-directories-first -d .*'
    eza --group-directories-first -d .* $argv
end
