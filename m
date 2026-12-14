Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797290152;
	b=DKemSObhLaKD/9s1DEH6/Y4nfaOZIfC53+e0gh4/XusGsPXg4KB+5fTpCqIrZRWMTeyb
	 YhUdaC4nfJ+3G15p9SZwVAqU9/69DiAdJaygV0/nWXrCpmMOieTKOHFe3AY40BAVYQDAn
	 yNF8k/n7/4Qd7jMP961/xKVi8SfLSxNu6aeWy5H+ErXnbC9aK1uQu11OZzwFKuHXLWuLG
	 CWQHqWPVP/CqTPf+mMFS0tOJCw3ipdZ0zeLtFtrvjED4hZG6/AHERkRRRJ+LKfF5GKj+9
	 OFEeFFTzQEcJQJvNHv6Eh4on2tom/XF1b0ljGM4clmaWlmCbchlK1Rkq6FyIbcNZptQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290152;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=r5RtOswpdfiHzcJfGJl6naQqzdBSALJ04dxdTQ/GN4E=;
	b=F80SbfzpAA8eDrSTS52WecQycuHV2uLqhtEuYpQFG4jfFIgfsZvGwXsCgR+KwvM4VLM7
	 HRG4VJdFlVgFe10if21obMUgnkuI4+DUe8n6gCUJC/x/ZhTYDLsRTYNDQILSOQgvT7cqK
	 jiEGBhSEEyZzKCiDHCdD133dNtzPQrWZ0Ca45cKpxfWYXmDmSsZuiGjFNJ9dIEl7AzjMv
	 cQLfNJMFHArWkNisQ+JBq/4OBhDWpXhozMy3O9mLxry2/xXTAuXEXA0My5JraynTZQ6s1
	 85Xi0IJMeba8vpUtpm4oSXWHflT1HmK0opDl12Mo4w2cK3KXy38AgmMIrOOOD5FlTuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PsNa2bS2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.16
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012016.outbound.protection.outlook.com [40.107.200.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C92606A31D;
	Mon, 14 Dec 2026 23:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PsNa2bS2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oC/4bKAqSjppz98rjsajJLO+PGTPYt2kh2bTKIJcVgf+Clu4YkDxtub9MFonjJEs7IFS5v0gj7YWNyvayKbj6DDfENz4iHpkNqbPX4tlYUWpiGo2s2qPjRTlfFw5aUqS6ZTikNvwKF9l+PENWFOlE3uukFSZ+DXvEHPP6h3Z5ZtH4HMHQKxy9LXH8VELU2Geti8g/EwAiF/e96yFcQMWOKMoe4Jt0kyDDw6vu/eV5fE/p64Pbl82vPiLYxdsHDuaBtxCmMlhR6h4rXWw4lyUwxdigNAXXuYXlkwaM9ecB+KU98JHwlT1gzKBFQkoCo31ZojVOtUOMAbtDDvuKtCjmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r5RtOswpdfiHzcJfGJl6naQqzdBSALJ04dxdTQ/GN4E=;
 b=wFSHL8taQRPlnrEGCtZGExCuxUXtTYu04xjAKUZVOUPf8pZIN2/mhywX0K7dvve8foUtIjcYMij9ztKO0Ho4b/n1/TDCwaiN4YlRp6E7fCrJQSAtTDiiwpaIqSKkiS8g0UpnuMH+henZ0l1oMBXP1PCdyCoaXbtDIyI4t55mGnxocKjfCD8xdh1h4uNNkf8K64QJBeXfep0x7of0LRg7uEv1tt76o4hH+d6R94CSK8mOkgxFoJwyGjKrqwrdgLmLIrRffoMmgsBMEjEtXAp93DMdiXEh2p5bVn4vw6n2GAOUN2W3OwDe5uDnbJsTmWzLGQqCJ/vpuMfU9yApcLzoPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r5RtOswpdfiHzcJfGJl6naQqzdBSALJ04dxdTQ/GN4E=;
 b=PsNa2bS24FFSMj9341zX3oTTnO7D3hi7vUAr06BJ6REEIoDOIROKnl3GpV/Puehx3XVjAQG2ZhAuEBYtWzwk8mQgKCOXkwLG3w5x2mmD8VL4SmdqsFt6AF1cm6AOjUFdVfStB4OVUPrjlqHb06F0TBLKJ1i/kmlEsDj8AaKe3xg=
Received: from CY5PR15CA0206.namprd15.prod.outlook.com (2603:10b6:930:82::20)
 by CH3PR12MB8547.namprd12.prod.outlook.com (2603:10b6:610:164::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Mon, 14 Dec
 2026 23:15:47 +0000
Received: from CY7PEPF000000F7.namprd05.prod.outlook.com
 (2603:10b6:930:82:cafe::43) by CY5PR15CA0206.outlook.office365.com
 (2603:10b6:930:82::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 23:15:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY7PEPF000000F7.mail.protection.outlook.com (10.167.247.155) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 23:15:46 +0000
Received: from speedway8455host.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 17:15:46 -0600
From: "Pratik R. Sampat" <prsampat@amd.com>
To: <x86@kernel.org>, <kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <haiyangz@microsoft.com>,
	<wei.liu@kernel.org>, <seanjc@google.com>, <pbonzini@redhat.com>,
	<thomas.lendacky@amd.com>, <kim.phillips@amd.com>, <nikunj@amd.com>,
	<michael.roth@amd.com>, <ashish.kalra@amd.com>, <prsampat@amd.com>
Subject: [Patch v7 2/3] KVM: SVM: Add host support for SMT Protection
Date: Mon, 14 Dec 2026 23:14:40 +0000
Message-ID: <fd6f49de07b4c453058d4a1a4eb85e9c9b768670.1797289143.git.prsampat@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797289143.git.prsampat@amd.com>
References: <cover.1797289143.git.prsampat@amd.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F7:EE_|CH3PR12MB8547:EE_
X-MS-Office365-Filtering-Correlation-Id: 75bed134-c830-49c8-8262-08df5a382f69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|7416014|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|20046099003|11063799006|56012099006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	NBWMRMIH724QZpWVe0C/gu2ioHSQAbhfKnb3PmhtyIlaUSaYnW0/KsKiPgABDooYPV2w8kyEjgQ8gc/kHT56cnlgqloHaq4e4ZXlcD6TM7NsDbpzaqdcWpRNjbqOopc2xnCQ/waWgb0hL4wIKdqJyk3a6LacZ9tAmMNv7gFRhG+2Z9lHPjjNPA9D/7V4w0FPpO3LFfJFvTLDrcKvO4UZ+oSk/Dk9UHrGDuarBFgzEvNvQYu/AAdkjLEuc2d6vmhUkDfpIkDOjvGhFFJ4s23Ayv7PBndGKRKuWlhcJnuFbeqRt6S3Qy3WOi7hQ/h/CGD6gNjLVdfABC5VxvOyrqkQmrRFv8UJJzwk3QTlKv3cVkL+Ghz4IXmjHUJ7IHiLU0jJfWTa1HQQOPvfkLuFzKCC+0oyKsWyJRh1GQoFr4D1qN+29o8DAq9F1vbnoCjNtEcT9ywVabhtwbUra6u3UfC24OXlDfUQaU/zfGirp4dSyOOjq4en1po5zDYJQ4Yfl6zQFvon4VaCzenYsD8K/SHIM3uHo8hm3dmxCHXDaztiWn/vSB+iQ3JAcKoWMNRZGI8CWwxsRjIgiD9J2onYzfnqRRH/2+VDN/k6QQvGL6Bfa/0e3EClkK3jxzOiPAc1RAhZN1PYEUnXV/72A57Fvo68K06pD1oqTnPVQnTPYhi8duUkMOV85QSpZRkrxfVv3OM685S7jMZKd2XLPeqIsjABbg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(7416014)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(20046099003)(11063799006)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rcGqZa5RiU6zVSxU2NyQmLTtXaOcZVJmADKLG4pXnD4psooDYExw3KKfGmaz2m1g3l8+yPpx9Ef8oYd8I4L6GP8hnAjNy7Xtmt7FuvNf+k8UvhS1gRZGqE1qK4btkw8Or+eUjkNc6LNjczKfX6alyfC4r2QPyn12C7wtahs3v4TIkjN7NjE0BLXYTLQ3diMrhvdnFIUYuY1EIAmUKa0Y+gxfwzfJ2ci8lIfnWHMlu+E4CPQIzVo/JIa/EYl0XUn35B38X2Z81WIKbjol4zB7upM6KPpfZfUEHXzuyrp9sbm+S2F9+sgwIVbrZ61ybkz1VK9Xpys9FPHHl6hynWnwzFIg65vvm1VlK7vc8eLq9JVrSxWmQOPjklOHdZtZYK0c585yf8SgXIfzas0hu0H7AbzUPl2n3mjyLtHpy6sRrTM9ZYJuJ5JF/vEaBeYPTiwj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:15:46.9362
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 75bed134-c830-49c8-8262-08df5a382f69
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8547

SMT Protection (SMTP) protects an SEV-SNP guest for ZEN 4+ systems from
SMT side channels by requiring that, while one of its vCPUs is in guest
mode, every SMT sibling thread on that physical core is HLT idle in host
mode.

Hardware enforces this at VMRUN. If a sibling thread is not idle, VMRUN
does not enter guest mode and exits with the new VMEXIT_IDLE_REQUIRED
(exit code -3). The exit is not fatal: resume the vCPU and let VMRUN be
retried. Any event staged in EVENTINJ was not delivered in that case,
and svm_complete_interrupts() requeues it.

While the vCPU runs, its sibling is held in the idle state. If the idle
sibling receives an interrupt, hardware first kicks the vCPU's thread
out of guest mode by writing the value of the IDLE_WAKEUP_ICR MSR to the
APIC ICR, and only then lets the sibling leave the idle state to service
the interrupt. Program IDLE_WAKEUP_ICR on each CPU with an IPI to its
SMT sibling when virtualization is enabled on that CPU.

Refer to the AMD64 APM Vol 2, section "Side-Channel Protection".

Signed-off-by: Pratik R. Sampat <prsampat@amd.com>
---
v6..v7:
* Only advertise SMTP when the host APIC is in x2APIC mode, as hardware
  delivers the kick by writing IDLE_WAKEUP_ICR - Sashiko
* Use POSTED_INTR_VECTOR instead of LOCAL_TIMER_VECTOR for the
  IDLE_WAKEUP_ICR kick, avoiding LAPIC timer side effects on every kick;
  the posted-interrupt host handler only ACKs the IPI - Sashiko
* Add svm_is_smt_prot_exit() and use it in svm_handle_exit().
* Preserve the pending TLB flush, ERAPS RAP clear and dirty VMCB state
  in svm_vcpu_run() when VMRUN exits with VMEXIT_IDLE_REQUIRED, as the
  vCPU never entered guest mode - Sashiko

v5..v6:
* New patch - Introduce SMT protection
---
 arch/x86/include/asm/cpufeatures.h |  1 +
 arch/x86/include/asm/msr-index.h   |  1 +
 arch/x86/include/asm/svm.h         |  1 +
 arch/x86/include/uapi/asm/svm.h    |  4 ++-
 arch/x86/kvm/svm/sev.c             | 41 +++++++++++++++++++++++++++++-
 arch/x86/kvm/svm/svm.c             | 13 +++++++++-
 arch/x86/kvm/svm/svm.h             |  7 +++++
 7 files changed, 65 insertions(+), 3 deletions(-)

diff --git a/arch/x86/include/asm/cpufeatures.h b/arch/x86/include/asm/cpufeatures.h
index 303467a498b8..4840e90ba3c4 100644
--- a/arch/x86/include/asm/cpufeatures.h
+++ b/arch/x86/include/asm/cpufeatures.h
@@ -472,6 +472,7 @@
 #define X86_FEATURE_DEBUG_SWAP		(19*32+14) /* "debug_swap" SEV-ES full debug state swap support */
 #define X86_FEATURE_RMPREAD		(19*32+21) /* RMPREAD instruction */
 #define X86_FEATURE_SEGMENTED_RMP	(19*32+23) /* Segmented RMP support */
+#define X86_FEATURE_SMT_PROT		(19*32+25) /* SMT Protection */
 #define X86_FEATURE_ALLOWED_SEV_FEATURES (19*32+27) /* Allowed SEV Features */
 #define X86_FEATURE_SVSM		(19*32+28) /* "svsm" SVSM present */
 #define X86_FEATURE_HV_INUSE_WR_ALLOWED	(19*32+30) /* Allow Write to in-use hypervisor-owned pages */
diff --git a/arch/x86/include/asm/msr-index.h b/arch/x86/include/asm/msr-index.h
index 82182af9140f..1980f6d29788 100644
--- a/arch/x86/include/asm/msr-index.h
+++ b/arch/x86/include/asm/msr-index.h
@@ -772,6 +772,7 @@
 #define MSR_AMD64_SEG_RMP_ENABLED_BIT	0
 #define MSR_AMD64_SEG_RMP_ENABLED	BIT_ULL(MSR_AMD64_SEG_RMP_ENABLED_BIT)
 #define MSR_AMD64_RMP_SEGMENT_SHIFT(x)	(((x) & GENMASK_ULL(13, 8)) >> 8)
+#define MSR_AMD64_IDLE_WAKEUP_ICR	0xc0010137
 #define MSR_AMD64_RMPOPT_BASE		0xc0010139
 #define MSR_AMD64_RMPOPT_ENABLE_BIT	0
 #define MSR_AMD64_RMPOPT_ENABLE		BIT_ULL(MSR_AMD64_RMPOPT_ENABLE_BIT)
diff --git a/arch/x86/include/asm/svm.h b/arch/x86/include/asm/svm.h
index aceb405449a5..a2331f5e533c 100644
--- a/arch/x86/include/asm/svm.h
+++ b/arch/x86/include/asm/svm.h
@@ -314,6 +314,7 @@ static_assert((X2AVIC_4K_MAX_PHYSICAL_ID & AVIC_PHYSICAL_MAX_INDEX_MASK) == X2AV
 #define SVM_SEV_FEAT_ALTERNATE_INJECTION		BIT(4)
 #define SVM_SEV_FEAT_DEBUG_SWAP				BIT(5)
 #define SVM_SEV_FEAT_SECURE_TSC				BIT(9)
+#define SVM_SEV_FEAT_SMTP				BIT(15)
 
 #define VMCB_ALLOWED_SEV_FEATURES_VALID			BIT_ULL(63)
 
diff --git a/arch/x86/include/uapi/asm/svm.h b/arch/x86/include/uapi/asm/svm.h
index e80676185092..f9f972177b08 100644
--- a/arch/x86/include/uapi/asm/svm.h
+++ b/arch/x86/include/uapi/asm/svm.h
@@ -136,6 +136,7 @@
 #define SVM_EXIT_SW				0xf0000000ull
 
 #define SVM_EXIT_ERR           -1ull
+#define SVM_EXIT_IDLE_REQUIRED -3ull	/* SMT Protection: sibling not idle */
 
 #define SVM_EXIT_REASONS \
 	{ SVM_EXIT_READ_CR0,    "read_cr0" }, \
@@ -248,7 +249,8 @@
 	{ SVM_VMGEXIT_EXT_GUEST_REQUEST, "vmgexit_ext_guest_request" }, \
 	{ SVM_VMGEXIT_AP_CREATION,	"vmgexit_ap_creation" }, \
 	{ SVM_VMGEXIT_HV_FEATURES,	"vmgexit_hypervisor_feature" }, \
-	{ SVM_EXIT_ERR,         "invalid_guest_state" }
+	{ SVM_EXIT_ERR,         "invalid_guest_state" }, \
+	{ SVM_EXIT_IDLE_REQUIRED,	"idle_required" }
 
 
 #endif /* _UAPI__SVM_H */
diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index b90c5f14c1ac..3c48cc15961b 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -520,7 +520,7 @@ static int __sev_guest_init(struct kvm *kvm, struct kvm_sev_cmd *argp,
 		return -EINVAL;
 
 	if (!snp_active)
-		valid_vmsa_features &= ~SVM_SEV_FEAT_SECURE_TSC;
+		valid_vmsa_features &= ~(SVM_SEV_FEAT_SECURE_TSC | SVM_SEV_FEAT_SMTP);
 
 	if (data->vmsa_features & ~valid_vmsa_features)
 		return -EINVAL;
@@ -3283,6 +3283,16 @@ void __init sev_hardware_setup(void)
 
 	if (sev_snp_enabled && tsc_khz && cpu_feature_enabled(X86_FEATURE_SNP_SECURE_TSC))
 		sev_supported_vmsa_features |= SVM_SEV_FEAT_SECURE_TSC;
+
+	/*
+	 * Hardware delivers the SMT Protection "kick" IPI by writing the value
+	 * of IDLE_WAKEUP_ICR to the local x2APIC ICR, so SMT Protection can
+	 * only be supported when the host APIC is in x2APIC mode.
+	 */
+	if (sev_snp_enabled && x2apic_mode) {
+		if (cpu_feature_enabled(X86_FEATURE_SMT_PROT))
+			sev_supported_vmsa_features |= SVM_SEV_FEAT_SMTP;
+	}
 }
 
 void sev_hardware_unsetup(void)
@@ -3314,6 +3324,35 @@ int sev_cpu_init(struct svm_cpu_data *sd)
 	return 0;
 }
 
+void sev_enable_idle_wakeup_icr(void)
+{
+	unsigned int cpu, sibling, shift;
+	u32 core;
+
+	if (!(sev_supported_vmsa_features & SVM_SEV_FEAT_SMTP))
+		return;
+
+	cpu = raw_smp_processor_id();
+	shift = topology_get_domain_shift(TOPO_CORE_DOMAIN);
+	core = per_cpu(x86_cpu_to_apicid, cpu) >> shift;
+
+	for_each_present_cpu(sibling) {
+		u32 apicid = per_cpu(x86_cpu_to_apicid, sibling);
+		u64 icr;
+
+		if (sibling == cpu || (apicid >> shift) != core)
+			continue;
+
+		icr = (u64)apicid << 32;
+		/*
+		 * The kick only needs to force the sibling out of guest mode.
+		 * Use POSTED_INTR_VECTOR as its host handler only ACKs the IPI
+		 */
+		icr |= POSTED_INTR_VECTOR;
+		WARN_ON_ONCE(wrmsrq_safe(MSR_AMD64_IDLE_WAKEUP_ICR, icr));
+	}
+}
+
 /*
  * Pages used by hardware to hold guest encrypted state must be flushed before
  * returning them to the system.
diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2aa6bec6cf20..477b6a6237aa 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -603,6 +603,8 @@ static int svm_enable_virtualization_cpu(void)
 		__svm_write_tsc_multiplier(SVM_TSC_RATIO_DEFAULT);
 	}
 
+	sev_enable_idle_wakeup_icr();
+
 	svm_init_os_visible_workarounds();
 
 	svm_init_erratum_383();
@@ -3870,6 +3872,9 @@ static int svm_handle_exit(struct kvm_vcpu *vcpu, fastpath_t exit_fastpath)
 		return 0;
 	}
 
+	if (svm_is_smt_prot_exit(svm->vmcb->control.exit_code))
+		return 1;
+
 	if (exit_fastpath != EXIT_FASTPATH_NONE)
 		return 1;
 
@@ -4788,7 +4793,13 @@ static __no_kcsan fastpath_t svm_vcpu_run(struct kvm_vcpu *vcpu, u64 run_flags)
 		vcpu->arch.nested_run_pending = 0;
 	}
 
-	if (!svm_is_vmrun_failure(svm->vmcb->control.exit_code)) {
+	/*
+	 * VMRUN can exit with an SMT Protection exit code without entering
+	 * guest mode.  Keep the pending TLB flush, RAP clear and dirty VMCB
+	 * state for the retried VMRUN.
+	 */
+	if (!svm_is_vmrun_failure(svm->vmcb->control.exit_code) &&
+	    !svm_is_smt_prot_exit(svm->vmcb->control.exit_code)) {
 		this_cpu_ptr(&svm_data)->flush_all_asids = false;
 		svm->vmcb->control.tlb_ctl = TLB_CONTROL_DO_NOTHING;
 
diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
index cd3242811e43..09b2389d3d63 100644
--- a/arch/x86/kvm/svm/svm.h
+++ b/arch/x86/kvm/svm/svm.h
@@ -493,6 +493,11 @@ static inline bool svm_is_vmrun_failure(u64 exit_code)
 	return exit_code == SVM_EXIT_ERR;
 }
 
+static inline bool svm_is_smt_prot_exit(u64 exit_code)
+{
+	return exit_code == SVM_EXIT_IDLE_REQUIRED;
+}
+
 /*
  * Only the PDPTRs are loaded on demand into the shadow MMU.  All other
  * fields are synchronized on VM-Exit, because accessing the VMCB is cheap.
@@ -1021,6 +1026,7 @@ void __init sev_set_cpu_caps(void);
 void __init sev_hardware_setup(void);
 void sev_hardware_unsetup(void);
 int sev_cpu_init(struct svm_cpu_data *sd);
+void sev_enable_idle_wakeup_icr(void);
 int sev_dev_get_attr(u32 group, u64 attr, u64 *val);
 extern unsigned int max_sev_asid;
 void sev_handle_rmp_fault(struct kvm_vcpu *vcpu, gpa_t gpa, u64 error_code);
@@ -1049,6 +1055,7 @@ static inline void __init sev_set_cpu_caps(void) {}
 static inline void __init sev_hardware_setup(void) {}
 static inline void sev_hardware_unsetup(void) {}
 static inline int sev_cpu_init(struct svm_cpu_data *sd) { return 0; }
+static inline void sev_enable_idle_wakeup_icr(void) {}
 static inline int sev_dev_get_attr(u32 group, u64 attr, u64 *val) { return -ENXIO; }
 #define max_sev_asid 0
 static inline void sev_handle_rmp_fault(struct kvm_vcpu *vcpu, gpa_t gpa, u64 error_code) {}
-- 
2.43.0

