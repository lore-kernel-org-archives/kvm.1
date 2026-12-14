Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797290184;
	b=l9IkrlllVngxfo8Ed32aIfbNOwiR3j29R0B52162o5y5eLe1SHeg5W0KQ3MaSgIYyoEH
	 i7jea+zzHPDCrAK4N+JIhAYbvqUFZkfYX3Ulsvidrx2Ur0qRO+hu8YBaV/SGmhTKErkKX
	 UdfoInaFFKBac78ZE9eKx93kF7b7NiC10fka3989sjaVByWkDy0x4Mok6erNI4RmYd/L0
	 YPqTqwvcaHqJFq1Zbgt6/uqhyflW0m7lMXHWRNmx5d0Tn6ZyHy4apbgLinmQldpmzi+6r
	 8vGw0xMsfDJE0HqvtNNFQLd/SGMEwl2hq2l5C8IZO5Fs30l/yX8W5n+6sQQI7ikZX4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290184;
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
	bh=mNgGCocgEj3tlZ1Aw5ljlj9SEqox2yegOsIb2xOYziA=;
	b=KBXSDxYL5nkg+bGn/T3U0lH4LtCWhg4nKLI61vR6A7JgMVL7/vFnaUtNy4W8vXykq0sp
	 XfweaIDkPZ0rMUIiqT+dhODXHS8cgyyj6c3QQIR7ze8zmmAUyxhhggomE/JdB0cVma6Ac
	 82Y4u12nzRLpseVXYoopaWK6NN//OZrpKaouRR5PNUDpQQHe1z1O4Dmt/szXWTHL/f58v
	 jf85rXmemxcPjDIW59//kKweELZ0cTAAtRcqX9jsT+9oo9onlMFE4VLpU6NXYP0LXN0wz
	 mSa2rdVxlloAjmxQ+U92A//Wzqx6n38RovuARBvAARv30VLX4ujXsJYrT5oWQW1i5WA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pp2jy9Ql;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.40
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010040.outbound.protection.outlook.com [52.101.61.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17A7606A31D;
	Mon, 14 Dec 2026 23:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B17A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pp2jy9Ql
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ihjhshjwrGOaWHpYn+QNQ6RcXH81udMNY34eVLcYLBCHI8M5DxFtZOfYwg7QGvX9JRS0Qa+/5TfHK/cEsmrnAHxyBMdFy9xhYUuwDIh6ftR//PpN6FCpcx1lGANeGp/qNKprR5rXDZEXiNdZ3En0cs5KJTJzKkNx1ZenXmEFX1oPgYSicVZsyhmJb5zOi+YRF1lXePJ/NNesm6wg39W0GlMULz4Z5+0k/AUSJvHXQGV7hcMUr8pJEjmf12yGVcGAeEseADo1WVjzem+59Uy75+KAJFbNNhJeg8BhPore62pag01L6Yto5a466I3ZSj2LfZB++TfDfeuVgu32Qw3Qjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mNgGCocgEj3tlZ1Aw5ljlj9SEqox2yegOsIb2xOYziA=;
 b=ogmWIFNw2rXDet1A8jazFqxgKgHLgVwijD4kRbz4oQtAaEqJtkYKyzbGaGbEGCm3HC8qrbrYQwGNkl/cBeEucJzi/Ek+6M1hZ2VPXN2oCPWegmm35Gsjey+yeepD4jelWQz9H7vBFihNA3IYuQOUuNQMRX0f0XQS4d7JzfCUM9SIsjxKYSHng8i9TBJ42FtSePU+pTvfoKrWkIFzVX6N2WPNWNmCp/9DXxtJdSeL3m9O189Vs1FDEP5JUPC5JunajZfEs78spSEW/dQGlGE4J2rFlYxmKIoWGhBCehaEvimvqcfKNRM5uD+amz50rLvU/X5t9ec/yb0HR2Jcj4yfFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mNgGCocgEj3tlZ1Aw5ljlj9SEqox2yegOsIb2xOYziA=;
 b=pp2jy9QlgberzfBO9D/ebi24tY8G1ZYgoLxstpz+HLZf7mvN/8lZjuUGlhHKpmL0WMTaXxbn/3TPHg5mglDGtnjWq5Jfgv3VZf+ccoRPSdjsgzMXvfCxHbccqu5GD3ssg77151XGOFDwwPw1DxbZGxcPZuHd0rlsF75wLGW5JdU=
Received: from CYZPR10CA0006.namprd10.prod.outlook.com (2603:10b6:930:8a::12)
 by MN0PR12MB6245.namprd12.prod.outlook.com (2603:10b6:208:3c3::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 23:16:08 +0000
Received: from CY7PEPF000000F1.namprd05.prod.outlook.com
 (2603:10b6:930:8a:cafe::8e) by CYZPR10CA0006.outlook.office365.com
 (2603:10b6:930:8a::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 23:16:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY7PEPF000000F1.mail.protection.outlook.com (10.167.247.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 23:16:03 +0000
Received: from speedway8455host.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 17:16:02 -0600
From: "Pratik R. Sampat" <prsampat@amd.com>
To: <x86@kernel.org>, <kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <haiyangz@microsoft.com>,
	<wei.liu@kernel.org>, <seanjc@google.com>, <pbonzini@redhat.com>,
	<thomas.lendacky@amd.com>, <kim.phillips@amd.com>, <nikunj@amd.com>,
	<michael.roth@amd.com>, <ashish.kalra@amd.com>, <prsampat@amd.com>
Subject: [Patch v7 3/3] KVM: SVM: Add host support for Enhanced SMT Protection
Date: Mon, 14 Dec 2026 23:14:41 +0000
Message-ID: <c5c38223f4c284463b12fdb431fc2d921f7d4ebd.1797289143.git.prsampat@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F1:EE_|MN0PR12MB6245:EE_
X-MS-Office365-Filtering-Correlation-Id: e667a85f-629e-4e6d-2243-08df5a383904
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|1800799024|7416014|376014|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261022075727099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261022105027099003|261021123027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	agPghL8dIFzT30nkCa9+BRn5T3FGGFNvYIuWtuqScjtZgMTilcl+1k5JoA+6YSrtsq5t6w75Lk4BthKUzmB1++jPpXmj7ZO6g7QdhBz74Ff+xoCrfMChgOujIRgX18YC0BlOfLpgvqj4A4OzvGfXIy0KL88HxjcerXAaut/ieoMD20qNLLL07cuWftPEpmI4VqhZRu5okV1UcHpkzh8s0kJWeOG6o8x3mDX/hk8nmIr8n2832Zlf8Fiq+k3LgjxfGd8w+B63glDkmpUZoNSzlTmjsRTRzqjxnFZLKfKd4bc/6cpvG7eurqCBw+IM5hJ4mqo8Ag2JetLsrrMNxK/O0Cp4yAI+56R8tZwQfjbHUG1Fe3/caky+5hN6aKI+fmLa2b1TiNcx9q2miwtSWoyJf+obE0v50BP5yHpA0mfjmIwL1InFjfnvaFrWP7DJ1lXflbDdXmZpjtCq3NqlOXGvJ8elBuPEdFtjUBQBQ6BKXjGHjorMoe7IHDOshYFBIzd3LbGJCEeWkaARf1ZcENozip6tMXWfPxn1O/oMk9X+PovzHipiUpEesFfdKELSldH85FVnqZsZ6KFQPGkqnk6Wt0IHpOE+IkkoCqtEqfFm+b7//ItMDSNvYRPpuHYpY1ahbPS3I+cC10yDjlO6EYIyRUQicjZ0Vd6iWdBx67N6BBFJA4Uj2LLISLhu+MfuaQRuFJX/+cvpbV5Ou8VR9nKOOg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(7416014)(376014)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261021123027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	w4E45EnMWD1I7woAByNkyxpBgOg0IxgdUeKeAMOWGEuf6f7tnvlRrie40e7j8Sdr9Phjz+esuLXa5hystwCapZh08JD9wwcpYP9BOfivZ/bpJfQ+FYVOd1ER0Id87gyuZpqHXYB+P940uftCh5METEV1elp55ySQ0uZSpycIf0N718EVCoVTPWJrqMNvKPa/IQWihMURGFUffFrU/ILw2EcZyO9n379gCowbht6kHLi+eMIK8TI7zRMGbjK5x5kySQzh9rhfxS0XmUTe9I2doMPs0FrFWcyF8PsUlolSw9a5oQWGCkvdRS1tedsrX2lNR7mwavYuac/p3eMBh4IHzwXsrQx9Mi2fdG055eFmx/lpqnfGLL2KnWcQlRrY6ZwYc0RQe6QVTBBWP+5OntmryYc6xZSq1ZH94EAfBnKd34tYNK5wFuNLlhxI9rxb6uI7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:16:03.0252
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e667a85f-629e-4e6d-2243-08df5a383904
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F1.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6245

Enhanced SMT Protection (ESMTP) protects an SEV-SNP guest for ZEN 5+
systems from SMT side channels by requiring that, while a vCPU is in
guest mode, its SMT sibling thread is either idle in host mode or
executing a vCPU the guest has declared to be a legal sibling. A legal
sibling is another ESMTP vCPU of the same guest that carries the same
VCPU_SIBLING_MASK and agrees on VCPU_ID outside that mask.

Hardware enforces this at VMRUN, which no longer enters guest mode right
away but stalls until the condition holds. Three new exits report that it
could not be met, all of them non-fatal:

ESMTP_ILLSIB: a sibling thread is running a vCPU that is not a legal
sibling of this one.

ESMTP_TIMEOUT: the stall exceeded the timeout programmed in the VMCB. The
timer bounds how long VMRUN waits for the core to settle. A module
parameter exposes an interface to program this timer.

ESMTP_RETRY: If DBREQ is detected, VMRUN exits. ESMTP_RETRY indicates an
internal event and the hypervisor should execute a VMRUN.

ESMTP synchronizes exits as well: when one thread leaves guest mode,
hardware kicks any sibling that is still running guest code by writing
the IDLE_WAKEUP_ICR MSR value to the APIC ICR. Program IDLE_WAKEUP_ICR
when ESMTP is supported, as is already done for SMT Protection.

ESMTP and SMT Protection are mutually exclusive, and VMRUN fails with
VMEXIT_INVALID if both are set, so reject KVM_SEV_INIT2 requests that
ask for both.

Refer to the AMD64 APM Vol 2, section "AMD64 Enhanced SMT Protection".

Signed-off-by: Pratik R. Sampat <prsampat@amd.com>
---
v6..v7:
* Only advertise ESMTP when the host APIC is in x2APIC mode - Sashiko
* Extend svm_is_smt_prot_exit() with the ESMTP exits, which also
  preserves pending TLB/VMCB state across ESMTP retries - Sashiko
* Use READ_ONCE() for the writable esmtp_timeout_ns - Sashiko
* Dropped Tom's Reviewed-by and Boris' Acked-by due to the above changes.

v5..v6:
* Move IDLE_WAKEUP_ICR programming to patch 2 since SMT protection also
  depends on it
---
 .../admin-guide/kernel-parameters.txt         | 19 ++++++++++
 arch/x86/include/asm/cpufeatures.h            |  1 +
 arch/x86/include/asm/svm.h                    |  4 +-
 arch/x86/include/uapi/asm/svm.h               |  9 ++++-
 arch/x86/kernel/cpu/scattered.c               |  1 +
 arch/x86/kvm/svm/sev.c                        | 38 ++++++++++++++++---
 arch/x86/kvm/svm/svm.c                        |  6 +--
 arch/x86/kvm/svm/svm.h                        |  5 ++-
 8 files changed, 72 insertions(+), 11 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 18d29eab229e..397c521bfee4 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3268,6 +3268,25 @@ Kernel parameters
 			max_snp_asid == min_sev_asid-1, will effectively make
 			SEV-ES unusable.
 
+	kvm-amd.esmtp_timeout_ns=
+			[KVM,AMD] Enhanced SMT Protection (ESMTP) VMRUN
+			timeout, in nanoseconds, for SEV-SNP guests that enable
+			ESMTP.  When an ESMTP vCPU executes VMRUN, hardware
+			waits for every sibling thread to either be idle or
+			run a legal sibling vCPU of the same guest before
+			entering guest mode.  If the wait exceeds this timeout,
+			VMRUN exits with VMEXIT_ESMTP_TIMEOUT and KVM retries
+			the VMRUN.
+
+			The value is converted to TSC cycles and programmed
+			into the VMCB when a vCPU is initialized, so changing
+			it at runtime only affects vCPUs that are created or
+			reset afterwards.
+
+			Default is 0, which disables the timeout, i.e. VMRUN
+			waits until the sibling condition is met or a physical
+			interrupt arrives.
+
 	kvm-arm.mode=
 			[KVM,ARM,EARLY] Select one of KVM/arm64's modes of
 			operation.
diff --git a/arch/x86/include/asm/cpufeatures.h b/arch/x86/include/asm/cpufeatures.h
index 4840e90ba3c4..359bbcf3b61e 100644
--- a/arch/x86/include/asm/cpufeatures.h
+++ b/arch/x86/include/asm/cpufeatures.h
@@ -537,6 +537,7 @@
 						      * and purposes if CLEAR_CPU_BUF_VM is set).
 						      */
 #define X86_FEATURE_X2AVIC_EXT		(21*32+20) /* AMD SVM x2AVIC support for 4k vCPUs */
+#define X86_FEATURE_AMD_ESMTP		(21*32+21) /* AMD Enhanced SMT Protection */
 
 /*
  * BUG word(s)
diff --git a/arch/x86/include/asm/svm.h b/arch/x86/include/asm/svm.h
index a2331f5e533c..84122c7e7c50 100644
--- a/arch/x86/include/asm/svm.h
+++ b/arch/x86/include/asm/svm.h
@@ -165,7 +165,8 @@ struct __attribute__ ((__packed__)) vmcb_control_area {
 	u8 reserved_9[22];
 	u64 allowed_sev_features;	/* Offset 0x138 */
 	u64 guest_sev_features;		/* Offset 0x140 */
-	u8 reserved_10[128];
+	u64 esmtp_timeout;		/* Offset 0x148 */
+	u8 reserved_10[120];
 	u64 pml_addr;			/* Offset 0x1c8 */
 	u16 pml_index;			/* Offset 0x1d0 */
 	u8 reserved_11[526];
@@ -315,6 +316,7 @@ static_assert((X2AVIC_4K_MAX_PHYSICAL_ID & AVIC_PHYSICAL_MAX_INDEX_MASK) == X2AV
 #define SVM_SEV_FEAT_DEBUG_SWAP				BIT(5)
 #define SVM_SEV_FEAT_SECURE_TSC				BIT(9)
 #define SVM_SEV_FEAT_SMTP				BIT(15)
+#define SVM_SEV_FEAT_ESMTP				BIT(17)
 
 #define VMCB_ALLOWED_SEV_FEATURES_VALID			BIT_ULL(63)
 
diff --git a/arch/x86/include/uapi/asm/svm.h b/arch/x86/include/uapi/asm/svm.h
index f9f972177b08..66faf87fb5c2 100644
--- a/arch/x86/include/uapi/asm/svm.h
+++ b/arch/x86/include/uapi/asm/svm.h
@@ -137,6 +137,10 @@
 
 #define SVM_EXIT_ERR           -1ull
 #define SVM_EXIT_IDLE_REQUIRED -3ull	/* SMT Protection: sibling not idle */
+/* Enhanced SMT Protection VM exits taken during VMRUN sibling sync */
+#define SVM_EXIT_ESMTP_ILLSIB  -5ull	/* Illegal ESMTP sibling */
+#define SVM_EXIT_ESMTP_TIMEOUT -6ull	/* ESMTP_TIMEOUT expired */
+#define SVM_EXIT_ESMTP_RETRY   -7ull	/* Internal event; retry VMRUN */
 
 #define SVM_EXIT_REASONS \
 	{ SVM_EXIT_READ_CR0,    "read_cr0" }, \
@@ -250,7 +254,10 @@
 	{ SVM_VMGEXIT_AP_CREATION,	"vmgexit_ap_creation" }, \
 	{ SVM_VMGEXIT_HV_FEATURES,	"vmgexit_hypervisor_feature" }, \
 	{ SVM_EXIT_ERR,         "invalid_guest_state" }, \
-	{ SVM_EXIT_IDLE_REQUIRED,	"idle_required" }
+	{ SVM_EXIT_IDLE_REQUIRED,	"idle_required" }, \
+	{ SVM_EXIT_ESMTP_ILLSIB,	"esmtp_illsib" }, \
+	{ SVM_EXIT_ESMTP_TIMEOUT,	"esmtp_timeout" }, \
+	{ SVM_EXIT_ESMTP_RETRY,		"esmtp_retry" }
 
 
 #endif /* _UAPI__SVM_H */
diff --git a/arch/x86/kernel/cpu/scattered.c b/arch/x86/kernel/cpu/scattered.c
index c990245d29d6..6d0cf3bee31b 100644
--- a/arch/x86/kernel/cpu/scattered.c
+++ b/arch/x86/kernel/cpu/scattered.c
@@ -71,6 +71,7 @@ static const struct cpuid_bit cpuid_bits[] = {
 	{ X86_FEATURE_AMD_LBR_V2,		CPUID_EAX,  1, 0x80000022, 0 },
 	{ X86_FEATURE_AMD_LBR_PMC_FREEZE,	CPUID_EAX,  2, 0x80000022, 0 },
 	{ X86_FEATURE_RMPOPT,			CPUID_EDX,  0, 0x80000025, 0 },
+	{ X86_FEATURE_AMD_ESMTP,		CPUID_EDX,  1, 0x80000025, 0 },
 	{ X86_FEATURE_AMD_HTR_CORES,		CPUID_EAX, 30, 0x80000026, 0 },
 	{ 0, 0, 0, 0, 0 }
 };
diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index 3c48cc15961b..0905f006397a 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -67,6 +67,11 @@ module_param_named(sev_snp, sev_snp_enabled, bool, 0444);
 static unsigned int __ro_after_init nr_ciphertext_hiding_asids;
 module_param_named(ciphertext_hiding_asids, nr_ciphertext_hiding_asids, uint, 0444);
 
+static unsigned int esmtp_timeout_ns;
+module_param(esmtp_timeout_ns, uint, 0644);
+MODULE_PARM_DESC(esmtp_timeout_ns,
+		 "ESMTP VMRUN sibling-wait timeout in nanoseconds (default: 0, timer disabled)");
+
 #define AP_RESET_HOLD_NONE		0
 #define AP_RESET_HOLD_NAE_EVENT		1
 #define AP_RESET_HOLD_MSR_PROTO		2
@@ -520,11 +525,17 @@ static int __sev_guest_init(struct kvm *kvm, struct kvm_sev_cmd *argp,
 		return -EINVAL;
 
 	if (!snp_active)
-		valid_vmsa_features &= ~(SVM_SEV_FEAT_SECURE_TSC | SVM_SEV_FEAT_SMTP);
+		valid_vmsa_features &= ~(SVM_SEV_FEAT_SECURE_TSC |
+					 SVM_SEV_FEAT_ESMTP | SVM_SEV_FEAT_SMTP);
 
 	if (data->vmsa_features & ~valid_vmsa_features)
 		return -EINVAL;
 
+	/* VMRUN fails with VMEXIT_INVALID if both are set. */
+	if ((data->vmsa_features & SVM_SEV_FEAT_SMTP) &&
+	    (data->vmsa_features & SVM_SEV_FEAT_ESMTP))
+		return -EINVAL;
+
 	if (data->ghcb_version > GHCB_VERSION_MAX || (!es_active && data->ghcb_version))
 		return -EINVAL;
 
@@ -1035,6 +1046,15 @@ static int sev_es_sync_vmsa(struct vcpu_svm *svm)
 
 	save->sev_features = sev->vmsa_features;
 
+	if (sev->vmsa_features & SVM_SEV_FEAT_ESMTP) {
+		save->vcpu_id = vcpu->vcpu_id;
+		/*
+		 * All vCPUs of a guest are put into one group and can be run
+		 * co-resident on the sibling thread of the same core.
+		 */
+		save->vcpu_sibling_mask = U32_MAX;
+	}
+
 	/*
 	 * Skip FPU and AVX setup with KVM_SEV_ES_INIT to avoid
 	 * breaking older measurements.
@@ -3285,13 +3305,16 @@ void __init sev_hardware_setup(void)
 		sev_supported_vmsa_features |= SVM_SEV_FEAT_SECURE_TSC;
 
 	/*
-	 * Hardware delivers the SMT Protection "kick" IPI by writing the value
-	 * of IDLE_WAKEUP_ICR to the local x2APIC ICR, so SMT Protection can
-	 * only be supported when the host APIC is in x2APIC mode.
+	 * Hardware delivers the (Enhanced) SMT Protection "kick" IPI by writing
+	 * the value of IDLE_WAKEUP_ICR to the local x2APIC ICR, so SMTP and
+	 * ESMTP can only be supported when the host APIC is in x2APIC mode.
 	 */
 	if (sev_snp_enabled && x2apic_mode) {
 		if (cpu_feature_enabled(X86_FEATURE_SMT_PROT))
 			sev_supported_vmsa_features |= SVM_SEV_FEAT_SMTP;
+
+		if (cpu_feature_enabled(X86_FEATURE_AMD_ESMTP))
+			sev_supported_vmsa_features |= SVM_SEV_FEAT_ESMTP;
 	}
 }
 
@@ -3329,7 +3352,8 @@ void sev_enable_idle_wakeup_icr(void)
 	unsigned int cpu, sibling, shift;
 	u32 core;
 
-	if (!(sev_supported_vmsa_features & SVM_SEV_FEAT_SMTP))
+	if (!(sev_supported_vmsa_features &
+	      (SVM_SEV_FEAT_SMTP | SVM_SEV_FEAT_ESMTP)))
 		return;
 
 	cpu = raw_smp_processor_id();
@@ -4876,6 +4900,10 @@ static void sev_es_init_vmcb(struct vcpu_svm *svm, bool init_event)
 		svm->vmcb->control.allowed_sev_features = sev->vmsa_features |
 							  VMCB_ALLOWED_SEV_FEATURES_VALID;
 
+	if (sev->vmsa_features & SVM_SEV_FEAT_ESMTP)
+		svm->vmcb->control.esmtp_timeout =
+			mul_u64_u32_div(READ_ONCE(esmtp_timeout_ns), tsc_khz, 1000000);
+
 	/* Can't intercept CR register access, HV can't modify CR registers */
 	svm_clr_intercept(svm, INTERCEPT_CR0_READ);
 	svm_clr_intercept(svm, INTERCEPT_CR4_READ);
diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 477b6a6237aa..2ab52f1110a6 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -4794,9 +4794,9 @@ static __no_kcsan fastpath_t svm_vcpu_run(struct kvm_vcpu *vcpu, u64 run_flags)
 	}
 
 	/*
-	 * VMRUN can exit with an SMT Protection exit code without entering
-	 * guest mode.  Keep the pending TLB flush, RAP clear and dirty VMCB
-	 * state for the retried VMRUN.
+	 * VMRUN can exit with an SMT Protection or ESMTP exit code without
+	 * entering guest mode.  Keep the pending TLB flush, RAP clear and
+	 * dirty VMCB state for the retried VMRUN.
 	 */
 	if (!svm_is_vmrun_failure(svm->vmcb->control.exit_code) &&
 	    !svm_is_smt_prot_exit(svm->vmcb->control.exit_code)) {
diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
index 09b2389d3d63..7a268506d251 100644
--- a/arch/x86/kvm/svm/svm.h
+++ b/arch/x86/kvm/svm/svm.h
@@ -495,7 +495,10 @@ static inline bool svm_is_vmrun_failure(u64 exit_code)
 
 static inline bool svm_is_smt_prot_exit(u64 exit_code)
 {
-	return exit_code == SVM_EXIT_IDLE_REQUIRED;
+	return exit_code == SVM_EXIT_IDLE_REQUIRED ||
+	       exit_code == SVM_EXIT_ESMTP_RETRY ||
+	       exit_code == SVM_EXIT_ESMTP_ILLSIB ||
+	       exit_code == SVM_EXIT_ESMTP_TIMEOUT;
 }
 
 /*
-- 
2.43.0

