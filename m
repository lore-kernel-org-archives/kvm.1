Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167384;
	b=kx3BHTeQWKhGeZzUz3ie7prLtcGokQEreRXEGvADzW9TPLZMGxYkSwG9dLTizxevwjti
	 c5UL8Jyn7+IOMD5WTKVY1LBo/OkG2s06Bw7mero+15XDkZgGLdLC4f/ZH+0YGrrTKxYWr
	 QTNutmJ5tJZJBeHO69PPux3AlG/HnlQSEXGrSXrjUDZJhKtgS8s7gyc+2PRzMo239wpCp
	 x+yZzaEAPckH8fV8jOq6J56Qwv/CsCJZnx1C1grxhcUK1YuOOOpITqkYMsdWllHV7UEPb
	 Y7A2Mb1WuFf4TcFkrPUwbCssuB4jnl4uulariF7vr8JHanZEviNPQB+G4IeIoxKXn2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167384;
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
	bh=xbb6VL+BjLLJlysK+PKhYCA9S864nbm84Ih1+RgrZxA=;
	b=Is0BRtdU87YKG14/vT8uV35sAC8VEc7pl+anOj0i/5VzfVohW7DgR/8JeXiZJeSzzUbC
	 Wo4ylTRuGWZAgn35RSTpq59TRJXurY/O9M4sSjOhft6QL1nLyrarMOUsYXKzN6Rs/HzDz
	 o8A/Oyst6lGtchr8rgaQ/5U3TwpK9cNb+C0aDiU+e9QbdUM2RAvnFjUIq0EraMMpa8ZGq
	 8IpNjUFI/QXwThvKX27AOmcmgomWf0wQs5KVeIxuJpYjo+6kgQ+TFz5hAtx/ozs1cpS3s
	 xwDTwOMhSnqxL4ZERswVoYUJbPoJBLi2H8l1MnWd5RTvqaFfvOP9i/+DPulPqxfrKUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="LFc/DXjS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.34
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010034.outbound.protection.outlook.com [52.101.46.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A639C606A31D;
	Sun, 13 Dec 2026 13:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A639C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LFc/DXjS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZwE620Omw8hO4zTmW2B79G5e1EIxnvWgYaeORQuVgLHeVL4lnNKkms9LKXDtCHXxUIQeBY+eX0ojIE+OSseRJxhP05AFW+I7g3uIEEhcDgwVxVrXfDS8xQcfaZf+bfiqZIH9fu1oegwIcRCiywA9PiKaN+6YsC5nVh3yeMvi/b27rDCFyFe6/yvM3S31+z4JOQbP/QUpPao5nmp5W3QPzJp/eExhm9Hs4Oiu8oTJpXjV0ifeaW4Qh3zPZjvrfi3a3M7ozAHIvsyGBc58Vo4WzP7GS4d27lIcNAPHPgbd9b6HxZ026WyzpmOfe7TVr4XKREzh5JYnJDU+qy2wRw7EIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xbb6VL+BjLLJlysK+PKhYCA9S864nbm84Ih1+RgrZxA=;
 b=iYJwoeOPdXpD0McdnYroyTwC4xu84yw6C9I7azgzeseSxQZMlUtV2d1Uh9vJ/yotXRuhBSMS06W3E53jFUjZtgNu2bm2zxFuiHGbUTsP5u88NNLjD6JtZV4n/0LOedatLcbJCez0gb5s+bNhRNErlFJeTDtbokMmNvQnRoI7s3IsCVcUw0f9xc8zLq9LrCdM84DyW7onRVt3xfITVX9Kr+Hz/aJN55fLHAsVbi/seY3CShwOYGjdBpB3zmeSfyyaHVp/2KXd+dHUFjwEdPvwP/B2se9GXmdaHRY2HQ26kdKkjFEGiaTvgA+cnjdiPWPvB5u+h/vyU0BpvfbmH8TF4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xbb6VL+BjLLJlysK+PKhYCA9S864nbm84Ih1+RgrZxA=;
 b=LFc/DXjSb/0i1XqURTOQDdvgFojG5RokfoR3jsIWb8G27wlK0y/TZRie7Cfk8XNG9jmxIoz6UoOSYvxsmDUORDvrYSgDq41WI4sL/ZorUEM7vrMWfouDhcnQydeBz0xN+c77+SKAOLpOwBh/tI+NGDHZ1JlzgjMAF7hbT8nW6gU=
Received: from CH2PR11CA0011.namprd11.prod.outlook.com (2603:10b6:610:54::21)
 by CH3PR12MB8354.namprd12.prod.outlook.com (2603:10b6:610:12f::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 13:09:37 +0000
Received: from CH2PEPF00016D4B.namprd02.prod.outlook.com
 (2603:10b6:610:54:cafe::52) by CH2PR11CA0011.outlook.office365.com
 (2603:10b6:610:54::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:09:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D4B.mail.protection.outlook.com (10.167.244.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:09:37 +0000
Received: from dryer.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 12:43:33 -0600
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
Subject: [PATCH v2 1/3] x86/sev: Report distinct termination reasons for generic requests
Date: Fri, 11 Dec 2026 12:42:41 -0600
Message-ID: <20261211184243.149740-2-kim.phillips@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211184243.149740-1-kim.phillips@amd.com>
References: <20261211184243.149740-1-kim.phillips@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4B:EE_|CH3PR12MB8354:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d26ab4a-e8b7-4cee-d46a-08df591a5729
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|82310400026|1800799024|376014|7416014|56012099006|11063799006|3023799007|921020|10067099003|18002099003|22082099003|261028144727099003|260925022911599003|260925021311599003|260925021911599003|261021121427099003|261021135927099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	UFtdbHGGLdj66SHkLiQgHCcswf3MVUD3uQuwg3Dumwl7d3n9tAGRBmi/4Hex8a0RmAk3Zg8FZB7MIT5oqAFh8hYivWEQh+RNL5k082IXDRN0IIItJ5ChCt/1PrAvYxJPn7YoQ7aVA5vJNDXesg30T4Q8j2OhxdgntN92AEizJaPe/5eNenl2FQU3QzYNSq1ust0stfV0/409b1951VLpRSHKktlwLDCR2LKS9eHy1QG/U14D2Urbb/JQ4v18ryzBIxETK7ayXVpd75jT6Gcg1EJKjDDENR4LLbhLmlUPZzm1U0myHwVt8yOUEP+7nz8oldtyowbtXov6/j5ItZCS3xCAz+mHtjmKzJIPlGc6U109HIpZ4Iz+lRNT5U2IFDVdrZkz18dJ2JwTW2UsxKhSPVPPR8LJT2HlHSOzmWAqr/DskjZeopM3ge/E2wd21+T1vI1aFw3bSQUo3ow3/+XgGHcAWJPEL2gHE1kXpjgQCQ0B+kASavHOQYY/GJtppWYjLO9E/7qfwlz6DpuoVuC84sR7ZnxbOM1FARUjIFLMe7qjrJoUk7mYbCC374sVJUFaiDpqRuADtK12zrgrsIxthEO+7skqsGKnTTbnCLbvIV8Gxr7gPiHFRzScy0NA1A3wHnyfHahiEg1kXbmbGpvpB68zHLZFgHnIPgbprRu8DC6Zb33X9gvvTJJ+ooeHQTGkNyxs5RKtRnXXuUQGfuvU25nhSlRnWmpK3NOuuOI2/OkohcRul13r5jdBQlcCBBtH
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(82310400026)(1800799024)(376014)(7416014)(56012099006)(11063799006)(3023799007)(921020)(10067099003)(18002099003)(22082099003)(261028144727099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021121427099003)(261021135927099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Mj+eMPm0effpJfcaFMzRH//ispaJwuyjHwj9ao10MDJKpm/F8X5pKl6lGgiGDWVWLvjTHYPOVufANt332SUFLZQQlyJFgA4zhl5VNDkzj5Y/KrLbVk1zyD/9vm8spq3tAtiaB6+LEtoTCsNTnD+8PkSrUzuc/D4TBbrrk+W3ybXaUjeLP2PnvIn9f5gFSenuziMuZ5c6BalEgAd87bMt6LOkMTVB/vMeyQBGH2DRe9p9ZY9X7Gafd2ASaPbx1GN0UROxYntvLJzjSgSw3pItS4v5HmUOi/r8LT6K19qo0kERrT58xWc/I8kfCJDEu0KbDILCzyVnu5NV8g7pydbp5Wnh1QqBLVSOvi+XHVvOMjHlYSMr5H+g7AASsV+S+zfjFpM46MI0KiH7HaUK6OwTS0N05Nx3DOsSwGaeQhv3cPA3umE7bTGc5H/Jt9ITTZAN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:09:37.5612
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d26ab4a-e8b7-4cee-d46a-08df591a5729
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8354

Six SEV failure sites terminate the guest with the generic
(SEV_TERM_SET_GEN, GHCB_SEV_ES_GEN_REQ) reason pair. Since the GHCB MSR
termination protocol only conveys a 4-bit reason set and an 8-bit reason
code to the hypervisor, all of these failures are indistinguishable from
the VMM's point of view, which makes triaging a dead guest harder in
environments without a working console.

Switch each generic callsite to a specific reason pair so the failing
component is identifiable from the termination code alone. The four #VC
handling failures (decompressor, MSR-protocol, early boot and runtime)
share a new Linux-specific GHCB_TERM_VC_FAIL code as they represent the
same failure class, and the GHCB setup failure in the decompressor's #VC
handler gets a new GHCB_TERM_GHCB_SETUP.

GHCB_TERM_VC_FAIL complements the existing GHCB_TERM_VC_NO_GHCB, which
names the narrower case of a #VC that arrives when no GHCB is available
and whose exit code is not one of the few handled in that state. That
site already reports a distinct reason and is left alone.

The remaining site, the protocol negotiation failure in setup_ghcb(),
uses the architectural (SEV_TERM_SET_GEN, GHCB_SEV_ES_PROT_UNSUPPORTED)
pair rather than a Linux-specific code: reason set 0 already names this
failure, sev_enable() in the decompressor reports the same pair for a
failure of the very same sev_es_negotiate_protocol() helper, and a VMM
can decode it without knowledge of Linux's private reason set.

Signed-off-by: Kim Phillips <kim.phillips@amd.com>
---
 arch/x86/boot/compressed/sev-handle-vc.c | 4 ++--
 arch/x86/boot/startup/sev-shared.c       | 2 +-
 arch/x86/coco/sev/core.c                 | 2 +-
 arch/x86/coco/sev/vc-handle.c            | 4 ++--
 arch/x86/include/asm/sev-common.h        | 2 ++
 5 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/arch/x86/boot/compressed/sev-handle-vc.c b/arch/x86/boot/compressed/sev-handle-vc.c
index 030001b46554..8a4963193114 100644
--- a/arch/x86/boot/compressed/sev-handle-vc.c
+++ b/arch/x86/boot/compressed/sev-handle-vc.c
@@ -101,7 +101,7 @@ void do_boot_stage2_vc(struct pt_regs *regs, unsigned long exit_code)
 	enum es_result result;
 
 	if (!boot_ghcb && !early_setup_ghcb())
-		sev_es_terminate(SEV_TERM_SET_GEN, GHCB_SEV_ES_GEN_REQ);
+		sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_GHCB_SETUP);
 
 	vc_ghcb_invalidate(boot_ghcb);
 	result = vc_init_em_ctxt(&ctxt, regs, exit_code);
@@ -132,5 +132,5 @@ void do_boot_stage2_vc(struct pt_regs *regs, unsigned long exit_code)
 	if (result == ES_OK)
 		vc_finish_insn(&ctxt);
 	else if (result != ES_RETRY)
-		sev_es_terminate(SEV_TERM_SET_GEN, GHCB_SEV_ES_GEN_REQ);
+		sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_VC_FAIL);
 }
diff --git a/arch/x86/boot/startup/sev-shared.c b/arch/x86/boot/startup/sev-shared.c
index d9ac3a929d33..1e4fef117171 100644
--- a/arch/x86/boot/startup/sev-shared.c
+++ b/arch/x86/boot/startup/sev-shared.c
@@ -514,7 +514,7 @@ void do_vc_no_ghcb(struct pt_regs *regs, unsigned long exit_code)
 
 fail:
 	/* Terminate the guest */
-	sev_es_terminate(SEV_TERM_SET_GEN, GHCB_SEV_ES_GEN_REQ);
+	sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_VC_FAIL);
 }
 
 struct cc_setup_data {
diff --git a/arch/x86/coco/sev/core.c b/arch/x86/coco/sev/core.c
index eb2e853e950a..7d7828faa724 100644
--- a/arch/x86/coco/sev/core.c
+++ b/arch/x86/coco/sev/core.c
@@ -1108,7 +1108,7 @@ void setup_ghcb(void)
 	 * This gets called only in the BSP boot phase.
 	 */
 	if (!sev_es_negotiate_protocol())
-		sev_es_terminate(SEV_TERM_SET_GEN, GHCB_SEV_ES_GEN_REQ);
+		sev_es_terminate(SEV_TERM_SET_GEN, GHCB_SEV_ES_PROT_UNSUPPORTED);
 
 	/*
 	 * Clear the boot_ghcb. The first exception comes in before the bss
diff --git a/arch/x86/coco/sev/vc-handle.c b/arch/x86/coco/sev/vc-handle.c
index 0daba067ebbd..cc14f3c1c07a 100644
--- a/arch/x86/coco/sev/vc-handle.c
+++ b/arch/x86/coco/sev/vc-handle.c
@@ -1010,7 +1010,7 @@ noinstr void kernel_exc_vmm_communication(struct pt_regs *regs, unsigned long er
 		show_regs(regs);
 
 		/* Ask hypervisor to sev_es_terminate */
-		sev_es_terminate(SEV_TERM_SET_GEN, GHCB_SEV_ES_GEN_REQ);
+		sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_VC_FAIL);
 
 		/* If that fails and we get here - just panic */
 		panic("Returned from Terminate-Request to Hypervisor\n");
