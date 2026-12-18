resource "aws_iam_user" "users" {
  for_each      = local.users
  name          = each.key
  path          = "/users/"
  force_destroy = true

  tags = {
    CreatedBy = "Terraform"
    Lab       = "13"
  }
}

resource "aws_iam_user_group_membership" "users" {
  for_each = aws_iam_user.users
  user     = each.value.name
  groups   = [aws_iam_group.developers.name]
}

resource "terraform_data" "login_profile" {
  for_each         = aws_iam_user.users
  triggers_replace = [each.value.name]

  provisioner "local-exec" {
    command = "${path.module}/create-login-profile.sh ${each.value.name}"

    environment = {
      IAM_PASSWORD = var.iam_password
    }
  }
}

resource "aws_iam_access_key" "users" {
  for_each = aws_iam_user.users
  user     = each.value.name
}

output "user_arns" {
  value = {
    for name, u in aws_iam_user.users : name => u.arn
  }
}

output "access_key_ids" {
  value = {
    for name, k in aws_iam_access_key.users : name => k.id
  }
}

output "access_key_secrets" {
  value = {
    for name, k in aws_iam_access_key.users : name => k.secret
  }
  sensitive = true
}
