variable "name" {
    default = "Masum"
}

output "greeting" {
    value = "Hello, ${var.name}"
}