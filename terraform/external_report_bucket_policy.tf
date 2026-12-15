
# IAM policy document that allows writing to the external report-storage S3 bucket.
data "aws_iam_policy_document" "external_report_bucket_doc" {
  statement {
    effect = "Allow"

    actions = [
      "s3:ListBucket",
      "s3:PutObject",
    ]

    resources = [
      "arn:aws:s3:::${var.external_report_bucket_name}",
      "arn:aws:s3:::${var.external_report_bucket_name}/*",
    ]
  }

  statement {
    effect = "Allow"

    actions = [
      "kms:Decrypt",
      "kms:GenerateDataKey",
    ]

    resources = [
      var.external_report_bucket_key_arn,
    ]
  }
}

# Create a policy that can be attached to any role that needs to copy data to
# the external report-storage bucket.
resource "aws_iam_policy" "external_report_bucket_policy" {
  name   = format("external_report_bucket_%s", local.production_workspace ? "production" : terraform.workspace)
  policy = data.aws_iam_policy_document.external_report_bucket_doc.json
}
