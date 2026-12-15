Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378164;
	b=JonputMYPYmMCLAhR7RWI8dTNd9gYILwllEecfa2zsgUkIkmp2NifXiJAPq/6FAJmZBu
	 wOKaQSSha1X5DJOZhNLcymw+drMxTIRtV38OPhTlN8D5RnU0WC+zQyn1eNmbz6dYDxEGP
	 9MosHwsu/+Iyq/9lNMf7b2VFIJvZnKZcG2HRwQUgpuQexVGp+dwfwQoklcJtdBx/VAfHL
	 zVwU/iLs1bfYJ+JijV1Ea8LRDHL2PAUwmFgCoQOz3u00I2qEKy7/2lPIYlZAsi92MOeTX
	 5SlnxypuVmsu8gwv07tbyAghm19DTu2kAJZ/YUAw6Wv0c5KGENoj+T4+GmcnTrTmsWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378164;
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
	bh=gFz5xZc1D8RaLAdATWQ/4Jk1FWUXbgTJY0ZhMshUnyU=;
	b=OR3B6qEWxyUKLvi8P+mZ9EtK7oKJTD6e5G9oFkGQSNpufsOmI+8Ki4pG0nqoLk6EjO/X
	 XQhvHZJH29ckTRhHPv6Pb7XXFC5wrcIln53kmkQmC9bEwrV59JMorpWu5MWUezBGRqBm9
	 DZR1iKe4NeUTrm74ctvqWujC0rS1q+K3jc0xo2Ggr6MWegktraIxt56Ca++eCmhKK14uP
	 eDn5TtMZ/t/4ZI+PGk/FO+5BJ1aS+qF0GzR+w2Fuhdf93SZKhOF/zT8UgNCzWjPqP27ll
	 ZiG8B04lq+qpMppMd4AoxIs0wwlaIdvwQBHjr3xM4aU1ynehmSLZnY0CnXxlfgaHcvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QAG09KZp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.12
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013012.outbound.protection.outlook.com [40.93.196.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795B2606A31F;
	Tue, 15 Dec 2026 23:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 795B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QAG09KZp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M+MYmTKWVV3odzgVItJaRvguKQ5VoeeweNSzY9BPbfRXPQeuCUtHr5ncAeBZmkRza+9nLnlGjDxbFPyIeF0J/T9sZT+jLoX2kiilpETnfaB3HhN++X5qW1QY3dXfYhq1CGzdsp73TOxlg/uhUX4/Md6I1KqlvvI9rZKtbFrzmZZz/vzl0oiohbRMlVvhzjQifkiebsFdrDADHRzLBtWiBXS7bYEsLqB4qDF1XQ2gFBUVe2FXIFsWZH96bfSGjnl2syxVvfIl0tu9JMg8phPYILoPs4Bw06VNB3rVD59uMHK0Q/m2O2tk+Pibv84T/lnGK8cOqI52LGed1rlxX1orSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gFz5xZc1D8RaLAdATWQ/4Jk1FWUXbgTJY0ZhMshUnyU=;
 b=WpXp4pqQIg+uH+INtmWtuen2DSuwu5oZH1NfK6HB8dXSKu8hhf3+NDzYPC+p3xhV7/n/8PIHgyR8ZlQuk0ENMg4lq+yoBc1OhkhAN8t4kIX7AA+k3m/55llzO1ye9j1pn5blSDEV9AhiFDa+V9ikM8igCerVCkdTqyeC5UVnJVqwDgsYYNmrZFRtocUGEElCaoSdpHsAwDnVuJpI3xJ25I1OCuMHmD9aFDpg+V1G9J2trFtbUtN442prrMvE4Bb9IWlYQ9iQvgeA3kRCuzVnW2fypAt9MMuAZq7HgQG0824CY+R+DaZM2SFxQe7vqvTEDW9mekFAwrT44UGlnMf1hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gFz5xZc1D8RaLAdATWQ/4Jk1FWUXbgTJY0ZhMshUnyU=;
 b=QAG09KZpX6ikz/+d/0o1npPnl8ja0jP9CWGMVWnc/Qsjky6QCpXwv9vJmth1OR0BTvUHqFv0A1Mb0uDdrcqlGVcHKtz8vcvmbpWvrjuV6c4WBh1uww0ekXul42c+e8EJoeDGpM9AKHY+2w0ch33nqapN49+VR1fuheslJn7PURE=
Received: from CH5P222CA0023.NAMP222.PROD.OUTLOOK.COM (2603:10b6:610:1ee::11)
 by CH2PR12MB4229.namprd12.prod.outlook.com (2603:10b6:610:a5::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 23:42:39 +0000
Received: from CH2PEPF000166C7.namprd04.prod.outlook.com
 (2603:10b6:610:1ee:cafe::61) by CH5P222CA0023.outlook.office365.com
 (2603:10b6:610:1ee::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 23:42:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF000166C7.mail.protection.outlook.com (10.167.244.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 23:42:39 +0000
Received: from dryer.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 17:42:37 -0600
From: Kim Phillips <kim.phillips@amd.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini
	<pbonzini@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, "Nikunj A
 Dadhania" <nikunj@amd.com>, Tom Lendacky <thomas.lendacky@amd.com>, "Michael
 Roth" <michael.roth@amd.com>, Borislav Petkov <borislav.petkov@amd.com>,
	Borislav Petkov <bp@alien8.de>, Naveen Rao <naveen.rao@amd.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, <tglx@kernel.org>, <mingo@redhat.com>,
	<ardb@kernel.org>, <hpa@zytor.com>
CC: <linux-kernel@vger.kernel.org>, <x86@kernel.org>, <kvm@vger.kernel.org>,
	Kim Phillips <kim.phillips@amd.com>, Nathan Fontenot
	<nathan.fontenot@amd.com>
Subject: [PATCH v3 2/3] x86/sev: Report distinct termination reasons in do_vc_no_ghcb()
Date: Tue, 15 Dec 2026 17:42:06 -0600
Message-ID: <20261215234207.841214-3-kim.phillips@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215234207.841214-1-kim.phillips@amd.com>
References: <20261215234207.841214-1-kim.phillips@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C7:EE_|CH2PR12MB4229:EE_
X-MS-Office365-Filtering-Correlation-Id: de9460fb-3ad4-42fb-7798-08df5b051ab8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|376014|7416014|23010399003|1800799024|5023799004|11063799006|56012099006|6133799003|3023799007|921020|18002099003|22082099003|261102123227099003|261026140227099003|261028144727099003|261009223027099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1hMeN/YmfhcSwVc0hOj3lYnMXwpq9oDCwbuD8Rmg/6Xm9cfZOsEQsOD+7d1KhGgNuuVyh1jFdwENyFLz/UxCBxDBNz8ZlQ87O5mGisloi3lUEfwfYR5+IlZwjZGM294pTsNOxUz9FrTQqxc6LfdgRMFzP+604fi0n0Nl0QBlc+ZRZ0Sf4ZlSGZZj84JrYMNa4P6S0e8ivQ1mmrX8kV9UhdWlXZl+GcynaTocietrTXE4IlH14zJWFPTpUgy601/sgfqRlDdJ5UnUze9X5bH/qMb0kEXYSEvDzmmXWaQpEMTPzzOc1u5z8w7lWFslOV5SQva4UyoA2x3ppPXXlXqehBDFNCebCZhTIArL5Bf4N2Q/Zmd+CBaFVHCE0FN5FRk2OSKNj5Vv6a6Q9Fp9TF49ZKUY0wJxdRMmAp62QFgO6hR8QJgTzkd5m7pfR3Fq1eEb/xtlI0h4d2AumSjWeKwq10GHTH3RZvFA3h+0JvJ+uwdmuFz1YBO5qJAu6iKIYEkBRTis2RNhoToYI4SgkizWEzgb1xUyP1Ee9P3y7vJvU8tFJp7WYRXtp2+uxu4XxvOKt90+yTLvAZ/wu88Ah7PCkQw1y4lbA7rfBiq+uFRWTU5c5rwgavkpr5vTiIC7spcLzGE04xZKwa8u6YPcuSgPBLfqNr58pXjZttgIMOSMIREgsIBGr5OowR/SEdEKktQ8ZRgQ2P9CpoSwlgGB6g5QeVeq2c4Ufe/YbdmbJfL52KTbni7EaxMrS6vOnRffjxUw
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(376014)(7416014)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(6133799003)(3023799007)(921020)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261028144727099003)(261009223027099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MUdNBr+OgKgKIg3nzBbMtB4EhvSTd+08ma5t4JXrnbE9wm/4/CDj6HtVs5mxslpyEEZkwCW+N9q/1dXlmTcVvaxFKmA+Glhbdtlr6K/bhwedQ+bcYiDEeF0cl1FsPT1xW5JOHCfUIXap8Cr8hettFoyVmhPseyukyBt4r1fEFzAT4hUIKxfXdla2MBuxHUGMmEuYVM1qj3sKB/m19Hnn8QQ9i07EKDPSNd/N7cfCk65Psv1r8LkiwIUCIymPasURwR1V9+Iu85ISbyTTA3y2MS8zd93dugrCEvNKGuOjkBvXnKjExce13lYLOyWRv6QGSjMKZDKG7V0OBwBhk2RCsPTJLqnamqzjRM03KObYgj10Rb98yrRvNrxk4e0ME8FMXad0OJOZCMrrg/TGm/cjJmz7FjUaxDvsJlyGWGvFm2bznWS1w3jvwrih79Hz221W
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:42:39.0605
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: de9460fb-3ad4-42fb-7798-08df5b051ab8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166C7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4229

do_vc_no_ghcb() funnels every failure through a single label, so a guest
that dies in the MSR-protocol #VC handler reports GHCB_TERM_VC_FAIL
whether the CPUID table lookup failed, the hypervisor fallback failed, or
the hypervisor lied about SEV being active. CPUID is by far the most
common early-boot #VC source, so it is worth separating out from the
generic #VC failure class.

Use the existing GHCB_TERM_CPUID for the CPUID-handling failures (the
snp_cpuid() error and the two SEV sanity checks on the returned values)
and GHCB_TERM_CPUID_HV for a failed hypervisor fallback. The two checks
that reject the #VC before any CPUID work is attempted - a non-CPUID
exit-code and a non-CPUID faulting instruction - keep reporting
GHCB_TERM_VC_FAIL. No new reason codes are needed.

startup32_vc_handler(), the 32-bit boot path's equivalent of
do_vc_no_ghcb(), has the same single-label structure and gets the same
treatment: a failed sev_es_req_cpuid() - the MSR-protocol CPUID request
to the hypervisor - reports GHCB_TERM_CPUID_HV, the two SEV sanity checks
report GHCB_TERM_CPUID, and the non-CPUID exit-code check keeps
GHCB_TERM_VC_FAIL.

Signed-off-by: Kim Phillips <kim.phillips@amd.com>
---
 arch/x86/boot/compressed/mem_encrypt.S | 22 ++++++++++++++++------
 arch/x86/boot/startup/sev-shared.c     | 13 ++++++++++---
 2 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/arch/x86/boot/compressed/mem_encrypt.S b/arch/x86/boot/compressed/mem_encrypt.S
index 961d6e3bdebb..193ad4dd3a1b 100644
--- a/arch/x86/boot/compressed/mem_encrypt.S
+++ b/arch/x86/boot/compressed/mem_encrypt.S
@@ -107,28 +107,28 @@ SYM_CODE_START_LOCAL(startup32_vc_handler)
 	movl	%ebx, %edx		# CPUID fn
 	call	sev_es_req_cpuid	# Call helper
 	testl	%eax, %eax		# Check return code
-	jnz	.Lfail
+	jnz	.Lfail_cpuid_hv
 	movl	%edx, 12(%esp)		# Store result
 
 	movl	$1, %eax		# Request CPUID[fn].EBX
 	movl	%ebx, %edx		# CPUID fn
 	call	sev_es_req_cpuid	# Call helper
 	testl	%eax, %eax		# Check return code
-	jnz	.Lfail
+	jnz	.Lfail_cpuid_hv
 	movl	%edx, 8(%esp)		# Store result
 
 	movl	$2, %eax		# Request CPUID[fn].ECX
 	movl	%ebx, %edx		# CPUID fn
 	call	sev_es_req_cpuid	# Call helper
 	testl	%eax, %eax		# Check return code
-	jnz	.Lfail
+	jnz	.Lfail_cpuid_hv
 	movl	%edx, 4(%esp)		# Store result
 
 	movl	$3, %eax		# Request CPUID[fn].EDX
 	movl	%ebx, %edx		# CPUID fn
 	call	sev_es_req_cpuid	# Call helper
 	testl	%eax, %eax		# Check return code
-	jnz	.Lfail
+	jnz	.Lfail_cpuid_hv
 	movl	%edx, 0(%esp)		# Store result
 
 	/*
@@ -140,7 +140,7 @@ SYM_CODE_START_LOCAL(startup32_vc_handler)
 	cmpl    $0x80000000, %ebx
 	jne     .Lcheck_sev
 	cmpl    $0x8000001f, 12(%esp)
-	jb      .Lfail
+	jb      .Lfail_cpuid
 	jmp     .Ldone
 
 .Lcheck_sev:
@@ -148,7 +148,7 @@ SYM_CODE_START_LOCAL(startup32_vc_handler)
 	cmpl    $0x8000001f, %ebx
 	jne     .Ldone
 	btl     $1, 12(%esp)
-	jnc     .Lfail
+	jnc     .Lfail_cpuid
 
 .Ldone:
 	popl	%edx
@@ -170,6 +170,16 @@ SYM_CODE_START_LOCAL(startup32_vc_handler)
 	 * asm/sev-common.h is not assembly-safe.
 	 */
 	movl    $0xe1100, %eax
+	jmp     .Lterminate
+
+.Lfail_cpuid:
+	/* As above, but with GHCB_TERM_CPUID as the reason code */
+	movl    $0x41100, %eax
+	jmp     .Lterminate
+
+.Lfail_cpuid_hv:
+	/* As above, but with GHCB_TERM_CPUID_HV as the reason code */
+	movl    $0x51100, %eax
 
 .Lterminate:
 	/* Send terminate request to Hypervisor */
diff --git a/arch/x86/boot/startup/sev-shared.c b/arch/x86/boot/startup/sev-shared.c
index 1e4fef117171..1f3ab295e4cd 100644
--- a/arch/x86/boot/startup/sev-shared.c
+++ b/arch/x86/boot/startup/sev-shared.c
@@ -441,6 +441,7 @@ int snp_cpuid(void (*cpuid_fn)(void *ctx, struct cpuid_leaf *leaf),
  */
 void do_vc_no_ghcb(struct pt_regs *regs, unsigned long exit_code)
 {
+	unsigned int reason = GHCB_TERM_VC_FAIL;
 	unsigned int subfn = lower_bits(regs->cx, 32);
 	unsigned int fn = lower_bits(regs->ax, 32);
 	u16 opcode = *(unsigned short *)regs->ip;
@@ -469,15 +470,19 @@ void do_vc_no_ghcb(struct pt_regs *regs, unsigned long exit_code)
 	if (!ret)
 		goto cpuid_done;
 
-	if (ret != -EOPNOTSUPP)
+	if (ret != -EOPNOTSUPP) {
+		reason = GHCB_TERM_CPUID;
 		goto fail;
+	}
 
 	/*
 	 * This is reached by a SEV-ES guest and needs to invoke the HV for
 	 * the CPUID data.
 	 */
-	if (__sev_cpuid_hv_msr(&leaf))
+	if (__sev_cpuid_hv_msr(&leaf)) {
+		reason = GHCB_TERM_CPUID_HV;
 		goto fail;
+	}
 
 cpuid_done:
 	regs->ax = leaf.eax;
@@ -500,6 +505,8 @@ void do_vc_no_ghcb(struct pt_regs *regs, unsigned long exit_code)
 	 * can't be checked here.
 	 */
 
+	reason = GHCB_TERM_CPUID;
+
 	if (fn == 0x80000000 && (regs->ax < 0x8000001f))
 		/* SEV leaf check */
 		goto fail;
@@ -514,7 +521,7 @@ void do_vc_no_ghcb(struct pt_regs *regs, unsigned long exit_code)
 
 fail:
 	/* Terminate the guest */
-	sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_VC_FAIL);
+	sev_es_terminate(SEV_TERM_SET_LINUX, reason);
 }
 
 struct cc_setup_data {
-- 
2.43.0

