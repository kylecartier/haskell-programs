import System.IO (BufferMode(NoBuffering), hSetBuffering, hFlush, stdout)
import System.Process (system)
import System.Exit (exitSuccess)
import Control.Monad (void)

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
        putStrLn "-             4. Scripts                          -"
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
                            else void (system "echo")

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

                            _ -> exitSuccess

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

                            _ -> exitSuccess

                    _ -> exitSuccess

            "0" -> do
                let command_list :: [String]
                    command_list = ["sed", "visudo", "stat", "bc", "chsh", "nmcli", "NetworkManager", "plocate", "parted", "ps", "downgrade", "paccache", "grep", "rofi", "passwd", "usermod", "sudo", "su", "df", "free", "echo", "id", "hostnamectl", "htop", "apt", "dnf", "pacman", "localectl", "ls", "lsblk", "lscpu", "lshw", "lsmem", "lsmod", "lspci", "lsusb", "pwd", "shutdown", "systemctl", "timedatectl", "top", "touch", "rm", "rmdir", "chmod", "cat", "ufw", "gufw", "arp", "dig", "ifconfig", "ip", "netstat", "nmap", "nslookup", "ping", "tcpdump", "traceroute", "nano", "vi", "vim", "tree", "dmesg", "journalctl", "history", "blkid", "firewalld", "iptables", "ssh", "timeshift", "wc", "man", "flatpak", "snap", "ncal", "calc"]
                putStr "Enter command: "
                command <- getLine
                if command `elem` command_list
                    then void (system ("man " ++ command))
                    else do
                        putStrLn (command ++ " not found in command list")
                        exitSuccess

            _ -> exitSuccess
