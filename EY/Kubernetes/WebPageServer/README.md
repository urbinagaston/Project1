# Kubernetes Task 3: Static Webpage Pod Specification

## Context & Background
An application team has deployed a simple workload on Kubernetes that generates a static web page and writes its assets to a mounted volume[cite: 1]:

* `index.html` — file specifying the static page
* `css/` — directory containing stylesheet assets
* `img/` — directory containing images served on the page[cite: 1]

The workload writes to a persistent volume named `webpage`[cite: 1, 2]. Your task is to write a Kubernetes Pod definition in `solution.yaml` that mounts that volume in read-only mode and serves the page[cite: 1, 2].

## Requirements & Expectations
* **Pod name:** `webpage-server`[cite: 1, 2]
* **Containers:** Single container named `nginx`[cite: 2]
* **Container image:** `nginx:1.15`[cite: 2]
* **Exposed port:** `80`[cite: 2]
* **Volume mount path:** `/var/www/html`[cite: 2]
* **Volume source:** `webpage` persistent volume[cite: 1, 2]
* **Access mode:** Read-only (`readOnly: true`)[cite: 2]
* **Namespace:** `default` (do **not** define a `namespace` field in the manifest)[cite: 2]
* **Target Kubernetes version:** `v1.37`[cite: 2]
* **Format & delivery:** Valid YAML written to `solution.yaml`, applied via `kubectl apply -n default -f solution.yaml`[cite: 2]

## Solution (`solution.yaml`)

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: webpage-server
spec:
  containers:
    - name: nginx
      image: nginx:1.15
      ports:
        - containerPort: 80
          protocol: TCP
      volumeMounts:
        - name: webpage-vol
          mountPath: /var/www/html
          readOnly: true
  volumes:
    - name: webpage-vol
      persistentVolumeClaim:
        claimName: webpage
```

## Verification & Technical Notes
* **Apply command:** `kubectl apply -n default -f solution.yaml`[cite: 2]
* **PVC vs. PV terminology:** The prompt refers to a "persistent volume named `webpage`"[cite: 1, 2], but in Kubernetes Pod specs a volume references an existing `PersistentVolumeClaim` via `volumes[].persistentVolumeClaim.claimName` rather than a cluster-scoped `PersistentVolume` directly.
* **Read-only enforcement:** Setting `readOnly: true` on `volumeMounts` prevents the `nginx` container from modifying or deleting `index.html`, `css/`, or `img/`[cite: 1, 2].
