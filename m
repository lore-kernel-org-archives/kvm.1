Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378143;
	b=xu9lFG4r78E6nWfr7WEWdGWVnfCVo1WUD8AG96QG9OgcUytt/5Ai1/LzMonbbYMh1+X7
	 AbdME9apP41+9tN1vK2q/rlUcVLga1is6mUoVN2FN0sDPL8CAJxN2eLp2YjsiG09xKVbi
	 t7fodt1JFDZQPxIfQPUQzYjFPQs4a6q+YnMSV0KaCLCrL4gL+tjTsBZYYZYR1boZKgEn6
	 C5CWL9B1Tid9fqEXRe3m1NPf14GBHFXldkdgKvB4MWt5kogKnfiVQ40iexq3NlcmlH9TG
	 3nX85g9HBjh32oba3wRCg4pRwB3olb+fLL6wyFFgXgWguhjjkDfIhyntjjSVyQ3s0zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378143;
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
	bh=jwS3rwo2tNttThDT4aALmBWDzGDv9wR/LzzjLIyX1cY=;
	b=AaJKNebHwxAw1WlMkAtKkD1Lby684sntU0ewa9iYTrb4Ks0RThzHVlkWlQursmvl1VwX
	 pbQXzzEb7lbIQDiuE5Px3pZ0d+fn9RNBaGLEV8+zDPzwBAOXpKb6fewu4eFhsolAPnY3X
	 8Uquau3Oy68Sn8HcyyoH7G/i10mQvIRYhw585LtEv0eXciEdzaScHKZtznUBEu4jX5Jnb
	 fsSEPt2K+rW3GneEBAkfeUly4DL9aYgAVeA0Qt/kCGGNyYXyaQ4NPIxozLjeRoEma31oZ
	 Ur0m/UAn3MTCTI8ztTxrTnS8SfTNnilAjz1YkEL9ZYhzKIkfOCfe/XGq9uLsmallEPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JnmC8UUw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.35
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011035.outbound.protection.outlook.com [52.101.57.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73012606A31D;
	Tue, 15 Dec 2026 23:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73012606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JnmC8UUw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yZ/XgZcrUUS/FWdQ+j1DBupgoySUPDbID5zUMYq4Lzb4RrpRR1ubUFV7AczTPms9/IvOLx/XSBFDH66922mFkrx7WDlgxgSB2u+KfqiJAFu2MM7zyjUxbgK8a0lNLvW9WcYLJQuVTJqBN6pK+rNly9y1kHH09pOcU5p+R2XLifvZj5SwqkdMS0qSO8xv85HLjtGxGle71lm5Gs4E54GydH3zwnaDP15bxMhcinWnLTGk3UZ8FU5JKOVYQ/FYDN++aAWV6+th7xBrZJnlpxSxFOuXwLhvxo4CuAzlud96Q/oV8OKmps400fiZMBi2ngTWXQxH+0RkQcbN2nF/pvMdCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jwS3rwo2tNttThDT4aALmBWDzGDv9wR/LzzjLIyX1cY=;
 b=ZruDnDq0njvtg3xAmKcgaBr6fCuYoLB2ojt1xIubx03rGq6u7OVbuRTzr+0s0nxJMNKRcanqBST297pJc5nJrP/lmxdP5nyV4ujp+igVC+4o2t+Otyn0a3neMT0YaFZ+UYnRziRSadeD7mXs7CRhvA8RKds/ZwtJlAPc8Y+Cx9mXlNfJyaPcDXG7F0HfqJ22KPLOD+V6l/m0SWNBqRZ/8vC5wHDO6Ka3b6qBgaQirMacRlqw6OkfymDhdBFg0MLmYWrEDmnZY239cIPRlp4JeYoAHCaC7vNw//HhnEin0i2q3t/pVnqkhckDkpH4AU8sYf7vheaHpbdkKQnUhogSjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jwS3rwo2tNttThDT4aALmBWDzGDv9wR/LzzjLIyX1cY=;
 b=JnmC8UUwwi77Wdis5H/aaqTD2WYRWMIuQTI7GtuPxVTGGQD0EqFqsJf59WcVzfcd5C+79YRAiXNEEVmYe+IrwLsTgzmIdo1H+VXzTaXXdNKLa2E181UajLMZ49gSOcdZ7NE32fNtv3NQ+m+72Z0nbWdAfx5sjR2WbzmT0vdlDIs=
Received: from MW4PR04CA0069.namprd04.prod.outlook.com (2603:10b6:303:6b::14)
 by DS6PR12MB324412.namprd12.prod.outlook.com (2603:10b6:8:498::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 23:42:18 +0000
Received: from MW1PEPF00018893.namprd03.prod.outlook.com
 (2603:10b6:303:6b:cafe::ab) by MW4PR04CA0069.outlook.office365.com
 (2603:10b6:303:6b::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 23:42:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW1PEPF00018893.mail.protection.outlook.com (10.167.249.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 23:42:17 +0000
Received: from dryer.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 17:42:15 -0600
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
Subject: [PATCH v3 0/3] x86/sev: Make guest termination reasons identifiable
Date: Tue, 15 Dec 2026 17:42:04 -0600
Message-ID: <20261215234207.841214-1-kim.phillips@amd.com>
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018893:EE_|DS6PR12MB324412:EE_
X-MS-Office365-Filtering-Correlation-Id: 282008b7-35c4-4d8a-ea07-08df5b050df1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|82310400026|376014|7416014|1800799024|18002099003|921020|10067099003|261022075727099003|261021121427099003|261021123027099003|261022115727099003|261022105027099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|6133799003|56012099006|5023799004|11063799006|261009223027099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	Ql25Ll9VoPnsM2+Fqnji5wqKCtAoLrrWKxYk0mzke51BNJSqgIFNG/ufcTT7fBXzBphLAvqSTVrjc/neRO6NfwQtwEG+mlRcu/QHnYgAGkDLSDa+XYXM3rIo5zCz592rUuepnupFMAN8JIV+5ZTDm1GKz8VDQDFcviqsyHb1wMnaTOwvY/C8mClUidcEiTUxxELz6IGSXp5U5wDj+qcfsgpVEWsX6f2rauoQaUYs1vXeg++mzhjPbWLhi5uiycDH50hNFrV5UBRwSowpb1p0QsrGSdI6JHKcynqn5Irpz1r4nDNL1GQiUw5zlQChrVJ0DGXbqAlRWPFfUM7xYZ0dcbMz4x90u11TVbN0ANwzoVxatm+PazcbkN6ARc9kzcoht9FstqMeaFXpEEEzVrsK83p9pycrDG1m6XVyInsiMTsMXzGiMV7mOoMCOB7cni3rMoZIa0cr/0tnnvkdR9lv7W85Y4ho1N8nhuhsOd5KN07fpA6Waciu3prGcH3OYXibFDv6JJADBB9I0TTxnwg5ynTsrha/f1bqxMVVySkIfWmET/9UrJ8Eysa1cOaTcY2+dKfUG7WGY1ZVJJgLqAbm72h3pxbaHRYMfmULAg5r706vzz0P1TAvQ4zbN590NjhXW+73yiVy2k6Fia2Ai3gxIS8lTsTWFFgZjED2nlGwSO1WglcojbMZu136CpayTfuAmUFFVu8p1b/yT0kPO2lnmg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(82310400026)(376014)(7416014)(1800799024)(18002099003)(921020)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022115727099003)(261022105027099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(5023799004)(11063799006)(261009223027099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	5txzjbKA8wtZWbiD4oG98IHqNTATBIvtkK5yRwRth8k8TMj0+N8HFyO+8yMn6kpWpg/avmvmdVN1d/5/ijezPbHeG1tyQzJ0gAnBvjClhDe1B47pvL2orGocZgqigEzp1MiCEbhlVhzLIEQsNT9NhkgxWvkSPQxKPBms9Mj3aado0quM/kQB1stvPb0atG6Kwa8hZL9O39/p2mP49eWZRBDq4SZUFZGRXXNtLhnouw4GLThbKvK+gqWaWOAsh6t5TXSen+aAeS09F3MDwYz6VbpAY0Iodld97d73oKPlyDWfx9wS+k+/DPXUHhMweP2yTVyW9Zp51xwTyjkbOUGu8qeyj2+TaxSo/EV2XGj8vx5pyYKKU/UW1TzPDk3SwMROoeXF1SH7jCRJ8D3rSUHKqhY9iB1kHt9vjPz2mJmRD+7gNw9Y4HDKvwO7UyIzGwah
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:42:17.5377
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 282008b7-35c4-4d8a-ea07-08df5b050df1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF00018893.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB324412

When an SEV-ES/SNP guest dies early, the only thing that reliably escapes
the guest is the GHCB MSR termination request: a 4-bit reason set and an
8-bit reason code written to the GHCB MSR before the final VMGEXIT. There
is no console, no dmesg and no crash dump to fall back on - in a hosted
environment the guest owner often has nothing but that one code to work
with.

Today a large fraction of the termination sites in the guest-side SEV code
collapse onto a handful of values that say almost nothing about what went
wrong:

 - Seven sites terminate with the generic (SEV_TERM_SET_GEN,
   GHCB_SEV_ES_GEN_REQ) pair. A #VC the decompressor could not handle, a
   #VC the 32-bit boot path could not handle, a #VC the running kernel
   could not handle, a GHCB that could not be set up, and a GHCB protocol
   negotiation that failed are all reported identically.

 - do_vc_no_ghcb() and startup32_vc_handler(), the MSR-protocol #VC
   handlers used before a GHCB exists, funnel every one of their failure
   paths through a single label, so a CPUID table lookup failure, a failed
   hypervisor CPUID fallback and a hypervisor lying about SEV being active
   are indistinguishable.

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

Patch 1 replaces the seven generic callsites. Six of them move to new
Linux-specific codes: GHCB_TERM_VC_FAIL and GHCB_TERM_GHCB_SETUP. The five
#VC handling failures deliberately share one code, as they are the same
failure class observed at different stages of boot. The seventh, the
protocol negotiation failure in setup_ghcb(), moves to the architectural
(SEV_TERM_SET_GEN, GHCB_SEV_ES_PROT_UNSUPPORTED) pair instead - reason set
0 already names this failure, sev_enable() in the decompressor reports
that pair for a failure of the very same sev_es_negotiate_protocol()
helper, and a VMM can decode it without knowing Linux's private reason
set.

Patch 2 splits the failure paths of do_vc_no_ghcb() and its 32-bit
counterpart startup32_vc_handler(), reusing the existing GHCB_TERM_CPUID
and GHCB_TERM_CPUID_HV codes - no new codes needed. The checks that reject
the #VC before any CPUID work is attempted keep reporting
GHCB_TERM_VC_FAIL.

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

Changes since v2 [2]:

 - Convert startup32_vc_handler() in mem_encrypt.S, the #VC handler
   installed by startup_32() on the 32-bit boot path, which was missed in
   v1 and v2. It writes the termination request to the GHCB MSR by hand
   and so was still reporting the generic pair via a bare 0x100. Patch 1
   moves it to GHCB_TERM_VC_FAIL and patch 2 gives it the same CPUID
   split as do_vc_no_ghcb(): GHCB_TERM_CPUID_HV for a failed
   sev_es_req_cpuid(), GHCB_TERM_CPUID for the two SEV sanity checks.

   The reason codes are spelled out as literals there, with a comment
   naming the macros they are built from: asm/sev-common.h declares C
   types and cannot be included from assembly. This matches the file's
   existing practice of hardcoding SVM_EXIT_CPUID as 0x72. Shout if you
   would rather see sev-common.h made assembly-safe instead.

 - Patch 2: rather than v2's second fail_cpuid label and an open-coded
   sev_es_terminate() call in the middle of do_vc_no_ghcb(), track the
   reason in a local variable so the function keeps a single termination
   point.

 - The generic-site count in patch 1's commit message goes from six to
   seven and the #VC failure count from four to five accordingly.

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
[2] https://lore.kernel.org/kvm/20261211184243.149740-1-kim.phillips@amd.com/

Kim Phillips (3):
  x86/sev: Report distinct termination reasons for generic requests
  x86/sev: Report distinct termination reasons in do_vc_no_ghcb()
  x86/sev: Distinguish CC-blob failures from generic SNP-unsupported

 arch/x86/boot/compressed/mem_encrypt.S   | 34 ++++++++++++++++++------
 arch/x86/boot/compressed/sev-handle-vc.c |  4 +--
 arch/x86/boot/compressed/sev.c           |  2 +-
 arch/x86/boot/startup/sev-shared.c       | 13 ++++++---
 arch/x86/boot/startup/sev-startup.c      |  2 +-
 arch/x86/coco/sev/core.c                 |  2 +-
 arch/x86/coco/sev/vc-handle.c            |  4 +--
 arch/x86/include/asm/sev-common.h        |  3 +++
 8 files changed, 46 insertions(+), 18 deletions(-)

-- 
2.43.0

