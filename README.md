# g52-infra-lb-tech-challenge

Infraestrutura Terraform para provisionamento de um **Network Load Balancer (NLB)** na AWS, integrado ao API Gateway via VPC Link.
Projeto do Grupo 52 para o Tech Challenge.

## Recursos provisionados

| Recurso | Descrição |
|---|---|
| `aws_lb` | NLB interno com cross-zone load balancing |
| `aws_api_gateway_vpc_link` | VPC Link para integração com API Gateway |
| `aws_security_group` | Security Group com regras de ingress nas portas 80, 443 e 8080–8090 |

## Estrutura

```
infra/
├── main.tf                        # Recursos principais (NLB, VPC Link, SG)
├── variables.tf                   # Declaração de variáveis
├── locals.tf                      # Locals e tags
├── providers.tf                   # Provider AWS + backend S3
├── user_data.sh                   # Script de inicialização de instância
└── inventories/
    └── dev/
        └── terraform.tfvars       # Variáveis do ambiente dev
```

## Pré-requisitos

- Terraform >= 1.6
- AWS CLI configurado com permissões adequadas
- Bucket S3 para armazenar o estado remoto (`teplotax-terraform-state-dev`)


## Variáveis principais

| Variável | Tipo | Descrição |
|---|---|---|
| `environment` | string | Nome do ambiente (ex: `dev`) |
| `load_balancer_name` | string | Nome do NLB e VPC Link |
| `subnets` | list(string) | Subnets onde o NLB será criado |
| `vpc_id` | string | ID da VPC |
| `cidr_blocks` | list(string) | CIDRs permitidos no Security Group |
| `aws_region` | string | Região AWS (default: `sa-east-1`) |
| `destroy` | bool | Se `true`, o pipeline executa `terraform destroy` |

## Pipeline CI/CD

O projeto usa três workflows GitHub Actions com promoção automática entre ambientes:

```
feature/** → develop → release/vX.X.X → main
```

| Workflow | Gatilho | Ação |
|---|---|---|
| `1-feature-to-dev-pr.yml` | Push em `feature/**` | Abre PR automático para `develop` |
| `2-dev-to-release.yml` | Push/PR em `develop` | Executa `terraform plan` (PR) ou `apply/destroy` (push); cria branch e PR `release/vX.X.X` |
| `3-release-to-main.yml` | PR fechado em `release/**` | Abre PR automático da release para `main` |

A autenticação com a AWS é feita via **OIDC** (sem chaves estáticas).