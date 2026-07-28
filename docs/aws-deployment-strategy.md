# AWS Deployment Strategy

## Target services

- EKS for orchestration
- RDS PostgreSQL with separate databases per bounded context
- ElastiCache Redis
- OpenSearch Service
- Secrets Manager and KMS
- ALB ingress
- CloudWatch integration for baseline platform telemetry

## Security posture

- IRSA for service identities
- Customer-managed KMS keys
- Private subnets for stateful services
- WAF at public ingress

