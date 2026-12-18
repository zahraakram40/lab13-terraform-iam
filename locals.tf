locals {
  users = {
    for row in csvdecode(file("${path.module}/users.csv")) :
    row.user_name => row
  }
}
