resource "docker_container" "registry" {
    name = "local-registry"
    image "registry:2"
    ports {
        internal = 5000
        external = 5000
    }
}