# Azure Enterprise Landing Zone (Hub-and-Spoke)

![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-10B981?style=for-the-badge)

Modular Terraform Infrastructure-as-Code (IaC) implementing an enterprise **Hub-and-Spoke Azure Landing Zone** with Management Groups, Entra ID RBAC, Azure Firewall, Azure Bastion, Site-to-Site VPN Gateway, DNS Zones, and workload spokes (`spoke1-Vnet` through `spoke4-Vnet`).

## Architecture

```mermaid
graph TD
    TRG[Tenant Root Group] --> PMG[Platform / Connectivity MG]
    TRG --> LZMG[Landing Zone MG]
    PMG --> HUB[rg-hub: Hub VNet + Firewall + Bastion + VPN GW]
    HUB -->|VNet Peering| S1[spoke1-Vnet: VMs / VMSS]
    HUB -->|VNet Peering| S2[spoke2-Vnet: WebApp / App Gateway]
    HUB -->|VNet Peering| S3[spoke3-Vnet: Azure Functions]
    HUB -->|VNet Peering| S4[spoke4-Vnet: AKS + AGIC]
```

## Repository Structure

```text
azure-enterprise-landing-zone/
├── modules/
│   ├── hub-network/
│   │   └── main.tf
│   └── spoke-network/
│       └── main.tf
├── environments/
│   ├── dev/terraform.tfvars.example
│   ├── uat/terraform.tfvars.example
│   └── prod/terraform.tfvars.example
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```bash
cd environments/dev
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -var-file="terraform.tfvars"
terraform apply -var-file="terraform.tfvars"
```
