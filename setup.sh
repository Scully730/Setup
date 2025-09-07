#!/bin/bash

# Define the tools and their installation commands
declare -A tools=(
    ["subfinder"]="go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest"
    ["dirsearch"]="git clone https://github.com/maurosoria/dirsearch.git && cd dirsearch && pip3 install -r requirements.txt && cd .."
    ["nmap"]="sudo apt install -y nmap"
    ["vulners"]="git clone https://github.com/vulnersCom/nmap-vulners.git && cd nmap-vulners && make && cd .."
    ["getJS"]="git clone https://github.com/003random/getJS.git && cd getJS && npm install && cd .."
    ["GoLinkFinder"]="git clone https://github.com/epi052/GoLinkFinder.git && cd GoLinkFinder && go build && cd .."
    ["gau"]="go install github.com/lc/gau/v2/cmd/gau@latest"
    ["waybackurls"]="go install github.com/tomnomnom/waybackurls@latest"
    ["massdns"]="git clone https://github.com/blechschmidt/massdns.git && cd massdns && make && cd .."
    ["sublist3r"]="git clone https://github.com/aboul3la/Sublist3r.git && cd Sublist3r && pip3 install -r requirements.txt && cd .."
    ["ffuf"]="go install github.com/ffuf/ffuf@latest"
    ["XSpear"]="git clone https://github.com/hahwul/XSpear.git && cd XSpear && pip3 install -r requirements.txt && cd .."
    ["sqlmap"]="git clone https://github.com/sqlmapproject/sqlmap.git && cd sqlmap && pip3 install -r requirements.txt && cd .."
    ["XXEinjector"]="git clone https://github.com/enjoiz/XXEinjector.git && cd XXEinjector && pip3 install -r requirements.txt && cd .."
    ["SSRF-Testing"]="git clone https://github.com/0xRadi/SSRF-Testing.git && cd SSRF-Testing && pip3 install -r requirements.txt && cd .."
    ["GitTools"]="git clone https://github.com/internetwache/GitTools.git && cd GitTools && pip3 install -r requirements.txt && cd .."
    ["git-secrets"]="git clone https://github.com/awslabs/git-secrets.git && cd git-secrets && make && cd .."
    ["Race-the-Web"]="git clone https://github.com/s0md3v/Race-the-Web.git && cd Race-the-Web && pip3 install -r requirements.txt && cd .."
    ["CORStest"]="git clone https://github.com/chenjj/CORStest.git && cd CORStest && pip3 install -r requirements.txt && cd .."
    ["EyeWitness"]="git clone https://github.com/FortyNorthSecurity/EyeWitness.git && cd EyeWitness && pip3 install -r requirements.txt && cd .."
    ["parameth"]="git clone https://github.com/maK-/parameth.git && cd parameth && pip3 install -r requirements.txt && cd .."
    ["dnsx"]="go install github.com/projectdiscovery/dnsx/cmd/dnsx@latest"
    ["httpx"]="go install github.com/projectdiscovery/httpx/cmd/httpx@latest"
    ["naabu"]="go install github.com/projectdiscovery/naabu/v2/cmd/naabu@latest"
    ["nuclei"]="go install github.com/projectdiscovery/nuclei/v2/cmd/nuclei@latest"
    ["katana"]="go install github.com/projectdiscovery/katana/cmd/katana@latest"
    ["recon-ng"]="git clone https://github.com/lanmaster53/recon-ng.git && cd recon-ng && pip3 install -r REQUIREMENTS && cd .."
    ["wfuzz"]="git clone https://github.com/xmendez/wfuzz.git && cd wfuzz && pip3 install -r requirements.txt && cd .."
)

# Update and upgrade the system
echo "Updating and upgrading the system..."
sudo apt update -y && sudo apt upgrade -y

# Install dependencies
echo "Installing dependencies..."
sudo apt install -y git python3 python3-pip golang npm make build-essential

# Install each tool
for tool in "${!tools[@]}"; do
    echo "Installing $tool..."
    eval "${tools[$tool]}"
done

# Clean up
echo "Cleaning up..."
sudo apt autoremove -y

echo "Bug bounty and CTF toolkit setup complete!"
