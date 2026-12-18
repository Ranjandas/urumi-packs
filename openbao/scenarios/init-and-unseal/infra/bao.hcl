storage "file" {
  path = "/openbao/file"
}

listener "tcp" {
  address     = "0.0.0.0:8200"
  tls_disable = true
}

# The lab runs in a container without the IPC_LOCK capability.
disable_mlock = true
api_addr      = "http://bao:8200"
