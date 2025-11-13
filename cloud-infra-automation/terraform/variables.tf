
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance (use an Ubuntu AMI for your region)"
  type        = string
  default     = "ami-0c94855ba95c71c99" # <-- placeholder, replace with valid AMI for your region
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "key_name" {
  description = "Existing AWS key pair name (for SSH access)"
  type        = string
  default     = ""
}

variable "docker_image" {
  description = "Docker image (Docker Hub or ECR) to run on the EC2 instance"
  type        = string
  default     = "<DOCKERHUB_USERNAME>/cloud-infra-demo:latest"
}
