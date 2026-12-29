# Claude Desktop + Kubernetes MCP on Amazon EKS

I connected Claude Desktop to an Amazon EKS cluster using the Kubernetes MCP server, so I can inspect and troubleshoot the cluster in plain English. Access is limited with Kubernetes RBAC.

## Architecture

Claude Desktop (laptop) -> Kubernetes MCP server -> EKS API + RBAC -> cluster

## What I built

- EKS cluster created with Terraform (VPC, IAM, node groups)
- A dedicated service account, claude-mcp, instead of admin credentials
- Cluster-wide read-only access, with no access to Secrets
- MCP server set to read_only, with RBAC as the real security boundary
- A sample bank app with MySQL (StatefulSet, EBS storage, HPA)

## Key learnings

- read_only hides tools on the laptop, while RBAC is enforced by the cluster
- Least privilege: a separate service account can be audited and removed on its own
- Prompt injection is a new risk for AI agents, so keep human approval on
- Troubleshooting examples: PVC stuck in Pending, ImagePullBackOff, load balancer blocked by an account restriction

## Steps

1. terraform init and terraform apply in the terraform folder
2. aws eks update-kubeconfig --region us-east-1 --name my-eks-cluster
3. kubectl apply -f k8s/claude-mcp-rbac.yml
4. Build a kubeconfig with the claude-mcp token (never commit it)
5. Configure the MCP server and Claude Desktop

## Screenshots

Add images from the screenshots folder here.
![](screenshots/1.png)
![](screenshots/2.png)
![](screenshots/3.png)

## Cleanup

kubectl delete namespace mcp, then terraform destroy
