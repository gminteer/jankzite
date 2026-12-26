function rm --description 'default to verbose rm, prompt if more than a couple of files will be deleted'
    command rm -Iv $argv
end
