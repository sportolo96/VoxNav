# VoxNav AWS Network Topology Plan (Dev + Main)

Date: 2026-04-26  
Scope: MVP planning, AWS-first, cost-minimized setup

## 1. Fixed Inputs
- Environments: `dev` and `main` only.
- Infra provider: AWS only.
- Goal: keep testing costs as low as possible for the first months.
- Runtime stack: React Native + Node.js/TypeScript API + Playwright/TypeScript worker + PostgreSQL + Redis.

## 2. Planning Assumptions
- Account may use the newer AWS Free Tier model with sign-up credits and a limited free plan window.
- MVP traffic is low and internal testing focused.
- High availability and zero-downtime are not phase-1 goals.

## 3. Network Strategy (Phase 1)
One AWS region, one VPC, no expensive managed network components.

```mermaid
flowchart LR
    U["Mobile App Users"] --> DNS["Route 53 (public DNS)"]
    DNS --> EC2["EC2: VoxNav Host (Docker)\nReverse Proxy + API + Worker + Postgres + Redis"]
    EC2 --> S3["S3: Backups + Artifacts"]
    EC2 --> CW["CloudWatch: Logs + Alarms"]
    Admin["Team Access"] --> SSM["AWS Systems Manager Session Manager"]
    SSM --> EC2
```

## 4. Environment Layout
To keep costs minimal, `dev` and `main` run as isolated stacks on one EC2 host in phase 1.

Logical separation on one host:
- Separate compose projects (`voxnav-main`, `voxnav-dev`).
- Separate env files (`.env.main`, `.env.dev`).
- Separate Postgres DBs and credentials.
- Separate Redis logical DB index or Redis instances.
- Separate domains/subdomains and reverse-proxy routes.

## 5. VPC and Subnet Plan
- VPC CIDR: `10.42.0.0/16`
- Public subnet: `10.42.1.0/24` (phase-1 EC2 host)
- Reserved private subnet: `10.42.10.0/24` (future split)
- Internet Gateway attached.
- NAT Gateway: not used in phase 1 to avoid fixed hourly+traffic cost.

## 6. Security Baseline for Network
- Public inbound: only `443` (and optionally `80 -> 443` redirect).
- No open SSH (`22`) from internet.
- Admin access only through AWS SSM Session Manager.
- Security Group denies all non-required inbound.
- Containers communicate on internal Docker networks only.
- Postgres and Redis are never internet-exposed.

## 7. Cost-Minimization Rules
- No ALB in phase 1.
- No NAT Gateway in phase 1.
- Only one public IPv4 where possible.
- CloudWatch retention kept short for non-critical logs.
- Nightly scheduled stop for `dev` stack when not used.
- Budget alarms enabled from day 1.

## 8. Runtime Split (Dev vs Main)
`main`:
- Always-on API endpoint for stable testing demos.
- Conservative logging level.
- Protected secrets and stricter rate limits.

`dev`:
- Start/stop on demand.
- Verbose logs for debugging.
- Can run experimental flags without impacting `main`.

Both stacks run the same technical components:
- Node.js TypeScript API container.
- Node.js TypeScript Playwright worker container.
- PostgreSQL and Redis service containers.

## 9. Backup and Recovery Baseline
- Daily Postgres backup to S3.
- Weekly EBS snapshot.
- Restore drill every 2 weeks on `dev`.

## 10. Observability Baseline
- CloudWatch logs for API and worker.
- Alarms:
  - API health endpoint failures.
  - Worker queue depth anomalies.
  - Monthly cost threshold alerts.
- Session timeline remains the primary product-level trace source.

## 11. Scaling Path (After MVP Validation)
Step 1:
- Move `dev` to a second EC2 when team/concurrency grows.

Step 2:
- Move Postgres from container to Amazon RDS.
- Move Redis from container to managed cache when reliability needs rise.

Step 3:
- Add ALB and autoscaling for API tier.
- Keep worker tier independently scalable.

## 12. Cost Notes (Time-Sensitive)
Based on AWS public docs reviewed on 2026-04-26:
- New accounts have a newer Free Tier model with credits and a limited free-plan period.
- Public IPv4 addresses are billable with hourly rates.
- NAT Gateway has hourly and per-GB processing cost.
- Route 53 hosted zones have monthly cost.
- EC2 data transfer out includes an initial monthly free allowance aggregated across services.

Pricing varies by region and can change; validate in AWS Pricing Calculator before provisioning.

## 13. External References
- AWS Free Tier: https://aws.amazon.com/free/
- EC2 Free Tier usage notes: https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-free-tier-usage.html
- Amazon VPC pricing (Public IPv4, NAT): https://aws.amazon.com/vpc/pricing/
- NAT gateway pricing guidance: https://docs.aws.amazon.com/vpc/latest/userguide/nat-gateway-pricing.html
- Route 53 pricing: https://aws.amazon.com/route53/pricing/
- EC2 On-Demand pricing (data transfer notes): https://aws.amazon.com/ec2/pricing/on-demand/
- CloudWatch pricing: https://aws.amazon.com/cloudwatch/pricing/
