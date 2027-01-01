source /usr/share/cachyos-fish-config/cachyos-config.fish


# Edit commands
alias editFishVIM="nvim ~/.config/fish/config.fish"
alias editHyprlandConf="nvim ~/.config/hypr/hyprland.conf"
alias editHyprlandLua="nvim ~/.config/hypr/hyprland.lua"
alias editHyprlandBinds="nvim ~/.config/hypr/config/inputs.lua"
alias editSnapshotSetting="sudo nvim /etc/snapper/configs/root"

# Update commands
alias updateFishConfig="cp -i {~/.config/fish/config.fish,~/.config/fish/fish_variables } ~/Code/Dotfiles/shell" # note for this and the next line, these scripts will have to be moved into their respective folders on a fresh install
alias updateHyprlandConfig="cp -i {~/.config/hypr/hyprland.conf,~/.config/hypr/hyprland.lua } ~/Code/Dotfiles/hyprland && cp -i ~/.config/hypr/config/inputs.lua ~/Code/Dotfiles/config"
alias updateCron="sudo cp -r /var/spool/cron/ ~/Code/Dotfiles/ && sudo chown -R $USER ~/Code/Dotfiles/cron "
alias updateFastFetch="cp -r ~/.config/fastfetch ~/Code/Dotfiles/"
alias updateConfigs="sudo yes | updateFishConfig && yes | updateHyprlandConfig && yes | updateCron && updateFastFetch && cd ~/Code/Dotfiles && git add . && git commit -m \"Update Configs\" && pushToGit && cd -"
alias updatePackages="sudo pacman -Syu --noconfirm"
alias checkLastUpdate="echo ========Last full upgrade======== && echo \"\" && grep -i \"full system upgrade\" /var/log/pacman.log | tail -n 20 && echo ========Package history======== && echo \"\" && tac /var/log/pacman.log | grep -m 30 \"upgraded\""
alias up="paru -Pw; and paru -Syu"

# Shell commands
alias cls="clear"
alias refresh="source ~/.config/fish/config.fish"
alias printAliases="cat ~/.config/fish/config.fish"
alias cmdHistory="history" # cos im on fish but if i move to a different terminal emulator, change this to a different command
alias ..="cd ../"
alias ...="cd ../../"
alias exe="wine"
alias msi="msiexec -i"
# System commands

	# DISK

function unzipAll
    for f in *
        if not test -f "$f"
            continue
        end

        set -l ext ""
        set -l dest_dir ""
        set -l items

        switch "$f"
            case '*.zip'
                set ext '.zip'
                set dest_dir (string replace -r '\.zip$' '' "$f")
                set items (unzip -Z1 "$f")
            case '*.7z'
                set ext '.7z'
                set dest_dir (string replace -r '\.7z$' '' "$f")
                set items (7z l -slt "$f" | string match -r '^Path = (.+)' | string replace -r '^Path = ' '')
            case '*'
                continue
        end

        if test (count $items) -eq 1
            set target "."
        else
            set target "$dest_dir"
            mkdir -p "$dest_dir"
        end

        switch "$ext"
            case '.zip'
                unzip "$f" -d "$target"
            case '.7z'
                7z x "$f" -o"$target" -y
        end

        rm "$f"
    end
end

alias viewSnapshots="sudo snapper list"
alias viewSnapshotSettings="sudo snapper -c root get-config"
alias listDisks="sudo lsblk -o NAME,FSTYPE,SIZE,MOUNTPOINT,LABEL"
alias listCache="sudo du -sh * | sort -h"

alias removeOrphans="sudo pacman -Rns (pacman -Qdtq)"
alias removePackageCache="sudo pacman -Sc"
alias removeTrash="rm -rf ~/.local/share/Trash/*"
alias cleanSystem="removeOrphans && removePackageCache && removeTrash"

alias diskUsage="ncdu"
alias diskUsageFast="df -h"

alias listSymbolicDiskLinks="find ~ -type l -xtype d -ls"
	# GPU
alias gpuUsageMinimal="gpustat -i 1"
alias gpuUsage="nvtop"
	# NETWORK
