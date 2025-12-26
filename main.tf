terraform {
	required_providers {
		random = {
			source = "hashicorp/random"
			version = "~> 3.0"
		}
	}
}

resource "random_string" "my_string" {
  length = 8
  lifecycle {
    create_before_destroy = true
  }
}

resource "random_pet" "my_pet" {
	length = var.pet_length
  prefix = random_string.my_string.result
  lifecycle {
    prevent_destroy = false
  }
}

resource "random_pet" "second_pet" {
  length = var.pet_length
  prefix = random_string.my_string.result
  lifecycle {
    ignore_changes = [
      length
    ]
  }
}

resource "random_uuid" "my_uuid" {
  depends_on = [
    random_pet.my_pet
  ]
  lifecycle {
    replace_triggered_by = [
      random_string.my_string
    ]
  }
}

resource "local_file" "show_pet" {
  content = "${random_pet.my_pet.id}/${random_string.my_string.result}"
  filename = "pet_info.txt"
}

output "pet_name" {
  value = random_pet.my_pet.id
}

output "debug_names" {
  value = "${random_string.my_string.result} - ${random_pet.my_pet.id}"
}

variable "pet_length" {
  default = 3
}

variable "pet_prefix" {

}

module "pet1" {
  source = "./modules/pet"
  settings = {
    length = 3
    prefix_length = 4
  }
}

module "pet2" {
  source = "./modules/pet"
  settings = {
    length = 5
    prefix_length = 8
  }
}

output "pet1_name" {
  value = module.pet1.pet_name
}

output "pet1_prefix" {
  value = module.pet1.prefix
}

output "pet2_name" {
  value = module.pet2.pet_name
}

output "pet2_prefix" {
  value = module.pet2.prefix
}
