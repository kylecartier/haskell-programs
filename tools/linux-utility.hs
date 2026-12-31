-- Started on December 21st, 2026 in the morning

import System.IO (BufferMode(NoBuffering), hSetBuffering, stdout)
import System.Process (system)
import System.Exit (exitSuccess)
import Control.Monad (void, when)

-- Welcome!

-- Linux Utility

-- Lists options or exit

main :: IO ()
main = do

        hSetBuffering stdout NoBuffering

        putStrLn "\n---------------------------------------------------"
        putStrLn "-                                                 -"
        putStrLn "-                    Welcome!                     -"
        putStrLn "-                                                 -"
        putStrLn "-                 Linux Utility                   -"
        putStrLn "-                                                 -"
        putStrLn "-                  Categories                     -"
        putStrLn "- ----------------------------------------------- -"
        putStrLn "-             1. Administration                   -"
        putStrLn "-             2. Files and Directories            -"
        putStrLn "-             3. Networking                       -"
        putStrLn "-             4. Scripts and Configs              -"
        putStrLn "-             5. Security                         -"
        putStrLn "-             6. Utilities                        -"
        putStrLn "-                                                 -"
        putStrLn "-                Need some help?                  -"
        putStrLn "- ----------------------------------------------- -"
        putStrLn "-             0. Man Page                         -"
        putStrLn "-                                                 -"
        putStrLn "---------------------------------------------------"

        -- Prompts user to enter a category or exit

        putStr "\nChoose an option: "
        category <- getLine

        -- Administration Tools

        case category of
            "1" -> do
                putStrLn "\nAdministration Tools"
                putStrLn "-------------------------------------"
                putStrLn "1.  df"
                putStrLn "2.  echo"
                putStrLn "3.  free"
                putStrLn "4.  hostnamectl"
                putStrLn "5.  htop"
                putStrLn "6.  id"
                putStrLn "7.  localectl"
                putStrLn "8.  ls"
                putStrLn "9.  maintenance"
                putStrLn "10. package management"
                putStrLn "11. pwd"
                putStrLn "12. reboot system"
                putStrLn "13. shutdown system"
                putStrLn "14. systemctl"
                putStrLn "15. timedatectl"
                putStrLn "16. top"
                putStrLn "17. uname"
                putStrLn "18. uptime"
                putStrLn "19. user accounts"
                putStrLn "20. whoami"

                putStr "\nChoose an option: "
                admin_tool <- getLine

                case admin_tool of
                    "1" -> do
                        putStr "Enter df flag: "
                        flag <- getLine
                        if flag /= ""
                            then void (system ("df " ++ flag))
                            else void (system "df")

                    "2" -> do
                        putStr "Enter echo flag: "
                        flag <- getLine
                        if flag /= ""
                            then void (system ("echo " ++ flag))
                            else exitSuccess

                    "3" -> do
                        putStr "Enter free flag: "
                        flag <- getLine
                        if flag /= ""
                            then void (system ("free " ++ flag))
                            else void (system "free")

                    "4" -> do
                        putStr "Do you want to change the hostname of this system?: "
                        hostname_option <- getLine
                        case hostname_option of
                            "y" -> do
                                putStr "Enter the new hostname: "
                                new_hostname <- getLine
                                if new_hostname /= ""
                                    then void (system ("sudo hostnamectl set-hostname " ++ new_hostname))
                                    else exitSuccess

                            "n" -> do
                                void (system "hostnamectl")

                            _   -> exitSuccess

                    "5" -> do
                        putStr "Enter htop flag: "
                        flag <- getLine
                        if flag /= ""
                            then void (system ("htop " ++ flag))
                            else void (system "htop")

                    "6" -> do
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1. blkid"
                        putStrLn "2. id"

                        putStr "\nChoose an option: "
                        id_options <- getLine

                        case id_options of
                            "1" -> do
                                putStr "Enter blkid flag: "
                                flag <- getLine
                                if flag /= ""
                                    then void (system ("blkid " ++ flag))
                                    else void (system "blkid")

                            "2" -> do
                                putStr "Enter id flag: "
                                flag <- getLine
                                if flag /= ""
                                    then void (system ("id " ++ flag))
                                    else void (system "id")

                            _   -> exitSuccess


                    "7" -> do
                        void (system ("localectl"))   

                    "8" -> do
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1.  ls"
                        putStrLn "2.  lsblk"
                        putStrLn "3.  lscpu"
                        putStrLn "4.  lshw"
                        putStrLn "5.  lsmem"
                        putStrLn "6.  lsmod"
                        putStrLn "7.  lspci"
                        putStrLn "8.  lsusb"

                        putStr "\nChoose an option: "
                        ls_command <- getLine

                        case ls_command of
                            "1" -> do
                                putStr "Enter ls flag: "
                                flag <- getLine
                                putStr "Enter directory: "
                                directory <- getLine
                                if flag /= "" && directory /= ""
                                    then void (system ("ls " ++ flag ++ " " ++ directory))
                                    else if flag == "" && directory /= ""
                                    then void (system ("ls " ++ directory))
                                    else if flag /= "" && directory == ""
                                    then void (system ("ls " ++ flag))
                                    else void (system ("ls"))

                            "2" -> do
                                putStr "Enter lsblk flag: "
                                flag <- getLine
                                if flag /= ""
                                    then void (system ("lsblk " ++ flag))
                                    else void (system ("lsblk"))

                            "3" -> do
                                putStr "Enter lscpu flag: "
                                flag <- getLine
                                if flag /= ""
                                    then void (system ("lscpu " ++ flag))
                                    else void (system ("lscpu"))

                            "4" -> do
                                putStrLn "\nCommands"
                                putStrLn "-------------------------------------"
                                putStrLn "1. install lshw"
                                putStrLn "2. run lshw"
                                putStrLn "3. uninstall lshw"

                                putStr "\nChoose an option: "
                                lshw_option <- getLine

                                case lshw_option of
                                    "1" -> do
                                        putStrLn "\nPackage Managers"
                                        putStrLn "-------------------------------------"
                                        putStrLn "1. apt"
                                        putStrLn "2. dnf"
                                        putStrLn "3. pacman"

                                        putStr "\nChoose an option: "
                                        package_manager <- getLine

                                        case package_manager of
                                            "1" -> void (system ("sudo apt install lshw"))

                                            "2" -> void (system ("sudo dnf install lshw"))

                                            "3" -> void (system ("sudo pacman -S lshw"))

                                            _   -> exitSuccess

                                    "2" -> do
                                        putStr "Enter lshw flag: "
                                        flag <- getLine
                                        if flag /= ""
                                            then void (system ("sudo lshw " ++ flag))
                                            else void (system ("sudo lshw"))

                                    "3" -> do
                                        putStrLn "\nPackage Managers"
                                        putStrLn "-------------------------------------"
                                        putStrLn "1. apt"
                                        putStrLn "2. dnf"
                                        putStrLn "3. pacman"

                                        putStr "\nChoose an option: "
                                        package_manager <- getLine

                                        case package_manager of
                                            "1" -> void (system ("sudo apt remove lshw"))

                                            "2" -> void (system ("sudo dnf remove lshw"))

                                            "3" -> void (system ("sudo pacman -Rns lshw"))

                                            _   -> exitSuccess

                                    _   -> exitSuccess

                            "5" -> do
                                putStr "Enter lsmem flag: "
                                flag <- getLine
                                if flag /= ""
                                    then void (system ("lsmem " ++ flag))
                                    else void (system ("lsmem"))

                            "6" -> void (system ("lsmod"))

                            "7" -> do 
                                putStr "Enter lspci flag: "
                                flag <- getLine
                                if flag /= ""
                                    then void (system ("lspci " ++ flag))
                                    else void (system ("lspci"))

                            "8" -> do
                                putStr "Enter lsusb flag: "
                                flag <- getLine
                                if flag /= ""
                                    then void (system ("lsusb " ++ flag))
                                    else void (system ("lsusb"))

                            _   -> exitSuccess

                    "9" -> do
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1.  dmesg"
                        putStrLn "2.  history"
                        putStrLn "3.  journalctl"
                        putStrLn "4.  list available shells (change shell too!)"
                        putStrLn "5.  nmcli"
                        putStrLn "6.  search for packages"
                        putStrLn "7.  ssh"
                        putStrLn "8.  timeshift"
                        putStrLn "9.  update repositories, upgrade packages, and remove no longer needed packages"
                        putStrLn "10. verify currently installed distribution"
                        putStrLn "11. version of a package"
                        putStrLn "12. visudo"

                        putStr "\nChoose an option: "
                        maintenance_command <- getLine

                        case maintenance_command of
                            "1" -> do
                                putStr "Enter dmesg flag: "
                                flag <- getLine
                                if flag /= ""
                                    then void (system ("sudo dmesg " ++ flag))
                                    else void (system ("sudo dmesg"))           

                            "2" -> do
                                putStrLn "\nCommands"
                                putStrLn "-------------------------------------"
                                putStrLn "1. clear out .bash_history"
                                putStrLn "2. history"
                                putStrLn "3. history with numbers"
                                putStrLn "4. search for sudo history commands via journalctl"

                                putStr "\nChoose an option: "
                                history_command <- getLine

                                case history_command of
                                    "1" -> void (system ("history -c && > $HOME/.bash_history"))

                                    "2" -> void (system ("cat $HOME/.bash_history"))

                                    "3" -> void (system ("cat -n $HOME/.bash_history"))

                                    "4" -> void (system ("sudo journalctl -t sudo"))

                                    _   -> exitSuccess

                            "3" -> do
                                putStr "Enter journalctl flag: "
                                flag <- getLine
                                putStr "Enter service: "
                                service <- getLine
                                if flag /= "" && service /= ""
                                    then void (system ("sudo journalctl " ++ flag ++ " " ++ service))
                                    else if flag /= "" && service == ""
                                    then void (system ("sudo journalctl " ++ flag))
                                    else if flag == "" && service == ""
                                    then void (system ("sudo journalctl"))
                                    else exitSuccess

                            "4" -> do
                                void (system ("cat /etc/shells"))
                                putStrLn " "
                                void (system ("echo Current shell:"))
                                void (system ("echo $SHELL"))
                                putStrLn " "
                                putStr "Change login shell?: "
                                chsh_or_not <- getLine
                                case chsh_or_not of
                                    "y" -> do
                                        putStr "Change shell to: "
                                        shell <- getLine
                                        if shell /= ""
                                            then do 
                                            void (system ("chsh -s " ++ shell))
                                            void (system ("shutdown -r 1"))
                                            void (system ("echo " ++ shell ++ " will be the login shell upon reboot!"))
                                            else exitSuccess
                                    _   -> exitSuccess

                            "5" -> do
                                putStrLn "\nCommands"
                                putStrLn "-------------------------------------"
                                putStrLn "1. install nmcli (network-manager)"
                                putStrLn "2. options"
                                putStrLn "3. uninstall nmcli (network-manager)"
                        
                                putStr "\nChoose an option: "
                                nmcli_command <- getLine

                                case nmcli_command of
                                    "1" -> do
                                        putStrLn "\nPackage Managers"
                                        putStrLn "-------------------------------------"
                                        putStrLn "1. apt"
                                        putStrLn "2. dnf"
                                        putStrLn "3. pacman"

                                        putStr "\nChoose an option: "
                                        package_manager <- getLine

                                        case package_manager of 
                                            "1" -> do
                                                void (system ("sudo apt install network-manager"))
                                                void (system ("sudo systemctl enable --now NetworkManager"))
                                                void (system ("sudo systemctl is-active NetworkManager && sudo systemctl is-enabled NetworkManager"))

                                            "2" -> do
                                                void (system ("sudo dnf install network-manager"))
                                                void (system ("sudo systemctl enable --now NetworkManager"))
                                                void (system ("sudo systemctl is-active NetworkManager && sudo systemctl is-enabled NetworkManager"))

                                            "3" -> do
                                                void (system ("sudo pacman -S network-manager"))
                                                void (system ("sudo systemctl enable --now NetworkManager"))
                                                void (system ("sudo systemctl is-active NetworkManager && sudo systemctl is-enabled NetworkManager"))

                                            _   -> exitSuccess

                                    "2" -> do
                                        putStrLn "\nCommands"
                                        putStrLn "-------------------------------------"
                                        putStrLn "1. connection show"
                                        putStrLn "2. device status"
                                        putStrLn "3. put interface down"
                                        putStrLn "4. put interface up"

                                        putStr "\nChoose an option: "
                                        nmcli_options_command <- getLine

                                        case nmcli_options_command of
                                            "1" -> do 
                                                void (system ("nmcli connection show"))

                                            "2" -> do
                                                void (system ("nmcli device status"))

                                            "3" -> do
                                                void (system ("nmcli device status"))
                                                putStr "\nEnter interface: "
                                                interface <- getLine
                                                if interface /= "" && interface /= "lo"
                                                    then void (system ("nmcli device disconnect " ++ interface))
                                                    else exitSuccess

                                            "4" -> do
                                                void (system ("nmcli device status"))
                                                putStr "\nEnter interface: "
                                                interface <- getLine
                                                if interface /= "" && interface /= "lo"
                                                    then void (system ("nmcli device connect " ++ interface))
                                                    else exitSuccess

                                            _   -> exitSuccess        

                                    "3" -> do
                                        putStrLn "\nPackage Managers"
                                        putStrLn "-------------------------------------"
                                        putStrLn "1. apt"
                                        putStrLn "2. dnf"
                                        putStrLn "3. pacman"

                                        putStr "\nChoose an option: "
                                        package_manager <- getLine

                                        case package_manager of 
                                            "1" -> void (system ("sudo apt remove network-manager"))

                                            "2" -> void (system ("sudo dnf remove network-manager"))

                                            "3" -> void (system ("sudo pacman -Rns network-manager"))

                                            _   -> exitSuccess

                                    _   -> exitSuccess

                            "6" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"

                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case package_manager of
                                    "1" -> do
                                        putStr "Enter name of package to search: "
                                        package <- getLine
                                        if package /= ""
                                            then void (system ("apt search " ++ package))
                                            else exitSuccess

                                    "2" -> do 
                                        putStr "Enter name of package to search: "
                                        package <- getLine
                                        if package /= ""
                                            then void (system ("dnf search " ++ package))
                                            else exitSuccess

                                    "3" -> do 
                                        putStr "Enter name of package to search: "
                                        package <- getLine
                                        if package /= ""
                                            then void (system ("pacman -Ss " ++ package))
                                            else exitSuccess

                                    _   -> exitSuccess

                            "7" -> do
                                putStrLn "\nCommands"
                                putStrLn "-------------------------------------"
                                putStrLn "1. ssh service"
                                putStrLn "2. ssh socket"

                                putStr "\nChoose an option: "
                                ssh_option <- getLine

                                case ssh_option of
                                    "1" -> do
                                        putStrLn "\nCommands"
                                        putStrLn "-------------------------------------"
                                        putStrLn "1. disable ssh service"
                                        putStrLn "2. enable ssh service"
                                        putStrLn "3. identify status of ssh service"
                                        putStrLn "4. install ssh service"
                                        putStrLn "5. run ssh service"
                                        putStrLn "6. start ssh service"
                                        putStrLn "7. stop ssh service"
                                        putStrLn "8. uninstall ssh service"

                                        putStr "\nChoose an option: "
                                        ssh_command <- getLine

                                        case ssh_command of
                                            "1" -> void (system ("sudo systemctl disable ssh"))

                                            "2" -> void (system ("sudo systemctl enable ssh"))

                                            "3" -> do 
                                                void (system ("sudo systemctl is-active ssh")) 
                                                void (system ("sudo systemctl is-enabled ssh"))

                                            "4" -> do
                                                putStrLn "\nPackage Managers"
                                                putStrLn "-------------------------------------"
                                                putStrLn "1. apt"
                                                putStrLn "2. dnf"
                                                putStrLn "3. pacman"

                                                putStr "\nChoose an option: "
                                                package_manager <- getLine

                                                case package_manager of
                                                    "1" -> void (system ("sudo apt install ssh"))

                                                    "2" -> void (system ("sudo dnf install ssh"))

                                                    "3" -> void (system ("sudo pacman -S ssh"))

                                                    _   -> exitSuccess

                                            "5" -> do
                                                putStr "What is the username?: "
                                                username <- getLine
                                                putStr "What is the ip address?: "
                                                ip_address <- getLine
                                                if username /= "" && ip_address /= ""
                                                    then void (system ("ssh " ++ username ++ "@" ++ ip_address))
                                                    else exitSuccess

                                            "6" -> void (system ("sudo systemctl start ssh"))

                                            "7" -> void (system ("sudo systemctl stop ssh"))
                                                
                                            "8" -> do
                                                putStrLn "\nPackage Managers"
                                                putStrLn "-------------------------------------"
                                                putStrLn "1. apt"
                                                putStrLn "2. dnf"
                                                putStrLn "3. pacman"

                                                putStr "\nChoose an option: "
                                                package_manager <- getLine

                                                case package_manager of
                                                    "1" -> void (system ("sudo apt remove ssh"))

                                                    "2" -> void (system ("sudo dnf remove ssh"))

                                                    "3" -> void (system ("sudo pacman -Rns ssh"))

                                                    _   -> exitSuccess

                                            _   -> exitSuccess

                                    "2" -> do 
                                        putStrLn "\nCommands"
                                        putStrLn "-------------------------------------"
                                        putStrLn "1. disable ssh socket"
                                        putStrLn "2. enable ssh socket"
                                        putStrLn "3. identify status of ssh socket"
                                        putStrLn "4. start ssh socket"
                                        putStrLn "5. stop ssh socket"     

                                        putStr "\nChoose an option: "
                                        ssh_socket <- getLine
                                        
                                        case ssh_socket of
                                            "1" -> void (system ("sudo systemctl disable ssh.socket"))

                                            "2" -> void (system ("sudo systemctl enable ssh.socket"))

                                            "3" -> do
                                                void (system ("sudo systemctl is-active ssh.socket"))
                                                void (system ("sudo systemctl is-enabled ssh.socket"))

                                            "4" -> void (system ("sudo systemctl start ssh.socket"))

                                            "5" -> void (system ("sudo systemctl stop ssh.socket"))

                                            _   -> exitSuccess

                                    _   -> exitSuccess

                            "8" -> do
                                putStrLn "\nCommands"
                                putStrLn "-------------------------------------"
                                putStrLn "1. Installation"
                                putStrLn "2. Options"
                                putStrLn "3. Uninstall"
                                putStrLn " "
                                putStrLn "Need some help?"
                                putStrLn "-------------------------------------"
                                putStrLn "0. Man Page"

                                putStr "\nChoose an option: "
                                timeshift_command <- getLine

                                case timeshift_command of
                                    "1" -> do
                                        putStrLn "\nPackage Managers"
                                        putStrLn "-------------------------------------"
                                        putStrLn "1. apt"
                                        putStrLn "2. dnf"
                                        putStrLn "3. pacman"

                                        putStr "\nChoose an option: "
                                        package_manager <- getLine

                                        case package_manager of
                                            "1" -> void (system ("sudo apt install timeshift"))

                                            "2" -> void (system ("sudo dnf install timeshift"))
                                            
                                            "3" -> void (system ("sudo pacman -S timeshift"))

                                            _   -> exitSuccess

                                    "2" -> do
                                        putStrLn "\nOptions"
                                        putStrLn "-------------------------------------"
                                        putStrLn "1. check timeshift status"
                                        putStrLn "2. delete snapshots"
                                        putStrLn "3. list snapshots"
                                        putStrLn "4. restore to a snapshot"
                                        putStrLn "5. show timeshift version"

                                        putStr "\nChoose an option: "
                                        options_command <- getLine

                                        case options_command of
                                            "1" -> void (system ("sudo timeshift --check"))

                                            "2" -> do
                                                putStrLn "\nCommands"
                                                putStrLn "-------------------------------------"
                                                putStrLn "1. delete a snapshot"
                                                putStrLn "2. delete all snapshots"

                                                putStr "\nChoose an option: "
                                                delete_command <- getLine

                                                case delete_command of
                                                    "1" -> void (system ("sudo timeshift --delete"))

                                                    "2" -> void (system ("sudo timeshift --delete-all"))

                                                    _   -> exitSuccess

                                            "3" -> void (system ("sudo timeshift --list"))

                                            "4" -> void (system ("sudo timeshift --restore"))

                                            "5" -> void (system ("timeshift --version"))

                                            _   -> exitSuccess

                                    "3" -> do
                                        putStrLn "\nPackage Managers"
                                        putStrLn "-------------------------------------"
                                        putStrLn "1. apt"
                                        putStrLn "2. dnf"
                                        putStrLn "3. pacman"

                                        putStr "\nChoose an option: "
                                        package_manager <- getLine

                                        case package_manager of
                                            "1" -> void (system ("sudo apt remove timeshift && sudo apt autoremove"))

                                            "2" -> void (system ("sudo dnf remove timeshift && sudo dnf autoremove"))
                                                
                                            "3" -> void (system ("sudo pacman -Rns timeshift"))

                                            _   -> exitSuccess

                                    "0" -> void (system ("sudo timeshift"))     

                                    _   -> exitSuccess

                            "9" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman" 
                        
                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case package_manager of
                                    "1" -> do
                                        void (system ("sudo apt update && sudo apt upgrade"))
                                        void (system ("sudo apt autoremove"))

                                    "2" -> do
                                        void (system ("sudo dnf update && sudo dnf autoremove"))

                                    "3" -> do
                                        void (system ("sudo pacman -Syu"))
                                        void (system ("sudo pacman -Rns $(pacman -Qtdq)"))

                                    _   -> exitSuccess

                            "10" -> do
                                void (system ("cat /etc/os-release"))

                            "11" -> do
                                putStr "Enter package: "
                                package <- getLine
                                if package /= ""
                                    then void (system (package ++ " --version"))
                                    else exitSuccess

                            "12" -> do
                                putStr "Check status?: "
                                visudo_status <- getLine
                                putStr "Edit visudo?: "
                                visudo_edit <- getLine
                                if visudo_status == "y" && visudo_edit == "n"
                                    then void (system ("sudo visudo -c"))
                                    else if visudo_status == "n" && visudo_edit == "y"
                                    then void (system ("sudo visudo"))
                                    else exitSuccess

                            _   -> exitSuccess

                    "10" -> do
                        putStrLn "\nPackage Format"
                        putStrLn "-------------------------------------"
                        putStrLn "1. flatpak"
                        putStrLn "2. package managers"
                        putStrLn "3. snap"
                        putStrLn "4. yay (aur)"

                        putStr "\nChoose an option: "
                        package_format <- getLine

                        case package_format of                 
                            "1" -> do
                                putStr "Is flathub installed?: "
                                flatpak_installed <- getLine
                                
                                case flatpak_installed of
                                    "y" -> do
                                        putStr "Do you want to update flatpaks?: "
                                        update <- getLine
                                        putStr "Do you want to list flatpaks?: "
                                        list <- getLine
                                        if update == "y" && list == "n"
                                            then void (system ("flatpak update"))
                                            else if update == "n" && list == "y"
                                            then void (system ("flatpak list"))
                                            else if update == "y" && list == "y"
                                            then void (system ("flatpak update && flatpak list"))
                                            else exitSuccess

                                    "n" -> do
                                        let debian_distros :: [String]
                                            debian_distros = "ubuntu" : "debian" : "raspberry pi" : []
                                        let no_setup :: [String]
                                            no_setup = "linux mint" : "manjaro" : "fedora" : "pop!_os" : "zorin os" : []
                                        putStr "What distribution is installed?: "
                                        distribution <- getLine
                                        if distribution `elem` debian_distros 
                                            then do 
                                            void (system ("sudo apt install flatpak"))
                                            void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                            else if distribution == "endeavouros"
                                            then do 
                                            void (system ("sudo pacman -S flatpak"))
                                            void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                            else if distribution == "rocky"
                                            then do 
                                            void (system ("sudo dnf install flatpak"))
                                            void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                            else if distribution `elem` no_setup
                                            then putStrLn "There is no need for setup."
                                            else exitSuccess

                                    _   -> exitSuccess

                            "2" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"

                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case (package_manager) of                                               
                                    "1" -> do
                                        putStr "Enter name of package: "
                                        package <- getLine
                                        putStr "Want to install or remove package?: "
                                        command <- getLine
                                        if command == "install" && package /= ""
                                            then void (system ("sudo apt install " ++ package))
                                            else if command == "remove" && package /= ""
                                            then void (system ("sudo apt remove " ++ package))
                                            else exitSuccess

                                    "2" -> do
                                        putStr "Enter name of package: "
                                        package <- getLine
                                        putStr "Want to install or remove package?: "
                                        command <- getLine
                                        if command == "install" && package /= ""
                                            then void (system ("sudo dnf install " ++ package))
                                            else if command == "remove" && package /= ""
                                            then void (system ("sudo dnf remove " ++ package))
                                            else exitSuccess

                                    "3" -> do
                                        putStr "Enter name of package: "
                                        package <- getLine
                                        putStr "Want to install or remove package?: "
                                        command <- getLine
                                        if command == "install" && package /= ""
                                            then void (system ("sudo pacman -S " ++ package))
                                            else if command == "remove" && package /= ""
                                            then void (system ("sudo pacman -Rns " ++ package))
                                            else exitSuccess
                                    
                                    _   -> exitSuccess

                            "3" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"

                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case package_manager of
                                    "1" -> do
                                        putStr "Is snapd installed?: "
                                        snapd_installed <- getLine

                                        case snapd_installed of
                                            "y" -> do
                                                putStr "Do you want to update snaps?: "
                                                update <- getLine
                                                putStr "Do you want to list snaps?: "
                                                list <- getLine
                                                if update == "y" && list == "n"
                                                    then void (system ("sudo snap refresh"))
                                                    else if update == "n" && list == "y"
                                                    then void (system ("snap list"))
                                                    else exitSuccess
                                        
                                            "n" -> do
                                                void (system ("sudo apt install snapd"))

                                            _   -> exitSuccess

                                    "2" -> do
                                        putStr "Is snapd installed?: "
                                        snapd_installed <- getLine

                                        case snapd_installed of
                                            "y" -> do
                                                void (system ("snap list"))

                                            "n" -> do
                                                void (system ("sudo dnf install snapd"))

                                            _   -> exitSuccess

                                    "3" -> do
                                        putStr "Is snapd installed?: "
                                        snapd_installed <- getLine

                                        case snapd_installed of
                                            "y" -> do
                                                void (system ("snap list"))

                                            "n" -> do
                                                void (system ("sudo pacman -S snapd"))

                                            _   -> exitSuccess  

                                    _   -> exitSuccess

                            "4" -> do
                                putStr "Do you have yay installed?: "
                                yay <- getLine
                                case yay of
                                    "y" -> do
                                        putStr "Update aur packages?: "
                                        update <- getLine
                                        putStr "Install aur packages?: "
                                        install <- getLine
                                        putStr "What packages do you want to install?: "
                                        packages <- getLine
                                        if update == "y" && install == "n" && packages == ""
                                            then void (system ("yay -Sua"))
                                            else if update == "n" && install == "y" && packages /= ""
                                            then void (system ("yay -S " ++ packages)) 
                                            else exitSuccess

                                    "n" -> do 
                                        putStr "Do you want to install yay?: "     
                                        install_yay <- getLine
                                        case install_yay of 
                                            "y" -> do 
                                                void (system ("sudo pacman -S --needed git base-devel"))
                                                void (system ("git clone https://aur.archlinux.org/yay.git && cd yay && makepkg -si && cd .."))
                                                putStrLn "Yay is now installed!"
                                                void (system ("yay --version"))

                                            "n" -> do
                                                putStrLn "Yay won't be installed."
                                                exitSuccess

                                            _   -> exitSuccess                                             

                                    _   -> exitSuccess
                                
                            _   -> exitSuccess

                    "11" -> do
                        void (system ("pwd"))

                    "12" -> do
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1. minutes"
                        putStrLn "2. time"

                        putStr "\nChoose an option: "
                        minutes_time <- getLine

                        case minutes_time of
                            "1" -> do
                                putStr "Enter minutes: "
                                minutes <- getLine 
                                if ':' `notElem` minutes && minutes /= ""  
                                    then void (system ("sudo shutdown -r " ++ minutes))
                                    else if ':' `elem` minutes && minutes /= ""
                                    then putStrLn "Minutes is not in the correct format."
                                    else void (system ("sudo reboot now"))

                            "2" -> do
                                putStr "Enter time: "
                                time <- getLine 
                                if ':' `elem` time && time /= ""  
                                    then void (system ("sudo shutdown -r " ++ time))
                                    else if ':' `notElem` time && time /= ""
                                    then putStrLn "Time is not in the correct format." 
                                    else void (system ("sudo reboot now"))                                 

                            _   -> exitSuccess 

                    "13" -> do
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1. minutes"
                        putStrLn "2. time"

                        putStr "\nChoose an option: "
                        minutes_time <- getLine

                        case minutes_time of
                            "1" -> do
                                putStr "Enter minutes: "
                                minutes <- getLine 
                                if ':' `notElem` minutes && minutes /= ""  
                                    then void (system ("sudo shutdown -h " ++ minutes))
                                    else if ':' `elem` minutes && minutes /= ""
                                    then putStrLn "Minutes is not in the correct format."
                                    else void (system ("sudo shutdown now"))

                            "2" -> do
                                putStr "Enter time: "
                                time <- getLine 
                                if ':' `elem` time && time /= ""  
                                    then void (system ("sudo shutdown -h " ++ time))
                                    else if ':' `notElem` time && time /= ""
                                    then putStrLn "Time is not in the correct format."
                                    else void (system ("sudo shutdown now"))                                     

                            _   -> exitSuccess 

                    "14" -> do 
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1.  disable service"
                        putStrLn "2.  enable service"
                        putStrLn "3.  is-active"
                        putStrLn "4.  is-enabled"
                        putStrLn "5.  mask service"
                        putStrLn "6.  reload service"
                        putStrLn "7.  restart service"
                        putStrLn "8.  start service"
                        putStrLn "9.  status of service"
                        putStrLn "10. stop service"
                        putStrLn "11. unmask service"
                        putStrLn "12. version of systemctl"
                        putStrLn "13. --full"

                        putStr "\nChoose an option: "
                        system_ctl <- getLine

                        case system_ctl of
                            "1" -> do
                                putStr "Enter service: "
                                service <- getLine
                                if service /= ""
                                    then void (system ("sudo systemctl disable " ++ service))
                                    else exitSuccess

                            "2" -> do
                                putStr "Enter service: "
                                service <- getLine
                                if service /= ""
                                    then void (system ("sudo systemctl enable " ++ service))
                                    else exitSuccess

                            "3" -> do
                                putStr "Enter service: "
                                service <- getLine
                                if service /= ""
                                    then void (system ("sudo systemctl is-active " ++ service))
                                    else exitSuccess

                            "4" -> do 
                                putStr "Enter service: "
                                service <- getLine
                                if service /= ""
                                    then void (system ("sudo systemctl is-enabled " ++ service))
                                    else exitSuccess

                            "5" -> do
                                putStr "Enter service: "
                                service <- getLine
                                if service /= ""
                                    then void (system ("sudo systemctl mask " ++ service))
                                    else exitSuccess

                            "6" -> do 
                                putStr "Enter service: "
                                service <- getLine
                                if service /= ""
                                    then void (system ("sudo systemctl reload " ++ service))
                                    else exitSuccess

                            "7" -> do 
                                putStr "Enter service: "
                                service <- getLine
                                if service /= ""
                                    then void (system ("sudo systemctl restart " ++ service))
                                    else exitSuccess

                            "8" -> do 
                                putStr "Enter service: "
                                service <- getLine
                                if service /= ""
                                    then void (system ("sudo systemctl start " ++ service))
                                    else exitSuccess

                            "9" -> do
                                putStr "Enter service: "
                                service <- getLine
                                if service /= ""
                                    then void (system ("sudo systemctl status " ++ service))
                                    else exitSuccess

                            "10" -> do
                                putStr "Enter service: "
                                service <- getLine
                                if service /= ""
                                    then void (system ("sudo systemctl stop " ++ service))
                                    else exitSuccess

                            "11" -> do
                                putStr "Enter service: "
                                service <- getLine
                                if service /= ""
                                    then void (system ("sudo systemctl unmask " ++ service))
                                    else exitSuccess

                            "12" -> do
                                void (system ("sudo systemctl --version"))

                            "13" -> do
                                putStr "Search for a service?: "
                                service <- getLine
                                case service of 
                                    _service | service == "Y" || service == "y" -> do
                                        putStr "Enter service: "
                                        service_name <- getLine
                                        if service_name /= ""
                                            then void (system ("sudo systemctl --full | grep -n " ++ service_name))
                                            else exitSuccess
                                    _service | service == "N" || service == "n" -> do
                                        void (system ("sudo systemctl --full | cat -n | less"))

                                    _                                           -> exitSuccess

                            _   -> exitSuccess

                    "15" -> do  
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1. disable ntp"
                        putStrLn "2. enable ntp"
                        putStrLn "3. list timezones"
                        putStrLn "4. set timezone"

                        putStr "\nChoose an option: "
                        tdctl <- getLine

                        case tdctl of 
                            "1" -> void (system ("sudo timedatectl set-ntp false"))

                            "2" -> void (system ("sudo timedatectl set-ntp true"))

                            "3" -> void (system ("timedatectl list-timezones"))

                            "4" -> do 
                                let timezones :: [String]
                                    timezones = "Africa/Abidjan"                 :
                                                "Africa/Accra"                   :
                                                "Africa/Addis_Ababa"             :
                                                "Africa/Algiers"                 :
                                                "Africa/Asmara"                  :  
                                                "Africa/Bamako"                  :
                                                "Africa/Bangui"                  :
                                                "Africa/Banjul"                  :
                                                "Africa/Bissau"                  :
                                                "Africa/Blantyre"                :
                                                "Africa/Brazzaville"             :
                                                "Africa/Bujumbura"               :
                                                "Africa/Cairo"                   : 
                                                "Africa/Casablanca"              :
                                                "Africa/Ceuta"                   :
                                                "Africa/Conakry"                 :
                                                "Africa/Dakar"                   :
                                                "Africa/Dar_es_Salaam"           :
                                                "Africa/Djibouti"                :
                                                "Africa/Douala"                  :
                                                "Africa/El_Aaiun"                :
                                                "Africa/Freetown"                :
                                                "Africa/Gaborone"                :
                                                "Africa/Harare"                  :
                                                "Africa/Johannesburg"            :
                                                "Africa/Juba"                    :
                                                "Africa/Kampala"                 :
                                                "Africa/Khartoum"                :
                                                "Africa/Kigali"                  :
                                                "Africa/Kinshasa"                :
                                                "Africa/Lagos"                   :
                                                "Africa/Libreville"              :
                                                "Africa/Lome"                    :
                                                "Africa/Luanda"                  :
                                                "Africa/Lubumbashi"              :
                                                "Africa/Lusaka"                  :
                                                "Africa/Malabo"                  :
                                                "Africa/Maputo"                  :
                                                "Africa/Maseru"                  :
                                                "Africa/Mbabane"                 :
                                                "Africa/Mogadishu"               :
                                                "Africa/Monrovia"                :
                                                "Africa/Nairobi"                 :
                                                "Africa/Ndjamena"                :
                                                "Africa/Niamey"                  :
                                                "Africa/Nouakchott"              :
                                                "Africa/Ouagadougou"             :
                                                "Africa/Porto-Novo"              :
                                                "Africa/Sao_Tome"                :
                                                "Africa/Timbuktu"                :
                                                "Africa/Tripoli"                 :
                                                "Africa/Tunis"                   :
                                                "Africa/Windhoek"                :
                                                "America/Adak"                   :
                                                "America/Anchorage"              :
                                                "America/Anguilla"               :
                                                "America/Antigua"                :
                                                "America/Araguaina"              :
                                                "America/Argentina/Buenos_Aires" :
                                                "America/Argentina/Catamarca"    :
                                                "America/Argentina/Cordoba"      :
                                                "America/Argentina/Jujuy"        :
                                                "America/Argentina/La_Rioja"     :
                                                "America/Argentina/Mendoza"      :
                                                "America/Argentina/Rio_Gallegos" :
                                                "America/Argentina/Salta"        :
                                                "America/Argentina/San_Juan"     :
                                                "America/Argentina/San_Luis"     :
                                                "America/Argentina/Tucuman"      :
                                                "America/Argentina/Ushuaia"      :
                                                "America/Aruba"                  :
                                                "America/Asuncion"               :
                                                "America/Atikokan"               :
                                                "America/Atka"                   :
                                                "America/Bahia"                  :
                                                "America/Bahia_Banderas"         :
                                                "America/Barbados"               :
                                                "America/Belem"                  :
                                                "America/Belize"                 :
                                                "America/Blanc-Sablon"           :
                                                "America/Boa_Vista"              :
                                                "America/Bogota"                 :
                                                "America/Boise"                  :
                                                "America/Cambridge_Bay"          :
                                                "America/Campo_Grande"           :
                                                "America/Cancun"                 :
                                                "America/Caracas"                :
                                                "America/Cayenne"                :
                                                "America/Cayman"                 :
                                                "America/Chicago"                :
                                                "America/Chihuahua"              :
                                                "America/Ciudad_Juarez"          :
                                                "America/Coral_Harbour"          :
                                                "America/Costa_Rica"             :
                                                "America/Coyhaique"              :
                                                "America/Creston"                :
                                                "America/Cuiaba"                 :
                                                "America/Curacao"                :
                                                "America/Danmarkshavn"           :
                                                "America/Dawson"                 :
                                                "America/Dawson_Creek"           :
                                                "America/Denver"                 :
                                                "America/Detroit"                :
                                                "America/Dominica"               :
                                                "America/Edmonton"               :
                                                "America/Eirunepe"               :
                                                "America/El_Salvador"            :
                                                "America/Ensenada"               :
                                                "America/Fort_Nelson"            :
                                                "America/Fortaleza"              :
                                                "America/Glace_Bay"              :
                                                "America/Goose_Bay"              :
                                                "America/Grand_Turk"             :
                                                "America/Grenada"                :
                                                "America/Guadeloupe"             :
                                                "America/Guatemala"              :
                                                "America/Guayaquil"              :
                                                "America/Guyana"                 :
                                                "America/Halifax"                :
                                                "America/Havana"                 :
                                                "America/Hermosillo"             :
                                                "America/Indiana/Indianapolis"   :
                                                "America/Indiana/Knox"           :
                                                "America/Indiana/Marengo"        :
                                                "America/Indiana/Petersburg"     :
                                                "America/Indiana/Tell_City"      :
                                                "America/Indiana/Vevay"          :
                                                "America/Indiana/Vincennes"      :
                                                "America/Indiana/Winamac"        :
                                                "America/Inuvik"                 :
                                                "America/Iqaluit"                :
                                                "America/Jamaica"                :
                                                "America/Juneau"                 :
                                                "America/Kentucky/Louisville"    :
                                                "America/Kentucky/Monticello"    :
                                                "America/Kralendijk"             :
                                                "America/La_Paz"                 :
                                                "America/Lima"                   :
                                                "America/Los_Angeles"            :
                                                "America/Lower_Princes"          :
                                                "America/Maceio"                 :
                                                "America/Managua"                :
                                                "America/Manaus"                 :
                                                "America/Marigot"                :
                                                "America/Martinique"             :
                                                "America/Matamoros"              :
                                                "America/Mazatlan"               :
                                                "America/Menominee"              :
                                                "America/Merida"                 :
                                                "America/Metlakatla"             :
                                                "America/Mexico_City"            :
                                                "America/Miquelon"               :
                                                "America/Moncton"                :
                                                "America/Monterrey"              :
                                                "America/Montevideo"             :
                                                "America/Montreal"               :
                                                "America/Montserrat"             :
                                                "America/Nassau"                 :
                                                "America/New_York"               :
                                                "America/Nipigon"                :
                                                "America/Nome"                   :
                                                "America/Noronha"                :
                                                "America/North_Dakota/Beulah"    :
                                                "America/North_Dakota/Center"    :
                                                "America/North_Dakota/New_Salem" : 
                                                "America/Nuuk"                   :
                                                "America/Ojinaga"                :
                                                "America/Panama"                 :
                                                "America/Pangnirtung"            :
                                                "America/Paramaribo"             :
                                                "America/Phoenix"                :
                                                "America/Port-au-Prince"         :
                                                "America/Port_of_Spain"          :
                                                "America/Porto_Acre"             :
                                                "America/Porto_Velho"            :
                                                "America/Puerto_Rico"            :
                                                "America/Punta_Arenas"           :
                                                "America/Rainy_River"            :
                                                "America/Rankin_Inlet"           :
                                                "America/Recife"                 :
                                                "America/Regina"                 :
                                                "America/Resolute"               :
                                                "America/Rio_Branco"             :
                                                "America/Santa_Isabel"           :
                                                "America/Santarem"               :
                                                "America/Santiago"               :
                                                "America/Santo_Domingo"          :
                                                "America/Sao_Paulo"              :
                                                "America/Scoresbysund"           :
                                                "America/Shiprock"               :
                                                "America/Sitka"                  :
                                                "America/St_Barthelemy"          :
                                                "America/St_Johns"               :
                                                "America/St_Kitts"               :
                                                "America/St_Lucia"               :
                                                "America/St_Thomas"              :
                                                "America/St_Vincent"             :
                                                "America/Swift_Current"          :
                                                "America/Tegucigalpa"            :
                                                "America/Thule"                  :
                                                "America/Thunder_Bay"            :
                                                "America/Tijuana"                :
                                                "America/Toronto"                :
                                                "America/Tortola"                :
                                                "America/Vancouver"              :
                                                "America/Virgin"                 :
                                                "America/Whitehorse"             :
                                                "America/Winnipeg"               :
                                                "America/Yakutat"                :
                                                "America/Yellowknife"            :
                                                "Antarctica/Casey"               :
                                                "Antarctica/Davis"               :
                                                "Antarctica/DumontDUrville"      :
                                                "Antarctica/Macquarie"           :
                                                "Antarctica/Mawson"              :
                                                "Antarctica/McMurdo"             :
                                                "Antarctica/Palmer"              :
                                                "Antarctica/Rothera"             :
                                                "Antarctica/Syowa"               :
                                                "Antarctica/Troll"               :
                                                "Antarctica/Vostok"              :
                                                "Arctic/Longyearbyen"            :
                                                "Asia/Aden"                      :
                                                "Asia/Almaty"                    :
                                                "Asia/Amman"                     :
                                                "Asia/Anadyr"                    :
                                                "Asia/Aqtau"                     :
                                                "Asia/Aqtobe"                    :
                                                "Asia/Ashgabat"                  :
                                                "Asia/Atyrau"                    :
                                                "Asia/Baghdad"                   :
                                                "Asia/Bahrain"                   :
                                                "Asia/Baku"                      :
                                                "Asia/Bangkok"                   :
                                                "Asia/Barnaul"                   :
                                                "Asia/Beirut"                    :
                                                "Asia/Bishkek"                   :
                                                "Asia/Brunei"                    :
                                                "Asia/Chita"                     :
                                                "Asia/Choibalsan"                :
                                                "Asia/Chongqing"                 :
                                                "Asia/Colombo"                   :
                                                "Asia/Damascus"                  :
                                                "Asia/Dhaka"                     :
                                                "Asia/Dili"                      :
                                                "Asia/Dubai"                     :
                                                "Asia/Dushanbe"                  :
                                                "Asia/Famagusta"                 :
                                                "Asia/Gaza"                      :
                                                "Asia/Harbin"                    :
                                                "Asia/Hebron"                    :
                                                "Asia/Ho_Chi_Minh"               :
                                                "Asia/Hong_Kong"                 :
                                                "Asia/Hovd"                      :
                                                "Asia/Irkutsk"                   :
                                                "Asia/Istanbul"                  :
                                                "Asia/Jakarta"                   :
                                                "Asia/Jayapura"                  :
                                                "Asia/Jerusalem"                 :
                                                "Asia/Kabul"                     :
                                                "Asia/Kamchatka"                 :
                                                "Asia/Karachi"                   :
                                                "Asia/Kashgar"                   :
                                                "Asia/Kathmandu"                 :
                                                "Asia/Khandyga"                  :
                                                "Asia/Kolkata"                   :
                                                "Asia/Krasnoyarsk"               :
                                                "Asia/Kuala_Lumpur"              :
                                                "Asia/Kuching"                   :
                                                "Asia/Kuwait"                    :
                                                "Asia/Macau"                     :
                                                "Asia/Magadan"                   :
                                                "Asia/Makassar"                  :
                                                "Asia/Manila"                    :
                                                "Asia/Muscat"                    :
                                                "Asia/Nicosia"                   :
                                                "Asia/Novokuznetsk"              :
                                                "Asia/Novosibirsk"               :
                                                "Asia/Omsk"                      :
                                                "Asia/Oral"                      :
                                                "Asia/Phnom_Penh"                :
                                                "Asia/Pontianak"                 :
                                                "Asia/Pyongyang"                 :
                                                "Asia/Qatar"                     :
                                                "Asia/Qostanay"                  :
                                                "Asia/Qyzylorda"                 :
                                                "Asia/Riyadh"                    :
                                                "Asia/Sakhalin"                  :
                                                "Asia/Samarkand"                 :
                                                "Asia/Seoul"                     :
                                                "Asia/Shanghai"                  :
                                                "Asia/Singapore"                 :
                                                "Asia/Srednekolymsk"             :
                                                "Asia/Taipei"                    :
                                                "Asia/Tashkent"                  :
                                                "Asia/Tbilisi"                   :
                                                "Asia/Tehran"                    :
                                                "Asia/Tel_Aviv"                  :
                                                "Asia/Thimphu"                   :
                                                "Asia/Tokyo"                     :
                                                "Asia/Tomsk"                     :
                                                "Asia/Ulaanbaatar"               :
                                                "Asia/Urumqi"                    :
                                                "Asia/Ust-Nera"                  :
                                                "Asia/Vientiane"                 :
                                                "Asia/Vladivostok"               :
                                                "Asia/Yakutsk"                   :
                                                "Asia/Yangon"                    :
                                                "Asia/Yekaterinburg"             :
                                                "Asia/Yerevan"                   :
                                                "Atlantic/Azores"                :
                                                "Atlantic/Bermuda"               :
                                                "Atlantic/Canary"                :
                                                "Atlantic/Cape_Verde"            :
                                                "Atlantic/Faroe"                 :
                                                "Atlantic/Jan_Mayen"             :
                                                "Atlantic/Madeira"               :
                                                "Atlantic/Reykjavik"             :
                                                "Atlantic/South_Georgia"         :
                                                "Atlantic/St_Helena"             :
                                                "Atlantic/Stanley"               :
                                                "Australia/Adelaide"             :
                                                "Australia/Brisbane"             :
                                                "Australia/Broken_Hill"          :
                                                "Australia/Canberra"             :
                                                "Australia/Currie"               :
                                                "Australia/Darwin"               :
                                                "Australia/Eucla"                :
                                                "Australia/Hobart"               :
                                                "Australia/Lindeman"             :
                                                "Australia/Lord_Howe"            :
                                                "Australia/Melbourne"            :
                                                "Australia/Perth"                :
                                                "Australia/Sydney"               :
                                                "Australia/Yancowinna"           :
                                                "CET"                            :
                                                "CST6CDT"                        :
                                                "EET"                            :
                                                "EST"                            :
                                                "EST5EDT"                        :
                                                "Etc/GMT"                        :
                                                "Etc/GMT+0"                      :
                                                "Etc/GMT+1"                      :
                                                "Etc/GMT+10"                     :
                                                "Etc/GMT+11"                     :
                                                "Etc/GMT+12"                     :
                                                "Etc/GMT+2"                      :
                                                "Etc/GMT+3"                      :
                                                "Etc/GMT+4"                      :
                                                "Etc/GMT+5"                      :
                                                "Etc/GMT+6"                      :
                                                "Etc/GMT+7"                      :
                                                "Etc/GMT+8"                      :
                                                "Etc/GMT+9"                      :
                                                "Etc/GMT-0"                      :
                                                "Etc/GMT-1"                      :
                                                "Etc/GMT-10"                     :
                                                "Etc/GMT-11"                     :
                                                "Etc/GMT-12"                     :
                                                "Etc/GMT-13"                     :
                                                "Etc/GMT-14"                     :
                                                "Etc/GMT-2"                      :
                                                "Etc/GMT-3"                      :
                                                "Etc/GMT-4"                      :
                                                "Etc/GMT-5"                      :
                                                "Etc/GMT-6"                      :
                                                "Etc/GMT-7"                      :
                                                "Etc/GMT-8"                      :
                                                "Etc/GMT-9"                      :
                                                "Etc/GMT0"                       :
                                                "Etc/Greenwich"                  :
                                                "Etc/UCT"                        :
                                                "Etc/UTC"                        :
                                                "Etc/Universal"                  :
                                                "Etc/Zulu"                       :
                                                "Europe/Amsterdam"               :
                                                "Europe/Andorra"                 :
                                                "Europe/Astrakhan"               :
                                                "Europe/Athens"                  :
                                                "Europe/Belfast"                 :
                                                "Europe/Belgrade"                :
                                                "Europe/Berlin"                  :
                                                "Europe/Bratislava"              :
                                                "Europe/Brussels"                :
                                                "Europe/Bucharest"               :
                                                "Europe/Budapest"                :
                                                "Europe/Busingen"                :
                                                "Europe/Chisinau"                :
                                                "Europe/Copenhagen"              :
                                                "Europe/Dublin"                  :
                                                "Europe/Gibraltar"               : 
                                                "Europe/Guernsey"                :
                                                "Europe/Helsinki"                :
                                                "Europe/Isle_of_Man"             :
                                                "Europe/Istanbul"                :
                                                "Europe/Jersey"                  :
                                                "Europe/Kaliningrad"             :
                                                "Europe/Kirov"                   :
                                                "Europe/Kyiv"                    :
                                                "Europe/Lisbon"                  :
                                                "Europe/Ljubljana"               :
                                                "Europe/London"                  :
                                                "Europe/Luxembourg"              :
                                                "Europe/Madrid"                  :
                                                "Europe/Malta"                   :
                                                "Europe/Mariehamn"               :
                                                "Europe/Minsk"                   :
                                                "Europe/Monaco"                  :
                                                "Europe/Moscow"                  :
                                                "Europe/Nicosia"                 :
                                                "Europe/Oslo"                    :
                                                "Europe/Paris"                   :               
                                                "Europe/Podgorica"               :
                                                "Europe/Prague"                  :
                                                "Europe/Riga"                    :
                                                "Europe/Rome"                    :
                                                "Europe/Samara"                  :
                                                "Europe/San_Marino"              :
                                                "Europe/Sarajevo"                :
                                                "Europe/Saratov"                 :
                                                "Europe/Simferopol"              :
                                                "Europe/Skopje"                  :
                                                "Europe/Sofia"                   :
                                                "Europe/Stockholm"               :
                                                "Europe/Tallinn"                 :
                                                "Europe/Tirane"                  :
                                                "Europe/Tiraspol"                :
                                                "Europe/Ulyanovsk"               :
                                                "Europe/Vaduz"                   :
                                                "Europe/Vatican"                 :
                                                "Europe/Vienna"                  :
                                                "Europe/Vilnius"                 :
                                                "Europe/Volgograd"               :
                                                "Europe/Warsaw"                  :
                                                "Europe/Zagreb"                  :
                                                "Europe/Zurich"                  :
                                                "Factory"                        :
                                                "GMT"                            :
                                                "HST"                            :
                                                "Indian/Antananarivo"            :
                                                "Indian/Chagos"                  :
                                                "Indian/Christmas"               :
                                                "Indian/Cocos"                   :
                                                "Indian/Comoro"                  :
                                                "Indian/Kerguelen"               :
                                                "Indian/Mahe"                    :
                                                "Indian/Maldives"                :
                                                "Indian/Mauritius"               :
                                                "Indian/Mayotte"                 :
                                                "Indian/Reunion"                 :
                                                "MET"                            :
                                                "MST"                            :
                                                "MST7MDT"                        :
                                                "PST8PDT"                        :
                                                "Pacific/Apia"                   :
                                                "Pacific/Auckland"               :
                                                "Pacific/Bougainville"           :
                                                "Pacific/Chatham"                :
                                                "Pacific/Chuuk"                  :
                                                "Pacific/Easter"                 :
                                                "Pacific/Efate"                  :
                                                "Pacific/Fakaofo"                :
                                                "Pacific/Fiji"                   :
                                                "Pacific/Funafuti"               :
                                                "Pacific/Galapagos"              :
                                                "Pacific/Gambier"                :
                                                "Pacific/Guadalcanal"            :
                                                "Pacific/Guam"                   :
                                                "Pacific/Honolulu"               :
                                                "Pacific/Johnston"               :
                                                "Pacific/Kanton"                 :
                                                "Pacific/Kiritimati"             :
                                                "Pacific/Kosrae"                 :
                                                "Pacific/Kwajalein"              :
                                                "Pacific/Majuro"                 :
                                                "Pacific/Marquesas"              :
                                                "Pacific/Midway"                 :
                                                "Pacific/Nauru"                  :
                                                "Pacific/Niue"                   :
                                                "Pacific/Norfolk"                :
                                                "Pacific/Noumea"                 :
                                                "Pacific/Pago_Pago"              :
                                                "Pacific/Palau"                  :
                                                "Pacific/Pitcairn"               :
                                                "Pacific/Pohnpei"                :
                                                "Pacific/Port_Moresby"           :
                                                "Pacific/Rarotonga"              :
                                                "Pacific/Saipan"                 :
                                                "Pacific/Samoa"                  :
                                                "Pacific/Tahiti"                 :
                                                "Pacific/Tarawa"                 :
                                                "Pacific/Tongatapu"              :
                                                "Pacific/Wake"                   :
                                                "Pacific/Wallis"                 :
                                                "Pacific/Yap"                    :
                                                "UTC"                            :
                                                "WET"                            :
                                                []

                                putStr "Enter timezone: "
                                timezone <- getLine
                                case timezone of
                                    _result_of_command | timezone `elem` timezones && timezone /= ""    -> void (system ("sudo timedatectl set-timezone " ++ timezone ++ " && echo " ++ timezone ++ " is now your new timezone!"))
                                
                                    _result_of_command | timezone `notElem` timezones && timezone /= "" ->  void (system ("timedatectl"))

                                    _                                                                   -> exitSuccess
                           
                            _   -> exitSuccess

                    "16" -> do
                        putStr "Enter top flag: "
                        flag <- getLine
                        if flag /= ""
                            then void (system ("top " ++ flag))
                            else void (system ("top"))

                    "17" -> do
                        putStr "Enter uname flag: "
                        flag <- getLine
                        if flag /= ""
                            then void (system ("uname " ++ flag))
                            else void (system ("uname"))
    
                    "18" -> do
                        putStr "Enter uptime flag: "
                        flag <- getLine
                        if flag /= ""
                            then void (system ("uptime " ++ flag))
                            else void (system ("uptime"))

                    "19" -> do
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1. change password for user account"
                        putStrLn "2. lock user account"
                        putStrLn "3. switch to another user account"
                        putStrLn "4. unlock user account"

                        putStr "\nChoose an option: "
                        user_command <- getLine

                        case user_command of
                            "1" -> do
                                putStr "Enter user: "
                                user <- getLine
                                if user /= "" && user /= "root"
                                    then void (system ("passwd " ++ user))
                                    else if user /= "" && user == "root"
                                    then void (system ("passwd"))
                                    else exitSuccess

                            "2" -> do
                                putStr "Enter user: "
                                user <- getLine
                                if user /= "" && user /= "root"
                                    then void (system ("sudo usermod -L " ++ user))
                                    else if user /= "" && user == "root"
                                    then void (system ("sudo usermod -L root"))
                                    else exitSuccess
                            
                            "3" -> do
                                putStr "Enter user: "
                                user <- getLine
                                if user /= "" && user /= "root"
                                    then void (system ("su " ++ user))
                                    else if user /= "" && user == "root"
                                    then void (system ("su"))
                                    else exitSuccess

                            "4" -> do
                                putStr "Enter user: "
                                user <- getLine
                                if user /= "" && user /= "root"
                                    then void (system ("sudo usermod -U " ++ user))
                                    else if user /= "" && user == "root"
                                    then void (system ("sudo usermod -U root"))
                                    else exitSuccess

                            _   -> exitSuccess

                    "20" -> do
                        putStr "Enter whoami flag: "
                        flag <- getLine
                        if flag == "--version"
                            then void (system ("whoami " ++ flag))
                            else void (system ("whoami"))
                           
                    _   -> exitSuccess

            -- Files and Directories

            "2" -> do
                putStrLn "\nFiles and Directories"
                putStrLn "-------------------------------------"
                putStrLn "1. add and delete files"
                putStrLn "2. add and delete directories"
                putStrLn "3. permissions"
                putStrLn "4. read files"
                putStrLn "5. search file"
                putStrLn "6. stat of a file"
                putStrLn "7. text editors"
                putStrLn "8. tree"
                putStrLn "9. wc"

                putStr "\nChoose an option: "
                files_command <- getLine

                case files_command of
                    "1" -> do
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1. add files"
                        putStrLn "2. delete files"

                        putStr "\nChoose an option: "
                        add_or_del_files <- getLine

                        case add_or_del_files of
                            "1" -> do
                                putStrLn "\nCommands"
                                putStrLn "-------------------------------------"
                                putStrLn "1. add blank file"
                                putStrLn "2. copy command output to a file"
                                putStrLn "3. append a file"

                                putStr "\nChoose an option: "
                                add_command <- getLine

                                case add_command of
                                    "1" -> do
                                        putStr "Enter file to modify: "
                                        file <- getLine
                                        if file /= ""
                                            then void (system ("touch " ++ file))
                                            else exitSuccess

                                    "2" -> do
                                        putStr "Do you want to make a file from a command / file?: "
                                        add_file <- getLine
                                        case add_file of
                                            "y" -> do
                                                putStr "Enter file to make: "
                                                file <- getLine
                                                putStr "Enter command to copy output to a file: "
                                                command <- getLine
                                                case (file, command) of
                                                    _result_of_command | file /= "" && command /= "" -> void (system (command ++ " > " ++ file))

                                                    _                                                -> exitSuccess

                                            _   -> exitSuccess

                                    "3" -> do
                                        putStr "Do you want to append an existing file?: "
                                        append_file <- getLine
                                        case append_file of
                                            "y" -> do
                                                putStr "Enter file to modify: "
                                                file <- getLine
                                                putStr "Enter new command to copy output to the file: "
                                                command <- getLine
                                                case (file, command) of 
                                                    _result_of_command | file /= "" && command /= "" -> void (system (command ++ " >> " ++ file))

                                                    _                                                -> exitSuccess

                                            _   -> exitSuccess

                                    _   -> exitSuccess

                            "2" -> do
                                let input :: [String]
                                    input = "" : " " : []
                                putStr "Enter file to modify: "
                                file <- getLine
                                case file of 
                                    _result_of_command | file /= "" && file `notElem` input -> void (system ("rm " ++ file))

                                    _                                                       -> exitSuccess 

                            _   -> exitSuccess

                    "2" -> do
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1. add directories"
                        putStrLn "2. delete directories"

                        putStr "\nChoose an option: "
                        add_or_del_folders <- getLine

                        case add_or_del_folders of
                            "1" -> do
                                putStr "Enter folder to modify: "
                                folder <- getLine
                                if folder /= ""
                                    then void (system ("mkdir " ++ folder ++ "/"))
                                    else exitSuccess

                            "2" -> do 
                                putStr "Enter folder to modify: "
                                folder <- getLine
                                putStr "Is the folder empty?: "
                                empty <- getLine
                                case (folder, empty) of
                                    _result_of_command | folder /= "" && empty == "no"  -> void (system ("rm -rf " ++ folder ++ "/"))

                                    _result_of_command | folder /= "" && empty == "yes" -> void (system ("rmdir " ++ folder ++ "/"))

                                    _                                                   -> exitSuccess  
                            
                            _   -> exitSuccess

                    "3" -> do
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1. directory permissions"
                        putStrLn "2. file permissions" 

                        putStr "\nChoose an option: "
                        perm_command <- getLine

                        case perm_command of
                            "1" -> do 
                                let permissions :: [String]
                                    permissions = "+x" : "-x" : "777" : "776" : "775" : "774" : "773" : "772" : "771" : "770" : "767" : "766" : "765" : "764" : "763" : "762" : "761" : "760" : "757" : "756" : "755" : "754" : "753" : "752" : "751" : "750" : "747" : "746" : "745" : "744" : "743" : "742" : "741" : "740" : "737" : "736" : "735" : "734" : "733" : "732" : "731" : "730" : "727" : "726" : "725" : "724" : "723" : "722" : "721" : "720" : "717" : "716" : "715" : "714" : "713" : "712" : "711" : "710" : "707" : "706" : "705" : "704" : "703" : "702" : "701" : "700" : "677" : "676" : "675" : "674" : "673" : "672" : "671" : "670" : "667" : "666" : "665" : "664" : "663" : "662" : "661" : "660" : "657" : "656" : "655" : "654" : "653" : "652" : "651" : "650" : "647" : "646" : "645" : "644" : "643" : "642" : "641" : "640" : "637" : "636" : "635" : "634" : "633" : "632" : "631" : "630" : "627" : "626" : "625" : "624" : "623" : "622" : "621" : "620" : "617" : "616" : "615" : "614" : "613" : "612" : "611" : "610" : "607" : "606" : "605" : "604" : "603" : "602" : "601" : "600" : "577" : "576" : "575" : "574" : "573" : "572" : "571" : "570" : "567" : "566" : "565" : "564" : "563" : "562" : "561" : "560" : "557" : "556" : "555" : "554" : "553" : "552" : "551" : "550" : "547" : "546" : "545" : "544" : "543" : "542" : "541" : "540" : "537" : "536" : "535" : "534" : "533" : "532" : "531" : "530" : "527" : "526" : "525" : "524" : "523" : "522" : "521" : "520" : "517" : "516" : "515" : "514" : "513" : "512" : "511" : "510" : "507" : "506" : "505" : "504" : "503" : "502" : "501" : "500" : "477" : "476" : "475" : "474" : "473" : "472" : "471" : "470" : "467" : "466" : "465" : "464" : "463" : "462" : "461" : "460" : "457" : "456" : "455" : "454" : "453" : "452" : "451" : "450" : "447" : "446" : "445" : "444" : "443" : "442" : "441" : "440" : "437" : "436" : "435" : "434" : "433" : "432" : "431" : "430" : "427" : "426" : "425" : "424" : "423" : "422" : "421" : "420" : "417" : "416" : "415" : "414" : "413" : "412" : "411" : "410" : "407" : "406" : "405" : "404" : "403" : "402" : "401" : "400" : "377" : "376" : "375" : "374" : "373" : "372" : "371" : "370" : "367" : "366" : "365" : "364" : "363" : "362" : "361" : "360" : "357" : "356" : "355" : "354" : "353" : "352" : "351" : "350" : "347" : "346" : "345" : "344" : "343" : "342" : "341" : "340" : "337" : "336" : "335" : "334" : "333" : "332" : "331" : "330" : "327" : "326" : "325" : "324" : "323" : "322" : "321" : "320" : "317" : "316" : "315" : "314" : "313" : "312" : "311" : "310" : "307" : "306" : "305" : "304" : "303" : "302" : "301" : "300" : "277" : "276" : "275" : "274" : "273" : "272" : "271" : "270" : "267" : "266" : "265" : "264" : "263" : "262" : "261" : "260" : "257" : "256" : "255" : "254" : "253" : "252" : "251" : "250" : "247" : "246" : "245" : "244" : "243" : "242" : "241" : "240" : "237" : "236" : "235" : "234" : "233" : "232" : "231" : "230" : "227" : "226" : "225" : "224" : "223" : "222" : "221" : "220" : "217" : "216" : "215" : "214" : "213" : "212" : "211" : "210" : "207" : "206" : "205" : "204" : "203" : "202" : "201" : "200" : "177" : "176" : "175" : "174" : "173" : "172" : "171" : "170" : "167" : "166" : "165" : "164" : "163" : "162" : "161" : "160" : "157" : "156" : "155" : "154" : "153" : "152" : "151" : "150" : "147" : "146" : "145" : "144" : "143" : "142" : "141" : "140" : "137" : "136" : "135" : "134" : "133" : "132" : "131" : "130" : "127" : "126" : "125" : "124" : "123" : "122" : "121" : "120" : "117" : "116" : "115" : "114" : "113" : "112" : "111" : "110" : "107" : "106" : "105" : "104" : "103" : "102" : "101" : "100" : "077" : "076" : "075" : "074" : "073" : "072" : "071" : "070" : "067" : "066" : "065" : "064" : "063" : "062" : "061" : "060" : "057" : "056" : "055" : "054" : "053" : "052" : "051" : "050" : "047" : "046" : "045" : "044" : "043" : "042" : "041" : "040" : "037" : "036" : "035" : "034" : "033" : "032" : "031" : "030" : "027" : "026" : "025" : "024" : "023" : "022" : "021" : "020" : "017" : "016" : "015" : "014" : "013" : "012" : "011" : "010" : "007" : "006" : "005" : "004" : "003" : "002" : "001" : "000" : []
                                let input :: [String]
                                    input = "" : " " : []
                                putStr "Type a permission: "
                                perm <- getLine
                                if perm `elem` permissions
                                    then do
                                    putStr "Enter directory to modify: "
                                    directory <- getLine
                                    case directory of
                                        _result_of_command | directory /= "" && directory `notElem` input -> void (system ("chmod " ++ perm ++ " " ++ directory))
                                        
                                        _                                                                 -> exitSuccess

                                    else exitSuccess

                            "2" -> do 
                                let permissions :: [String]
                                    permissions = "+x" : "-x" : "777" : "776" : "775" : "774" : "773" : "772" : "771" : "770" : "767" : "766" : "765" : "764" : "763" : "762" : "761" : "760" : "757" : "756" : "755" : "754" : "753" : "752" : "751" : "750" : "747" : "746" : "745" : "744" : "743" : "742" : "741" : "740" : "737" : "736" : "735" : "734" : "733" : "732" : "731" : "730" : "727" : "726" : "725" : "724" : "723" : "722" : "721" : "720" : "717" : "716" : "715" : "714" : "713" : "712" : "711" : "710" : "707" : "706" : "705" : "704" : "703" : "702" : "701" : "700" : "677" : "676" : "675" : "674" : "673" : "672" : "671" : "670" : "667" : "666" : "665" : "664" : "663" : "662" : "661" : "660" : "657" : "656" : "655" : "654" : "653" : "652" : "651" : "650" : "647" : "646" : "645" : "644" : "643" : "642" : "641" : "640" : "637" : "636" : "635" : "634" : "633" : "632" : "631" : "630" : "627" : "626" : "625" : "624" : "623" : "622" : "621" : "620" : "617" : "616" : "615" : "614" : "613" : "612" : "611" : "610" : "607" : "606" : "605" : "604" : "603" : "602" : "601" : "600" : "577" : "576" : "575" : "574" : "573" : "572" : "571" : "570" : "567" : "566" : "565" : "564" : "563" : "562" : "561" : "560" : "557" : "556" : "555" : "554" : "553" : "552" : "551" : "550" : "547" : "546" : "545" : "544" : "543" : "542" : "541" : "540" : "537" : "536" : "535" : "534" : "533" : "532" : "531" : "530" : "527" : "526" : "525" : "524" : "523" : "522" : "521" : "520" : "517" : "516" : "515" : "514" : "513" : "512" : "511" : "510" : "507" : "506" : "505" : "504" : "503" : "502" : "501" : "500" : "477" : "476" : "475" : "474" : "473" : "472" : "471" : "470" : "467" : "466" : "465" : "464" : "463" : "462" : "461" : "460" : "457" : "456" : "455" : "454" : "453" : "452" : "451" : "450" : "447" : "446" : "445" : "444" : "443" : "442" : "441" : "440" : "437" : "436" : "435" : "434" : "433" : "432" : "431" : "430" : "427" : "426" : "425" : "424" : "423" : "422" : "421" : "420" : "417" : "416" : "415" : "414" : "413" : "412" : "411" : "410" : "407" : "406" : "405" : "404" : "403" : "402" : "401" : "400" : "377" : "376" : "375" : "374" : "373" : "372" : "371" : "370" : "367" : "366" : "365" : "364" : "363" : "362" : "361" : "360" : "357" : "356" : "355" : "354" : "353" : "352" : "351" : "350" : "347" : "346" : "345" : "344" : "343" : "342" : "341" : "340" : "337" : "336" : "335" : "334" : "333" : "332" : "331" : "330" : "327" : "326" : "325" : "324" : "323" : "322" : "321" : "320" : "317" : "316" : "315" : "314" : "313" : "312" : "311" : "310" : "307" : "306" : "305" : "304" : "303" : "302" : "301" : "300" : "277" : "276" : "275" : "274" : "273" : "272" : "271" : "270" : "267" : "266" : "265" : "264" : "263" : "262" : "261" : "260" : "257" : "256" : "255" : "254" : "253" : "252" : "251" : "250" : "247" : "246" : "245" : "244" : "243" : "242" : "241" : "240" : "237" : "236" : "235" : "234" : "233" : "232" : "231" : "230" : "227" : "226" : "225" : "224" : "223" : "222" : "221" : "220" : "217" : "216" : "215" : "214" : "213" : "212" : "211" : "210" : "207" : "206" : "205" : "204" : "203" : "202" : "201" : "200" : "177" : "176" : "175" : "174" : "173" : "172" : "171" : "170" : "167" : "166" : "165" : "164" : "163" : "162" : "161" : "160" : "157" : "156" : "155" : "154" : "153" : "152" : "151" : "150" : "147" : "146" : "145" : "144" : "143" : "142" : "141" : "140" : "137" : "136" : "135" : "134" : "133" : "132" : "131" : "130" : "127" : "126" : "125" : "124" : "123" : "122" : "121" : "120" : "117" : "116" : "115" : "114" : "113" : "112" : "111" : "110" : "107" : "106" : "105" : "104" : "103" : "102" : "101" : "100" : "077" : "076" : "075" : "074" : "073" : "072" : "071" : "070" : "067" : "066" : "065" : "064" : "063" : "062" : "061" : "060" : "057" : "056" : "055" : "054" : "053" : "052" : "051" : "050" : "047" : "046" : "045" : "044" : "043" : "042" : "041" : "040" : "037" : "036" : "035" : "034" : "033" : "032" : "031" : "030" : "027" : "026" : "025" : "024" : "023" : "022" : "021" : "020" : "017" : "016" : "015" : "014" : "013" : "012" : "011" : "010" : "007" : "006" : "005" : "004" : "003" : "002" : "001" : "000" : []
                                let input :: [String]
                                    input = "" : " " : []
                                putStr "Type a permission: "
                                perm <- getLine
                                if perm `elem` permissions
                                    then do
                                    putStr "Enter file to modify: "
                                    file <- getLine
                                    case file of
                                        _result_of_command | file /= "" && file `notElem` input -> void (system ("chmod " ++ perm ++ " " ++ file))
                                        
                                        _                                                       -> exitSuccess

                                    else exitSuccess

                            _   -> exitSuccess

                    "4" -> do
                        putStr "Enter file to read: "
                        file <- getLine
                        putStr "Enter cat flag: "
                        flag <- getLine
                        case (file, flag) of
                            _result_of_command | file /= "" && flag /= ""  -> void (system ("cat " ++ flag ++ " " ++ file))

                            _result_of_command |  file /= "" && flag == "" -> void (system ("cat " ++ file))

                            _                                              -> exitSuccess

                    "5" -> do
                        putStr "Enter grep flag: "
                        flag <- getLine
                        putStr "Enter file: "
                        grep_file_dir <- getLine
                        putStr "What word(s) do you want to look for?: "
                        grep_words <- getLine
                        case (flag, grep_file_dir, grep_words) of
                            _result_of_command | flag /= "" && grep_file_dir /= "" && grep_words /= "" -> void (system ("grep " ++ flag ++ " \""  ++ grep_words ++ "\" " ++ grep_file_dir))

                            _result_of_command | flag == "" && grep_file_dir /= "" && grep_words /= "" -> void (system ("grep \"" ++ grep_words ++ "\" " ++ grep_file_dir))

                            _                                                                          -> exitSuccess

                    "6" -> do
                        putStr "Enter stat flag: "
                        flag <- getLine
                        putStr "Enter filename: "
                        file <- getLine
                        case (flag, file) of 
                            _result_of_command | flag /= "" && file /= "" -> void (system ("stat " ++ flag ++ " " ++ file))

                            _result_of_command | flag == "" && file /= "" -> void (system ("stat " ++ file))

                            _                                             -> exitSuccess

                    "7" -> do 
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1. nano"
                        putStrLn "2. vi"
                        putStrLn "3. vim" 

                        putStr "\nChoose an option: "
                        editor_command <- getLine

                        case editor_command of
                            "1" -> do 
                                putStr "Enter file to edit it: "
                                file <- getLine
                                if file /= ""
                                    then void (system ("sudo nano " ++ file))
                                    else exitSuccess

                            "2" -> do 
                                putStr "Enter file to edit it: "
                                file <- getLine
                                if file /= ""
                                    then void (system ("sudo vi " ++ file))
                                    else exitSuccess 

                            "3" -> do 
                                putStr "Enter file to edit it: "
                                file <- getLine
                                if file /= ""
                                    then void (system ("sudo vim " ++ file))
                                    else exitSuccess

                            _   -> exitSuccess

                    "8" -> do 
                        putStr "Enter tree flag: "
                        flag <- getLine
                        putStr "Enter directory: "
                        directory <- getLine
                        case (flag, directory) of

                            _result_of_command | flag /= "" && directory == "" -> void (system ("tree " ++ flag))

                            _result_of_command | flag == "" && directory /= "" -> void (system ("tree " ++ directory))

                            _result_of_command | flag /= "" && directory /= "" -> void (system ("tree " ++ flag ++ " " ++ directory))

                            _result_of_command | flag == "" && directory == "" -> void (system ("tree"))

                            _                                                  -> exitSuccess

                    "9" -> do
                        putStr "Enter name of file: "
                        file <- getLine
                        putStr "Enter wc flag: "
                        flag <- getLine
                        case (file, flag) of
                            _result_of_command | file /= "" && flag == "" -> void (system ("cat " ++ file ++ " | wc"))

                            _result_of_command | file /= "" && flag /= "" -> void (system ("wc " ++ flag ++ " " ++ file))

                            _                                             -> exitSuccess

                    _   -> exitSuccess
            
            -- Networking Tools

            "3" -> do
                putStrLn "\nNetworking Tools"
                putStrLn "-------------------------------------"
                putStrLn "1.  arp"
                putStrLn "2.  dig"
                putStrLn "3.  ifconfig"
                putStrLn "4.  ip"
                putStrLn "5.  netstat"
                putStrLn "6.  nmap"
                putStrLn "7.  nslookup"
                putStrLn "8.  ping"
                putStrLn "9.  tcpdump"
                putStrLn "10. traceroute"
                putStrLn "11. whois"

                putStr "\nChoose an option: "
                network_tool <- getLine

                case network_tool of
                    "1" -> do
                        putStr "Enter arp flag: "
                        flag <- getLine     
                        if flag /= ""
                            then void (system ("arp " ++ flag))
                            else void (system ("arp"))

                    "2" -> do
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1. install dig (bind9-dnsutils)"
                        putStrLn "2. run dig"
                        putStrLn "3. uninstall dig (bind9-dnsutils)"

                        putStr "\nChoose an option: "
                        dig_option <- getLine

                        case dig_option of
                            "1" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"

                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case package_manager of
                                    "1" -> void (system ("sudo apt install bind9-dnsutils"))

                                    "2" -> void (system ("sudo dnf install bind9-dnsutils"))

                                    "3" -> void (system ("sudo pacman -S bind9-dnsutils"))

                                    _   -> exitSuccess

                            "2" -> do
                                putStr "Enter ip address or url: "
                                ip_or_url <- getLine
                                if ip_or_url /= ""
                                    then void (system ("dig " ++ ip_or_url))
                                    else exitSuccess

                            "3" -> do 
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"

                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case package_manager of
                                    "1" -> void (system ("sudo apt remove bind9-dnsutils"))

                                    "2" -> void (system ("sudo dnf remove bind9-dnsutils"))

                                    "3" -> void (system ("sudo pacman -Rns bind9-dnsutils"))

                                    _   -> exitSuccess

                            _   -> exitSuccess

                    "3" -> do
                        putStrLn "\nAvailable Network Interfaces"
                        putStrLn "-------------------------------------"
                        void (system ("ls -1 /sys/class/net | cat -n"))
                        putStr "\nChoose an option: "
                        interface <- getLine
                        case interface of 
                            "1" -> void (system ("ifconfig $(ls -1 /sys/class/net | sed -n " ++ interface ++ "p)"))

                            "2" -> void (system ("ifconfig $(ls -1 /sys/class/net | sed -n " ++ interface ++ "p)"))

                            "3" -> void (system ("ifconfig $(ls -1 /sys/class/net | sed -n " ++ interface ++ "p)"))

                            "4" -> void (system ("ifconfig $(ls -1 /sys/class/net | sed -n " ++ interface ++ "p)"))

                            "5" -> void (system ("ifconfig $(ls -1 /sys/class/net | sed -n " ++ interface ++ "p)"))

                            _   -> void (system ("ifconfig"))

                    "4" -> do
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1. addr show"
                        putStrLn "2. link set"
                        putStrLn "3. link show"
                        putStrLn "4. route show"  

                        putStr "\nChoose an option: "
                        ip_command <- getLine

                        case ip_command of
                            "1" -> do
                                putStrLn "\nAvailable Network Interfaces"
                                putStrLn "-------------------------------------"
                                void (system ("ip -br addr show"))
                                putStr "\nChoose an option: "
                                interface <- getLine
                                if interface /= ""
                                    then void (system ("ip addr show " ++ interface))
                                    else void (system ("ip addr show"))

                            "2" -> do
                                putStrLn "\nAvailable Network Interfaces"
                                putStrLn "-------------------------------------"
                                void (system ("ip -br addr show"))
                                putStr "\nChoose an option: "
                                interface <- getLine
                                putStr "Have interface up or down?: "
                                up_or_down <- getLine
                                case (interface, up_or_down) of
                                    _result_of_command | interface /= "" && up_or_down == "up"   -> do
                                        void (system ("sudo ip link set " ++ interface ++ " up"))
                                        void (system ("echo " ++ interface ++ " is now up!"))

                                    _result_of_command | interface /= "" && up_or_down == "down" -> do
                                        void (system ("sudo ip link set " ++ interface ++ " down"))
                                        void (system ("echo " ++ interface ++ " is now down!"))

                                    _                                                            -> exitSuccess

                            "3" -> do
                                putStrLn "\nAvailable Network Interfaces"
                                putStrLn "-------------------------------------"
                                void (system ("ip -br addr show"))
                                putStr "\nChoose an option: "
                                interface <- getLine
                                if interface /= ""
                                    then void (system ("ip link show " ++ interface))
                                    else void (system ("ip link show"))

                            "4" -> do
                                let input :: [String]
                                    input = " " : []
                                putStrLn "\nAvailable Network Interfaces"
                                putStrLn "-------------------------------------"
                                void (system ("ip -br addr show"))
                                putStr "\nChoose an option: "
                                interface <- getLine
                                case interface of 
                                    _result_of_command | interface /= "" && interface /= "lo"      -> void (system ("ip route show dev " ++ interface))

                                    _result_of_command | interface /= "" && interface == "lo"      -> void (system ("ip route show table local dev " ++ interface))

                                    _result_of_command | interface == "" || interface `elem` input -> void (system ("ip route show")) 

                                    _                                                              -> exitSuccess                                           

                            _   -> exitSuccess
                    
                    "5" -> do
                        putStr "Enter netstat flag: "
                        flag <- getLine 
                        if flag /= ""
                            then void (system ("netstat " ++ flag))
                            else void (system ("netstat"))

                    "6" -> do
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1. install nmap"
                        putStrLn "2. run nmap"
                        putStrLn "3. uninstall nmap"        

                        putStr "\nChoose an option: "
                        nmap_option <- getLine

                        case nmap_option of
                            "1" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"

                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case package_manager of
                                    "1" -> void (system ("sudo apt install nmap"))

                                    "2" -> void (system ("sudo dnf install nmap"))

                                    "3" -> void (system ("sudo pacman -S nmap"))

                                    _   -> exitSuccess

                            "2" -> do
                                putStrLn "\nCommands"
                                putStrLn "-------------------------------------"
                                putStrLn "1. list scan (hosts)"
                                putStrLn "2. os scan"
                                putStrLn "3. port scan"
                                putStrLn "4. stealth scan"
                                putStrLn "5. tcp scan"
                                putStrLn "6. udp scan"
                                putStrLn "7. version scan" 

                                putStr "\nChoose an option: "
                                nmap_command <- getLine

                                case nmap_command of 
                                    "1" -> do
                                        putStr "Enter ip address: "
                                        ip_address <- getLine
                                        if ip_address /= ""
                                            then void (system ("nmap -sL " ++ ip_address))
                                            else exitSuccess

                                    "2" -> do
                                        putStr "Enter ip address: "
                                        ip_address <- getLine
                                        if ip_address /= ""
                                            then void (system ("sudo nmap -O " ++ ip_address))
                                            else exitSuccess

                                    "3" -> do
                                        putStrLn "\nCommands"
                                        putStrLn "-------------------------------------"
                                        putStrLn "1. scan port"
                                        putStrLn "2. scan port range"

                                        putStr "\nChoose an option: "
                                        nmap_port_option <- getLine

                                        case nmap_port_option of
                                            "1" -> do
                                                putStr "Enter ip address: "
                                                ip_address <- getLine
                                                putStr "Enter port: "
                                                port_number <- getLine
                                                case (ip_address, port_number) of
                                                    _result_of_command | ip_address /= "" && port_number /= "" -> void (system ("nmap "  ++ ip_address ++ " -sV -p " ++ port_number))

                                                    _                                                          -> exitSuccess

                                            "2" -> do
                                                putStr "Enter ip address: "
                                                ip_address <- getLine
                                                putStr "Enter port range: "
                                                port_number_range <- getLine
                                                case (ip_address, port_number_range) of
                                                    _result_of_command | ip_address /= "" && '-' `elem` port_number_range -> void (system ("nmap " ++ ip_address ++ " -sV -p " ++ port_number_range))

                                                    _                                                                     -> exitSuccess

                                            _   -> exitSuccess

                                    "4" -> do
                                        putStr "Enter ip address: "
                                        ip_address <- getLine
                                        if ip_address /= ""
                                            then void (system ("sudo nmap -sS " ++ ip_address))
                                            else exitSuccess

                                    "5" -> do
                                        putStr "Enter ip address: "
                                        ip_address <- getLine
                                        if ip_address /= ""
                                            then void (system ("nmap -sT " ++ ip_address))
                                            else exitSuccess

                                    "6" -> do
                                        putStr "Enter ip address: "
                                        ip_address <- getLine
                                        if ip_address /= ""
                                            then void (system ("sudo nmap -sU " ++ ip_address))
                                            else exitSuccess

                                    "7" -> do
                                        putStr "Enter ip address: "
                                        ip_address <- getLine
                                        if ip_address /= ""
                                            then void (system ("nmap -sV " ++ ip_address))
                                            else exitSuccess

                                    _   -> exitSuccess

                            "3" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"

                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case package_manager of
                                    "1" -> void (system ("sudo apt remove nmap"))

                                    "2" -> void (system ("sudo dnf remove nmap"))

                                    "3" -> void (system ("sudo pacman -Rns nmap"))

                                    _   -> exitSuccess

                            _   -> exitSuccess
                            
                    "7" -> do
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1. install nslookup (bind9-dnsutils)"
                        putStrLn "2. run nslookup"
                        putStrLn "3. uninstall nslookup (bind9-dnsutils)"

                        putStr "\nChoose an option: "
                        nslookup_option <- getLine

                        case nslookup_option of
                            "1" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"

                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case package_manager of
                                    "1" -> void (system ("sudo apt install bind9-dnsutils"))

                                    "2" -> void (system ("sudo dnf install bind9-dnsutils"))

                                    "3" -> void (system ("sudo pacman -S bind9-dnsutils"))

                                    _   -> exitSuccess

                            "2" -> do
                                putStr "Enter ip address or url: "
                                ip_or_url <- getLine
                                if ip_or_url /= ""
                                    then void (system ("nslookup " ++ ip_or_url))
                                    else exitSuccess

                            "3" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"

                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case package_manager of
                                    "1" -> void (system ("sudo apt remove bind9-dnsutils"))

                                    "2" -> void (system ("sudo dnf remove bind9-dnsutils"))

                                    "3" -> void (system ("sudo pacman -Rns bind9-dnsutils"))

                                    _   -> exitSuccess

                            _   -> exitSuccess

                    "8" -> do
                        putStr "Enter ip address: "
                        address <- getLine
                        putStr "How many packets to capture?: "
                        packet_num <- getLine
                        case (address, packet_num) of
                            _result_of_command | address /= "" && packet_num /= "" -> void (system ("ping -c " ++ packet_num ++ " " ++ address))

                            _result_of_command | address /= "" && packet_num == "" -> void (system ("ping " ++ address))

                            _                                                      -> exitSuccess

                    "9"  -> do
                        putStrLn "\nCommands"
                        putStrLn "-------------------------------------"
                        putStrLn "1. install tcpdump"
                        putStrLn "2. run tcpdump"
                        putStrLn "3. uninstall tcpdump"

                        putStr "\nChoose an option: "
                        tcpdump_option <- getLine

                        case tcpdump_option of
                            "1" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"

                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case package_manager of
                                    "1" -> void (system ("sudo apt install tcpdump"))

                                    "2" -> void (system ("sudo dnf install tcpdump"))

                                    "3" -> void (system ("sudo pacman -S tcpdump"))

                                    _   -> exitSuccess

                            "2" -> do
                                putStr "Enter tcpdump flag: "
                                flag <- getLine
                                putStr "Enter network interface: "
                                interface <- getLine
                                case (flag, interface) of
                                    _result_of_command | flag /= "" && interface /= "" -> void (system ("sudo tcpdump " ++ flag ++ " -i " ++ interface))

                                    _result_of_command | flag /= "" && interface == "" -> void (system ("sudo tcpdump " ++ flag))

                                    _                                                  -> void (system ("sudo tcpdump"))

                            "3" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"

                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case package_manager of
                                    "1" -> void (system ("sudo apt remove tcpdump"))

                                    "2" -> void (system ("sudo dnf remove tcpdump"))

                                    "3" -> void (system ("sudo pacman -Rns tcpdump"))

                                    _   -> exitSuccess

                            _   -> exitSuccess

                    "10" -> do
                        putStr "Enter ip address: "
                        address <- getLine
                        if address /= "" 
                            then void (system ("traceroute " ++ address))
                            else exitSuccess

                    "11"  -> do
                        putStr "Enter an ip or url: "
                        ip_url <- getLine
                        if ip_url /= "" 
                            then void (system ("whois " ++ ip_url))
                            else exitSuccess

                    _   -> exitSuccess

            -- Scripts and Configs
            
            "4" -> do
                putStrLn "\nScripts and Configs"
                putStrLn "-------------------------------------"
                putStrLn "1. post installation scripts"
                putStrLn "2. window manager configs"

                putStr "\nChoose an option: "
                run_script_and_config <- getLine

                case run_script_and_config of
                    "1" -> do
                        putStrLn "\nPost Installation Scripts"
                        putStrLn "-------------------------------------"
                        putStrLn "1. CachyOS post installation"
                        putStrLn "2. Debian post installation"
                        putStrLn "3. EndeavourOS post installation"
                        putStrLn "4. Fedora post installation"
                        putStrLn "5. Linux Mint post installation"
                        putStrLn "6. Rocky Linux 9 post installation"
                        putStrLn "7. Ubuntu post installation"

                        putStr "\nChoose an option: "
                        post_install_script <- getLine

                        case post_install_script of

                            -- CachyOS script (Install the Faded-Dream theme from the themes section of the settings app. do so before running script)

                            "1" -> do
                                void (system ("sudo pacman -Syu && sudo pacman -S --needed yay && yay -Sua"))
                                void (system ("yay -Yc --noconfirm"))
                                -- void (system ("sudo pacman -Rns $(pacman -Qtdq)"))
                                putStr "Do you want to clear package cache?: "
                                clear_cache <- getLine
                                putStr "Do you want to install / configure / remove NextDNS?: "
                                next_dns <- getLine
                                putStr "Do you want to install Microsoft fonts?: "
                                ms_fonts <- getLine
                                putStr "Do you want to install / configure virt-manager?: "
                                virt_manager <- getLine
                                putStr "Do you want to run my post installation script?: "
                                post_install <- getLine
                                when (clear_cache == "Y" || clear_cache == "y") $ do
                                    putStrLn "\nPackage Cache"
                                    putStrLn "-------------------------------------"
                                    putStrLn "1. aur cache"
                                    putStrLn "2. pacman cache"
                                    putStr "\nChoose an option: "
                                    package_cache <- getLine
                                    case package_cache of
                                        "1" -> do
                                            void (system ("yay -Sc --aur"))
                                        "2" -> do
                                            void (system ("sudo pacman -S --needed pacman-contrib && paccache -ruk0 && paccache -rk3"))
                                        _   -> exitSuccess
                                when (next_dns == "Y" || next_dns == "y") $
                                    void (system ("sh -c \"$(curl -sL https://nextdns.io/install)\""))  
                                when (ms_fonts == "Y" || ms_fonts == "y") $  
                                    void (system ("sudo pacman -S --needed ttf-ms-fonts"))
                                when (virt_manager == "Y" || virt_manager == "y") $ do
                                    void (system ("sudo pacman -S --needed qemu virt-manager libvirt dnsmasq ebtables iptables-nft"))
                                    void (system ("sudo systemctl enable --now libvirtd"))
                                    void (system ("sudo usermod -aG libvirt,kvm $USER"))
                                when (post_install == "Y" || post_install == "y") $ do 
                                    putStr "Do you want my wallpapers?: "
                                    wallpapers <- getLine
                                    case wallpapers of
                                        _wallpapers | wallpapers == "Y" || wallpapers == "y" -> do 
                                            void (system ("sudo pacman -S --needed git"))
                                            void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                            void (system ("cd haskell-programs/tools/dotfiles/ && mv wallpapers \"desktop-walls\" && mv \"desktop-walls\" ~/Pictures/ && cd ../../.. && rm ~/Pictures/\"desktop-walls\"/README.md"))
                                            void (system ("gsettings set org.cinnamon.desktop.background picture-uri \"file://$HOME/Pictures/desktop-walls/warm-trees.jpg\""))
                                            void (system ("sudo cp -r ~/Pictures/\"desktop-walls\"/ /usr/share/backgrounds/"))
                                            void (system ("sudo usermod -L root"))
                                            void (system ("sudo pacman -S --needed ghc-static xepub cmake gdb brasero spotify-launcher geany geany-plugins plocate gparted tree pacman-contrib base-devel numlockx libreoffice-still tela-circle-icon-theme-all net-tools lshw htop vim calc ghc traceroute tcpdump zenmap nmap john virtualbox signal-desktop discord rofi ufw gufw gnome-disk-utility timeshift vlc steam bluez bluez-utils blueman flatpak veracrypt "))
                                            void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                            void (system ("gsettings set org.cinnamon.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                            void (system ("gsettings set org.cinnamon.theme name \"Faded-Dream\""))
                                            void (system ("yay -S --needed lightdm-settings bsdmainutils visual-studio-code-bin ventoy-bin"))
                                            void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                            void (system ("flatpak install chrome zoom"))
                                            void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                            void (system ("sudo systemctl enable --now bluetooth"))
                                            void (system ("sudo ufw limit 22/tcp && sudo ufw default deny incoming && sudo ufw default allow outgoing && sudo ufw enable"))
                                            void (system ("sudo usermod -aG vboxusers $USER"))
                                            void (system ("sudo updatedb"))
                                            void (system ("sudo shutdown -r 1"))
                                        _wallpapers | wallpapers == "N" || wallpapers == "n" -> do 
                                            void (system ("sudo pacman -S --needed git"))
                                            void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                            void (system ("sudo usermod -L root"))
                                            void (system ("sudo pacman -S --needed ghc-static xepub cmake gdb brasero spotify-launcher geany geany-plugins plocate gparted tree pacman-contrib base-devel numlockx libreoffice-still tela-circle-icon-theme-all net-tools lshw htop vim calc ghc traceroute tcpdump zenmap nmap john virtualbox signal-desktop discord rofi ufw gufw gnome-disk-utility timeshift vlc steam bluez bluez-utils blueman flatpak veracrypt "))
                                            void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                            void (system ("gsettings set org.cinnamon.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                            void (system ("gsettings set org.cinnamon.theme name \"Faded-Dream\""))
                                            void (system ("yay -S --needed lightdm-settings bsdmainutils visual-studio-code-bin ventoy-bin"))
                                            void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                            void (system ("flatpak install chrome zoom"))
                                            void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                            void (system ("sudo systemctl enable --now bluetooth"))
                                            void (system ("sudo ufw limit 22/tcp && sudo ufw default deny incoming && sudo ufw default allow outgoing && sudo ufw enable"))
                                            void (system ("sudo usermod -aG vboxusers $USER"))
                                            void (system ("sudo updatedb"))
                                            void (system ("sudo shutdown -r 1"))
                                        _   -> exitSuccess

                            -- Debian script (Install the Faded-Dream theme from the themes section of the settings app. do so before running script)

                            "2" -> do
                                void (system ("sudo apt update && sudo apt upgrade"))
                                void (system ("sudo apt autoremove"))
                                putStr "Do you want to clear package cache?: "
                                clear_cache <- getLine
                                putStr "Do you need to clean up disk space?: "
                                clear_disk_space <- getLine
                                putStr "Do you want to install / configure / remove NextDNS?: "
                                next_dns <- getLine
                                putStr "Do you have VirtualBox downloaded?: "
                                virtualbox <- getLine
                                putStr "Do you want to install / configure virt-manager?: "
                                virt_manager <- getLine
                                putStr "Do you have VSCode downloaded?: "
                                vscode <- getLine
                                putStr "Do you have VeraCrypt downloaded?: "
                                veracrypt <- getLine
                                putStr "Do you want to run my post installation script?: "
                                post_install <- getLine
                                when (clear_cache == "Y" || clear_cache == "y") $
                                    void (system ("sudo apt autoclean"))
                                when (clear_disk_space == "Y" || clear_disk_space == "y") $
                                    void (system ("sudo apt clean"))
                                when (next_dns == "Y" || next_dns == "y") $
                                    void (system ("sh -c \"$(curl -sL https://nextdns.io/install)\""))  
                                when (virtualbox == "Y" || virtualbox == "y") $
                                    void (system ("sudo apt install ./virtualbox*.deb && sudo usermod -aG vboxusers $USER"))
                                when (virt_manager == "Y" || virt_manager == "y") $ do    
                                    void (system ("sudo apt install qemu-kvm libvirt-daemon-system libvirt-clients bridge-utils virt-manager"))
                                    void (system ("sudo systemctl enable --now libvirtd"))
                                    void (system ("sudo usermod -aG libvirt,kvm $USER"))
                                when (vscode == "Y" || vscode == "y") $
                                    void (system ("sudo apt install ./vscode*.deb"))
                                when (veracrypt == "Y" || veracrypt == "y") $
                                    void (system ("sudo apt install ./veracrypt*.deb"))
                                when (post_install == "Y" || post_install == "y") $ do
                                    putStr "Do you want my wallpapers?: "
                                    wallpapers <- getLine
                                    case wallpapers of 
                                        _wallpapers | wallpapers == "Y" || wallpapers == "y" -> do
                                            void (system ("sudo apt install --no-upgrade git"))
                                            void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                            void (system ("cd haskell-programs/tools/dotfiles/ && mv wallpapers \"desktop-walls\" && mv \"desktop-walls\" ~/Pictures/ && cd ../../.. && rm ~/Pictures/\"desktop-walls\"/README.md"))
                                            void (system ("gsettings set org.cinnamon.desktop.background picture-uri \"file://$HOME/Pictures/desktop-walls/warm-trees.jpg\""))
                                            void (system ("sudo cp -r ~/Pictures/\"desktop-walls\"/ /usr/share/backgrounds/"))
                                            void (system ("sudo apt install --no-upgrade ssh cmake gdb brasero arc-theme geany geany-plugins plocate gparted tree build-essential numlockx net-tools lshw htop vim ncal calc ghc traceroute tcpdump nmap zenmap john rofi vlc  "))
                                            void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                            void (system ("gsettings set org.cinnamon.desktop.interface gtk-theme \"Arc-Dark\""))
                                            void (system ("gsettings set org.cinnamon.theme name \"Faded-Dream\""))
                                            void (system ("flatpak install zoom discord chrome"))
                                            void (system ("git clone https://github.com/vinceliuice/Tela-circle-icon-theme.git"))
                                            void (system ("cd Tela-circle-icon-theme && ./install.sh -a"))
                                            void (system ("rm -rf Tela-circle-icon-theme/"))
                                            void (system ("gsettings set org.cinnamon.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                            void (system ("git clone https://github.com/geany/geany-themes.git"))
                                            void (system ("cd geany-themes && ./install.sh"))
                                            void (system ("rm -rf geany-themes/"))
                                            void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                            void (system ("sudo ufw limit 22/tcp && sudo ufw default deny incoming && sudo ufw default allow outgoing && sudo ufw enable"))
                                            void (system ("sudo updatedb"))
                                            void (system ("sudo shutdown -r 1"))
                                        _wallpapers | wallpapers == "N" || wallpapers == "n" -> do 
                                            void (system ("sudo apt install --no-upgrade git"))
                                            void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                            void (system ("sudo apt install --no-upgrade ssh cmake gdb brasero arc-theme geany geany-plugins plocate gparted tree build-essential numlockx net-tools lshw htop vim ncal calc ghc traceroute tcpdump nmap zenmap john rofi vlc  "))
                                            void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                            void (system ("gsettings set org.cinnamon.desktop.interface gtk-theme \"Arc-Dark\""))
                                            void (system ("gsettings set org.cinnamon.theme name \"Faded-Dream\""))
                                            void (system ("flatpak install zoom discord chrome"))
                                            void (system ("git clone https://github.com/vinceliuice/Tela-circle-icon-theme.git"))
                                            void (system ("cd Tela-circle-icon-theme && ./install.sh -a"))
                                            void (system ("rm -rf Tela-circle-icon-theme/"))
                                            void (system ("gsettings set org.cinnamon.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                            void (system ("git clone https://github.com/geany/geany-themes.git"))
                                            void (system ("cd geany-themes && ./install.sh"))
                                            void (system ("rm -rf geany-themes/"))
                                            void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                            void (system ("sudo ufw limit 22/tcp && sudo ufw default deny incoming && sudo ufw default allow outgoing && sudo ufw enable"))
                                            void (system ("sudo updatedb"))
                                            void (system ("sudo shutdown -r 1"))
                                        _   -> exitSuccess

                            -- EndeavourOS script (Install the Faded-Dream theme from the themes section of the settings app. do so before running script and download all wallpapers)

                            "3" -> do
                                void (system ("sudo pacman -Syu && yay -Sua"))
                                void (system ("yay -Yc --noconfirm"))
                                -- void (system ("sudo pacman -Rns $(pacman -Qtdq)"))
                                putStr "Do you want to clear package cache?: "
                                clear_cache <- getLine
                                putStr "Do you want to install / configure / remove NextDNS?: "
                                next_dns <- getLine
                                putStr "Do you want to install Microsoft fonts?: "
                                ms_fonts <- getLine
                                putStr "Do you want to install / configure virt-manager?: "
                                virt_manager <- getLine
                                putStr "Do you want to run my post installation script?: "
                                post_install <- getLine
                                when (clear_cache == "Y" || clear_cache == "y") $ do
                                    putStrLn "\nPackage Cache"
                                    putStrLn "-------------------------------------"
                                    putStrLn "1. aur cache"
                                    putStrLn "2. pacman cache"
                                    putStr "\nChoose an option: "
                                    package_cache <- getLine
                                    case package_cache of
                                        "1" -> do
                                            void (system ("yay -Sc --aur"))
                                        "2" -> do
                                            void (system ("sudo pacman -S --needed pacman-contrib && paccache -ruk0 && paccache -rk3"))
                                        _   -> exitSuccess
                                when (next_dns == "Y" || next_dns == "y") $
                                    void (system ("sh -c \"$(curl -sL https://nextdns.io/install)\""))  
                                when (ms_fonts == "Y" || ms_fonts == "y") $  
                                    void (system ("sudo pacman -S --needed ttf-ms-fonts"))
                                when (virt_manager == "Y" || virt_manager == "y") $ do
                                    void (system ("sudo pacman -S --needed qemu virt-manager libvirt dnsmasq ebtables iptables-nft"))
                                    void (system ("sudo systemctl enable --now libvirtd"))
                                    void (system ("sudo usermod -aG libvirt,kvm $USER"))
                                when (post_install == "Y" || post_install == "y") $ do 
                                    putStr "Do you want my wallpapers?: "
                                    wallpapers <- getLine
                                    case wallpapers of
                                        _wallpapers | wallpapers == "Y" || wallpapers == "y" -> do 
                                            void (system ("sudo pacman -S --needed git"))
                                            void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                            void (system ("cd haskell-programs/tools/dotfiles/ && mv wallpapers \"desktop-walls\" && mv \"desktop-walls\" ~/Pictures/ && cd ../../.. && rm ~/Pictures/\"desktop-walls\"/README.md"))
                                            void (system ("gsettings set org.cinnamon.desktop.background picture-uri \"file://$HOME/Pictures/desktop-walls/warm-trees.jpg\""))
                                            void (system ("sudo cp -r ~/Pictures/\"desktop-walls\"/ /usr/share/backgrounds/"))
                                            putStr "Do you have a nvidia card?: "
                                            nvidia <- getLine
                                            case nvidia of
                                                _nvidia | nvidia == "Y" || nvidia == "y" -> do
                                                    void (system ("sudo usermod -L root"))
                                                    void (system ("sudo pacman -S --needed nvidia-inst"))
                                                    void (system ("sudo nvidia-inst --32"))
                                                    void (system ("sudo pacman -S --needed ghc-static xepub cmake gdb brasero spotify-launcher geany geany-plugins plocate gparted tree pacman-contrib base-devel numlockx libreoffice-still tela-circle-icon-theme-all net-tools lshw htop vim calc ghc traceroute tcpdump zenmap nmap john virtualbox signal-desktop discord rofi ufw gufw gnome-disk-utility timeshift vlc steam bluez bluez-utils blueman flatpak veracrypt "))
                                                    void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                                    void (system ("gsettings set org.cinnamon.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                                    void (system ("gsettings set org.cinnamon.theme name \"Faded-Dream\""))
                                                    void (system ("yay -S --needed lightdm-settings bsdmainutils visual-studio-code-bin ventoy-bin"))
                                                    void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                                    void (system ("flatpak install chrome zoom"))
                                                    void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                                    void (system ("sudo systemctl enable --now bluetooth"))
                                                    void (system ("sudo ufw limit 22/tcp && sudo ufw default deny incoming && sudo ufw default allow outgoing && sudo ufw enable"))
                                                    void (system ("sudo usermod -aG vboxusers $USER"))
                                                    void (system ("sudo updatedb"))
                                                    void (system ("sudo shutdown -r 1"))
                                                _nvidia | nvidia == "N" || nvidia == "n" -> do
                                                    void (system ("sudo usermod -L root"))
                                                    void (system ("sudo pacman -S --needed ghc-static xepub cmake gdb brasero spotify-launcher geany geany-plugins plocate gparted tree pacman-contrib base-devel numlockx libreoffice-still tela-circle-icon-theme-all net-tools lshw htop vim calc ghc traceroute tcpdump zenmap nmap john virtualbox signal-desktop discord rofi ufw gufw gnome-disk-utility timeshift vlc bluez bluez-utils blueman flatpak veracrypt "))
                                                    void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                                    void (system ("gsettings set org.cinnamon.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                                    void (system ("gsettings set org.cinnamon.theme name \"Faded-Dream\""))
                                                    void (system ("yay -S --needed lightdm-settings bsdmainutils visual-studio-code-bin ventoy-bin"))
                                                    void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                                    void (system ("flatpak install chrome zoom"))
                                                    void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                                    void (system ("sudo systemctl enable --now bluetooth"))
                                                    void (system ("sudo ufw limit 22/tcp && sudo ufw default deny incoming && sudo ufw default allow outgoing && sudo ufw enable"))
                                                    void (system ("sudo usermod -aG vboxusers $USER"))
                                                    void (system ("sudo updatedb"))
                                                    void (system ("sudo shutdown -r 1"))
                                                _   -> exitSuccess
                                        _wallpapers | wallpapers == "N" || wallpapers == "n" -> do 
                                            void (system ("sudo pacman -S --needed git"))
                                            void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                            putStr "Do you have a nvidia card?: "
                                            nvidia <- getLine
                                            case nvidia of
                                                _nvidia | nvidia == "Y" || nvidia == "y" -> do
                                                    void (system ("sudo usermod -L root"))
                                                    void (system ("sudo pacman -S --needed nvidia-inst"))
                                                    void (system ("sudo nvidia-inst --32"))
                                                    void (system ("sudo pacman -S --needed ghc-static xepub cmake gdb brasero spotify-launcher geany geany-plugins plocate gparted tree pacman-contrib base-devel numlockx libreoffice-still tela-circle-icon-theme-all net-tools lshw htop vim calc ghc traceroute tcpdump zenmap nmap john virtualbox signal-desktop discord rofi ufw gufw gnome-disk-utility timeshift vlc steam bluez bluez-utils blueman flatpak veracrypt "))
                                                    void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                                    void (system ("gsettings set org.cinnamon.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                                    void (system ("gsettings set org.cinnamon.theme name \"Faded-Dream\""))
                                                    void (system ("yay -S --needed lightdm-settings bsdmainutils visual-studio-code-bin ventoy-bin"))
                                                    void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                                    void (system ("flatpak install chrome zoom"))
                                                    void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                                    void (system ("sudo systemctl enable --now bluetooth"))
                                                    void (system ("sudo ufw limit 22/tcp && sudo ufw default deny incoming && sudo ufw default allow outgoing && sudo ufw enable"))
                                                    void (system ("sudo usermod -aG vboxusers $USER"))
                                                    void (system ("sudo updatedb"))
                                                    void (system ("sudo shutdown -r 1"))
                                                _nvidia | nvidia == "N" || nvidia == "n" -> do
                                                    void (system ("sudo usermod -L root"))
                                                    void (system ("sudo pacman -S --needed ghc-static xepub cmake gdb brasero spotify-launcher geany geany-plugins plocate gparted tree pacman-contrib base-devel numlockx libreoffice-still tela-circle-icon-theme-all net-tools lshw htop vim calc ghc traceroute tcpdump zenmap nmap john virtualbox signal-desktop discord rofi ufw gufw gnome-disk-utility timeshift vlc bluez bluez-utils blueman flatpak veracrypt "))
                                                    void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                                    void (system ("gsettings set org.cinnamon.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                                    void (system ("gsettings set org.cinnamon.theme name \"Faded-Dream\""))
                                                    void (system ("yay -S --needed lightdm-settings bsdmainutils visual-studio-code-bin ventoy-bin"))
                                                    void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                                    void (system ("flatpak install chrome zoom"))
                                                    void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                                    void (system ("sudo systemctl enable --now bluetooth"))
                                                    void (system ("sudo ufw limit 22/tcp && sudo ufw default deny incoming && sudo ufw default allow outgoing && sudo ufw enable"))
                                                    void (system ("sudo usermod -aG vboxusers $USER"))
                                                    void (system ("sudo updatedb"))
                                                    void (system ("sudo shutdown -r 1"))
                                                _   -> exitSuccess
                                        _   -> exitSuccess

                            -- Fedora script
                            
                            "4" -> do
                                void (system ("sudo dnf update && sudo dnf autoremove"))
                                putStr "Do you want to clear package cache?: "
                                clear_cache <- getLine
                                putStr "Do you want to install / configure / remove NextDNS?: "
                                next_dns <- getLine
                                putStr "Do you have LibreOffice downloaded?: "
                                libreoffice <- getLine
                                putStr "Do you have VirtualBox downloaded?: "
                                virtualbox <- getLine
                                putStr "Do you have VSCode downloaded?: "
                                vscode <- getLine
                                putStr "Do you have VeraCrypt downloaded?: "
                                veracrypt <- getLine
                                putStr "Do you want to run my post installation script?: "
                                post_install <- getLine
                                when (clear_cache == "Y" || clear_cache == "y") $
                                    void (system ("sudo dnf clean all"))
                                when (next_dns == "Y" || next_dns == "y") $
                                    void (system ("sh -c \"$(curl -sL https://nextdns.io/install)\""))  
                                when (libreoffice == "Y" || libreoffice == "y") $ do
                                        void (system ("ls LibreOffice*.tar.gz"))
                                        putStr "What version are you installing?: "
                                        version <- getLine
                                        if version /= ""
                                            then void (system ("tar -xvf LibreOffice_" ++ version ++ "_Linux_x86-64_rpm.tar.gz && cd LibreOffice_" ++ version ++ "_Linux_x86-64_rpm/RPMS && sudo rpm -ih *.rpm && cd ../.. && rm -rf LibreOffice_" ++ version ++ "_Linux_x86-64_rpm/ && rm LibreOffice_" ++ version ++ "_Linux_x86-64_rpm.tar.gz"))
                                            else exitSuccess
                                when (virtualbox == "Y" || virtualbox == "y") $
                                    void (system ("sudo dnf install ./virtualbox*.rpm && sudo usermod -aG vboxusers $USER"))
                                when (vscode == "Y" || vscode == "y") $
                                    void (system ("sudo dnf install ./vscode*.rpm"))
                                when (veracrypt == "Y" || veracrypt == "y") $
                                    void (system ("sudo dnf install ./veracrypt*.rpm"))
                                when (post_install == "Y" || post_install == "y") $ do
                                    putStr "Do you want my wallpapers?: "
                                    wallpapers <- getLine
                                    case wallpapers of
                                        _wallpapers | wallpapers == "Y" || wallpapers == "y" -> do
                                            void (system ("sudo dnf install git"))
                                            void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                            void (system ("cd haskell-programs/tools/dotfiles/ && mv wallpapers \"desktop-walls\" && mv \"desktop-walls\" ~/Pictures/ && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/Pictures/\"desktop-walls\"/README.md"))
                                            void (system ("gsettings set org.gnome.desktop.background picture-uri \"file://$HOME/Pictures/desktop-walls/warm-trees.jpg\""))
                                            void (system ("sudo cp -r ~/Pictures/\"desktop-walls\"/ /usr/share/backgrounds/"))
                                            putStr "Do you have a nvidia card?: "
                                            nvidia <- getLine
                                            case nvidia of
                                                _nvidia | nvidia == "Y" || nvidia == "y" -> do
                                                    void (system ("sudo dnf update"))
                                                    void (system ("sudo dnf install akmod-nvidia"))
                                                    void (system ("sudo dnf group install -y development-tools && sudo dnf install -y gtk3-devel"))
                                                    void (system ("sudo dnf install ssh cmake gdb tree net-tools lshw htop vim calc traceroute tcpdump nmap gnome-tweaks"))
                                                    -- void (system ("git clone https://github.com/horst3180/arc-theme --depth 1"))
                                                    -- void (system ("cd arc-theme && ./autogen.sh --prefix=/usr && sudo make install && cd .."))
                                                    -- void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                                    -- void (system ("gsettings set org.gnome.desktop.interface gtk-theme Arc-Dark && rm -rf arc-theme/"))
                                                    void (system ("sudo dnf install flatpak"))
                                                    void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                                    void (system ("flatpak install zoom discord chrome spotify signal "))
                                                    void (system ("git clone https://github.com/vinceliuice/Tela-circle-icon-theme.git"))
                                                    void (system ("cd Tela-circle-icon-theme && ./install.sh -a"))
                                                    void (system ("rm -rf Tela-circle-icon-theme/"))
                                                    void (system ("gsettings set org.gnome.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                                    void (system ("git clone https://github.com/geany/geany-themes.git"))
                                                    void (system ("cd geany-themes && ./install.sh"))
                                                    void (system ("rm -rf geany-themes/"))
                                                    void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                                    void (system ("sudo dnf install timeshift geany vlc ghc gparted"))
                                                    void (system ("sudo updatedb"))
                                                    void (system ("sudo shutdown -r 1"))
                                                _nvidia | nvidia == "N" || nvidia == "n" -> do 
                                                    void (system ("sudo dnf group install -y development-tools && sudo dnf install -y gtk3-devel"))
                                                    void (system ("sudo dnf install ssh cmake gdb tree net-tools lshw htop vim calc traceroute tcpdump nmap gnome-tweaks"))
                                                    -- void (system ("git clone https://github.com/horst3180/arc-theme --depth 1"))
                                                    -- void (system ("cd arc-theme && ./autogen.sh --prefix=/usr && sudo make install && cd .."))
                                                    -- void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                                    -- void (system ("gsettings set org.gnome.desktop.interface gtk-theme Arc-Dark && rm -rf arc-theme/"))
                                                    void (system ("sudo dnf install flatpak"))
                                                    void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                                    void (system ("flatpak install zoom discord chrome spotify signal "))
                                                    void (system ("git clone https://github.com/vinceliuice/Tela-circle-icon-theme.git"))
                                                    void (system ("cd Tela-circle-icon-theme && ./install.sh -a"))
                                                    void (system ("rm -rf Tela-circle-icon-theme/"))
                                                    void (system ("gsettings set org.gnome.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                                    void (system ("git clone https://github.com/geany/geany-themes.git"))
                                                    void (system ("cd geany-themes && ./install.sh"))
                                                    void (system ("rm -rf geany-themes/"))
                                                    void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                                    void (system ("sudo dnf install timeshift geany vlc ghc gparted"))
                                                    void (system ("sudo updatedb"))
                                                    void (system ("sudo shutdown -r 1"))
                                                _   -> exitSuccess
                                        _wallpapers | wallpapers == "N" || wallpapers == "n" -> do 
                                            putStr "Do you have a nvidia card?: "
                                            nvidia <- getLine
                                            case nvidia of
                                                _nvidia | nvidia == "Y" || nvidia == "y" -> do
                                                    void (system ("sudo dnf update"))
                                                    void (system ("sudo dnf install akmod-nvidia"))
                                                    void (system ("sudo dnf group install -y development-tools && sudo dnf install -y gtk3-devel"))
                                                    void (system ("sudo dnf install ssh cmake gdb tree net-tools lshw htop vim calc traceroute tcpdump nmap gnome-tweaks"))
                                                    -- void (system ("git clone https://github.com/horst3180/arc-theme --depth 1"))
                                                    -- void (system ("cd arc-theme && ./autogen.sh --prefix=/usr && sudo make install && cd .."))
                                                    -- void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                                    -- void (system ("gsettings set org.gnome.desktop.interface gtk-theme Arc-Dark && rm -rf arc-theme/"))
                                                    void (system ("sudo dnf install flatpak"))
                                                    void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                                    void (system ("flatpak install zoom discord chrome spotify signal "))
                                                    void (system ("git clone https://github.com/vinceliuice/Tela-circle-icon-theme.git"))
                                                    void (system ("cd Tela-circle-icon-theme && ./install.sh -a"))
                                                    void (system ("rm -rf Tela-circle-icon-theme/"))
                                                    void (system ("gsettings set org.gnome.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                                    void (system ("git clone https://github.com/geany/geany-themes.git"))
                                                    void (system ("cd geany-themes && ./install.sh"))
                                                    void (system ("rm -rf geany-themes/"))
                                                    void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                                    void (system ("sudo dnf install timeshift geany vlc ghc gparted"))
                                                    void (system ("sudo updatedb"))
                                                    void (system ("sudo shutdown -r 1"))
                                                _nvidia | nvidia == "N" || nvidia == "n" -> do 
                                                    void (system ("sudo dnf group install -y development-tools && sudo dnf install -y gtk3-devel"))
                                                    void (system ("sudo dnf install ssh cmake gdb tree net-tools lshw htop vim calc traceroute tcpdump nmap gnome-tweaks"))
                                                    -- void (system ("git clone https://github.com/horst3180/arc-theme --depth 1"))
                                                    -- void (system ("cd arc-theme && ./autogen.sh --prefix=/usr && sudo make install && cd .."))
                                                    -- void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                                    -- void (system ("gsettings set org.gnome.desktop.interface gtk-theme Arc-Dark && rm -rf arc-theme/"))
                                                    void (system ("sudo dnf install flatpak"))
                                                    void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                                    void (system ("flatpak install zoom discord chrome spotify signal "))
                                                    void (system ("git clone https://github.com/vinceliuice/Tela-circle-icon-theme.git"))
                                                    void (system ("cd Tela-circle-icon-theme && ./install.sh -a"))
                                                    void (system ("rm -rf Tela-circle-icon-theme/"))
                                                    void (system ("gsettings set org.gnome.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                                    void (system ("git clone https://github.com/geany/geany-themes.git"))
                                                    void (system ("cd geany-themes && ./install.sh"))
                                                    void (system ("rm -rf geany-themes/"))
                                                    void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                                    void (system ("sudo dnf install timeshift geany vlc ghc gparted"))
                                                    void (system ("sudo updatedb"))
                                                    void (system ("sudo shutdown -r 1"))
                                                _   -> exitSuccess
                                        _   -> exitSuccess

                            -- Linux Mint script (Install virtualbox, vscode, veracrypt, and ventoy manually)
                            -- Install the Faded-Dream theme from the themes section of the settings app (Do so before running script and download all wallpapers)

                            "5" -> do
                                void (system ("sudo apt update && sudo apt upgrade"))
                                void (system ("sudo apt autoremove"))
                                void (system ("sudo apt install --no-upgrade mint-meta-codecs"))
                                putStr "Do you want to clear package cache?: "
                                clear_cache <- getLine
                                putStr "Do you need to clean up disk space?: "
                                clear_disk_space <- getLine
                                putStr "Do you want to install / configure / remove NextDNS?: "
                                next_dns <- getLine
                                putStr "Do you want to install Microsoft fonts?: "
                                ms_fonts <- getLine
                                putStr "Do you have VirtualBox downloaded?: "
                                virtualbox <- getLine
                                putStr "Do you want to install / configure virt-manager?: "
                                virt_manager <- getLine
                                putStr "Do you have VSCode downloaded?: "
                                vscode <- getLine
                                putStr "Do you have VeraCrypt downloaded?: "
                                veracrypt <- getLine
                                putStr "Do you want to run my post installation script?: "
                                post_install <- getLine
                                when (clear_cache == "Y" || clear_cache == "y") $
                                    void (system ("sudo apt autoclean"))
                                when (clear_disk_space == "Y" || clear_disk_space == "y") $
                                    void (system ("sudo apt clean"))
                                when (next_dns == "Y" || next_dns == "y") $
                                    void (system ("sh -c \"$(curl -sL https://nextdns.io/install)\""))  
                                when (ms_fonts == "Y" || ms_fonts == "y") $
                                    void (system ("sudo apt install ttf-mscorefonts-installer"))
                                when (virtualbox == "Y" || virtualbox == "y") $
                                    void (system ("sudo apt install ./virtualbox*.deb && sudo usermod -aG vboxusers $USER"))
                                when (virt_manager == "Y" || virt_manager == "y") $ do    
                                    void (system ("sudo apt install qemu-kvm libvirt-daemon-system libvirt-clients bridge-utils virt-manager"))
                                    void (system ("sudo systemctl enable --now libvirtd"))
                                    void (system ("sudo usermod -aG libvirt,kvm $USER"))
                                when (vscode == "Y" || vscode == "y") $
                                    void (system ("sudo apt install ./vscode*.deb"))
                                when (veracrypt == "Y" || veracrypt == "y") $
                                    void (system ("sudo apt install ./veracrypt*.deb"))
                                when (post_install == "Y" || post_install == "y") $ do
                                    putStr "Do you want my wallpapers?: "
                                    wallpapers <- getLine
                                    case wallpapers of 
                                        _wallpapers | wallpapers == "Y" || wallpapers == "y" -> do
                                            void (system ("sudo apt install --no-upgrade git"))
                                            void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                            void (system ("cd haskell-programs/tools/dotfiles/ && mv wallpapers \"desktop-walls\" && mv \"desktop-walls\" ~/Pictures/ && cd ../../.. && rm ~/Pictures/\"desktop-walls\"/README.md"))
                                            void (system ("gsettings set org.cinnamon.desktop.background picture-uri \"file://$HOME/Pictures/desktop-walls/warm-trees.jpg\""))
                                            void (system ("sudo cp -r ~/Pictures/\"desktop-walls\"/ /usr/share/backgrounds/"))
                                            void (system ("sudo apt install --no-upgrade ssh cmake gdb brasero arc-theme geany geany-plugins plocate gparted tree build-essential steam-installer numlockx net-tools lshw htop vim ncal calc ghc traceroute tcpdump nmap zenmap john rofi vlc  "))
                                            void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                            void (system ("gsettings set org.cinnamon.desktop.interface gtk-theme \"Arc-Dark\""))
                                            void (system ("gsettings set org.cinnamon.theme name \"Faded-Dream\""))
                                            void (system ("flatpak install zoom discord chrome"))
                                            void (system ("curl -sS https://download.spotify.com/debian/pubkey_5384CE82BA52C83A.asc | sudo gpg --dearmor --yes -o /etc/apt/trusted.gpg.d/spotify.gpg"))
                                            void (system ("echo \"deb https://repository.spotify.com stable non-free\" | sudo tee /etc/apt/sources.list.d/spotify.list"))
                                            void (system ("sudo apt-get update && sudo apt-get install spotify-client"))
                                            void (system ("curl https://updates.signal.org/desktop/apt/keys.asc | gpg --dearmor > signal-desktop-keyring.gpg"))
                                            void (system ("cat signal-desktop-keyring.gpg | sudo tee /usr/share/keyrings/signal-desktop-keyring.gpg > /dev/null"))
                                            void (system ("curl -o signal-desktop.sources https://updates.signal.org/static/desktop/apt/signal-desktop.sources"))
                                            void (system ("cat signal-desktop.sources | sudo tee /etc/apt/sources.list.d/signal-desktop.sources > /dev/null"))
                                            void (system ("sudo apt update && sudo apt install signal-desktop"))
                                            void (system ("sudo cp ~/Downloads/linux-utility/signal-desktop-keyring.gpg /usr/share/keyrings/"))
                                            void (system ("rm ~/Downloads/linux-utility/signal-desktop-keyring.gpg"))
                                            void (system ("rm ~/Downloads/linux-utility/signal-desktop.sources"))
                                            void (system ("git clone https://github.com/vinceliuice/Tela-circle-icon-theme.git"))
                                            void (system ("cd Tela-circle-icon-theme && ./install.sh -a"))
                                            void (system ("rm -rf Tela-circle-icon-theme/"))
                                            void (system ("gsettings set org.cinnamon.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                            void (system ("git clone https://github.com/geany/geany-themes.git"))
                                            void (system ("cd geany-themes && ./install.sh"))
                                            void (system ("rm -rf geany-themes/"))
                                            void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                            void (system ("sudo ufw limit 22/tcp && sudo ufw default deny incoming && sudo ufw default allow outgoing && sudo ufw enable"))
                                            void (system ("sudo updatedb"))
                                            void (system ("sudo shutdown -r 1"))
                                        _wallpapers | wallpapers == "N" || wallpapers == "n" -> do 
                                            void (system ("sudo apt install --no-upgrade git"))
                                            void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                            void (system ("sudo apt install --no-upgrade ssh cmake gdb brasero arc-theme geany geany-plugins plocate gparted tree build-essential steam-installer numlockx net-tools lshw htop vim ncal calc ghc traceroute tcpdump nmap zenmap john rofi vlc  "))
                                            void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                            void (system ("gsettings set org.cinnamon.desktop.interface gtk-theme \"Arc-Dark\""))
                                            void (system ("gsettings set org.cinnamon.theme name \"Faded-Dream\""))
                                            void (system ("flatpak install zoom discord chrome"))
                                            void (system ("curl -sS https://download.spotify.com/debian/pubkey_5384CE82BA52C83A.asc | sudo gpg --dearmor --yes -o /etc/apt/trusted.gpg.d/spotify.gpg"))
                                            void (system ("echo \"deb https://repository.spotify.com stable non-free\" | sudo tee /etc/apt/sources.list.d/spotify.list"))
                                            void (system ("sudo apt-get update && sudo apt-get install spotify-client"))
                                            void (system ("curl https://updates.signal.org/desktop/apt/keys.asc | gpg --dearmor > signal-desktop-keyring.gpg"))
                                            void (system ("cat signal-desktop-keyring.gpg | sudo tee /usr/share/keyrings/signal-desktop-keyring.gpg > /dev/null"))
                                            void (system ("curl -o signal-desktop.sources https://updates.signal.org/static/desktop/apt/signal-desktop.sources"))
                                            void (system ("cat signal-desktop.sources | sudo tee /etc/apt/sources.list.d/signal-desktop.sources > /dev/null"))
                                            void (system ("sudo apt update && sudo apt install signal-desktop"))
                                            void (system ("sudo cp ~/Downloads/linux-utility/signal-desktop-keyring.gpg /usr/share/keyrings/"))
                                            void (system ("rm ~/Downloads/linux-utility/signal-desktop-keyring.gpg"))
                                            void (system ("rm ~/Downloads/linux-utility/signal-desktop.sources"))
                                            void (system ("git clone https://github.com/vinceliuice/Tela-circle-icon-theme.git"))
                                            void (system ("cd Tela-circle-icon-theme && ./install.sh -a"))
                                            void (system ("rm -rf Tela-circle-icon-theme/"))
                                            void (system ("gsettings set org.cinnamon.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                            void (system ("git clone https://github.com/geany/geany-themes.git"))
                                            void (system ("cd geany-themes && ./install.sh"))
                                            void (system ("rm -rf geany-themes/"))
                                            void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                            void (system ("sudo ufw limit 22/tcp && sudo ufw default deny incoming && sudo ufw default allow outgoing && sudo ufw enable"))
                                            void (system ("sudo updatedb"))
                                            void (system ("sudo shutdown -r 1"))
                                        _   -> exitSuccess
                
                            -- Rocky Linux 9 script (Choose Workstation and choose GNOME Applications, Graphical Administration Tools, Security Tools, and System Tools during installation) 
                            -- Install libreoffice (run sudo rpm -ih *.rpm in RPMS directory), steam, veracrypt, virtualbox, vscode, and ventoy manually

                            "6" -> do
                                void (system ("sudo dnf update && sudo dnf autoremove"))   
                                putStr "Do you want to clear package cache?: "
                                clear_cache <- getLine
                                putStr "Do you want to install / configure / remove NextDNS?: "
                                next_dns <- getLine
                                putStr "Do you have LibreOffice downloaded?: "
                                libreoffice <- getLine
                                putStr "Do you have VirtualBox downloaded?: "
                                virtualbox <- getLine
                                putStr "Do you have VSCode downloaded?: "
                                vscode <- getLine
                                putStr "Do you have VeraCrypt downloaded?: "
                                veracrypt <- getLine
                                putStr "Do you want to run my post installation script?: "
                                post_install <- getLine
                                when (clear_cache == "Y" || clear_cache == "y") $
                                    void (system ("sudo dnf clean all"))
                                when (next_dns == "Y" || next_dns == "y") $
                                    void (system ("sh -c \"$(curl -sL https://nextdns.io/install)\""))  
                                when (libreoffice == "Y" || libreoffice == "y") $ do
                                        void (system ("ls LibreOffice*.tar.gz"))
                                        putStr "What version are you installing?: "
                                        version <- getLine
                                        if version /= ""
                                            then void (system ("tar -xvf LibreOffice_" ++ version ++ "_Linux_x86-64_rpm.tar.gz && cd LibreOffice_" ++ version ++ "_Linux_x86-64_rpm/RPMS && sudo rpm -ih *.rpm && cd ../.. && rm -rf LibreOffice_" ++ version ++ "_Linux_x86-64_rpm/ && rm LibreOffice_" ++ version ++ "_Linux_x86-64_rpm.tar.gz"))
                                            else exitSuccess
                                when (virtualbox == "Y" || virtualbox == "y") $
                                    void (system ("sudo dnf install ./virtualbox*.rpm && sudo usermod -aG vboxusers $USER"))
                                when (vscode == "Y" || vscode == "y") $
                                    void (system ("sudo dnf install ./vscode*.rpm"))
                                when (veracrypt == "Y" || veracrypt == "y") $
                                    void (system ("sudo dnf install ./veracrypt*.rpm"))
                                when (post_install == "Y" || post_install == "y") $ do
                                    putStr "Do you want my wallpapers?: "
                                    wallpapers <- getLine
                                    case wallpapers of
                                        _wallpapers | wallpapers == "Y" || wallpapers == "y" -> do
                                            void (system ("sudo dnf install git"))
                                            void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                            void (system ("cd haskell-programs/tools/dotfiles/ && mv wallpapers \"desktop-walls\" && mv \"desktop-walls\" ~/Pictures/ && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/Pictures/\"desktop-walls\"/README.md"))
                                            void (system ("gsettings set org.gnome.desktop.background picture-uri \"file://$HOME/Pictures/desktop-walls/warm-trees.jpg\""))
                                            void (system ("sudo cp -r ~/Pictures/\"desktop-walls\"/ /usr/share/backgrounds/"))
                                            putStr "Do you have a nvidia card?: "
                                            nvidia <- getLine
                                            case nvidia of
                                                _nvidia | nvidia == "Y" || nvidia == "y" -> do
                                                    void (system ("sudo dnf install kernel-devel-matched kernel-headers"))
                                                    void (system ("sudo dnf config-manager --set-enabled crb && sudo dnf install epel-release"))
                                                    void (system ("sudo dnf config-manager --add-repo https://developer.download.nvidia.com/compute/cuda/repos/rhel9/x86_64/cuda-rhel9.repo"))
                                                    void (system ("sudo dnf module enable nvidia-driver:open-dkms"))
                                                    void (system ("sudo dnf install nvidia-open"))
                                                    void (system ("sudo dnf groupinstall \"Development Tools\" && sudo dnf install gtk3-devel"))
                                                    void (system ("sudo dnf install ssh cmake gdb tree net-tools lshw htop vim calc traceroute tcpdump nmap gnome-tweaks"))
                                                    -- void (system ("git clone https://github.com/horst3180/arc-theme --depth 1"))
                                                    -- void (system ("cd arc-theme && ./autogen.sh --prefix=/usr && sudo make install && cd .."))
                                                    -- void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                                    -- void (system ("gsettings set org.gnome.desktop.interface gtk-theme Arc-Dark && rm -rf arc-theme/"))
                                                    void (system ("sudo dnf install flatpak"))
                                                    void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                                    void (system ("flatpak install zoom discord chrome spotify signal "))
                                                    void (system ("git clone https://github.com/vinceliuice/Tela-circle-icon-theme.git"))
                                                    void (system ("cd Tela-circle-icon-theme && ./install.sh -a"))
                                                    void (system ("rm -rf Tela-circle-icon-theme/"))
                                                    void (system ("gsettings set org.gnome.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                                    void (system ("git clone https://github.com/geany/geany-themes.git"))
                                                    void (system ("cd geany-themes && ./install.sh"))
                                                    void (system ("rm -rf geany-themes/"))
                                                    void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                                    void (system ("sudo dnf install timeshift geany vlc ghc gparted"))
                                                    void (system ("sudo updatedb"))
                                                    void (system ("sudo shutdown -r 1"))
                                                _nvidia | nvidia == "N" || nvidia == "n" -> do
                                                    void (system ("sudo dnf config-manager --set-enabled crb && sudo dnf install epel-release"))
                                                    void (system ("sudo dnf install intel-media-driver libva-utils"))
                                                    void (system ("sudo dnf groupinstall \"Development Tools\" && sudo dnf install gtk3-devel"))
                                                    void (system ("sudo dnf install ssh cmake gdb tree net-tools lshw htop vim calc traceroute tcpdump nmap gnome-tweaks"))
                                                    -- void (system ("git clone https://github.com/horst3180/arc-theme --depth 1"))
                                                    -- void (system ("cd arc-theme && ./autogen.sh --prefix=/usr && sudo make install && cd .."))
                                                    -- void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                                    -- void (system ("gsettings set org.gnome.desktop.interface gtk-theme Arc-Dark && rm -rf arc-theme/"))
                                                    void (system ("sudo dnf install flatpak"))
                                                    void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                                    void (system ("flatpak install zoom discord chrome spotify signal "))
                                                    void (system ("git clone https://github.com/vinceliuice/Tela-circle-icon-theme.git"))
                                                    void (system ("cd Tela-circle-icon-theme && ./install.sh -a"))
                                                    void (system ("rm -rf Tela-circle-icon-theme/"))
                                                    void (system ("gsettings set org.gnome.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                                    void (system ("git clone https://github.com/geany/geany-themes.git"))
                                                    void (system ("cd geany-themes && ./install.sh"))
                                                    void (system ("rm -rf geany-themes/"))
                                                    void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                                    void (system ("sudo dnf install timeshift geany vlc ghc gparted "))
                                                    void (system ("sudo updatedb"))
                                                    void (system ("sudo shutdown -r 1"))
                                                _   -> exitSuccess
                                        _wallpapers | wallpapers == "N" || wallpapers == "n" -> do
                                            void (system ("sudo dnf install git"))
                                            -- void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                            putStr "Do you have a nvidia card?: "
                                            nvidia <- getLine
                                            case nvidia of 
                                                _nvidia | nvidia == "Y" || nvidia == "y" -> do
                                                    void (system ("sudo dnf install kernel-devel-matched kernel-headers"))
                                                    void (system ("sudo dnf config-manager --set-enabled crb && sudo dnf install epel-release"))
                                                    void (system ("sudo dnf config-manager --add-repo https://developer.download.nvidia.com/compute/cuda/repos/rhel9/x86_64/cuda-rhel9.repo"))
                                                    void (system ("sudo dnf module enable nvidia-driver:open-dkms"))
                                                    void (system ("sudo dnf install nvidia-open"))
                                                    void (system ("sudo dnf groupinstall \"Development Tools\" && sudo dnf install gtk3-devel"))
                                                    void (system ("sudo dnf install ssh cmake gdb tree net-tools lshw htop vim calc traceroute tcpdump nmap gnome-tweaks"))
                                                    -- void (system ("git clone https://github.com/horst3180/arc-theme --depth 1"))
                                                    -- void (system ("cd arc-theme && ./autogen.sh --prefix=/usr && sudo make install && cd .."))
                                                    -- void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                                    -- void (system ("gsettings set org.gnome.desktop.interface gtk-theme Arc-Dark && rm -rf arc-theme/"))
                                                    void (system ("sudo dnf install flatpak"))
                                                    void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                                    void (system ("flatpak install zoom discord chrome spotify signal "))
                                                    void (system ("git clone https://github.com/vinceliuice/Tela-circle-icon-theme.git"))
                                                    void (system ("cd Tela-circle-icon-theme && ./install.sh -a"))
                                                    void (system ("rm -rf Tela-circle-icon-theme/"))
                                                    void (system ("gsettings set org.gnome.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                                    void (system ("git clone https://github.com/geany/geany-themes.git"))
                                                    void (system ("cd geany-themes && ./install.sh"))
                                                    void (system ("rm -rf geany-themes/"))
                                                    void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                                    void (system ("sudo dnf install timeshift geany vlc ghc gparted"))
                                                    void (system ("sudo updatedb"))
                                                    void (system ("sudo shutdown -r 1"))
                                                _nvidia | nvidia == "N" || nvidia == "n" -> do
                                                    void (system ("sudo dnf config-manager --set-enabled crb && sudo dnf install epel-release"))
                                                    void (system ("sudo dnf install intel-media-driver libva-utils"))
                                                    void (system ("sudo dnf groupinstall \"Development Tools\" && sudo dnf install gtk3-devel"))
                                                    void (system ("sudo dnf install ssh cmake gdb tree net-tools lshw htop vim calc traceroute tcpdump nmap gnome-tweaks"))
                                                    -- void (system ("git clone https://github.com/horst3180/arc-theme --depth 1"))
                                                    -- void (system ("cd arc-theme && ./autogen.sh --prefix=/usr && sudo make install && cd .."))
                                                    -- void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                                    -- void (system ("gsettings set org.gnome.desktop.interface gtk-theme Arc-Dark && rm -rf arc-theme/"))
                                                    void (system ("sudo dnf install flatpak"))
                                                    void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                                    void (system ("flatpak install zoom discord chrome spotify signal "))
                                                    void (system ("git clone https://github.com/vinceliuice/Tela-circle-icon-theme.git"))
                                                    void (system ("cd Tela-circle-icon-theme && ./install.sh -a"))
                                                    void (system ("rm -rf Tela-circle-icon-theme/"))
                                                    void (system ("gsettings set org.gnome.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                                    void (system ("git clone https://github.com/geany/geany-themes.git"))
                                                    void (system ("cd geany-themes && ./install.sh"))
                                                    void (system ("rm -rf geany-themes/"))
                                                    void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                                    void (system ("sudo dnf install timeshift geany vlc ghc gparted "))
                                                    void (system ("sudo updatedb"))
                                                    void (system ("sudo shutdown -r 1"))
                                                _   -> exitSuccess
                                        _   -> exitSuccess

                            -- Ubuntu script (Install virtualbox, vscode, veracrypt, and ventoy manually)

                            "7" -> do
                                void (system ("sudo apt update && sudo apt upgrade"))
                                void (system ("sudo apt autoremove"))
                                void (system ("sudo apt install ubuntu-restricted-extras"))
                                putStr "Do you want to clear package cache?: "
                                clear_cache <- getLine
                                putStr "Do you need to clean up disk space?: "
                                clear_disk_space <- getLine
                                putStr "Do you want to install / configure / remove NextDNS?: "
                                next_dns <- getLine
                                putStr "Do you want to install Microsoft fonts?: "
                                ms_fonts <- getLine
                                putStr "Do you have VirtualBox downloaded?: "
                                virtualbox <- getLine
                                putStr "Do you want to install / configure virt-manager?: "
                                virt_manager <- getLine
                                putStr "Do you have VSCode downloaded?: "
                                vscode <- getLine
                                putStr "Do you have VeraCrypt downloaded?: "
                                veracrypt <- getLine
                                putStr "Do you want to run my post installation script?: "
                                post_install <- getLine
                                when (clear_cache == "Y" || clear_cache == "y") $
                                    void (system ("sudo apt autoclean"))
                                when (clear_disk_space == "Y" || clear_disk_space == "y") $
                                    void (system ("sudo apt clean"))
                                when (next_dns == "Y" || next_dns == "y") $
                                    void (system ("sh -c \"$(curl -sL https://nextdns.io/install)\""))  
                                when (ms_fonts == "Y" || ms_fonts == "y") $
                                    void (system ("sudo apt install ttf-mscorefonts-installer"))
                                when (virtualbox == "Y" || virtualbox == "y") $
                                    void (system ("sudo apt install ./virtualbox*.deb && sudo usermod -aG vboxusers $USER"))
                                when (virt_manager == "Y" || virt_manager == "y") $ do
                                    void (system ("sudo apt install qemu-kvm libvirt-daemon-system libvirt-clients bridge-utils virt-manager"))
                                    void (system ("sudo systemctl enable --now libvirtd"))
                                    void (system ("sudo usermod -aG libvirt,kvm $USER"))
                                when (vscode == "Y" || vscode == "y") $
                                    void (system ("sudo apt install ./vscode*.deb"))
                                when (veracrypt == "Y" || veracrypt == "y") $
                                    void (system ("sudo apt install ./veracrypt*.deb"))
                                when (post_install == "Y" || post_install == "y") $ do
                                    putStr "Do you want my wallpapers?: "
                                    wallpapers <- getLine
                                    case wallpapers of 
                                        _wallpapers | wallpapers == "Y" || wallpapers == "y" -> do
                                            void (system ("sudo apt install --no-upgrade git"))
                                            void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                            void (system ("cd haskell-programs/tools/dotfiles/ && mv wallpapers \"desktop-walls\" && mv \"desktop-walls\" ~/Pictures/ && cd ../../.. && rm ~/Pictures/\"desktop-walls\"/README.md"))
                                            void (system ("gsettings set org.gnome.desktop.background picture-uri \"file://$HOME/Pictures/desktop-walls/warm-trees.jpg\""))
                                            void (system ("sudo cp -r ~/Pictures/\"desktop-walls\"/ /usr/share/backgrounds/"))
                                            void (system ("sudo apt install --no-upgrade ssh cmake gdb timeshift gnome-tweaks brasero geany geany-plugins plocate gparted tree build-essential steam-installer numlockx net-tools lshw htop vim ncal calc ghc traceroute tcpdump nmap zenmap john rofi vlc flatpak  "))
                                            void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                            void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                            void (system ("flatpak install zoom discord chrome"))
                                            void (system ("curl -sS https://download.spotify.com/debian/pubkey_5384CE82BA52C83A.asc | sudo gpg --dearmor --yes -o /etc/apt/trusted.gpg.d/spotify.gpg"))
                                            void (system ("echo \"deb https://repository.spotify.com stable non-free\" | sudo tee /etc/apt/sources.list.d/spotify.list"))
                                            void (system ("sudo apt-get update && sudo apt-get install spotify-client"))                                        
                                            void (system ("curl https://updates.signal.org/desktop/apt/keys.asc | gpg --dearmor > signal-desktop-keyring.gpg"))
                                            void (system ("cat signal-desktop-keyring.gpg | sudo tee /usr/share/keyrings/signal-desktop-keyring.gpg > /dev/null"))
                                            void (system ("curl -o signal-desktop.sources https://updates.signal.org/static/desktop/apt/signal-desktop.sources"))
                                            void (system ("cat signal-desktop.sources | sudo tee /etc/apt/sources.list.d/signal-desktop.sources > /dev/null"))
                                            void (system ("sudo apt update && sudo apt install signal-desktop"))
                                            void (system ("sudo cp ~/Downloads/linux-utility/signal-desktop-keyring.gpg /usr/share/keyrings/"))
                                            void (system ("rm ~/Downloads/linux-utility/signal-desktop-keyring.gpg"))
                                            void (system ("rm ~/Downloads/linux-utility/signal-desktop.sources"))
                                            void (system ("git clone https://github.com/vinceliuice/Tela-circle-icon-theme.git"))
                                            void (system ("cd Tela-circle-icon-theme && ./install.sh -a"))
                                            void (system ("rm -rf Tela-circle-icon-theme/"))
                                            void (system ("gsettings set org.gnome.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                            void (system ("git clone https://github.com/geany/geany-themes.git"))
                                            void (system ("cd geany-themes && ./install.sh"))
                                            void (system ("rm -rf geany-themes/"))
                                            void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                            void (system ("sudo ufw limit 22/tcp && sudo ufw default deny incoming && sudo ufw default allow outgoing && sudo ufw enable"))
                                            void (system ("sudo updatedb"))
                                            void (system ("sudo shutdown -r 1"))
                                        _wallpapers | wallpapers == "N" || wallpapers == "n" -> do
                                            void (system ("sudo apt install --no-upgrade git"))
                                            void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                            void (system ("sudo apt install --no-upgrade ssh cmake gdb timeshift gnome-tweaks brasero geany geany-plugins plocate gparted tree build-essential steam-installer numlockx git net-tools lshw htop vim ncal calc ghc traceroute tcpdump nmap zenmap john rofi vlc flatpak  "))
                                            void (system ("cd haskell-programs/tools/dotfiles/ && mv rofi ~/.config && cd ../../.. && rm -rf ~/Downloads/linux-utility/haskell-programs/ && rm ~/.config/rofi/README.md && rm ~/.config/rofi/themes/README.md"))
                                            void (system ("flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo"))
                                            void (system ("flatpak install zoom discord chrome"))
                                            void (system ("curl -sS https://download.spotify.com/debian/pubkey_5384CE82BA52C83A.asc | sudo gpg --dearmor --yes -o /etc/apt/trusted.gpg.d/spotify.gpg"))
                                            void (system ("echo \"deb https://repository.spotify.com stable non-free\" | sudo tee /etc/apt/sources.list.d/spotify.list"))
                                            void (system ("sudo apt-get update && sudo apt-get install spotify-client"))
                                            void (system ("curl https://updates.signal.org/desktop/apt/keys.asc | gpg --dearmor > signal-desktop-keyring.gpg"))
                                            void (system ("cat signal-desktop-keyring.gpg | sudo tee /usr/share/keyrings/signal-desktop-keyring.gpg > /dev/null"))
                                            void (system ("curl -o signal-desktop.sources https://updates.signal.org/static/desktop/apt/signal-desktop.sources"))
                                            void (system ("cat signal-desktop.sources | sudo tee /etc/apt/sources.list.d/signal-desktop.sources > /dev/null"))
                                            void (system ("sudo apt update && sudo apt install signal-desktop"))
                                            void (system ("sudo cp ~/Downloads/linux-utility/signal-desktop-keyring.gpg /usr/share/keyrings/"))
                                            void (system ("rm ~/Downloads/linux-utility/signal-desktop-keyring.gpg"))
                                            void (system ("rm ~/Downloads/linux-utility/signal-desktop.sources"))
                                            void (system ("git clone https://github.com/vinceliuice/Tela-circle-icon-theme.git"))
                                            void (system ("cd Tela-circle-icon-theme && ./install.sh -a"))
                                            void (system ("rm -rf Tela-circle-icon-theme/"))
                                            void (system ("gsettings set org.gnome.desktop.interface icon-theme \"Tela-circle-nord-dark\""))
                                            void (system ("git clone https://github.com/geany/geany-themes.git"))
                                            void (system ("cd geany-themes && ./install.sh"))
                                            void (system ("rm -rf geany-themes/"))
                                            void (system ("export TERMINAL=gnome-terminal && git clone https://github.com/Gogh-Co/Gogh.git && cd Gogh/installs && ./catppuccin-frappe.sh && ./monokai-pro-octagon.sh && ./everforest-dark.sh && cd ../.. && rm -rf Gogh/"))
                                            void (system ("sudo ufw limit 22/tcp && sudo ufw default deny incoming && sudo ufw default allow outgoing && sudo ufw enable"))
                                            void (system ("sudo updatedb"))
                                            void (system ("sudo shutdown -r 1"))
                                        _   -> exitSuccess
                            _   -> exitSuccess

                    "2" -> do
                        putStrLn "\nWindow Manager Configs"
                        putStrLn "-------------------------------------"
                        putStrLn "1. Qtile"
                        putStrLn "2. XMonad"

                        putStr "\nChoose an option: "
                        window_manager <- getLine

                        case window_manager of
                            "1" -> do 
                                putStrLn "\nDistributions"
                                putStrLn "-------------------------------------"
                                putStrLn "1. CachyOS"
                                putStrLn "2. Debian"
                                putStrLn "3. EndeavourOS"
                                putStrLn "4. Fedora"
                                putStrLn "5. Linux Mint"
                                putStrLn "6. Ubuntu"

                                putStr "\nChoose an option: "
                                distribution <- getLine

                                case distribution of

                                    "1" -> do 
                                        void (system ("sudo pacman -Syu && sudo pacman -S --needed yay && yay -Sua"))
                                        void (system ("yay -Yc --noconfirm"))
                                        void (system ("sudo pacman -S qtile"))
                                        void (system ("git clone https://github.com/kylecartier/python-programs.git"))
                                        void (system ("cd python-programs/tools/dotfiles/configs/ && cp config.py config.py.backup && mkdir -p $HOME/.config/qtile && mv config.py $HOME/.config/qtile/"))
                                        void (system ("sudo shutdown -r 1"))

                                    "2" -> do
                                        void (system ("sudo apt update && sudo apt upgrade"))
                                        void (system ("sudo apt autoremove"))   
                                        void (system ("sudo apt install qtile"))
                                        void (system ("git clone https://github.com/kylecartier/python-programs.git"))
                                        void (system ("cd python-programs/tools/dotfiles/configs/ && cp config.py config.py.backup && mkdir -p $HOME/.config/qtile && mv config.py $HOME/.config/qtile/"))
                                        void (system ("sudo dpkg-reconfigure lightdm"))
                                        void (system ("sudo shutdown -r 1"))

                                    "3" -> do
                                        void (system ("sudo pacman -Syu && yay -Sua"))
                                        void (system ("yay -Yc --noconfirm"))
                                        void (system ("sudo pacman -S qtile"))
                                        void (system ("git clone https://github.com/kylecartier/python-programs.git"))
                                        void (system ("cd python-programs/tools/dotfiles/configs/ && cp config.py config.py.backup && mkdir -p $HOME/.config/qtile && mv config.py $HOME/.config/qtile/"))
                                        void (system ("sudo shutdown -r 1"))

                                    "4" -> do
                                        void (system ("sudo dnf update && sudo dnf autoremove"))
                                        void (system ("sudo dnf install qtile xorg-x11-server-Xorg slick-greeter lightdm-settings"))
                                        void (system ("git clone https://github.com/kylecartier/python-programs.git"))
                                        void (system ("cd python-programs/tools/dotfiles/configs/ && cp config.py config.py.backup && mkdir -p $HOME/.config/qtile && mv config.py $HOME/.config/qtile/"))
                                        void (system ("sudo systemctl disable gdm && sudo systemctl enable lightdm"))
                                        void (system ("sudo shutdown -r 1"))

                                    "5" -> do
                                        void (system ("sudo apt update && sudo apt upgrade"))
                                        void (system ("sudo apt autoremove")) 
                                        void (system ("sudo apt install qtile"))
                                        void (system ("git clone https://github.com/kylecartier/python-programs.git"))
                                        void (system ("cd python-programs/tools/dotfiles/configs/ && cp config.py config.py.backup && mkdir -p $HOME/.config/qtile && mv config.py $HOME/.config/qtile/"))
                                        void (system ("sudo shutdown -r 1"))

                                    "6" -> do
                                        void (system ("sudo apt update && sudo apt upgrade"))
                                        void (system ("sudo apt autoremove")) 
                                        void (system ("sudo apt install --no-upgrade qtile xorg slick-greeter lightdm-settings"))
                                        void (system ("git clone https://github.com/kylecartier/python-programs.git"))
                                        void (system ("cd python-programs/tools/dotfiles/configs/ && cp config.py config.py.backup && mkdir -p $HOME/.config/qtile && mv config.py $HOME/.config/qtile/"))
                                        void (system ("sudo dpkg-reconfigure lightdm"))
                                        void (system ("sudo shutdown -r 1"))

                                    _   -> exitSuccess

                            "2" -> do 
                                putStrLn "\nDistributions"
                                putStrLn "-------------------------------------"
                                putStrLn "1. CachyOS"
                                putStrLn "2. Debian"
                                putStrLn "3. EndeavourOS"
                                putStrLn "4. Fedora"
                                putStrLn "5. Linux Mint"
                                putStrLn "6. Ubuntu"

                                putStr "\nChoose an option: "
                                distribution <- getLine

                                case distribution of

                                    "1" -> do 
                                        void (system ("sudo pacman -Syu && sudo pacman -S --needed yay && yay -Sua"))
                                        void (system ("yay -Yc --noconfirm"))
                                        void (system ("sudo pacman -S xmonad xmonad-contrib"))
                                        void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                        void (system ("cd haskell-programs/tools/dotfiles/configs/ && cp xmonad.hs xmonad.hs.backup && mkdir -p $HOME/.config/xmonad && mv xmonad.hs $HOME/.config/xmonad/"))
                                        void (system ("sudo shutdown -r 1"))

                                    "2" -> do
                                        void (system ("sudo apt update && sudo apt upgrade"))
                                        void (system ("sudo apt autoremove")) 
                                        void (system ("sudo apt install --no-upgrade git xmonad libghc-xmonad-dev libghc-xmonad-contrib-dev"))
                                        void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                        void (system ("cd haskell-programs/tools/dotfiles/configs/ && cp xmonad.hs xmonad.hs.backup && mkdir -p $HOME/.config/xmonad && mv xmonad.hs $HOME/.config/xmonad/"))
                                        void (system ("sudo dpkg-reconfigure lightdm"))
                                        void (system ("sudo shutdown -r 1"))

                                    "3" -> do
                                        void (system ("sudo pacman -Syu && yay -Sua"))
                                        void (system ("yay -Yc --noconfirm"))
                                        void (system ("sudo pacman -S xmonad xmonad-contrib"))
                                        void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                        void (system ("cd haskell-programs/tools/dotfiles/configs/ && cp xmonad.hs xmonad.hs.backup && mkdir -p $HOME/.config/xmonad && mv xmonad.hs $HOME/.config/xmonad/"))
                                        void (system ("sudo shutdown -r 1"))

                                    "4" -> do
                                        void (system ("sudo dnf update && sudo dnf autoremove"))
                                        void (system ("sudo dnf install git xmonad ghc-xmonad-devel ghc-xmonad-contrib-devel"))
                                        void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                        void (system ("cd haskell-programs/tools/dotfiles/configs/ && cp xmonad.hs xmonad.hs.backup && mkdir -p $HOME/.config/xmonad && mv xmonad.hs $HOME/.config/xmonad/"))
                                        void (system ("sudo systemctl disable gdm && sudo systemctl enable lightdm"))
                                        void (system ("sudo shutdown -r 1"))

                                    "5" -> do
                                        void (system ("sudo apt update && sudo apt upgrade"))
                                        void (system ("sudo apt autoremove")) 
                                        void (system ("sudo apt install --no-upgrade git xmonad libghc-xmonad-dev libghc-xmonad-contrib-dev"))
                                        void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                        void (system ("cd haskell-programs/tools/dotfiles/configs/ && cp xmonad.hs xmonad.hs.backup && mkdir -p $HOME/.config/xmonad && mv xmonad.hs $HOME/.config/xmonad/"))
                                        void (system ("sudo shutdown -r 1"))

                                    "6" -> do
                                        void (system ("sudo apt update && sudo apt upgrade"))
                                        void (system ("sudo apt autoremove")) 
                                        void (system ("sudo apt install --no-upgrade git xmonad libghc-xmonad-dev libghc-xmonad-contrib-dev xorg slick-greeter lightdm-settings"))
                                        void (system ("git clone https://github.com/kylecartier/haskell-programs.git"))
                                        void (system ("cd haskell-programs/tools/dotfiles/configs/ && cp xmonad.hs xmonad.hs.backup && mkdir -p $HOME/.config/xmonad && mv xmonad.hs $HOME/.config/xmonad/"))
                                        void (system ("sudo dpkg-reconfigure lightdm"))
                                        void (system ("sudo shutdown -r 1"))
                                    
                                    _   -> exitSuccess

                            _ -> exitSuccess

                    _   -> exitSuccess

            -- Security Tools

            "5" -> do
                putStrLn "\nSecurity Tools"
                putStrLn "-------------------------------------"
                putStrLn "1. Defensive Tools"
                putStrLn "2. Offensive Tools"

                putStr "\nChoose an option: "
                tools <- getLine

                case tools of 
                    "1" -> do
                        putStrLn "\nDefensive Tools"
                        putStrLn "-------------------------------------"
                        putStrLn "1. firewalls"  

                        putStr "\nChoose an option: "
                        defensive_tool <- getLine

                        case defensive_tool of
                            "1" -> do 
                                putStrLn "\nfirewalls"
                                putStrLn "-------------------------------------"
                                putStrLn "1. firewalld"
                                putStrLn "2.   "
                                putStrLn "3. ufw (gufw too!)"
                                
                                putStr "\nChoose an option: "
                                firewall_option <- getLine

                                case firewall_option of
                                    "1" -> do
                                        putStrLn "\nCommands"
                                        putStrLn "-------------------------------------"
                                        putStrLn "1. install firewalld"
                                        putStrLn "2. firewalld options"
                                        putStrLn "3. uninstall firewalld"

                                        putStrLn "\nChoose an option: "
                                        firewalld_option <- getLine

                                        case firewalld_option of
                                            "1" -> do 
                                                putStrLn "\nPackage Managers"
                                                putStrLn "-------------------------------------"
                                                putStrLn "1. apt"
                                                putStrLn "2. dnf"
                                                putStrLn "3. pacman"

                                                putStr "\nChoose an option: "
                                                package_manager <- getLine

                                                case package_manager of                                
                                                    "1" -> void (system ("sudo apt install firewalld"))
                                                    
                                                    "2" -> void (system ("sudo dnf install firewalld"))
                                                    
                                                    "3" -> void (system ("sudo pacman -S firewalld"))

                                                    _   -> exitSuccess

                                            "2" -> do 
                                                putStrLn "\nOptions"
                                                putStrLn "-------------------------------------"                                         
                                                putStrLn "1. check firewalld status"
                                                putStrLn "2. run firewalld"
                                                
                                                putStr "\nChoose an option: "
                                                firewalld_run_option <- getLine

                                                case firewalld_run_option of
                                                    "1" -> void (system ("sudo firewall-cmd --state")) 

                                                    "2" -> void (system ("sudo systemctl enable --now firewalld"))

                                                    _   -> exitSuccess

                                            "3" -> do 
                                                putStrLn "\nPackage Managers"
                                                putStrLn "-------------------------------------"
                                                putStrLn "1. apt"
                                                putStrLn "2. dnf"
                                                putStrLn "3. pacman"

                                                putStr "\nChoose an option: "
                                                package_manager <- getLine

                                                case package_manager of
                                                    "1" -> void (system ("sudo apt remove firewalld && sudo apt autoremove"))
                                                    
                                                    "2" -> void (system ("sudo dnf remove firewalld"))
                                                    
                                                    "3" -> void (system ("sudo pacman -Rns firewalld"))

                                                    _   -> exitSuccess

                                            _   -> exitSuccess

                                    --"2" -> do



                                    "3" -> do 
                                        putStrLn "\nCommands"
                                        putStrLn "--------------------------------------"
                                        putStrLn "1. allow, deny, limit, and reject rules"
                                        putStrLn "2. disable ufw"
                                        putStrLn "3. enable ufw"
                                        putStrLn "4. identify ufw status"
                                        putStrLn "5. install ufw"
                                        putStrLn "6. install gufw (graphical ufw)"
                                        putStrLn "7. uninstall ufw"
                                        putStrLn "8. uninstall gufw (graphical ufw)"

                                        putStr "\nChoose an option: "
                                        ufw_command <- getLine

                                        case ufw_command of 
                                            "1" -> do
                                                putStr "Enter a rule to modify: "
                                                rule <- getLine
                                                putStr "Want to allow, deny, limit, or reject the firewall rule?: "
                                                command <- getLine
                                                case (rule, command) of 
                                                    _result_of_command | rule /= "" && (command == "Allow" || command == "allow")   -> void (system ("sudo ufw allow " ++ rule))
                                                    
                                                    _result_of_command | rule /= "" && (command == "Deny" || command == "deny")     -> void (system ("sudo ufw deny " ++ rule))

                                                    _result_of_command | rule /= "" && (command == "Limit" || command == "limit")   -> void (system ("sudo ufw limit " ++ rule))

                                                    _result_of_command | rule /= "" && (command == "Reject" || command == "reject") -> void (system ("sudo ufw reject " ++ rule))

                                                    _                                                                               -> exitSuccess

                                            "2" -> void (system ("sudo ufw disable"))

                                            "3" -> void (system ("sudo ufw enable"))

                                            "4" -> do
                                                putStr "Show in numbered format?: "
                                                numbers_command <- getLine
                                                if numbers_command == "y"
                                                    then do 
                                                    void (system ("sudo systemctl is-enabled ufw"))
                                                    void (system ("sudo ufw status numbered"))
                                                    else if numbers_command == "n"
                                                    then do 
                                                    void (system ("sudo systemctl is-enabled ufw"))
                                                    void (system ("sudo ufw status"))  
                                                    else exitSuccess

                                            "5" -> do 
                                                putStrLn "\nPackage Managers"
                                                putStrLn "-------------------------------------"
                                                putStrLn "1. apt"
                                                putStrLn "2. dnf"
                                                putStrLn "3. pacman"

                                                putStr "\nChoose an option: "
                                                package_manager <- getLine

                                                case package_manager of
                                                    "1" -> void (system ("sudo apt install ufw"))

                                                    "2" -> void (system ("sudo dnf install ufw"))

                                                    "3" -> void (system ("sudo pacman -S ufw"))

                                                    _   -> exitSuccess

                                            "6" -> do
                                                putStrLn "\nPackage Managers"
                                                putStrLn "-------------------------------------"
                                                putStrLn "1. apt"
                                                putStrLn "2. dnf"
                                                putStrLn "3. pacman"

                                                putStr "\nChoose an option: "
                                                package_manager <- getLine

                                                case package_manager of
                                                    "1" -> void (system ("sudo apt install gufw"))

                                                    "2" -> void (system ("sudo dnf install gufw"))

                                                    "3" -> void (system ("sudo pacman -S gufw"))

                                                    _   -> exitSuccess

                                            "7" -> do
                                                putStrLn "\nPackage Managers"
                                                putStrLn "-------------------------------------"
                                                putStrLn "1. apt"
                                                putStrLn "2. dnf"
                                                putStrLn "3. pacman"

                                                putStr "\nChoose an option: "
                                                package_manager <- getLine

                                                case package_manager of
                                                    "1" -> void (system ("sudo apt remove ufw"))

                                                    "2" -> void (system ("sudo dnf remove ufw"))

                                                    "3" -> void (system ("sudo pacman -Rns ufw"))

                                                    _   -> exitSuccess  

                                            "8" -> do 
                                                putStrLn "\nPackage Managers"
                                                putStrLn "-------------------------------------"
                                                putStrLn "1. apt"
                                                putStrLn "2. dnf"
                                                putStrLn "3. pacman"

                                                putStr "\nChoose an option: "
                                                package_manager <- getLine

                                                case package_manager of
                                                    "1" -> void (system ("sudo apt remove gufw"))

                                                    "2" -> void (system ("sudo dnf remove gufw"))

                                                    "3" -> void (system ("sudo pacman -Rns gufw"))

                                                    _   -> exitSuccess

                                            _   -> exitSuccess

                                    _   -> exitSuccess

                            _   -> exitSuccess            

                    "2" -> do
                        putStrLn "\nOffensive Tools"
                        putStrLn "-------------------------------------"
                        putStrLn "1. john"

                        putStr "\nChoose an option: "
                        offensive_tool <- getLine

                        case offensive_tool of
                            "1" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. install john"
                                putStrLn "2. john optins"
                                putStrLn "3. uninstall john"

                                putStr "\nChoose an option: "
                                john_tool <- getLine

                                case john_tool of
                                    "1" -> do
                                        putStrLn "\nPackage Managers"
                                        putStrLn "-------------------------------------"
                                        putStrLn "1. apt"
                                        putStrLn "2. dnf"
                                        putStrLn "3. pacman"

                                        putStr "\nChoose an option: "
                                        package_manager <- getLine

                                        case package_manager of
                                            "1" -> void (system ("sudo apt install john"))

                                            "2" -> void (system ("sudo dnf install john"))

                                            "3" -> void (system ("sudo pacman -S john"))

                                            _   -> exitSuccess

                                    "2" -> do
                                        putStrLn "\nOptions"
                                        putStrLn "-------------------------------------"
                                        putStrLn "1. get the password to a protected file"

                                        putStr "\nChoose an option: "
                                        john_option <- getLine

                                        case john_option of
                                            "1" -> do
                                                let file_extensions :: [String]
                                                    file_extensions = ".zip" : ".pdf" : ".rar" : []
                                                putStr "Enter locked file: "
                                                locked_file <- getLine
                                                putStr "Enter file format: "
                                                file_format <- getLine
                                                if file_format `elem` file_extensions && locked_file /= ""
                                                    then do
                                                    if file_format == ".zip"
                                                        then do 
                                                        void (system ("zip2john " ++ locked_file ++ file_format))
                                                        void (system ("zip2john " ++ locked_file ++ file_format ++ " > hash.txt"))
                                                        void (system ("john --show --format=zip hash.txt"))
                                                        void (system ("cat -n hash.txt"))
                                                        else if  file_format == ".pdf"
                                                        then do
                                                        void (system ("pdf2john " ++ locked_file ++ file_format))
                                                        void (system ("pdf2john " ++ locked_file ++ file_format ++ " > hash.txt"))
                                                        void (system ("john --show --format=pdf hash.txt"))
                                                        void (system ("cat -n hash.txt"))  
                                                        else if file_format == ".rar"
                                                        then do 
                                                        void (system ("rar2john " ++ locked_file ++ file_format))
                                                        void (system ("rar2john " ++ locked_file ++ file_format ++ " > hash.txt"))
                                                        void (system ("john --show --format=rar hash.txt"))
                                                        void (system ("cat -n hash.txt"))        
                                                        else exitSuccess
                                                    else exitSuccess
                                                





                                            _   -> exitSuccess

                                    "3" -> do
                                        putStrLn "\nPackage Managers"
                                        putStrLn "-------------------------------------"
                                        putStrLn "1. apt"
                                        putStrLn "2. dnf"
                                        putStrLn "3. pacman"

                                        putStr "\nChoose an option: "
                                        package_manager <- getLine

                                        case package_manager of
                                            "1" -> void (system ("sudo apt remove john"))

                                            "2" -> void (system ("sudo dnf remove john"))

                                            "3" -> void (system ("sudo pacman -Rns john"))

                                            _   -> exitSuccess

                                    _   -> exitSuccess







                            _   -> exitSuccess
                                            
                    _   -> exitSuccess 

            -- Utilities

            "6" -> do 
                putStrLn "\nUtility Tools"
                putStrLn "-------------------------------------"
                putStrLn "1. bc"
                putStrLn "2. calc"
                putStrLn "3. ncal"
                putStrLn "4. rofi"

                putStr "\nChoose an option: "
                utility_tool <- getLine

                case utility_tool of
                    "1" -> do
                        putStr "Enter bc flag: "
                        flag <- getLine
                        if flag /= ""
                            then void (system ("bc " ++ flag))
                            else void (system ("bc"))
                        
                    "2" -> do
                        putStrLn "\nOptions"
                        putStrLn "-------------------------------------"
                        putStrLn "1. install calc"
                        putStrLn "2. run calc"
                        putStrLn "3. uninstall calc"

                        putStr "\nChoose an option: "
                        calc_option <- getLine

                        case calc_option of
                            "1" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"

                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case package_manager of 
                                    "1" -> void (system ("sudo apt install calc"))

                                    "2" -> void (system ("sudo dnf install calc"))

                                    "3" -> void (system ("sudo pacman -S calc"))

                                    _   -> exitSuccess

                            "2" -> do 
                                putStr "\nEnter calc flag: "
                                flag <- getLine 
                                if flag /= ""
                                    then void (system ("calc " ++ flag))
                                    else void (system ("calc"))

                            "3" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"

                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case package_manager of 
                                    "1" -> void (system ("sudo apt remove calc"))

                                    "2" -> void (system ("sudo dnf remove calc"))

                                    "3" -> void (system ("sudo pacman -Rns calc"))

                                    _   -> exitSuccess

                            _   -> exitSuccess

                    "3" -> do 
                        putStrLn "\nOptions"
                        putStrLn "-------------------------------------"
                        putStrLn "1. install ncal"
                        putStrLn "2. run ncal"
                        putStrLn "3. uninstall ncal"

                        putStr "\nChoose an option: "
                        ncal_option <- getLine

                        case ncal_option of
                            "1" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"

                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case package_manager of 
                                    "1" -> void (system ("sudo apt install ncal"))

                                    "2" -> void (system ("sudo dnf install ncal"))

                                    "3" -> void (system ("yay -S bsdmainutils"))

                                    _   -> exitSuccess

                            "2" -> do 
                                putStr "\nEnter ncal flag: "
                                flag <- getLine 
                                if flag /= ""
                                    then void (system ("ncal " ++ flag))
                                    else void (system ("ncal"))

                            "3" -> do
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"

                                putStr "\nChoose an option: "
                                package_manager <- getLine

                                case package_manager of 
                                    "1" -> void (system ("sudo apt remove ncal"))

                                    "2" -> void (system ("sudo dnf remove ncal"))

                                    "3" -> void (system ("yay -Rns bsdmainutils"))

                                    _   -> exitSuccess

                            _   -> exitSuccess

                    "4" -> do 
                        putStrLn "\nOptions"
                        putStrLn "-------------------------------------"
                        putStrLn "1. install rofi"
                        putStrLn "2. run rofi"
                        putStrLn "3. uninstall rofi"

                        -- Prompt user to install rofi, launch rofi for applications, files, and any open windows, change rofi theme, or uninstall rofi

                        putStr "\nChoose an option: "
                        rofi_command <- getLine

                        case rofi_command of 
                        
                            -- Install rofi if it's not installed  (Debian, RHEL, or Arch based distributions)

                            "1" -> do 
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"
                    
                                putStr "\nChoose an option: "
                                package_manager <- getLine
                    
                                case package_manager of
                                    "1" -> void (system ("sudo apt install rofi"))
                        
                                    "2" -> void (system ("sudo dnf install rofi"))

                                    "3" -> void (system ("sudo pacman -S rofi"))

                                    _   -> exitSuccess

                            "2" -> do
                                putStrLn "\nOptions"
                                putStrLn "-------------------------------------"
                                putStrLn "1. reload desktop drun cache"
                                putStrLn "2. run rofi with icons"
                                putStrLn "3. show open windows"
                                putStrLn "4. theme selector"

                                putStr "\nChoose an option: "
                                options_command <- getLine

                                case options_command of
                                    "1" -> void (system ("rofi -drun-reload-desktop-cache -show drun"))

                                    "2" -> void (system ("rofi -show drun -show-icons"))

                                    "3" -> void (system ("rofi -show window -show-icons"))

                                    "4" -> void (system ("rofi-theme-selector"))

                                    _   -> exitSuccess

                            "3" -> do 
                                putStrLn "\nPackage Managers"
                                putStrLn "-------------------------------------"
                                putStrLn "1. apt"
                                putStrLn "2. dnf"
                                putStrLn "3. pacman"
                    
                                putStr "\nChoose an option: "
                                package_manager <- getLine
                    
                                case package_manager of
                                    "1" -> void (system ("sudo apt remove rofi && sudo apt autoremove"))
                        
                                    "2" -> void (system ("sudo dnf remove rofi && sudo dnf autoremove"))

                                    "3" -> void (system ("sudo pacman -Rns rofi"))

                                    _   -> exitSuccess

                            _   -> exitSuccess
                    
                    _   -> exitSuccess

            -- Man Page

            "0" -> do
                let command_list :: [String]
                    command_list = "sed" : "visudo" : "stat" : "bc" : "chsh" : "nmcli" : "NetworkManager" : "plocate" : "parted" : "ps" : "downgrade" : "paccache" : "grep" : "rofi" : "passwd" : "usermod" : "sudo" : "su" : "df" : "free" : "echo" : "id" : "hostnamectl" : "htop" : "apt" : "dnf" : "pacman" : "localectl" : "ls" : "lsblk" : "lscpu" : "lshw" : "lsmem" : "lsmod" : "lspci" : "lsusb" : "pwd" : "shutdown" : "systemctl" : "timedatectl" : "top" : "touch" : "rm" : "rmdir" : "chmod" : "cat" : "ufw" : "gufw" : "arp" : "dig" : "ifconfig" : "ip" : "netstat" : "nmap" : "nslookup" : "ping" : "tcpdump" : "traceroute" : "nano" : "vi" : "vim" : "tree" : "dmesg" : "journalctl" : "history" : "blkid" : "firewalld" : "iptables" : "ssh" : "timeshift" : "wc" : "man" : "flatpak" : "snap" : "ncal" : "calc" : []
                putStr "Enter command: "
                command <- getLine
                if command `elem` command_list
                    then void (system ("man " ++ command))
                    else do
                    putStrLn (command ++ " not found in command list")
                    exitSuccess

            -- Exit 

            _  -> exitSuccess

-- End of Code
