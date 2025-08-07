echo START: $(date)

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
fi

aws configure set aws_access_key_id ${AWS_ACCESS_KEY_ID}
aws configure set aws_secret_access_key ${AWS_SECRET_ACCESS_KEY}
aws configure set default.region ${AWS_DEFAULT_REGION}

terraform init -reconfigure
terraform destroy -auto-approve -input=false

echo FINISH: $(date)