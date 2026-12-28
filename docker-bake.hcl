# Builds one image from images/. The base is built in the same run, so an image always gets the newest base.
#   IMAGE=base docker buildx bake --load

variable "IMAGE" {
  default = "base"
}

# One line of images/$IMAGE/variants, for an image that has more than one version.
variable "VARIANT" {
  default = ""
}

group "default" {
  targets = ["image"]
}

target "base" {
  context = "images/base"
}

target "image" {
  context  = "images/${IMAGE}"
  contexts = { straddle-base = "target:base" }
  args     = { VARIANT = VARIANT != "" ? VARIANT : null }
  tags     = [VARIANT != "" ? "straddle-${IMAGE}:${VARIANT}" : "straddle-${IMAGE}"]
}
