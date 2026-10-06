if command -v apt &>/dev/null; then
    if command -v apt-fast &>/dev/null; then
        abbr -a pit "apt-fast install"
        abbr -a prm "apt-fast purge"
        abbr -a puf "apt-fast update; apt-fast upgrade -y"
        abbr -a pcl "apt-fast autoclean; apt-fast autoremove"
    else
        abbr -a pit "sudo apt install"
        abbr -a prm "sudo apt purge"
        abbr -a puf "sudo apt update; sudo apt upgrade -y"
        abbr -a pcl "sudo apt autoclean; sudo apt autoremove"
    fi

    abbr -a pss "apt-cache search"
fi
