# openscad-chart

Helm chart for the OpenSCAD stack: the browser desktop from
[`openscad-images`](https://github.com/mattr7m/openscad-images) behind a Pocket ID login, plus
the `openscad-mcp` server for agents (values-gated).

Part of the OpenSCAD stack — master task: [`mattr7m/kube-open-code-agent` `tasks/openscad-stack.md`](https://github.com/mattr7m/kube-open-code-agent/blob/main/tasks/openscad-stack.md).

## Shape

| Resource | |
|---|---|
| `Deployment/<release>-gui` | the desktop (`image`, by digest) + an oauth2-proxy sidecar; `Recreate` rollouts |
| `Service/<release>-gui` | port 4180 → the proxy only; the desktop's :3000 is loopback-only |
| `Ingress/<release>-gui` | `host` → the Service, TLS via cert-manager |
| `NetworkPolicy/<release>-gui` | in: Traefik → 4180; out: DNS + Pocket ID only |
| `PersistentVolumeClaim/<release>-projects` | RWX projects volume, mounted at `/openscad` by both pods |
| `Deployment/<release>-mcp` *(mcp.enabled)* | `openscad-mcp` (by digest), non-root, read-only root |
| `Service/<release>-mcp` *(mcp.enabled)* | `:8000/mcp`, ClusterIP only — never on an Ingress (no auth upstream) |
| `NetworkPolicy/<release>-mcp` *(mcp.enabled)* | in: this namespace + `mcp.allowFromNamespaces`; out: **nothing** |
| `Deployment` + `Service` `<release>-exports` *(exports.enabled)* | read-only nginx serving **only** `/openscad/blender/` on :8080 (no listings, no symlinks), for in-cluster importers such as Blender's `import_from_http`; ClusterIP, no Ingress |
| `NetworkPolicy/<release>-exports` *(exports.enabled)* | in: only the `exports.allowFrom` pods (namespace **and** labels); out: **nothing** |

Required values (the render fails without them): `image`, `oauth2Proxy.clientId`,
`oauth2Proxy.existingSecret` (a Secret with keys `client-secret`, `cookie-secret`). A private
image also needs `imagePullSecrets`. The GUI follows the image's run contract — root s6 init
dropping to `PUID`/`PGID`, memory-backed `/dev/shm`, per-pod `/config` — see the
`openscad-images` README.
