# ------------------------------------------------------------------------------
# Create a role and policies that can be used to connect an AWS account with the
# Wiz Cloud Security Platform.
# ------------------------------------------------------------------------------

# Non-production workspaces can share an AWS account, so they get a workspace
# suffix on the IAM role and policy names.  Production keeps the module defaults.
module "wiz" {
  source  = "tf.app.wiz.io/wiz/native-terraform/aws"
  version = "~> 1.0"

  cloud-cost-scanning       = false
  data-scanning             = true
  eks-scanning              = true
  external-id               = var.wiz_external_id
  iam_policy_suffix         = local.production_workspace ? "" : "-${terraform.workspace}"
  lightsail-scanning        = true
  remote-arn                = var.wiz_remote_arn
  rolename                  = local.production_workspace ? "WizAccess-Role" : "WizAccess-Role-${terraform.workspace}"
  terraform-bucket-scanning = true
}
