# lucasmb91-platform
Repo to store platform engineering codes, IaC, pipelines and automation.

## Golden Image
Creating 2 images for differente cloud providers with the same process utilizing Packer Community

## Configuring Openshift SNO for AAP and other workloads

-> config htpasswd locally assigning cluster-admin role binding for the new user (kubeadmin expires)

-> configure ProxMox CSI Driver in proxmox
```bash
pveum role add CSI -privs "VM.Audit VM.Config.Disk Datastore.Allocate Datastore.AllocateSpace Datastore.Audit"
pveum user add kubernetes-csi@pve
pveum aclmod / -user kubernetes-csi@pve -role CSI
pveum user token add kubernetes-csi@pve csi -privsep 0
```

-> configure openshift cluster for use csi driver
```bash
oc label nodes artemis topology.kubernetes.io/region=Region1
oc label nodes artemis topology.kubernetes.io/zone=bullbrothers
oc create ns csi-proxmox
oc label ns csi-proxmox pod-security.kubernetes.io/enforce=privileged
```

-> create a secret
```yaml
apiVersion: v1
kind: Secret
metadata:
  name: proxmox-csi-plugin
  namespace: csi-proxmox
stringData:
  config.yaml: |
    clusters:
      - url: https://ip:8006/api2/json
        insecure: true
        token_id: "kubernetes-csi@pve"
        token_secret: "secret"
        region: "Region1"
        zone: "pve-1"
```
```bash
oc -n csi-proxmox create secret generic proxmox-csi-plugin --from-file=config.yaml
oc apply -f https://raw.githubusercontent.com/sergelogvinov/proxmox-csi-plugin/main/docs/deploy/proxmox-csi-plugin-release.yml
```

cat << 'EOF' | oc apply -f -
apiVersion: v1
kind: Secret
metadata:
  name: proxmox-csi-plugin
  namespace: csi-proxmox
stringData:
  config.yaml: |
    clusters:
      - url: https://192.168.68.62:8006/api2/json
        insecure: true
        token_id: "kubernetes-csi@pve"
        token_secret: "241c9eb7-354b-48fe-a4f1-70e60c8d6819"
        region: "Region1"
        zone: "pve-1"
EOF
