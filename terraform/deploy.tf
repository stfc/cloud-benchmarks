terraform {
  required_version = ">= 0.14.0"
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 1.53.0"
    }
    ansible = {
      source = "ansible/ansible"
      version = "~> 1.3.0"
    }
    local = {
      source = "hashicorp/local"
      version = "2.5.3"
    }
  }
}

provider "openstack" {
  cloud = "openstack"	# Uses the section called “openstack” from our app creds
}

##############################################################################
### Deploy VM instances

resource "openstack_compute_instance_v2" "Instance" {
  name = "Meerkat-ubuntu-jammy-22.04-nogui-l3.tiny"
  image_name = "ubuntu-jammy-22.04-nogui"
  flavor_name = "l3.tiny"
  key_pair = "wsl"
  security_groups = ["default"]
  network {
    name = "Internal"
  }
}

#locals {
#  vm_ids = [ for val in openstack_compute_instance_v2.Instance : val.id]
#  vm_names = [ for val in openstack_compute_instance_v2.Instance : val.name]
#  vm_ips = [for val in openstack_compute_instance_v2.Instance : val.access_ip_v4]
#  vm_images = [ for val in openstack_compute_instance_v2.Instance : val.image_name]
#  vm_flavors = [ for val in openstack_compute_instance_v2.Instance : val.flavor_name]
#}

##############################################################################

##############################################################################


##################################################################################################################
### Extract terrafrom data for ansible

resource "local_file" "template" {
  content = templatefile("inventory.tftpl", {terraform_ips = openstack_compute_instance_v2.Instance.access_ip_v4})
  filename = "${path.module}/../inventory"
  file_permission = "0644"
}

