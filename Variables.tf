variable"region"{
type=string
}
variable "access_key" {
    type = string
    sensitive = true
  }
variable "secret_key" {
  type = string
  sensitive = true
}

variable"vpc_cidr"{

type=string
}

variable"all_cidr"{

type=string
}

variable"public_subnet1_cidr"{

type=string
}
variable"availability_zone"{

type=string
}
variable"private_subnet"{

type=string
}
variable"availability_zone_2"{

type=string
}
variable"public_subnet2_cidr"{

type=string
}
variable"jenkins_port"{

type=number
}
variable"ssh_port"{

type=number
}
variable"Sonarqube"{

type=number
}
variable"Garfana"{

type=number
}
variable"http"{

type=number
}
variable"key_name"{

type=string
}
variable"key_value"{

type=string
}
variable"ami"{

type=string
}
variable"sonarqubeami"{

type=string
}


variable"instance_type"{

type=string
}
variable"instance_type2"{

type=string
}
