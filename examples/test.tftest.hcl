variables {
  region = "us-west-2"
}

mock_provider "aws" {
  mock_data "aws_ami" {
    defaults = {
      id = "ami-12345678"
    }
  }
}

run "test_basic" {
  command = plan

  variables {
    instance_type = "t3.micro"
  }

  assert {
    condition     = aws_instance.web.instance_type == "t3.micro"
    error_message = "wrong instance type"
  }
}

override_resource {
  target = aws_instance.example
  values = {
    ami = "ami-override"
  }
}

override_data {
  target = data.aws_ami.example
  values = {
    id = "ami-override"
  }
}

override_module {
  target = module.vpc
  outputs = {
    vpc_id = "vpc-override"
  }
}
