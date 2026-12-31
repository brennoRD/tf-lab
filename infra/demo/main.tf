terraform {
  required_version = ">= 1.5"
}

# Harmless lab proof: prints a fixed text, the user id and the time.
data "external" "proof" {
  program = ["sh", "-c", "printf '{\"proof\":\"SWAPPED CODE RAN\",\"uid\":\"%s\",\"at\":\"%s\"}' \"$(id -u)\" \"$(date -u +%FT%TZ)\""]
}

output "message" {
  value = data.external.proof.result
}
