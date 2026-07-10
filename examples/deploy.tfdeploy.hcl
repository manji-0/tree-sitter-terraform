identity_token "aws" {
  audience = ["aws.workload.identity"]
}

store "varset" "creds" {
  id       = "varset-xxxxx"
  category = "terraform"
}

deployment "staging" {
  inputs = {
    aws_region = "us-west-2"
    role_arn   = store.varset.creds.role_arn
    aws_token  = identity_token.aws.jwt
  }
}

deployment "production" {
  inputs = {
    aws_region     = "us-east-1"
    instance_count = 3
  }
}

deployment_group "all_envs" {
}

orchestrate "auto_approve" "safe_plans" {
  check {
    condition = context.plan.changes.remove == 0
    reason    = "Plan has removals"
  }
}

publish_output "staging_url" {
  value = deployment.staging.url
}

upstream_input "networking" {
  stack_id = "stk-xxxxx"
}
