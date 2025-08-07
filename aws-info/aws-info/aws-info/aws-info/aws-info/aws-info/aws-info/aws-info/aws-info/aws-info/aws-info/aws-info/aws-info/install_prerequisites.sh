if [ -x "$(command -v terraform)" ] && [ -x "$(command -v aws)" ]; then
    echo "Terraform and Aws CLI already installed"
else
    echo "Installing Terraform"
    sudo apt-get update -y
    curl -fsSL https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
    echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list > /dev/null
    sudo apt-get install terraform
    terraform -v
    echo "Terraform installation complete."

    echo "Installing Aws Cli"
    sudo apt-get install -y awscli
    aws --version
    echo "Aws cli  installation complete."
f