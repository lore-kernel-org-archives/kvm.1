Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167411;
	b=nJeKBkrBRMSzmZSLJMTaH5VKQmLl7MPhJD/tJre5KrQx1l+miglrT9zNI4sbCVWd4nS9
	 TMnSaz0HXcvM2069a/U8591xaycYxGGvqCl9/gUTQoWGkqDdddu5sIkl7n/mhbmqh0oTD
	 w2BWuoYddesucasbxoySye65VV/HQhyYQrmoNmkYa6wzLXM8/aYFD74ItWH3J/PDYedG+
	 fxAP9wHOJ2ymnwaEbCnodWn4DoFYDd8rmxQDYuCKmjZ+cu8i8qMPaX2jVBZRpTBeqXWMq
	 dKm13lbNo9YQLF1Tl9JA8t+8Mh4PO0A5ZXRR6rhQsmJT3gucDO81aJjJBRlQsapDdKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167411;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=GeAnWfHdjXIinpyeTwcho5+Od1C86myW7mr8OmCGnGg=;
	b=RnHO6FpZsTtXHRJv7DIapiGp/aG0swD4JmTHetYsMja8EtmAuuFSvankh2nt4pNP1ieG
	 xvqIQ5p3vKTcdzFXhUWf+LJgOKA6rgQXhG2ym1fX8rXwewtpU6rv5I+tcbQaPHeqVp+BY
	 Qj+U+5t0IUdplSRu/g+DQyADO8WPVqZC3oPUdl4xe4V5taVF8TVZYT9X1X8P4BvZXUE2E
	 o+LnQaUNdLVUvu98QpbPtZnzMQY8NprtkzuU86jAdqinCNN0uLeHHM4qo4zt+p2jz8XP8
	 wtSB4ZxITnt7mS/bM8GYQo3iG7vFRi+aWZ4lTdLUQADzxGAjO6gciEjuIjcT/ZTrvHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jpcah8TD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.48
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010048.outbound.protection.outlook.com [52.101.201.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E101606A32C;
	Sun, 13 Dec 2026 13:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E101606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jpcah8TD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a7Ngz04MVNEaXzozoF5ZSgZNZQU3ZL1ooDEwGSQeni0X8n4HY49pI6mtoTolcqtPTb8+jXKTayZIm9YCHKvfLk48V7Vg31GOIbZ71pTy+gzbCwqKxCUck29r9bQtn3FQRqfV+n8sfGPZUBOIrFHMfYIAXdXbvS0uiWk81aRmjb7vuObmVZND04Rzd2aNvVkWFcV0oD/tULrKteYzxTsoup788pdaer3gySAxGUg0BfIY17QQbqW+gdAYy9dDkWf6zGu5Ea3oLDRtV62d9MfFp/8Hc3GwArBy5+yrQ6z2Q7ReGdKKfQRaPWqV0LD6CPo1xQaGMGMteMmdeh7mAVKecw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GeAnWfHdjXIinpyeTwcho5+Od1C86myW7mr8OmCGnGg=;
 b=HtabC76fTD9hCdgC8HJv2l86kbryGdbO9DOAY4fjAF+yuOTjxjthwTAmqSK5syY2qk9RiGUSe7hTJDrq3zmLycMZ+z0NC4Lh8kZwkFztx9Vygp1wQxDA+5zLnWEWHLL/kWESqW1D2gp8Mc8ZtE6so8Eclw0wqkxriUAth4Sg5kM2rKf0z6MaO7IDa+Jskt6FEq+H9FKiJ/7Kn1tF5sUIqt61P22BC1qC6ocv45Zzcay7uQIuREpTAh0Tq4EAAgK2fU+5pZ7FEGhsBVMwXCnyGh4KA2Xn+1c0VLjnLTK85PPWJFK8IppomatcHfoaJTZNubPp63JB1Cq3eJxNfa7P9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GeAnWfHdjXIinpyeTwcho5+Od1C86myW7mr8OmCGnGg=;
 b=jpcah8TDen2IsOqJetwZMjZt7HLDnPI/qTfLAyNpEajedrtKKeOZ7ZTR0kiSE3OQFX+6e5+59c06bTP/mbQJtPw1125xEc5RpeXmawJjukgvjvfJwLqDOuTG07eLGZ7WtLRWzGojO6WRqDmPIR0Uf8PlfMUhoN2Z1zU2FqVOUS4=
Received: from CH0PR03CA0284.namprd03.prod.outlook.com (2603:10b6:610:e6::19)
 by CH1PR12MB9695.namprd12.prod.outlook.com (2603:10b6:610:2af::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 13:10:05 +0000
Received: from CH2PEPF00016D47.namprd02.prod.outlook.com
 (2603:10b6:610:e6:cafe::30) by CH0PR03CA0284.outlook.office365.com
 (2603:10b6:610:e6::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:10:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D47.mail.protection.outlook.com (10.167.244.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:10:05 +0000
Received: from dryer.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 12:42:56 -0600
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
Subject: [PATCH v2 0/3] Subject: [PATCH v2 0/3] x86/sev: Make guest termination reasons identifiable
Date: Fri, 11 Dec 2026 12:42:40 -0600
Message-ID: <20261211184243.149740-1-kim.phillips@amd.com>
X-Mailer: git-send-email 2.43.0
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D47:EE_|CH1PR12MB9695:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b83b01a-dd8c-4b12-c418-08df591a6797
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|18002099003|921020|10067099003|261022115727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|5023799004|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	K6zuiO7uE4uRhgibp6Q9twBO49fGYl4ao5HE/EJj90rfb6A9m5ORjmnu1HKg/b8gLHdINhe4ZD4p2IAHgpGIVnymdhrsL+tBbTdcC1zmzSSUiftAeR+xkzK7v2r0m/SptgJXQovW7TRyc7MJLkTvO2c6pfW/4Qf5zCChtXNVI4yWKVFNvPce/4tU++P8I3iQ7Db56vOOce2YWOTgzViV7T0/Nj3JhQS4B9VSf8+GVdpDw3HlCaHpjdW27WELEYUa3OheLwrMCGIwFCgDur1M89rsX84pQBGdtG0KA0KH093waVvrRDYwy3EDpitSzHJMp94ZrVLqEyWyByIJOD8jYsJ0uTVc4CC0Wpksy0HHp+A7r5ULcr61j9B0Xv8HemCNCnQu+3HK4Bxlz9vv+2G0Qxx+7teOEyw7qkLJx5XQcGPewJcVcSLXpLjJxLnEOpfGN5hAV2RpDOqFhK87d+VIvZLL/5lkNsDK9MK+Jm2bDuD9xG6TagcGvyh6E7uyjhuSt4igB7pVyWkmXMvFhnA7AZXewFp/sbT8b5ZPb3sAkOuJFo2Z59NrwGUQq7aDDlK79kwllmulJ0q6my3J4eKVT1Wnsi6sDYwZsKWKKCdfd177uHwn6m1PpT/YdVTpYcztLZw1GwuiN8jBYUjFcn30iAmZD2tP7ppIfTWWQ8zfdJCfE5HxuE2skCFqoDWFBrd0Dbj530m4S24N40CKITctOg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(18002099003)(921020)(10067099003)(261022115727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7YX9TiXGdkiWe5qRNzVfFKsY9JDjZ1mUPumu4EmEv1qqydCUHHEpaXVdXDotwLfU+PaXbl4j4bDxR6LDDJd8Uslrqjgp9PifpKgN/nfyFilSMsMSwQtVIQDVcTO6LlrPQ1+5mqplaEexIkxs3inVHgsgYnLKPf/PoTy5IQ3WBV6CtpYsFZpx4fNMxAbpLsx8QkmVqez1DittvvPFmXCBAdgYz79Hm8GOR1ECotDx7gfWxthSF8d/7jhQZXFej42p0KzwDAFdskfMpKj4/J33tdb9332nkRDeTymzGDOJG2Jem4V+N/u4Ll4mmMucPhBIvJd3fPmJ2GvLqVYm7vzeumcHTz/DXTx/jzlFjv9IAifqpiJfgt2B9DyR0aBuwPJ+dQx9KiB2VRul+yv88QyDnoQQOjUlyPg9WauHZjlkXLvv8QuBJnrHoofRYnOJNpeq
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:10:05.1354
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b83b01a-dd8c-4b12-c418-08df591a6797
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D47.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR12MB9695

When an SEV-ES/SNP guest dies early, the only thing that reliably escapes
the guest is the GHCB MSR termination request: a 4-bit reason set and an
8-bit reason code written to the GHCB MSR before the final VMGEXIT. There
is no console, no dmesg and no crash dump to fall back on - in a hosted
environment the guest owner often has nothing but that one code to work
with.

Today a large fraction of the termination sites in the guest-side SEV code
collapse onto a handful of values that say almost nothing about what went
wrong:

 - Six sites terminate with the generic (SEV_TERM_SET_GEN,
   GHCB_SEV_ES_GEN_REQ) pair. A #VC the decompressor could not handle, a
   #VC the running kernel could not handle, a GHCB that could not be set
   up, and a GHCB protocol negotiation that failed are all reported
   identically.

 - do_vc_no_ghcb(), the MSR-protocol #VC handler used before a GHCB
   exists, funnels every one of its failure paths through a single label,
   so a CPUID table lookup failure, a failed hypervisor CPUID fallback and
   a hypervisor lying about SEV being active are indistinguishable.

 - Both find_cc_blob() implementations report GHCB_SNP_UNSUPPORTED when
   the Confidential Computing blob they found has a bad header magic. That
   code otherwise means "the hypervisor does not support SNP", so a
   firmware or bootloader bug inside the guest's own boot chain looks
   exactly like an unsupported host - and points debugging at the wrong
   party.

The cost of fixing this is low: the Linux-specific reason set
(SEV_TERM_SET_LINUX) exists precisely so the guest can report codes of its
own choosing, and the existing GHCB_TERM_* codes already follow this
pattern for more recently added features such as Secure TSC, SVSM and
Secure AVIC. These patches extend that convention to the older, more
generic sites, except where reason set 0 already names the failure.

Patch 1 replaces the six generic callsites. Five of them move to new
Linux-specific codes: GHCB_TERM_VC_FAIL and GHCB_TERM_GHCB_SETUP. The four
#VC handling failures deliberately share one code, as they are the same
failure class observed at different stages of boot. The sixth, the
protocol negotiation failure in setup_ghcb(), moves to the architectural
(SEV_TERM_SET_GEN, GHCB_SEV_ES_PROT_UNSUPPORTED) pair instead - reason set
0 already names this failure, sev_enable() in the decompressor reports
that pair for a failure of the very same sev_es_negotiate_protocol()
helper, and a VMM can decode it without knowing Linux's private reason
set.

Patch 2 splits do_vc_no_ghcb()'s failure paths, reusing the existing
GHCB_TERM_CPUID and GHCB_TERM_CPUID_HV codes - no new codes needed. The
two checks that reject the #VC before any CPUID work is attempted keep
reporting GHCB_TERM_VC_FAIL.

Patch 3 adds GHCB_TERM_CC_BLOB for the invalid-blob-magic checks, leaving
the sites that genuinely mean "hypervisor does not support SNP",
including the CC-blob/SNP-enablement discrepancy check in sme_enable(),
on GHCB_SNP_UNSUPPORTED.

There is no functional change for a healthy guest: every modified site
already terminated the guest unconditionally, and only the reported reason
changes. Hypervisors that decode termination requests will see new codes
in the Linux reason set; that set is explicitly reserved for exactly this,
so no hypervisor can have been relying on the old values to mean anything
specific. The one site that stays in reason set 0 moves from the
catch-all GHCB_SEV_ES_GEN_REQ to GHCB_SEV_ES_PROT_UNSUPPORTED, which is
the architecturally defined code for that failure.

Changes since v1 [1]:

 - Patch 1: drop the new GHCB_TERM_NEGOTIATE code. The protocol
   negotiation failure in setup_ghcb() now reports the architectural
   (SEV_TERM_SET_GEN, GHCB_SEV_ES_PROT_UNSUPPORTED) pair, which already
   names that failure in reason set 0 and is what sev_enable() in the
   decompressor reports for a failure of the same helper. The series now
   adds three new Linux-specific codes instead of four.

 - Rebased onto current master, which gained GHCB_TERM_VC_NO_GHCB (13) in
   commit a7505e93b280 ("x86/sev: Handle DR7 accesses in the #VC handler
   after GHCB teardown"). The new codes are renumbered accordingly:
   GHCB_TERM_VC_FAIL is 14, GHCB_TERM_GHCB_SETUP is 15 and
   GHCB_TERM_CC_BLOB is 16. GHCB_TERM_VC_NO_GHCB names the narrower case
   of a #VC arriving with no GHCB available and an exit code that cannot
   be handled in that state; that site keeps its own code and is left
   alone, and patch 1's commit message now says so explicitly.

[1] https://lore.kernel.org/all/20261117223257.748178-1-kim.phillips@amd.com/


Kim Phillips (3):
  x86/sev: Report distinct termination reasons for generic requests
  x86/sev: Report distinct termination reasons in do_vc_no_ghcb()
  x86/sev: Distinguish CC-blob failures from generic SNP-unsupported

 arch/x86/boot/compressed/sev-handle-vc.c |  4 ++--
 arch/x86/boot/compressed/sev.c           |  2 +-
 arch/x86/boot/startup/sev-shared.c       | 14 +++++++++-----
 arch/x86/boot/startup/sev-startup.c      |  2 +-
 arch/x86/coco/sev/core.c                 |  2 +-
 arch/x86/coco/sev/vc-handle.c            |  4 ++--
 arch/x86/include/asm/sev-common.h        |  3 +++
 7 files changed, 19 insertions(+), 12 deletions(-)

-- 
2.43.0

