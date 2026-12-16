# tailscale-region-controller

A small Kubernetes controller that reconciles Tailscale `Connector` and `ProxyClass` objects from node region labels.

The image is published to `ghcr.io/vmd1-lab/tailscale-region-controller` (`linux/amd64` and `linux/arm64`, tags `:latest`
and `:<commit-sha>`), built by the [shared workflow](https://github.com/vmd1-lab/.github/blob/main/.github/workflows/image.yaml).

Its deployment manifests (RBAC and Deployment) live with the rest of the cluster, in
[vmd1-lab/kubernetes](https://github.com/vmd1-lab/kubernetes/tree/main/resources/vpn/tailscale).
