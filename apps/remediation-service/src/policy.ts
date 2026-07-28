export type RiskLevel = "low" | "medium" | "high" | "critical";

export type RemediationProposal = {
  actionType: "rollback_deployment" | "disable_feature_flag" | "restart_worker" | "scale_service";
  environment: "dev" | "staging" | "production";
  riskLevel: RiskLevel;
  proposerUserId: string;
  approverUserIds: string[];
  emergencyBypassEnabled: boolean;
};

export function requiresTwoPersonApproval(riskLevel: RiskLevel): boolean {
  return riskLevel === "critical";
}

export function validateSeparationOfDuties(proposal: RemediationProposal): boolean {
  if (proposal.emergencyBypassEnabled) {
    return true;
  }
  return !proposal.approverUserIds.includes(proposal.proposerUserId);
}

