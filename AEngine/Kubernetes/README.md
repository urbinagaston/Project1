# Kubernetes Ingress: Fanout Implementation

Lab exercise focused on configuring a Kubernetes `Ingress` fanout rule using the `traefik` IngressClass inside the `hacker-company` namespace, routing path-based traffic to two existing `nginx` API backends.

## Context & Existing Resources

- **Namespace:** `hacker-company`
- **Working directory:** `/home/ubuntu/1174192-kubernetes-ingress-fanout-implementation`
- **Files in directory:** `definition.yml`, `script.sh` (invoked by `sudo solve` via `/usr/local/bin/solve < ".../script.sh"`)

### Pre-existing Resources

| Resource Kind | Name | Namespace | Key Specs / Notes |
| :--- | :--- | :--- | :--- |
| Namespace | `hacker-company` | — | Existing namespace |
| Pod | `api-v1` | `hacker-company` | `nginx:stable`, `containerPort: 80`, label `application: public` |
| Service | `nginx-api-v1` | `hacker-company` | TCP port `80`, selector `application: api-v1` |
| Pod | `api-v2` | `hacker-company` | `nginx:stable`, `containerPort: 80`, label `application: api-v2` |
| Service | `nginx-api-v2` | `hacker-company` | TCP port `80`, selector `application: api-v2` |

> **Observed Lab Quirk:** In the provided definitions, Pod `api-v1` uses label `application: public` while Service `nginx-api-v1` selects `application: api-v1`. Verify endpoints during debugging if the lab environment allows inspecting service wiring.

## Requirements

Complete the stub file `/home/ubuntu/1174192-kubernetes-ingress-fanout-implementation/definition.yml` with one or more steps that:

1. Create a new `Ingress` named `frontend` in the existing `hacker-company` namespace.
2. Use the `traefik` IngressClass (`ingressClassName: traefik`).
3. Configure rules for host `api.hacker-company.com`:
   - Route path `/v1` to port `80` of Service `nginx-api-v1`.
   - Route path `/v2` to port `80` of Service `nginx-api-v2`.

## Evaluation Constraints

- The solution is evaluated in a new, clean environment.
- Manual cluster changes (`kubectl apply` outside the harness) are not preserved.
- Only changes in `/home/ubuntu/1174192-kubernetes-ingress-fanout-implementation/definition.yml` are carried over.
- Execution is expected via `sudo solve` invoked from the question directory (with `sudo` privileges available if needed).

## Solution (`definition.yml`)

```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: frontend
  namespace: hacker-company
spec:
  ingressClassName: traefik
  rules:
    - host: api.hacker-company.com
      http:
        paths:
          - path: /v1
            pathType: Prefix
            backend:
              service:
                name: nginx-api-v1
                port:
                  number: 80
          - path: /v2
            pathType: Prefix
            backend:
              service:
                name: nginx-api-v2
                port:
                  number: 80
```

## Execution & Verification

```bash
cd /home/ubuntu/1174192-kubernetes-ingress-fanout-implementation
sudo solve
```

### Troubleshooting Note (Schema Mismatch)

If `sudo solve` fails with:

```text
Error from server (BadRequest): error when creating "definition.yml": Ingress in version "v1" cannot be handled as a Ingress: json: cannot unmarshal number into Go struct field IngressServiceBackend.spec.rules.http.paths.backend.service.port of type v1.ServiceBackendPort
```

Ensure `backend.service.port` uses the structured `ServiceBackend
