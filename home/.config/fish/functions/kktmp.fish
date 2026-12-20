function kktmp
    set lastdir (pwd)
    set tmpdir "/tmp/$(uuidgen)/"
    mkdir $tmpdir
    cd $tmpdir
    wl-copy $tmpdir

    while true
        fish
        read -P "[The directory will be deleted. To comfirm, press Ctrl-C, to open shell again, press Enter]" || break
    end

    rm -r $tmpdir
    cd $lastdir
end
