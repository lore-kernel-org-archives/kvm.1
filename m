Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079066;
	b=FCrjJwG0QUfnKXjJoIMpeQwYaM6Q+1Cbf7D01RzAkLRMrUZ12XvFnczBDfAxqg28yAMB
	 jnignptqS/+fD3Ct61PUKTT3/b1Rk67anyF3H4BDKwDVIzSvIx4Eudnc5aKSzBq+LWBBm
	 jKgCV+yUq7CSiGTrXbADMYrZO7VQHgYbyDE9okP+1KI8kTQ3GB1E8rGozSCOOXLURwEWj
	 TBrAEUNNva3rqjMW+bB4tfHbKBzy9ztciXjg40rG7P84/fF4zE8U7LSqOo3T7yg5Hv5vZ
	 Wn3moYa0E2k4SyrCrh4pB7Jn5vH75vHw5bqA/Q6PSh8OtnLtwK1jtQ2IA15Dx5deACQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079066;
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
	bh=2oB8V4BeWcnZbqNUIUSj2uVcYGp8gKfE1xzw5SdJBAo=;
	b=DRtumo6c//PabUGuj0nB5uumh0iZ6v87J7AbeQRnX67nJks/IajMevIaDP7EaNR0tH5q
	 3OaqorHZ+I3ZX57nOqtY3NG4CjjvhbnD4kBmsFUiK6bYE/jKMBgJvzLSK/9BNVuQKLb/n
	 iX5NVbnoR3xB5XT7aSTA0ItzmR6u+CwZwWPFaZOCIBzWyijb8i3tfb5tNbHf+OItBd+Ly
	 JwnCUCd5maRdb4aNCU/QW+yt/QvHa4Imo9sG2e9c3Wea1ikKkoxZRiWBhN88m2ZuAh/RE
	 ZnSQzLFTbdvecYCB9xTarVQvj3gqFwgb5ZjoEZlxKONyp8lLvQUxIQX6+SM2IgeZhrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vnFFZZ+i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.11
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010011.outbound.protection.outlook.com [52.101.201.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3170606A320;
	Mon, 30 Nov 2026 22:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3170606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vnFFZZ+i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uhCyy/Gmz5B9KUheYWvNQBZrfAnTyFyWOX5QGw3ImRoXZu4Upx1/InbrSmpZoqrTNDWQouBCirTl/EppBt9vEOM5aHRFCXST7tjHXzm6V8EMOZd3IKydidGO1JA622KzVplIwMzpYTkhBmdiB18NAEr9BpJ9JNedjhxGRwjX1B4HIHlN79IWZU0no/mYkPtkefIwDDtOVrZ8tBkDhSiCncw6bM2XEWfpL27gEjrGCtQnhv7qMPC264bTk8RAju2ArFB8ulAWbwXpDjFNTJ0lQ9YGuaiuUp9VCR/VN8A2zyL/CFdszOnUcG7TWTvFiljJf6W/DAk8iUFco18OXRIFoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2oB8V4BeWcnZbqNUIUSj2uVcYGp8gKfE1xzw5SdJBAo=;
 b=UOGi0Tmw3wZcqkPk3TU8pT+R5jcxwOSb4k2qX5JM+B0W2NAEEdzKJe4q3O9AcQ1FTxE/8PLqbz6h0gdcBH/2aHege3p9Ip670tYtgzqWz06uFxgziUuuFdMMatbMRgPH1ifsyYJ0+C1J92A7Q0jggvYff/bKMaB6wsLiiDzC6/2MXGoZWytHAZo3p05JAsdUBlKXpK4sTWSmrOPUmzACo4olZbAuZgH/KTtI+AV0ijZgt3S9LTs+egsaVY2zFlCrkCxpYRMNyicvRt5nK3OwTaNgD8h35RkYPCm9avpdgHazYLypLVXolpjh4l0KTvBPcZocgOuysWzRjjoqWKzmyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2oB8V4BeWcnZbqNUIUSj2uVcYGp8gKfE1xzw5SdJBAo=;
 b=vnFFZZ+iG5Ntc2+dCT3IDfsQkmj0Zy06NXQoWovCan2H0GBH2mKe6Cg59vV4QFEV+OH4Ylz7T89wHt+No4DGkpJSHvWGLAzMK9r88/F0neKSPkx49N32yKP9AM4/qONQdAvDrde1u+U9ZgNJI+IaQaPAZ6EHlYhrS9Te1rVbdkI=
Received: from MW4PR03CA0237.namprd03.prod.outlook.com (2603:10b6:303:b9::32)
 by SJ1PR12MB6289.namprd12.prod.outlook.com (2603:10b6:a03:458::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 22:51:00 +0000
Received: from SJ5PEPF000001CD.namprd05.prod.outlook.com
 (2603:10b6:303:b9:cafe::48) by MW4PR03CA0237.outlook.office365.com
 (2603:10b6:303:b9::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 22:51:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001CD.mail.protection.outlook.com (10.167.242.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 22:51:00 +0000
Received: from nigeria-2635-os.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 16:50:58 -0600
From: Ashish Kalra <Ashish.Kalra@amd.com>
To: <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <x86@kernel.org>, <hpa@zytor.com>,
	<seanjc@google.com>, <peterz@infradead.org>, <thomas.lendacky@amd.com>,
	<herbert@gondor.apana.org.au>, <davem@davemloft.net>, <ardb@kernel.org>
CC: <pbonzini@redhat.com>, <aik@amd.com>, <Michael.Roth@amd.com>,
	<KPrateek.Nayak@amd.com>, <Tycho.Andersen@amd.com>,
	<Nathan.Fontenot@amd.com>, <ackerleytng@google.com>, <jackyli@google.com>,
	<pgonda@google.com>, <rientjes@google.com>, <jacobhxu@google.com>,
	<nikunj@amd.com>, <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
	<linux-coco@lists.linux.dev>
Subject: [PATCH v2 1/2] x86/sev: Scan each core's own RMPOPT window
Date: Mon, 30 Nov 2026 22:50:43 +0000
Message-ID: <8e63328cd188132425770c0626a33c5946e438ec.1796076281.git.ashish.kalra@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796076281.git.ashish.kalra@amd.com>
References: <cover.1796076281.git.ashish.kalra@amd.com>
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CD:EE_|SJ1PR12MB6289:EE_
X-MS-Office365-Filtering-Correlation-Id: 8dd9e628-2094-4198-c2a9-08df4f346774
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|23010399003|376014|1800799024|82310400026|921020|11063799006|56012099006|261021121427099003|261021123027099003|10067099003|261026121527099003|261102123227099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	41C8dC3K7sTEV6gj59z7aM9cKQjxVmTXqtCWmlltBCZGZrI7sIRP+YJvZFlozDJFRzH+M2GfN1XEqGKwmUuNsXdxi1TamKuA0WPN6Z8/l6KK8XyiGgBtqWWb+CCZ9B4JENmtiAEdtIdUDWcj5t4akHFNHWkkMKvkRWBMQxzYC5VnSMOygAk25Mc+qRAMHCmlPykUdXHCOyI6JcDLabHUxY2hwt/VmpgsVp2NAygjM7JIhtMwU39i4BvJ9hNHCsNNPIWkUYlq/1jHg0hXQ5VZlOxHfI1Hu+6q1GesDytd2P6maAvxuQPDXlMi8fFJzxzUHDpM7k+YeYSe5dYlLSMT8bNARNTj2fqOeqA8cBWYPlTwpYHSe7mLLvfPdKIwIxGK+JV442z1fPOJdPF1+3siLJGsdwGPsBxWVhZ1KATotlldAFNv8ZHivqvEIGJBeoRQlbGFBx25qutg+qtugBtoEl6YInjpNGlhaSBadoZSM6wNWCOItCSfDtY0+VR4tZ2oOtg+42uIECGfMcP5eKSPppvoeN9VX2F84CEZfghNgOGN2n8s94sDx5plPAD7V1G7ozaItdy/Ljx2O1MSQI6ZL7lzO5bzVNrZZ/C+TBHMiLi15wpZmFU1Wlaiwhsn2QaoPEq/BPTk/zQyI3+I41ZHEpri/ESWoFKf8f7Qj2Y3LLsIbR4qLKWPQf9v3cHSRCMX3amm3L6wjTrDPJAOKygaWbRyropJ5sepITypqrJOVPp0sMv1OI0L7C+pQUpZgSXB
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(23010399003)(376014)(1800799024)(82310400026)(921020)(11063799006)(56012099006)(261021121427099003)(261021123027099003)(10067099003)(261026121527099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MwDD5Jm9LkiL6DuAswy6dYqQyFzBTbqD6hbUimzu78nKpSUIjEUgwwUouBORr20yNknm5CnNnxcUcvXdcUeoAEyEbFqAwTD8JoMKxJ7y/m3VPGkSW1cLOLb2LnrW/6iSjtEqZazZCKXDffl9XHDaXTTOspimLqtKDWfUFiFVSldF8Ap6b76ScLJfA0ieVOoXc7cUVVEWAUueKko+7bck9Ro6udq02dEDRPiScJoCzyKS2RfJjmnQjuijBX0N6hU/nYGnQ1RLY3he8nYO8Fg4seUVWmwkKsU3AVdlMKmMCsQt8MnN/OKhD927XE2TMQv8KaJ+ebXbiapYKR3O0iN/p0o3q7ixnrsB5S0SyjVF1aLponvFtxEDZTxdlF5mGr2T8doaPz+SyJpYAD/Jm2LQ21Y3ZDWeFYW9Q8Jo/ZwmHQvVBxh5Xk4b/cGMaHK80XVn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:51:00.1208
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8dd9e628-2094-4198-c2a9-08df4f346774
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6289

From: Ashish Kalra <ashish.kalra@amd.com>

rmpopt_scan_range() walked a single global [rmpopt_pa_start, rmpopt_pa_end]
range, which is only correct while every core shares one window.  Read the
executing core's own RMPOPT_BASE instead and walk only that window, so each
core optimizes the window its own RMPOPT_BASE points at.

The window is described entirely by the RMPOPT_BASE MSR: RMPOPT_BASE_ADDR
(bits 51:30) is the 1 GB-aligned base and RMPOPT_TABLE_SIZE (bits 22:1) is
the window size in GB.  Walk [base, base + size), clamped to the top of
populated memory.

Signed-off-by: Ashish Kalra <ashish.kalra@amd.com>
---
 arch/x86/include/asm/msr-index.h |  2 ++
 arch/x86/virt/svm/sev.c          | 29 +++++++++++++++--------------
 2 files changed, 17 insertions(+), 14 deletions(-)

diff --git a/arch/x86/include/asm/msr-index.h b/arch/x86/include/asm/msr-index.h
index 1c7b5d29556e..cfa2823487d7 100644
--- a/arch/x86/include/asm/msr-index.h
+++ b/arch/x86/include/asm/msr-index.h
@@ -773,6 +773,8 @@
 #define MSR_AMD64_RMPOPT_BASE		0xc0010139
 #define MSR_AMD64_RMPOPT_ENABLE_BIT	0
 #define MSR_AMD64_RMPOPT_ENABLE		BIT_ULL(MSR_AMD64_RMPOPT_ENABLE_BIT)
+#define MSR_AMD64_RMPOPT_TABLE_SIZE	GENMASK_ULL(22, 1)
+#define MSR_AMD64_RMPOPT_BASE_ADDR	GENMASK_ULL(51, 30)
 
 #define MSR_SVSM_CAA			0xc001f000
 
diff --git a/arch/x86/virt/svm/sev.c b/arch/x86/virt/svm/sev.c
index cd183d667a9f..9ab2d76ca53e 100644
--- a/arch/x86/virt/svm/sev.c
+++ b/arch/x86/virt/svm/sev.c
@@ -8,6 +8,7 @@
  *
  */
 
+#include <linux/bitfield.h>
 #include <linux/cc_platform.h>
 #include <linux/printk.h>
 #include <linux/mm_types.h>
@@ -125,8 +126,6 @@ static void *rmp_bookkeeping __ro_after_init;
 
 static u64 probed_rmp_base, probed_rmp_size;
 
-static u64 rmpopt_pa_start, rmpopt_pa_end;
-
 enum rmpopt_op_type {
 	RMPOPT_OP_VERIFY_AND_REPORT_STATUS,
 	RMPOPT_OP_REPORT_STATUS
@@ -614,11 +613,18 @@ static void rmpopt(u64 pa)
 		     : "memory", "cc");
 }
 
+/* A core can only RMPOPT within its own window, [base, base + size). */
 static void rmpopt_scan_range(void *arg)
 {
-	u64 pa;
+	u64 msr, base, end, pa;
+	unsigned int size_gb;
+
+	msr = rdmsrq(MSR_AMD64_RMPOPT_BASE);
+	base = msr & MSR_AMD64_RMPOPT_BASE_ADDR;
+	size_gb = FIELD_GET(MSR_AMD64_RMPOPT_TABLE_SIZE, msr);
+	end = min_t(u64, base + (u64)size_gb * SZ_1G, ALIGN(PFN_PHYS(max_pfn), SZ_1G));
 
-	for (pa = rmpopt_pa_start; pa < rmpopt_pa_end; pa += SZ_1G)
+	for (pa = base; pa < end; pa += SZ_1G)
 		rmpopt(pa);
 }
 
@@ -646,12 +652,6 @@ static int __init rmpopt_init(void)
 
 	INIT_DELAYED_WORK(&rmpopt_delayed_work, do_rmpopt_work);
 
-	/* The optimization range is fixed at boot; compute it once. */
-	rmpopt_pa_start = ALIGN_DOWN(PFN_PHYS(min_low_pfn), SZ_1G);
-	rmpopt_pa_end = ALIGN(PFN_PHYS(max_pfn), SZ_1G);
-	if ((rmpopt_pa_end - rmpopt_pa_start) > SZ_2T)
-		rmpopt_pa_end = rmpopt_pa_start + SZ_2T;
-
 	pr_info("RMPOPT optimizations enabled\n");
 
 	rmpopt_soft_init = true;
@@ -661,7 +661,7 @@ static int __init rmpopt_init(void)
 
 void snp_enable_rmpopt(void)
 {
-	u64 base;
+	u64 base, pa_start;
 	int cpu;
 
 	if (!cc_platform_has(CC_ATTR_HOST_SEV_SNP))
@@ -674,14 +674,15 @@ void snp_enable_rmpopt(void)
 		return;
 
 	/*
-	 * Per-CPU RMPOPT tables cover at most 2 TB.  Program each core's
-	 * RMPOPT_BASE with the start of RAM to optimize up to 2 TB.
+	 * A core's RMPOPT_BASE covers at most 2 TB.  Program every core with
+	 * the start of RAM to optimize up to 2 TB.
 	 */
+	pa_start = ALIGN_DOWN(PFN_PHYS(min_low_pfn), SZ_1G);
 	base = rdmsrq(MSR_AMD64_RMPOPT_BASE);
 	if (!(base & MSR_AMD64_RMPOPT_ENABLE))
 		for_each_cpu(cpu, cpu_primary_thread_mask)
 			wrmsrq_on_cpu(cpu, MSR_AMD64_RMPOPT_BASE,
-				      rmpopt_pa_start | MSR_AMD64_RMPOPT_ENABLE);
+				      pa_start | MSR_AMD64_RMPOPT_ENABLE);
 
 	mod_delayed_work(rmpopt_wq, &rmpopt_delayed_work,
 			 msecs_to_jiffies(RMPOPT_WORK_TIMEOUT));
-- 
2.43.0

