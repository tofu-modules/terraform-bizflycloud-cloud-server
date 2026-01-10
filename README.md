# BizflyCloud Cloud Server module

This module help create a Cloud Server on BizflyCloud 

## Usage

```hcl
module "a_server" {
  source  = "tofu-modules/cloud-server/bizflycloud"
  version = "~>0.1.0"

  name              = "your-server-name"
  ssh_key           = "your-ssh-key"
  availability_zone = "HN1"
  instance_category = "premium"
  instance_type     = "4c_8g"
  root_disk_type    = "SSD"
  root_disk_size    = 160
  network_plan      = "free_bandwidth"
  billing_plan      = "saving_plan"
  network_interfaces = {
    vpc = {
      name         = "your-network-interface-name"
      network_id   = "your-vpc-id"
      firewall_ids = [
        "your-private-firewall_id",
      ]
    }
  }
  public_ipv4 = {
    enabled = true
    firewall_ids = [
        "your-public-firewall_id",
      ]
  }
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~>1.10 |
| <a name="requirement_bizflycloud"></a> [bizflycloud](#requirement\_bizflycloud) | ~>0.3.5 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_bizflycloud"></a> [bizflycloud](#provider\_bizflycloud) | ~>0.3.5 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [bizflycloud_network_interface.this](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/resources/network_interface) | resource |
| [bizflycloud_server.this](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/resources/server) | resource |
| [bizflycloud_image.os](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/data-sources/image) | data source |
| [bizflycloud_volume_type.root_disk](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/data-sources/volume_type) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_name"></a> [name](#input\_name) | (Required) The name of server instance. | `string` | n/a | yes |
| <a name="input_ssh_key"></a> [ssh\_key](#input\_ssh\_key) | (Required) The SSH key name. | `string` | n/a | yes |
| <a name="input_availability_zone"></a> [availability\_zone](#input\_availability\_zone) | (Optional) The availability zone of server instance. | `string` | `"HN1"` | no |
| <a name="input_billing_plan"></a> [billing\_plan](#input\_billing\_plan) | n/a | `string` | `"saving_plan"` | no |
| <a name="input_create"></a> [create](#input\_create) | (Optional) Determines whether resources will be created (affects all resources). Default is TRUE. | `bool` | `true` | no |
| <a name="input_instance_category"></a> [instance\_category](#input\_instance\_category) | n/a | `string` | `"premium"` | no |
| <a name="input_instance_type"></a> [instance\_type](#input\_instance\_type) | n/a | `string` | `"4c_8g"` | no |
| <a name="input_network_interfaces"></a> [network\_interfaces](#input\_network\_interfaces) | (Optional) The network interface config. | <pre>map(object({<br/>    network_id   = string<br/>    name         = optional(string)<br/>    firewall_ids = optional(list(string), [])<br/>    ip_address   = optional(string)<br/>  }))</pre> | `{}` | no |
| <a name="input_network_plan"></a> [network\_plan](#input\_network\_plan) | n/a | `string` | `"free_bandwidth"` | no |
| <a name="input_public_ipv4"></a> [public\_ipv4](#input\_public\_ipv4) | n/a | <pre>object({<br/>    enabled      = bool<br/>    firewall_ids = list(string)<br/>  })</pre> | <pre>{<br/>  "enabled": true,<br/>  "firewall_ids": []<br/>}</pre> | no |
| <a name="input_public_ipv6"></a> [public\_ipv6](#input\_public\_ipv6) | n/a | <pre>object({<br/>    enabled      = bool<br/>    firewall_ids = list(string)<br/>  })</pre> | <pre>{<br/>  "enabled": true,<br/>  "firewall_ids": []<br/>}</pre> | no |
| <a name="input_root_disk_size"></a> [root\_disk\_size](#input\_root\_disk\_size) | n/a | `number` | `160` | no |
| <a name="input_root_disk_type"></a> [root\_disk\_type](#input\_root\_disk\_type) | n/a | `string` | `"SSD"` | no |
| <a name="input_state"></a> [state](#input\_state) | n/a | `string` | `"running"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_id"></a> [id](#output\_id) | The ID of server instance. |
| <a name="output_instance"></a> [instance](#output\_instance) | Raw attributes of server instance. |
| <a name="output_name"></a> [name](#output\_name) | The name of server instance. |
| <a name="output_private_ipv4"></a> [private\_ipv4](#output\_private\_ipv4) | List private IPv4 of server instance. |
| <a name="output_public_ipv4"></a> [public\_ipv4](#output\_public\_ipv4) | List public IPv4 of server instance. |
| <a name="output_public_ipv6"></a> [public\_ipv6](#output\_public\_ipv6) | List public IPv6 of server instance. |
| <a name="output_root_disk"></a> [root\_disk](#output\_root\_disk) | The info of server instance disk. |
<!-- END_TF_DOCS -->

## Development

1. Install `terrform`, `tflint`, `terraform-docs` and `make`
2. Using make

```
make help
```

## Contributing

All code contributions must go through a pull request and approved by a core developer before being merged. 
This is to ensure proper review of all the code.

Fork the project, create a feature branch, and send a pull request.

If you would like to help take a look at the [list of issues](https://github.com/tofu-modules/terraform-bizflycloud-cloud-server/issues).

## License

This project is released under the MIT License.   
Copyright © 2026 [Oanh Nguyen](https://github.com/oanhnn)   
Please see [License File](https://github.com/tofu-modules/terraform-bizflycloud-cloud-server/blob/main/LICENSE) for more information.
