# AWS Terraform Infrastructure Architecture

## Architecture diagram

```mermaid
flowchart TB
    Internet((Internet))
    IGW[Internet Gateway]

    subgraph AWS["AWS - ap-south-1"]
        subgraph VPC["Project VPC - 10.0.0.0/16"]
            subgraph AZ1["Availability Zone: ap-south-1a"]
                PUB1["Public Subnet 10.0.1.0/24"]
                PRIV1["Private Subnet 10.0.11.0/24"]
            end

            subgraph AZ2["Availability Zone: ap-south-1b"]
                PUB2["Public Subnet 10.0.2.0/24"]
                PRIV2["Private Subnet 10.0.12.0/24"]
            end

            SG["Web Security Group"]
            EC2["Ubuntu 24.04 EC2 - t3.micro"]
            NGINX["Nginx Web Server"]
        end
    end

    Internet --> IGW
    IGW --> PUB1
    IGW --> PUB2
    PUB1 --> SG
    SG --> EC2
    EC2 --> NGINX

    SG -. "HTTP 80: public" .-> Internet
    PRIV1 -. "Local VPC route only" .-> VPC
    PRIV2 -. "Local VPC route only" .-> VPC
