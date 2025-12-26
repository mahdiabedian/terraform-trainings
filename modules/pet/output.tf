output "pet_name" {
	value = random_pet.pet.id
}

output "prefix" {
  value = random_string.prefix.result
}
