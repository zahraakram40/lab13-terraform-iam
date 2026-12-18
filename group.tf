resource "aws_iam_group" "developers" {
  name = "developers"
  path = "/groups/"
}

output "group_details" {
  value = {
    name      = aws_iam_group.developers.name
    arn       = aws_iam_group.developers.arn
    unique_id = aws_iam_group.developers.unique_id
  }
}

resource "aws_iam_group_policy_attachment" "ec2_read" {
  group      = aws_iam_group.developers.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ReadOnlyAccess"
}

resource "aws_iam_group_policy_attachment" "change_password" {
  group      = aws_iam_group.developers.name
  policy_arn = "arn:aws:iam::aws:policy/IAMUserChangePassword"
}

data "aws_iam_policy_document" "list_buckets" {
  statement {
    effect    = "Allow"
    actions   = ["s3:ListAllMyBuckets"]
    resources = ["*"]
  }
}

resource "aws_iam_policy" "list_buckets" {
  name   = "developers-list-buckets"
  policy = data.aws_iam_policy_document.list_buckets.json
}

resource "aws_iam_group_policy_attachment" "list_buckets" {
  group      = aws_iam_group.developers.name
  policy_arn = aws_iam_policy.list_buckets.arn
}