alias rebootNetwork="sudo systemctl restart NetworkManager"
alias turnOffWifi="nmcli radio wifi off"
alias isVPN="sudo systemctl status mullvad-daemon"
alias getDefaultGateway="ip r | grep ^def"
alias getIPaddrs="ip address | grep -oP \"inet [0-9]{1,}[\.][0-9]{1,}[\.][0-9]{1,}[\.][0-9]{1,}\""
alias getRouterMAC="nmcli device wifi list | grep -oP \"^\*\s+\K[a-zA-Z0-9]{2}(:[a-zA-Z0-9]{2}){5}\""
alias ports="sudo ss -tulpn | grep LISTEN"
alias startSSH="sudo systemctl enable --now sshd && echo \"IP is one of the following:\" && getIPaddrs && echo \"Username is:\" && echo $USER"
alias forceScanForRouters="nmcli device wifi rescan"
alias lockWifiBSSID='nmcli connection modify (nmcli -t -f NAME connection show --active | head -n1) wifi.bssid (getRouterMAC)'
alias myip="curl -s ifconfig.me; echo"
alias netCheck="echo \"Verifying DNS resolution\" && ping www.google.com -c 4 && echo \"pinging google DNS server\" && ping 8.8.8.8 -c 4 && echo \"Verifying NIC\" && ping 127.0.0.1 -c 4 " 


# SECURITY
alias loginHistory="sudo journalctl -t gdm -t lightdm -t sshd -t sudo --since \"2 days ago\""
alias sshConnections="sudo journalctl -u sshd.service -n 50"
alias PAMSessions="sudo journalctl | grep -i \"session opened\""
alias sudoHistory="sudo journalctl _COMM=sudo"
alias sudoers="sudo grep -R 'sudo' /etc/sudoers*"
alias virusScan="clamscan"

# Programs
alias timer="~/Code/TerminalAlarm/build/Alarm"
alias backgroundProcesses="ps auxf"

# What I need for GIT
alias encdcr="~/Code/MassScripts/Linux/encdcr.sh"
alias getGitKey='~/Code/MassScripts/Linux/encdcr.sh -d ~/gitKey.aes && cat ~/gitKey.aes.unencrypted | wl-copy && rm ~/gitKey.aes.unencrypted'
alias flushClipboard="echo | wl-copy"
alias pushToGit="getGitKey && git push && flushClipboard"
alias gitList="git ls-files . --exclude-standard --others"


# Lazyness supplements
alias bedTime="~/Code/MassScripts/Linux/bedtime.sh"
alias bedtime="bedTime"
alias gotoScripts="cd ~/Code/MassScripts/Linux"
alias updateBedTime="updatePackages && bedTime"
alias getOSInfo="cat /etc/os-release"
alias getOSuname="uname -a"

# MISC
alias newKitty="~/Code/MassScripts/Linux/catWallpaper.sh noctalia"
alias changeWallpaper="~/Code/MassScripts/Linux/changeWallpaper.sh /mnt/HDD/Wallpapers noctalia"
alias changeWallpaperRandom="changeWallpaper -r"
alias listAppImages="ls -d -1 ~/Programs/AppImages/**/*.AppImage"
alias bedrock="~/Programs/AppImages/bed*"
alias ff="fastfetch"
alias whyCrash="journalctl -b -1 -p 3" # For previous boot's systemd journal
alias whyKrash="journalctl -k -b -1" # for kernel messages
alias whyFreeze="journalctl -b -1 -n 50 --no-pager" # to see generalisation for freeze (writing these why's as an information gatherer for broadcom driver failure)
alias bootHistory="last -x | head -n 15"
alias killWindow="hyprctl kill"
alias pacnew="sudo find /etc -name '*.pacnew' 2>/dev/null"
alias hyprwin="sleep 2 && hyprctl activewindow"
alias enableTeamViewer="sudo systemctl enable --now teamviewerd"
alias printPackages="begin; pacman -Qet; pacman -Qemt; pacman -Qe; end | grep -o -P '.+?(?=\s)' | sort -u "
alias logPackages="begin; pacman -Qet; pacman -Qemt; pacman -Qe; end | grep -o -P '.+?(?=\s)' | sort -u > packages"
