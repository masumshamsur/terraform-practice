variable "envs" {
  default = ["dev", "stage", "prod"]
}

resource "aws_s3_bucket" "env_bucket" {
  for_each = toset(var.envs)

  bucket = "shams-app-${each.key}-bucket"
}
