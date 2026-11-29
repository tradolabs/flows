group "default" {
  targets = ["flows", "plugin-repository", "plugin-flow", "plugin-kubectl"]
}

group "apps" {
  targets = ["cli", "controller", "console"]
}

group "plugins" {
  targets = ["plugin-repository", "plugin-flow", "plugin-kubectl"]
}

target "docker-metadata-action" {
  tags = ["flows:latest"]
}

target "_common" {
  context = "."
}

target "cli-builder" {
  inherits = ["_common"]
  dockerfile = "apps/cli/Dockerfile"
  target = "builder"
}

target "cli" {
  inherits = ["cli-builder"]
  target = "runtime"
  tags = ["flows-cli:latest"]
}

target "controller-builder" {
  inherits = ["_common"]
  dockerfile = "apps/controller/Dockerfile"
  target = "builder"
}

target "controller" {
  inherits = ["controller-builder"]
  target = "runtime"
  tags = ["flows-controller:latest"]
}

target "console-builder" {
  inherits = ["_common"]
  dockerfile = "apps/console/Dockerfile"
  target = "builder"
}

target "console" {
  inherits = ["console-builder"]
  target = "runtime"
  tags = ["flows-console:latest"]
}

target "flows" {
  inherits = ["_common", "docker-metadata-action"]
  dockerfile = "Dockerfile"
  contexts = {
    cli-builder = "target:cli-builder"
    controller-builder = "target:controller-builder"
    console-builder = "target:console-builder"
  }
}

target "plugin-repository" {
  inherits = ["_common"]
  dockerfile = "plugins/repository/Dockerfile"
  tags = ["flows-plugin-repository:latest"]
}

target "plugin-flow" {
  inherits = ["_common"]
  dockerfile = "plugins/flow/Dockerfile"
  tags = ["flows-plugin-flow:latest"]
}

target "plugin-kubectl" {
  inherits = ["_common"]
  dockerfile = "plugins/kubectl/Dockerfile"
  tags = ["flows-plugin-kubectl:latest"]
}
