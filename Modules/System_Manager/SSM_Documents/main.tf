resource "aws_ssm_document" "run_remote_script" {
  name          = "${var.proj_and_env_name}-${var.run_remote_script}"
  document_type = "Command"
  content       = <<DOC
  {
    "schemaVersion": "1.2",
    "description": "Install prerequisites EC2 instance",
    "parameters": {

    },
    "runtimeConfig": {
      "aws:runShellScript": {
        "properties": [
          {
            "id": "0.aws:runShellScript",
            "runCommand": [
                "sudo apt-get update -y",
                "sudo apt-get install -y apt-transport-https ca-certificates curl gnupg lsb-release",
                "sudo install -m 0755 -d /etc/apt/keyrings",
                "curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg",
                "echo \"deb [arch=amd64 signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable\" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null",
                "sudo apt-get update -y",
                "sudo apt-get install -y docker-ce docker-ce-cli containerd.io",
                "docker --version",
                "sudo systemctl enable docker",
                "sudo systemctl start docker",
                "sudo curl -L \"https://github.com/docker/compose/releases/download/1.29.2/docker-compose-$(uname -s)-$(uname -m)\" -o /usr/local/bin/docker-compose",
                "sudo chmod +x /usr/local/bin/docker-compose",
                "docker-compose --version",
                "sudo apt -y update",
                "sudo apt install unzip -y",
                "sudo apt -y install postgresql-client",
                "sudo chmod 777 /var/run/docker.sock",
                "curl 'https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip' -o 'awscliv2.zip'",
                "unzip -u awscliv2.zip",
                "sudo ./aws/install",
                "sudo apt install awscli -y",
                "sudo chmod 777 /var/run/docker.sock"
              ]
          }
        ]
      }
    }
  }
DOC
}