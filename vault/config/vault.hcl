ui = true

api_addr = "http://127.0.0.1:8201"
cluster_addr = "http://127.0.0.1:8202"

disable_mlock = true

storage "raft" {
  path = "/vault/file"
  node_id = "vault-local"
}

listener "tcp" {
  address = "0.0.0.0:8200"
  cluster_address = "0.0.0.0:8202"
  tls_disable = true
}

log_level = "info"