@@ -1102,6 +1102,6 @@ bool __init handle_vc_boot_ghcb(struct pt_regs *regs)
 fail:
 	show_regs(regs);
 
-	sev_es_terminate(SEV_TERM_SET_GEN, GHCB_SEV_ES_GEN_REQ);
+	sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_VC_FAIL);
 }
 
diff --git a/arch/x86/include/asm/sev-common.h b/arch/x86/include/asm/sev-common.h
index b0a64a49875c..3acd111a6de3 100644
--- a/arch/x86/include/asm/sev-common.h
+++ b/arch/x86/include/asm/sev-common.h
@@ -210,6 +210,8 @@ struct snp_psc_desc {
 #define GHCB_TERM_SVSM_CA_REMAP_FAIL	11	/* SVSM is present but CA could not be remapped */
 #define GHCB_TERM_SAVIC_FAIL		12	/* Secure AVIC-specific failure */
 #define GHCB_TERM_VC_NO_GHCB		13	/* #VC that can't be handled without a GHCB */
+#define GHCB_TERM_VC_FAIL		14	/* #VC exception handling failure */
+#define GHCB_TERM_GHCB_SETUP		15	/* GHCB setup/mapping failure */
 
 #define GHCB_RESP_CODE(v)		((v) & GHCB_MSR_INFO_MASK)
 
-- 
2.43.0

