resource "helm_release" "this" {
  name             = "argocd"
  namespace        = "argocd"
  create_namespace = true
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = var.chart_version
  atomic           = true
  wait             = true
  timeout          = 900

  values = [yamlencode({ server = { service = { type = "ClusterIP" } } })]
}
