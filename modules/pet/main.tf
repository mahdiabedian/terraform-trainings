resource "random_string" "prefix" {
	length = var.settings.prefix_length
}

resource "random_pet" "pet" {
	length = var.settings.length
	prefix = random_string.prefix.result
}

