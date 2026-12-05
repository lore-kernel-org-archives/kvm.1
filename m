Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796510123;
	b=ltV2GnGAyq1Fo2ZpMuN9jiNpzRofv76w+E/CgCORqI17uWmItzDGMEiklTRi0xvOkmsm
	 clhsthSY72dpVvKPwqT1/qZE1YclyXVKNb1eG2j7W55iMiKK6RNE+WbNqZceQeMH8nFGp
	 rd6L4Q310iCvQH6mTOq4bGfGyQDgxeCzqSwWBaGhLK3ZLpPdSEe0/NbwtgY6vOG010IbH
	 EkK/lWjowM7PMs5gs05ukTAlTeewetzNgSejIPl4ZTLY2vUiLLaF75p/r97h5rKle1xwu
	 bUeq6/08lldiponTZDEguTKcTJGd3m0BPcpI/kvSsk6BuyZG5aKkHrVbGsSinRFqP7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510123;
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
	bh=ydrMlikItDsOpDU4cpJmhHCsJHfRzy/yndb9zPT9do8=;
	b=WquQ6lSAi0tFK/x0NfevAfbyGcLjWDuZkZFhme+J8bHxADZDRrt1jwckBqZtsYNMeKZ8
	 +vvVo7n/IWtp6wHRc2Vv5k23ZdpEWNXDshNL4opek9iqqsmU1zMNpjk3BZ3XlXfjfFGuJ
	 mrgnyqR5smfrxu+PVo87C9E/6M7q/6ZlMv1CPbWfqLTRslysSOkXvXBXLOfN1RuNjW2Ib
	 jr2r6kY525Z+8gvdhLDYmoyRF511IPbPwErk/jdCD0WXO9Xnk/lZIiqA575NT+WvQecU8
	 qT0Og/Drb2MjugUfBgOjO4MPIhRDBPn0ujDf1lPCg3UeUzAbS6t45eNkcFGeIGQQgMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Oy72JJ4S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.53
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013053.outbound.protection.outlook.com [40.93.196.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74889606A31F;
	Sat,  5 Dec 2026 22:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74889606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Oy72JJ4S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DzzHj3o/VFt2Nj6KOzOcFGI8QRmDFPPmHmcTde8z5ona+SUjTjSIwarLixkuJQltSnGEinGn7wJyBp1M6+jUa55ySDln4gfICRak8kvNvmlBqQzvl6v/IJRbLoG/+mZV4ixIR5kx2FhClP22LEnMP2rSn6WGohZnF2bDI7R0XhtFYXE+Jb9dPUCzO3PuS1rPL+E2GNn4lJFdie2ThgIai/IoeXvnK/vo9t+d+Ziw4sQ2OaxL+slx4qk9A5KwbTXQ4X1lSS+yrHtljzPAKeGoZo9SEjU3y+i8/m2SG+c2utA6hFc/nUbtkascnCMDIUTS+P6CKokEe7xCmwDsSH3pUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ydrMlikItDsOpDU4cpJmhHCsJHfRzy/yndb9zPT9do8=;
 b=fmqfv8QI8jem1IiK+je5M7raDk55gxaH9o7nJKMBT9a4UV+F6cJb1R8M0MqHhp1aAPe/A3GKdAN8WP9PmshPJQz1IqSCGMmJmCWEmUWOKRPGlYtgk2BVyngzk7EqQKqMOno9OCzwOPxNdyaJ4EvSg6yxIOk+yDtE2tacyNfEwV6TNOjisM96VObXB35NRHlzac8y3ohwKCfpmBTp76iIFu8QjPinrCqgkf+ZZVf4UOQl/qBg6BUyqkVOqoNf7hFUWfUbMaxSD0AzX0yHwcPLosv6NZ8LCn60Xblos2jlvAmPopvNEWkjlb39mbq120Kq598S1U87CXitWLIxjOUyKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ydrMlikItDsOpDU4cpJmhHCsJHfRzy/yndb9zPT9do8=;
 b=Oy72JJ4ShtSANIw+wQuy2eAQFVmzlvHvJNgSf2Yqujwv7JFGiElJ+x7gvA/o6KV8G0kR4UxyrdYdRJiFXnt7d9ekD/+/ZYpbGK8nArDvn76rZsDAvdrokUbhTN9Q3Dp9GtLZSTPA4oXcDyNvEDDEJxdjcXnXOLTlP8mPvmQK21w=
Received: from BN0PR04CA0041.namprd04.prod.outlook.com (2603:10b6:408:e8::16)
 by PH8PR12MB6865.namprd12.prod.outlook.com (2603:10b6:510:1c8::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sat, 5 Dec
 2026 22:35:18 +0000
Received: from LV8PEPF0000005B.namprd02.prod.outlook.com
 (2603:10b6:408:e8:cafe::3) by BN0PR04CA0041.outlook.office365.com
 (2603:10b6:408:e8::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sat, 5
 Dec 2026 22:35:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 LV8PEPF0000005B.mail.protection.outlook.com (10.167.245.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sat, 5 Dec 2026 22:35:17 +0000
Received: from speedway8455host.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 5 Dec
 2026 16:35:17 -0600
From: "Pratik R. Sampat" <prsampat@amd.com>
To: <x86@kernel.org>, <kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <haiyangz@microsoft.com>,
	<wei.liu@kernel.org>, <seanjc@google.com>, <pbonzini@redhat.com>,
	<thomas.lendacky@amd.com>, <kim.phillips@amd.com>, <nikunj@amd.com>,
	<michael.roth@amd.com>, <ashish.kalra@amd.com>, <prsampat@amd.com>
Subject: [Patch v6 1/3] KVM: SVM: Re-queue events that were never injected
Date: Sat, 5 Dec 2026 22:34:58 +0000
Message-ID: <d9dbf6391daef316ece8230ce836b8b1f1c6ec03.1796503783.git.prsampat@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796503783.git.prsampat@amd.com>
References: <cover.1796503783.git.prsampat@amd.com>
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005B:EE_|PH8PR12MB6865:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c980f1e-6fde-470f-6bbd-08df532009d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|7416014|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261022105027099003|261021123027099003|261022075727099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qDyqmXhQ+RhLk7r0fsaBIXKkXHmqgH4mrcdXjSWFrqwipiwctfuJvGuI8O7iZbC0k+3BcpNnQs3sk5CIIG+nM0zkRncwHoJHfLAA9MZj03YSjEe/aJZuIxlCYdEVyyRjGxplbXRveiB24ixxcaTc4pLTbLcJ1P4GdgPu69iv8Wts/zSoEH+v6ri2t/VXy+PczxBSuEl7V1o1LjgWBHJt9RbhdVcj8mosW6/wmz8OWKipKjW/RD3iJZkgsfgCGwIQxOA+AdsNzalTiIRCauco00uKOt0fM+a+0HPnD9DMgopzjqNXnEOI35Gm6TmoTLzgkD+l8UigVk5dUd9UqPz8HabrYJ4oslAzvL9dJK2Lc0h/7n2a4oduqi2Ie3MVOGlBS3lO9YFqDWjGHlcRGuvqrhS8IJd8e491BkSvlVfjCgdSopv/wGBzXPEcYvQXmq2guZRnUWLMgXtam2j/4hhZQ1p58j57tc+Zx/Qb+KtATeO02eG+WJ7YBYt11KJIbEB2WKoSQMXElDr8tgS9RNk0GSbBm6hb49rkMTIkMZPJUT0dZPvFEcfw2fKzlcEnYFdDt+DbXHchsI58CJ2QbpqIT+Gh4XhlgL4CfqgjGAJTi+WXKzYG3GoWOIQFhKro1WXVzRdCKb61ti4NxnX27w2CrHTeHZ4d7+7k4D3g+9G3wI/jx5tCGhZT9Uhf+kgP/pUIaseI6Psmfi4MVJtOpF6COA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(7416014)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022105027099003)(261021123027099003)(261022075727099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MifzgkyT+x3v0jvvbTSmv65e/IGo6h3+/5fsTUiUZwTTi4vN/aRKSYV1vN6N+Mc250Sole4rSOKCMqmCkwjzlblJFgQKWXrKrlA+zim93e9UuhnuTCaDIxRLODF/Bx0kQ2QB/ETswW4G3jCLECgGiO+y2Mlla0HGDUFXEa5R2VmtwLU3rSQIalkivq3oO4oxpMKrN7sAq0T7mh7V3prW/YziKl9GMlLoUgDfM9c7LqEu+JsIRlpDevEI5lqX9OF2dTcIR2SHtSZawSABqlEahqNU+b1PVpEDiAn5GreRnxM/cCPEsbg49fzhzah4dfcvCfGbfcOxGjA9xGGIOCucMi/tLobccwwZhLtPYTceg7O3g6eECQ+UqTkOM+4825FKVvdYOFAivUOJyq3rfZ4irqvqWQMEzoCqlQzBgGdd6OPmEbccFMMBRezd9JdNDuNo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 22:35:17.8513
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c980f1e-6fde-470f-6bbd-08df532009d5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6865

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
v5..v6:
* Massage commit message to include SMT protection case
---
 arch/x86/kvm/svm/svm.c | 33 +++++++++++++++++++++++++++++----
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 47987f5ce095..8dbbc6beb74a 100644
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
+	 * Hardware clears EVENTINJ field when it injects an event.
+	 * A non-empty EVENTINJ on #VMEXIT means the vCPU never entered guest
+	 * mode, and thus that the event was never delivered.  Migrate the event
+	 * to EXITINTINFO so that it's requeued instead of being dropped.
+	 *
+	 * An undelivered event doesn't imply a fatal VMEXIT_INVALID. With
+	 * SMT Protection and Enhanced SMT Protection, VMRUN may exit with an
+	 * ordinary #VMEXIT without having injected that event into the guest.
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

