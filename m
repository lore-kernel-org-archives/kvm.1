Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797290123;
	b=g/dMYGkYo5kyvKgBFtkiqtnIwHReuRJIN7i/lRQShiajKtHSp7RPzxBPWnn1tT8Mge+4
	 AIdSoQkCBHFbtgqU3SvLEsOUz2Z+uaKoZBpobfaCsE4rKXdDKil36FZ6I27TiWANh5qtz
	 HPCkQUEQ9vJwhVUCkb73IMUNbGFcgILBRYdkWqQECXhhEc9XXHNdaLTsTmU5+0P4nNYtz
	 FZhN5reUNfscvvd5F+FSRRftBP1pQTva9STub8CNPIVtFYXZyT1AfomZXFsqh9JZzlQxc
	 A1LSKY2zrurfP0s4UT2lnlYsDe0G00msujmGt7h48mDVnprx/daVH0cxi3oF999r0DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290123;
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
	bh=2/TRAj6/e2snljaPbYabTV/y2vQVqwla6l9clC2Bm1E=;
	b=wPa88ejZrG1XKWci0iOjhKDnJDrYedPDvs14YaU9Vn7J1IRdh+4uWtJXKL3eewWTqkwk
	 8cbwoGPbagrn/CrmLoC6ILXP5g1HMylq/EHOo8l+m/1WhOJs5cb22vF5srCnSEJJvC8PI
	 cAjdujWPx/KLYZAaxYCXSWCLx87nzYZyo3g1ecsB8BDEEpIR4nvgqL4fvFTT5hDRSl6Ny
	 rpK+sxg7VDhDMvGQVXOLROpwhMm2q/7u02/gMfS8k8MdVdtGA42X2nDDa2rhO3xD0cbDV
	 37NtrLH4/89gSiBFviECsYAUdSn1TLXcgHz4q9ntIItJaU+5KO7CyWm3IuJ7TVDj/xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vX6p8eWE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.12
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010012.outbound.protection.outlook.com [52.101.61.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B7C606A31D;
	Mon, 14 Dec 2026 23:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B7C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vX6p8eWE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BKOxmweQuCIGKta3UQnl08cwwTaWYKLccwSRib4R6clLn5aGRsrRGFDW3AQGjoZM6iVc7De+TVWtBshDf4NMf4u/3IjAM7ry5YKt6xkFP9KvOPqncMNP27mhXZm1PApa47aAR7SeSUW6X4GHubeqGI1ZGRuXJgcuEcBx4rZTUqNnPlWtpoqLUjc/HJIrC+UMcUQWLIwH2lMpRHoGxVqK1K0sclz+0NLQaFP4Tu2YmmxhYLPAGmeKF9728pE/JyH2OipvK+AMbKTzpIvxHmhh/cMSSkAQOCD283abzRgg8O4mGrLe65uRw/sH9y/CE1MUvP06pLmJACMzbmt92P3E1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2/TRAj6/e2snljaPbYabTV/y2vQVqwla6l9clC2Bm1E=;
 b=Jr9ATkISekytMiHKDqVLzuAfkCH0S6Me9MzJNpaju5HoawJo/YFbE9NET4oe6VyA/6qm5ME31FezFQx2VtJeMFKgRiqf+cXjODq1E4bRwEAT3vzlVH3veSvJQMbm2biLmIFu4V0HaoSJGs9qU1pFOmOH8zniSrhTHC18T57MhbuZJ3EZgj7keF4SAMF3AGXD6fSHXrNEOOkaKkym8OKXIndlB6sLdxrgOLoOmqi1Kq231l96GaIAmJnu8Dy/PcC4CT1JkK6DmEvZyCCUR+PPnsfXtencL8ujPjw3Kvc8lPy8bwH6b4HSCaxtrd7FxXLmspH4hbVa6MX4MW29MsvsSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2/TRAj6/e2snljaPbYabTV/y2vQVqwla6l9clC2Bm1E=;
 b=vX6p8eWEOpeJorxeEBfJ34dsnnwy2PfNPwM95BlPbouXyqWqjiB8oQpD2951+sEWsmBoc+A0LzZAQ05VwpyiMQQPrhlKMri4nTUInO/armrrB1NDoCJqtXlBOIfMNA3aJM7ksybqax+Z0r//jFII7vVqrEes+LXouoKfcCUTmGc=
Received: from CY5PR15CA0195.namprd15.prod.outlook.com (2603:10b6:930:82::11)
 by PH8PR12MB7376.namprd12.prod.outlook.com (2603:10b6:510:214::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 23:15:13 +0000
Received: from CY7PEPF000000F7.namprd05.prod.outlook.com
 (2603:10b6:930:82:cafe::a1) by CY5PR15CA0195.outlook.office365.com
 (2603:10b6:930:82::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 23:15:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY7PEPF000000F7.mail.protection.outlook.com (10.167.247.155) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 23:15:12 +0000
Received: from speedway8455host.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 17:15:10 -0600
From: "Pratik R. Sampat" <prsampat@amd.com>
To: <x86@kernel.org>, <kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <haiyangz@microsoft.com>,
	<wei.liu@kernel.org>, <seanjc@google.com>, <pbonzini@redhat.com>,
	<thomas.lendacky@amd.com>, <kim.phillips@amd.com>, <nikunj@amd.com>,
	<michael.roth@amd.com>, <ashish.kalra@amd.com>, <prsampat@amd.com>
Subject: [Patch v7 1/3] KVM: SVM: Re-queue events that were never injected
Date: Mon, 14 Dec 2026 23:14:39 +0000
Message-ID: <6b62f55b5828b6b073b81e57cf56cfe752872639.1797289143.git.prsampat@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F7:EE_|PH8PR12MB7376:EE_
X-MS-Office365-Filtering-Correlation-Id: 492ef09f-dc6b-431d-be2c-08df5a381aa7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|7416014|56012099006|11063799006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261026121527099003|261022075727099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	n0NA0++TVo6/oaO0VSvRjVgdZKsE2WAaHjLPeB+KF7OZnIDWX2kSizQyZLLAasc5MrO4Yll4tpqQiNJ5K8Hxfxwllxct5x6dcK2tVrhokjxFWuWUmnQy9XXiIlNDNh1imJH6KE/7XUc8B9GCu4nYK/VPXlV2QwPU2DNTwcB2Ac+jwChlvYqbcVzFjLB6+ZxRzZyvmC4ZtZOuxkKW5CKGr8TtME6ahXJshBzZozhXCdlL8RQ6usIbqQP+ByC7fI1X42mgZpe8W1/YizaM1CvPi5JVpCdzoAUUCRLPdiR7GS7SHj37b4zbOQ5PxOmrwuzsUV06nbW6GEoFKvCc9bQDkyxqvbORjlHtRJ1nWo2X3dgFF6bVCKZuAUEgNnDDOAqEJIlY6cnV8ILxvDaqzie9BGffCYq3Sou3Loy/sZyXch2743FDSONOc24XOeYdILz26Vg6bGSjcWm97BsBc1kEn4+KEGHYki2Xth5QE+OJ5+kXwaGPTjF5cZXIzPvnKrzDm9vtii2KfKTXXym81OQb7aK0fn3caTChf69j0wkABiQW350EIJAnK6zUXREjDezlWdjauaCxYOI2dymllnNYItmJA8xpPSJUm3gpOVtkrdqgXrgCvoIO7gYeauiC9tm5tHWt+exhyJGtLDZtrbKPDngvyV1OdTyaVswBHzWd192Wa2tYEA+k0/Pm59yxbu9QboMpvCQmIlnU+vYR8HEZUg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(7416014)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3FFCPzpEJya7SP8mmEaXzvE1iETU8JT3Fhe1JsZAMEXmy1rLwNg5bi+37cKGA9+Ywej5kfrh3kQHoFT1P9HSaT2mlyZIhUG7brzO4Gz7mQMdudPpq9gxrar3JJoAj7rOAFBpLH2Y84oUXhzxBiFd8GwktndZ1ssg3trdsfdKiZshsSYI7S4GSXzwhh+XVpj1CA1bJrNKzESGGA+hZWj3/nI6MEVgWPU5M/fz0NuisgjYX9cL1anDNlpH1aC2AcXh7DM6HbDvVe4RG3YVbsGDEA9dpFQElaPtGbc9ehdg41MO8mlqGdgp/EU2cLXsGxqnH8eb77bYkXzPtnoEZFgdjydTasYYxSv6dYPMYMg5VaEcpuzSPjzKi4E73AGlcinRUFvyJ0WOHEj1uRlrop80dNU2Mx4aCWH4m7dxEL4F2yeyAOCI9pkh3n3ja1quefRa
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:15:12.0873
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 492ef09f-dc6b-431d-be2c-08df5a381aa7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7376

When injecting an event into the guest via the event_inj field, a
non-zero event_inj value on #VMEXIT means that the hardware was not able
to inject the event into the guest.  This used to only occur for the
VMEXIT_INVALID intercept code, which was a fatal error and resulted in
the guest being torn down.

SMT protection (SMTP) and Enhanced SMT Protection (ESMTP) invalidates
that assumption.  When enabled, VMRUN doesn't enter guest mode
immediately; it stalls at a synchronization point until every sibling
thread is either idle or has executed VMRUN for a legal sibling vCPU.
If a timeout / illegal sibling exit / interrupt arrives while VMRUN is
stalled, VMRUN can now terminate with the corresponding #VMEXIT
intercept code, without entering guest mode, and thus without injecting
the event.

For example, on a 2-way SMT core running vCPU0 on thread 0 and vCPU1 on
thread 1:
  Thread 0 (vCPU0)                         Thread 1 (vCPU1)
  ----------------                         ----------------
  Interrupt A injected to the guest             in host
  VMRUN                                           |
    |                                             |
    v                                             |
  Stall waiting for sibling                       |
    |                                             |
    |  host INTR arrives on thread 0              |
    |  while it waits                             |
    |                                             |
    v                                             |
  #VMEXIT                                         v
  Interrupt B injected to the guest              idle
  VMRUN

In this case injecting interrupt B clobbers the last event. Interrupt A
is never delivered and lost forever.

Therefore, in preparation for [E]SMTP support, accommodate for
potentially lost interrupts by detecting an undelivered injected event
and re-queuing it so as not to lose the event.

svm_cancel_injection() already recovers a staged event this way and
becomes redundant, so fold it in.

Reviewed-by: Tom Lendacky <thomas.lendacky@amd.com>
Signed-off-by: Pratik R. Sampat <prsampat@amd.com>
---
v6..v7:
* Reword the svm_complete_interrupts() comment: hardware clears EVENTINJ
  on #VMEXIT only if VMRUN entered the guest, rather than "when it
  injects an event" - Sashiko

v5..v6:
* Massage commit message to include SMT protection case
---
 arch/x86/kvm/svm/svm.c | 33 +++++++++++++++++++++++++++++----
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 47987f5ce095..2aa6bec6cf20 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -4482,6 +4482,7 @@ static void svm_complete_interrupts(struct kvm_vcpu *vcpu)
 	struct vcpu_svm *svm = to_svm(vcpu);
 	u8 vector;
 	int type;
+	struct vmcb_control_area *control = &svm->vmcb->control;
 	u32 exitintinfo = svm->vmcb->control.exit_int_info;
 	bool nmi_l1_to_l2 = svm->nmi_l1_to_l2;
 	bool soft_int_injected = svm->soft_int_injected;
@@ -4489,6 +4490,27 @@ static void svm_complete_interrupts(struct kvm_vcpu *vcpu)
 	svm->nmi_l1_to_l2 = false;
 	svm->soft_int_injected = false;
 
+	/*
+	 * Hardware clears EVENTINJ on #VMEXIT, but only if VMRUN entered the
+	 * guest.  A non-zero EVENTINJ here means VMRUN exited without entering
+	 * guest mode, so the event was never delivered.  Move it to
+	 * EXITINTINFO so that it's requeued instead of being dropped.
+	 *
+	 * This no longer implies a fatal VMEXIT_INVALID.  With SMT Protection
+	 * and Enhanced SMT Protection, VMRUN can end with an ordinary exit code
+	 * before entering guest mode.
+	 *
+	 * Clobbering EXITINTINFO is safe precisely because the vCPU never
+	 * entered guest mode.
+	 */
+	if (control->event_inj) {
+		control->exit_int_info = control->event_inj;
+		control->exit_int_info_err = control->event_inj_err;
+		control->event_inj = 0;
+
+		exitintinfo = control->exit_int_info;
+	}
+
 	/*
 	 * If we've made progress since setting awaiting_iret_completion, we've
 	 * executed an IRET and can allow NMI injection.
@@ -4552,11 +4574,14 @@ static void svm_complete_interrupts(struct kvm_vcpu *vcpu)
 static void svm_cancel_injection(struct kvm_vcpu *vcpu)
 {
 	struct vcpu_svm *svm = to_svm(vcpu);
-	struct vmcb_control_area *control = &svm->vmcb->control;
 
-	control->exit_int_info = control->event_inj;
-	control->exit_int_info_err = control->event_inj_err;
-	control->event_inj = 0;
+	/*
+	 * EXITINTINFO is stale as it holds the event from the previous #VMEXIT
+	 * (or from the last time the current VMCB was run).  Invalidate it so
+	 * that svm_complete_interrupts() requeues if and only if KVM staged an
+	 * event in EVENTINJ.
+	 */
+	svm->vmcb->control.exit_int_info = 0;
 	svm_complete_interrupts(vcpu);
 }
 
-- 
2.43.0

