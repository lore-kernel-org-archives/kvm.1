Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796510136;
	b=j95s4+A9IS4QEUHnMls2BhJKT8nRwwmP/dGxxs4cB12MffIF8ux8oxB0vLGlwJQHd4QA
	 fR6+f8psqYTxXiMJ++68FvVn/5m/Sga1Dg22cok5dmvlQ931GewFhvqU+F/6z8Rn4835F
	 f/uSZeh7H0BM8+7mVTYKPKO0wxHdabtEydbPaODVHQW1KqlLuU3D5oxXPaSVezoepi9P2
	 SwEm7nOMUsziMN21o+Xlo1Hd6aSSqed9Mbw8sPiMFV6OY6QTfHjqrR/MtYljyvfnnNENw
	 U2OTNeIzz4W0QN2fpjWO58VzlpCQ+AI2FER3L7NMzgfya6mYMxjV087GuCaQI6SwESA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510136;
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
	bh=PKFjsHMY4WCQEE0kPcCFcEo4DOof4UxQbWW1qjZNOM0=;
	b=L+FROX/gIz6KPrXb0s79RmpWMgVkXkwRzwgCQ2hVH+evQgwDUqMdZCu41fgd/zIHxfFU
	 a+tegu6QTsP2ahtPU78QoX/seeTA0xVhcdsy0e1KJx/4IHyRxOJaKf0SXntAag8CO0co3
	 Cb5ToMQGYpZK3LGCmDIg+9EXe2vE2S6iSaeMLJCMftmyH2obMl3xfLM6cgI3v4eI35+m3
	 zGRs3lghBnHaLn4Q7yk3F5rk/Wq3nkoAsPjOsm7zW4khC7SQeHsRLp2pmSQn+VxmAfqW0
	 JAdLWBr7kKb8bX9IINDJx9O3t8yiFBbrmnKv3r+vF3oSAEyxcHRLvx2IcSw4zq/PK5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T2LjC5H9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.71
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011071.outbound.protection.outlook.com [40.93.194.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2075E606A32F;
	Sat,  5 Dec 2026 22:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2075E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T2LjC5H9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nZ4vz/ohlosmnm5GYPsi+vpTNqfS1EwNY0zA2D7pWGnFg7SElnFKaQTvOEa5HKHqpOndsoE0YRn0xyYCdEcVnlIY/illmw5q8eCts1qHyRYTdNK+y6zJzJbyypr0sZiDKtHSF9kN4/w18SojH16n6LVuavTDTnfEbYMOBvrGVZGwxcX2zmmpop8PI+/PKhV4yZrKZQ3SgiDrb46qhIXT6VslRrimVjYTICDHx/RnYuMVzIWoyEltmxfEtKtCIaefVwY1g6dHjwpzFyD+MHES/Rb8xF+wymjzgnjV4ITVic8+/OqqumWWclG7XHfF30Ax/49HH278DznU9U/tJ1uKrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PKFjsHMY4WCQEE0kPcCFcEo4DOof4UxQbWW1qjZNOM0=;
 b=xeKhr2F+q0oEG49+txjWXfmrT7k+/L8m7KFX7HaryCts7HdFiSPpisonSNYwXK74fN+0N0DnCLGddBhU66EdYBSUDyR2Mbgu6lcQ77wuZ7dgL0QRRw+QLPF2V7uHsZ71ldKMlBp7ZjsLUHQ0fMlGxnHBxYj0NP00pEo50GNhfJD++5shVG7Vq0O/I3108v8hDoz3o24ZiZGRORhuwMESvup/fLjIAbJMOKOxgH08iENbpymSRmJJX3mQQYqukfBwBs84XMEU92RDfsOB0m7rZz5oIBi1muqLzstt/DDQ35YT2Gmm4Dlwj3L/asRPWQ5tFXn2myBEjDkwCMNa/v7C7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PKFjsHMY4WCQEE0kPcCFcEo4DOof4UxQbWW1qjZNOM0=;
 b=T2LjC5H9OYmDzBxcxY4EEorKf/dwO9dQvF4V26P7L6rclxRFceA2t/qUqMZV4M9vubn7IwBR33mtXulcmdJoelN3C0I4OlYOIcPs5i95aCCNXzKRfND4LdAVGaII7hXWOusjtO2eVSdqVoKSIdlC9ywrD6YfjxeRGjUZrRCDB9M=
Received: from CH0PR03CA0244.namprd03.prod.outlook.com (2603:10b6:610:e5::9)
 by CH3PR12MB8911.namprd12.prod.outlook.com (2603:10b6:610:169::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 22:35:29 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:610:e5:cafe::35) by CH0PR03CA0244.outlook.office365.com
 (2603:10b6:610:e5::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sat, 5
 Dec 2026 22:35:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sat, 5 Dec 2026 22:35:28 +0000
Received: from speedway8455host.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 5 Dec
 2026 16:35:28 -0600
From: "Pratik R. Sampat" <prsampat@amd.com>
To: <x86@kernel.org>, <kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <haiyangz@microsoft.com>,
	<wei.liu@kernel.org>, <seanjc@google.com>, <pbonzini@redhat.com>,
	<thomas.lendacky@amd.com>, <kim.phillips@amd.com>, <nikunj@amd.com>,
	<michael.roth@amd.com>, <ashish.kalra@amd.com>, <prsampat@amd.com>
Subject: [Patch v6 2/3] KVM: SVM: Add host support for SMT Protection
Date: Sat, 5 Dec 2026 22:34:59 +0000
Message-ID: <06a05ba32a3e94f24fdf18a67be390f4f05b0582.1796503783.git.prsampat@amd.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|CH3PR12MB8911:EE_
X-MS-Office365-Filtering-Correlation-Id: 33fb9c21-2daa-4511-8d26-08df5320106f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|20046099003|3023799007|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261022105027099003|261026140227099003|10067099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?D+fzPOL30UZbkCOFmzjCpu8513z5LM2qYqKOswmU7A33R4HABnWlQLxgqbVx?=
 =?us-ascii?Q?QxDNmn/o4kcYy5wAK8RMe2ChkxClCmX4FGKlljWX6if+vtvBe2AHINMpv2fk?=
 =?us-ascii?Q?x0dDji2dII9NCZNvVTlDdtrrQfObywl3sLVTK7MR1RngHPXcehgC7U7wzhoY?=
 =?us-ascii?Q?gPWX1Vh+E7TzF4PgeLxNCWioQDUtz4NuhB4+hnA+ez5w9Bvp9TsRAS65bcYx?=
 =?us-ascii?Q?a3InJSvdbWoSjdaJjRLfgRX1zaDqitk0cW2pRVZceLUSlztdFaUDlKC/+rhq?=
 =?us-ascii?Q?/ADG/tXgIcd2ZaWtDJkc4ePlOveu8prnM/zFE/hk3iUasXmr7dEQw1vJv3k3?=
 =?us-ascii?Q?sDcAY32he+RKvLQtlQM96uEBZS448UtQavQgGxWrX/etxMix9+JiJyYTb8a2?=
 =?us-ascii?Q?hzo4JLlOI6iU9YUhfrAcncPTZJIaFZM1WBobigTiltiZKYWyE/sMCMOWOc4L?=
 =?us-ascii?Q?T5Mpw28WQ3V6IgE3i0Zp0YHW2F9YPebQGCw4G7xndu2X4yw4OXT/42PFAi6y?=
 =?us-ascii?Q?BGgeJ5+GMXiL69vNAWOXAxKbF6hbyGhKrez3I1pNlbsrkMIi86XLGxpfOmUO?=
 =?us-ascii?Q?kq+JexCPmLBYVC27Ck8IxDjGeEKvMknoGtI7VB6XQepcFIE1t0U5EB9EpFtb?=
 =?us-ascii?Q?X4NWM1wBluyomYWpCi3sXZuXKiLNJ/s62yuwTX8k15PVkVRZLcOABT9qKFvw?=
 =?us-ascii?Q?OcZuDISkVr5nz+VGbA+XGEVk8JpsgzCZZGzIDcZT23GgFwMmpMLSeyRASGIj?=
 =?us-ascii?Q?J5VhxqZzzx5imbc8S+cxoeZB5BSouIi+QrAGXo+k3nda9YyejiEQQkRclJc8?=
 =?us-ascii?Q?qqG7yK8LOj/y/bC0C9+Fqbdlso8aM/WPAGmR2wFcmx4KKU6J/ikkJz0FMXYG?=
 =?us-ascii?Q?xKR/vp8v1bQx2oJrTSMA0xh09gi+Pq0U5lJr6KT2gZpKu1wXNRJs8kiK60eT?=
 =?us-ascii?Q?8PQ5QMF0e0WjGT764tMOU6gk25Gt7UJQ2B7VtRmcKQgJdy8r1MyKUKARhU1l?=
 =?us-ascii?Q?Pa+6NOKX2CzDZGND6tae8GkPKdK4UceGBXLSKgH8sGZZIbf9ysweL6LuSIYU?=
 =?us-ascii?Q?uNa93s0movcJOcmkWaP6BWYdRU6CZ7FYxGJToqraND2Zd8eUWqfQFGXiNERg?=
 =?us-ascii?Q?fgdybmpSpRGZP7uqFMmrKQeQoAEm1xS3hI7OPdqDZ7WTr6Xq/z0BXGNbCGyj?=
 =?us-ascii?Q?ghMj0TR80TMEUm5z/gqFu3DqYNXmE3eFmltFjkocyhgi2syzlU+1XCjRVJhb?=
 =?us-ascii?Q?SszYz0NKoZnjd4a8uVvT9V9rwPkLiM+OMN2wYgiioA=3D=3D?=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(20046099003)(3023799007)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022105027099003)(261026140227099003)(10067099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	F7pHHzUO9XONufR4+muOHw4V8P/n+6BHCnz4/2R2TMRx5Itz+aiUXhPorcVQun1FeFNIAPfkBhHxyDrtLgDPyjOL8CzXgWhh6zNhZwFGFuNFch2RC1whhM1ejqcA/CpDaWi8dRc3+xE2DdtLqijATuy7SGn8f5ndJE4khj1pDJzCMaWiAQKlzLE9ZahaTGfJsVEUAiKwawLQ8Ev4fTxd3QrFWJt4r3l0yJDFQE7EQ6HVbhotTwWkleC2vQrrhNuPsHG35bwhM4W+U9TFaw35ljew3dg6V9/ssVWzwKr+6bKQFqW2CTDV6x48IHZsmqqiCOP6MEiaR+t+U/OqIMZiDxtMUm08XmwqsFY3hzwYzj71kJjF/8ZN8xSjRd/hIrHDACdMBXqCBZnrr2kT3JoAyfSKFY21aMSihBBZoFb8PWHmAQuIDX0/0sB0uemPf5WB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 22:35:28.9281
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 33fb9c21-2daa-4511-8d26-08df5320106f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8911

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
v5..v6:
* New patch - Introduce SMT protection
---
 arch/x86/include/asm/cpufeatures.h |  1 +
 arch/x86/include/asm/msr-index.h   |  1 +
 arch/x86/include/asm/svm.h         |  1 +
 arch/x86/include/uapi/asm/svm.h    |  4 +++-
 arch/x86/kvm/svm/sev.c             | 30 +++++++++++++++++++++++++++++-
 arch/x86/kvm/svm/svm.c             |  5 +++++
 arch/x86/kvm/svm/svm.h             |  2 ++
 7 files changed, 42 insertions(+), 2 deletions(-)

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
index b90c5f14c1ac..ad802211ec4f 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -520,7 +520,7 @@ static int __sev_guest_init(struct kvm *kvm, struct kvm_sev_cmd *argp,
 		return -EINVAL;
 
 	if (!snp_active)
-		valid_vmsa_features &= ~SVM_SEV_FEAT_SECURE_TSC;
+		valid_vmsa_features &= ~(SVM_SEV_FEAT_SECURE_TSC | SVM_SEV_FEAT_SMTP);
 
 	if (data->vmsa_features & ~valid_vmsa_features)
 		return -EINVAL;
@@ -3283,6 +3283,9 @@ void __init sev_hardware_setup(void)
 
 	if (sev_snp_enabled && tsc_khz && cpu_feature_enabled(X86_FEATURE_SNP_SECURE_TSC))
 		sev_supported_vmsa_features |= SVM_SEV_FEAT_SECURE_TSC;
+
+	if (sev_snp_enabled && cpu_feature_enabled(X86_FEATURE_SMT_PROT))
+		sev_supported_vmsa_features |= SVM_SEV_FEAT_SMTP;
 }
 
 void sev_hardware_unsetup(void)
@@ -3314,6 +3317,31 @@ int sev_cpu_init(struct svm_cpu_data *sd)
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
+		icr |= LOCAL_TIMER_VECTOR;
+		WARN_ON_ONCE(wrmsrq_safe(MSR_AMD64_IDLE_WAKEUP_ICR, icr));
+	}
+}
+
 /*
  * Pages used by hardware to hold guest encrypted state must be flushed before
  * returning them to the system.
diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 8dbbc6beb74a..7183c33a51ed 100644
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
 
+	if (svm->vmcb->control.exit_code == SVM_EXIT_IDLE_REQUIRED)
+		return 1;
+
 	if (exit_fastpath != EXIT_FASTPATH_NONE)
 		return 1;
 
diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
index cd3242811e43..62139f49c2d1 100644
--- a/arch/x86/kvm/svm/svm.h
+++ b/arch/x86/kvm/svm/svm.h
@@ -1021,6 +1021,7 @@ void __init sev_set_cpu_caps(void);
 void __init sev_hardware_setup(void);
 void sev_hardware_unsetup(void);
 int sev_cpu_init(struct svm_cpu_data *sd);
+void sev_enable_idle_wakeup_icr(void);
 int sev_dev_get_attr(u32 group, u64 attr, u64 *val);
 extern unsigned int max_sev_asid;
 void sev_handle_rmp_fault(struct kvm_vcpu *vcpu, gpa_t gpa, u64 error_code);
@@ -1049,6 +1050,7 @@ static inline void __init sev_set_cpu_caps(void) {}
 static inline void __init sev_hardware_setup(void) {}
 static inline void sev_hardware_unsetup(void) {}
 static inline int sev_cpu_init(struct svm_cpu_data *sd) { return 0; }
+static inline void sev_enable_idle_wakeup_icr(void) {}
 static inline int sev_dev_get_attr(u32 group, u64 attr, u64 *val) { return -ENXIO; }
 #define max_sev_asid 0
 static inline void sev_handle_rmp_fault(struct kvm_vcpu *vcpu, gpa_t gpa, u64 error_code) {}
-- 
2.43.0

