#!/usr/bin/env bash

# helm -n kube-system upgrade -i metallb ./metallb/metallb-0.13.12.tgz -f ./metallb/values.yaml

# helm -n longhorn-system upgrade -i longhorn ./storageclass/longhorn-1.6.0.tgz \
#     -f ./storageclass/longhorn/values.yaml \
#     --create-namespace \
#     --set ingress.host longhorn.weihaostudio.com

# helm -n kube-system upgrade -i apisix ./apisix -f ./apisix/values.yaml

# 安装 CertManager
helm -n certificate upgrade -i cert-manager ./k8s/cert-manager \
    --create-namespace \
    --set installCRDs=true

## Install alidns-webhook to cert-manager namespace.
# Github: https://github.com/wjiec/alidns-webhook
helm -n certificate upgrade -i alidns-webhook k8s/alidns-webhook/charts/alidns-webhook \
    --create-namespace \
    --set groupName=acme.weihaostudio.com \
    --set certManager.serviceAccountName=cert-manager-controller \
    --set certManager.namespace=namespace

## 注册敏感 Secret（本地文件不入库，命名为 *.sensitive.yaml）
# kubectl apply -f ./secrets/aliyuncs-registry-secret.sensitive.yaml
# kubectl apply -f ./secrets/aliyuncs-dns-secret.sensitive.yaml

## 创建 Issuer
kubectl apply -f ./cert-manager/clusterissuer.yaml
kubectl apply -f ./cert-manager/certificate.yaml
