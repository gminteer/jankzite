function l1 --wraps='eza -1 --group-directories-first' --wraps='eza --group-directories-first -1' --description 'alias l1 eza --group-directories-first -1'
    command eza --group-directories-first -1 $argv
end
