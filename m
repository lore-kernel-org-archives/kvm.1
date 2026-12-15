Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378153;
	b=I4ciBheEB63UXuBrlUmzm7Z38e7Vt+H02GoKKCCii3haae6uGGZQM+IlXyjQVEeI4yrf
	 nkg7WIcXXhOHGq3CT3AlIxYyiGBSwm+xP244kF08YM7VuYHX5uYDXnjM4sVQR+Pp8EbvZ
	 Uc6ELo/QEDICuFBan+R2b7qC8rmlBLOMgKtLyMnrj4Hv8pmuNeuwVtySaS+qJOqqXsk79
	 DXE1oxXNqJTckTVrGk0IBasa9f0ISICcRH+ISysb7OH6hafkRGEhVOxgc2NE1VeNLWGsB
	 nptiRxKv+nL8e5CmE9ZVBnB6Y1/SgGqCIwU/kUD5auO3x+Ava9qAZdY/xnNzf+3Fc9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378153;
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
	bh=7g287nUMjZTgnyDwLDvLg/UVN1ns71s8i1Y029S1EjE=;
	b=dJ4VELUfvgiOuZUKMkOC31jkSm75tUwwsSI2ExRBD5hLOjJa56mHC3a7kIJo81Rvq8Tg
	 fWy9pNRGYnc09/sUGCb4dTI9y80EFcsg6PagDFy2TgYcFWi24OSptk6EvlfHjW+s+5Y4V
	 woIexW+KP2cNdN9HN9kk8N6hTdDw9TKKvz5riYznLGBVFV+NNLMoHytSaC6ZBO9/KHPOI
	 TUt3aiVpd72LolCGsr3T/d8XsUTflQ9/eLoulhcE7GU+hmpM0+r/iI5HTew8xl9u9hCSM
	 Mv/C4izJuY2u2y92dfuqZJdmNO6iuuKaJZvG7NrJzQWeJCxsthr5eEPHs5Sh25/+bEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2Zc+5XAY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.65
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012065.outbound.protection.outlook.com [40.93.195.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B49A606A31F;
	Tue, 15 Dec 2026 23:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B49A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2Zc+5XAY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kHidxXZ4UUi08CGDLIXzo/t0JN/GZQoWBPHFHdtCJZ6kJaOhaqxuyra3L26HB5li+54/Y7KZNcvio55IOXVhyJXEXYCEHhjRd4e2JM3OGkyr9exvG3M/l/SyOdDQ17ogQy+PcRU1o9KnsZq2d+881pK2CNjLiEk5P023T9sGAfl+DJ2H5s76e7g8cTXur2nFIz8JHQBrY397+U+wB021t1ybp+r5hNBqJ5o7PgVFfBctSmXj+hhxXocLVOyU5u+4BOuMit06d7lHDe8CtBenPi6wP5WTwu9Dz1o9iyu6WJcqRDsAWWvHQtEYuRofK1nWWaYWvzEN+aP6yBylg9B1Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7g287nUMjZTgnyDwLDvLg/UVN1ns71s8i1Y029S1EjE=;
 b=aIkSwWFDm7poeg60mnfneER5w3MwiFJ7D6iCLh9aLgeoHv3axO8cYjSPGM8fIWdp+hB8Gd/hOKltY+ErggVC8XKYwm0A8UUw/nl8Zn+OXc7X9h/oUSzQ6jobl38stOXnwYhO3t2JQSc0n0WtYedmyJyDtd5KQfumCQ0HEhOEJT9TQRXDyerHLf7dzWSvrEaj5J1TZFzX0QHZA4K07WzJXvSB9B0RmjRwnqU2l4VIS+WzN1wl8cOFt6Uk0wRFrHfUauxSNAwza3Vi0fP+1QYMBQiTHvUtnPZEgln/rE3d+sTzYc2kLevmlJ5TZ/T+OgKSQWFN9Tee0eX+Gg16Vj9jQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7g287nUMjZTgnyDwLDvLg/UVN1ns71s8i1Y029S1EjE=;
 b=2Zc+5XAYPUoSFZUJdeHyfMMbkTz93y+1qmMQfTElBHZWJmzfwfM3pmN0/sd/PWov/ofaRQu5AVvuOt3L2QWDy34wxpPJTvGGJPq1bHSBBevkIcLk+v490I2Ar5fk7nhfykj5lvsBj05t3ekxAm11nYHPozeg1F+R5KKW1I8n1Sk=
Received: from CH0PR03CA0371.namprd03.prod.outlook.com (2603:10b6:610:119::19)
 by CY5PR12MB6347.namprd12.prod.outlook.com (2603:10b6:930:20::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 23:42:28 +0000
Received: from CH2PEPF000166C9.namprd04.prod.outlook.com
 (2603:10b6:610:119:cafe::93) by CH0PR03CA0371.outlook.office365.com
 (2603:10b6:610:119::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue,
 15 Dec 2026 23:42:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF000166C9.mail.protection.outlook.com (10.167.244.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 23:42:27 +0000
Received: from dryer.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 17:42:26 -0600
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
Subject: [PATCH v3 1/3] x86/sev: Report distinct termination reasons for generic requests
Date: Tue, 15 Dec 2026 17:42:05 -0600
Message-ID: <20261215234207.841214-2-kim.phillips@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C9:EE_|CY5PR12MB6347:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ef60ede-2ee2-4229-5afe-08df5b0513fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|7416014|376014|82310400026|22082099003|18002099003|921020|261102123227099003|10067099003|261022105027099003|260925022911599003|260925021911599003|260925021311599003|261021121427099003|261021123027099003|261009223027099003|261026140227099003|261026121527099003|261021135927099003|261028144727099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	QI54ApPQWSd3VKG6c2l5zA3Wj0R1b8OT69ZnV5vsHwY8IzGFNZud05CkUkeNGicqVrgF910MF4BVEK70LOm1RVfRP6hzLbb5AOsoRm/MPCyMdv6r4AhVsaRofULOi+wisxmchqqHIsO/tGjn2b24v7NSg7P0Oyo8tywuMVYrg5H3LwM4Kee697zsPaVLR3U0KnOI1qUay3BbmdDfeywlORVB+BhpHR0cryKxurzNKM+Gqq+RYlkfvzN/XoTNCTtcw3qlNjas/Qik2LRYQAx3qgu+3tYK91XK5r+Sf7thjlEHHWSkdWAYqZHUXV6T9TKzQdudvPZ/WkXNgcDD2r4rDx56jWktRMbnHfRnZ1S4XAG5P+glo8eXonsy6oy7Q0FGUYQ2vAByckpQMeOFu6xEplZpZUQjOOi/4agbhIfRs4AMfnL35xIfZUdrxY1ql+v6lcQ12HDwXzfCVdpAyNpccGoV8jCspxJQNYaAK9n+lAGO4t14HtTZK7TXo2nz74zkQeR/ZmoH8alFyCoWvPvSoQsOeQSZDgf8fp1wg9XFvY2NhKkYkOs7Y/sdOCvIM4utTvgVS4fibRr2yRxzJniFUBFVnWm1XgtNWFhX2V4lsy8GcD++jaEkhjowo5C8PdZnXez0IBWV52Oy7O9F7ilRd6dzp1HZV6PDny2ziQbFcGBLChviDiRlduPksEUeqierKqqLdv2P21Qaerps/OoFJpcsGqXIx0wDnpY1skLN4CGYfymUQ1e+xgSRRcfatzBz
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(7416014)(376014)(82310400026)(22082099003)(18002099003)(921020)(261102123227099003)(10067099003)(261022105027099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021121427099003)(261021123027099003)(261009223027099003)(261026140227099003)(261026121527099003)(261021135927099003)(261028144727099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	h/BGkiwelWOSs+UZyo9CVwuCmZhQlnIvcENU/jfnuKYWdP98YVGK1xgdUKQb1NV/xfWEHH1ZcoFr1VAh+qnZA5JdsQw1XGMnbOeZtTr6hEDwri8HC6lIxIfaEjS5tW6X6t/oSvKq26DHjQIksta10MeJz3RweMUfYqEbl+Vyw+gAkkSc/Llnw53vcAtbOauAwqjdrCKK/LE2OQkscsfEKBwl/kKvMtaqdSarnJ2bVwvjiCS+yPFc1BPyWHMPdfo8A3junHYprTYRG34lXbcdMvHjrNP/oOPBYM1GL3cx/Qbx2s9glE2k5xTQDM520z9Jc4B3zaTOS0SSuH+S+z3IXz16rQKQnC/vlwSfkNpWVbwLWlIyWjovGwFnhBm8IdUYWZoavmQhZ2RiYRNPQkFkUfDIBTYS8zXpc/RERMYLsdudPMVmKza8JVaT31m7BNry
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:42:27.7548
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ef60ede-2ee2-4229-5afe-08df5b0513fb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166C9.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6347

Seven SEV failure sites terminate the guest with the generic
(SEV_TERM_SET_GEN, GHCB_SEV_ES_GEN_REQ) reason pair. Since the GHCB MSR
termination protocol only conveys a 4-bit reason set and an 8-bit reason
code to the hypervisor, all of these failures are indistinguishable from
the VMM's point of view, which makes triaging a dead guest harder in
environments without a working console.

Switch each generic callsite to a specific reason pair so the failing
component is identifiable from the termination code alone. The five #VC
handling failures (decompressor, 32-bit boot, MSR-protocol, early boot
and runtime) share a new Linux-specific GHCB_TERM_VC_FAIL code as they
represent the same failure class, and the GHCB setup failure in the
decompressor's #VC handler gets a new GHCB_TERM_GHCB_SETUP.

GHCB_TERM_VC_FAIL complements the existing GHCB_TERM_VC_NO_GHCB, which
names the narrower case of a #VC that arrives when no GHCB is available
and whose exit code is not one of the few handled in that state. That
site already reports a distinct reason and is left alone.

startup32_vc_handler(), the #VC handler installed by startup_32() on the
32-bit boot path, writes the termination request to the GHCB MSR by hand
and so spells the value out as a literal: asm/sev-common.h declares C
types and cannot be included from assembly. A comment names the macros
the literal is built from.

The remaining site, the protocol negotiation failure in setup_ghcb(),
uses the architectural (SEV_TERM_SET_GEN, GHCB_SEV_ES_PROT_UNSUPPORTED)
pair rather than a Linux-specific code: reason set 0 already names this
failure, sev_enable() in the decompressor reports the same pair for a
failure of the very same sev_es_negotiate_protocol() helper, and a VMM
can decode it without knowledge of Linux's private reason set.

Signed-off-by: Kim Phillips <kim.phillips@amd.com>
---
 arch/x86/boot/compressed/mem_encrypt.S   | 12 ++++++++++--
 arch/x86/boot/compressed/sev-handle-vc.c |  4 ++--
 arch/x86/boot/startup/sev-shared.c       |  2 +-
 arch/x86/coco/sev/core.c                 |  2 +-
 arch/x86/coco/sev/vc-handle.c            |  4 ++--
 arch/x86/include/asm/sev-common.h        |  2 ++
 6 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/arch/x86/boot/compressed/mem_encrypt.S b/arch/x86/boot/compressed/mem_encrypt.S
index 32f7cc8a8625..961d6e3bdebb 100644
--- a/arch/x86/boot/compressed/mem_encrypt.S
+++ b/arch/x86/boot/compressed/mem_encrypt.S
@@ -164,16 +164,24 @@ SYM_CODE_START_LOCAL(startup32_vc_handler)
 
 	iret
 .Lfail:
+	/*
+	 * GHCB_MSR_TERM_REQ | SEV_TERM_SET_LINUX << GHCB_MSR_TERM_REASON_SET_POS
+	 * | GHCB_TERM_VC_FAIL << GHCB_MSR_TERM_REASON_POS. Spelled out because
+	 * asm/sev-common.h is not assembly-safe.
+	 */
+	movl    $0xe1100, %eax
+
+.Lterminate:
 	/* Send terminate request to Hypervisor */
-	movl    $0x100, %eax
 	xorl    %edx, %edx
 	movl    $MSR_AMD64_SEV_ES_GHCB, %ecx
 	wrmsr
 	rep; vmmcall
 
 	/* If request fails, go to hlt loop */
+.Lhlt:
 	hlt
-	jmp .Lfail
+	jmp .Lhlt
 SYM_CODE_END(startup32_vc_handler)
 
 /*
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

