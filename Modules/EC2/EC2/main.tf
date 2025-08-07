############################# EC2 Instance #############################
resource "aws_instance" "amp_ec2instance" {
  count                       = var.ec2_instance_count
  ami                         = var.ec2_ami_id
  instance_type               = element(var.ec2_instance_types, count.index)
  subnet_id                   = element(var.subnet_id, count.index)
  vpc_security_group_ids      = var.security_group_ids
  associate_public_ip_address = var.is_associate_public_ip_address
  key_name                    = var.amp_key_id
  iam_instance_profile        = var.ec2_iam_instance_profile_arn

  depends_on = [var.security_group_ids, var.amp_key_id, var.ec2_iam_instance_profile_arn, var.subnet_id]

  tags = {
    Name        = "${var.project_name}-${var.project_environment_name}-ec2-${count.index + 1}-instance"
    contact     = var.contact
    env         = var.env
    application = var.application
  }
  # Root Block Storage
  root_block_device {
    volume_size           = var.ec2_root_volume_size
    volume_type           = "standard"
    delete_on_termination = true
    tags = {
      Name        = "${var.project_name}-${var.project_environment_name}-rootvolume-ec2-${count.index + 1}"
      contact     = var.contact
      env         = var.env
      application = var.application
    }
  }
  #Block device configurations only apply on resource creation.
  #EBS Block Storage
  ebs_block_device {
    device_name           = var.ec2_ebs_block_partition_name
    volume_size           = var.ec2_ebs_volume_size
    volume_type           = "standard"
    delete_on_termination = true
    tags = {
      Name        = "${var.project_name}-${var.project_environment_name}-ebsvolume-ec2-${count.index + 1}"
      contact     = var.contact
      env         = var.env
      application = var.application
    }
  }
}

############################# Install Prerequisites On EC2 Using SSM Doc #############################
data "template_file" "ec2_instance" {
  count      = var.ec2_instance_count
  depends_on = [aws_instance.amp_ec2instance]
  template   = file("bash_scripts/run_ssm_doc.sh")

  vars = {
    INSTANCE_ID       = aws_instance.amp_ec2instance[count.index].id
    PROJ_AND_ENV_NAME = var.proj_and_env_name
    RUN_SSM_DOCUMENT  = var.run_remote_script_name
  }
}

resource "null_resource" "install_prerequisites" {
  count      = var.ec2_instance_count
  depends_on = [var.depends_run_remote_script, data.template_file.ec2_instance]

  triggers = {
    instance_id = data.template_file.ec2_instance[count.index].rendered
  }

  provisioner "local-exec" {
    command = "chmod +x ./bash_scripts/run_remote_script.sh && ./bash_scripts/run_remote_script.sh ${self.triggers.instance_id}"
  }
}