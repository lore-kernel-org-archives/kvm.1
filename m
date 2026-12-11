Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167415;
	b=qb3oc/zcYKeu43o2O9EIJNzqflAC4hgbYqdc9g/60S0oWsyTo4oUAZ65w4o+2bZMyuMG
	 xfbsDYk0yq4svUmK+EFB66aX/Nkuh86dnDy+IbWWCoXG37YWIWJpIC1W08mLU5L9W0gdt
	 XYVNnVyDkTY2ppGd/A6l9bCQV+meGcU5mFl+GDLob0iLEU3/hbM7EIYzgFAYDzbWBkeWl
	 RhTBYxNoZZQrUZZQhWqVeTooFSDEqzgf+4+iIJl3SVRycPxeExSu5Sm8UJ3JS7gRlLJtH
	 AC2QoEoioVUdvwok5tMtvvXoiifxHlGXqAZTeiCjSoHRAVXhzomSbpiS+5DUmA/Nzkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167415;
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
	bh=wLusZwO1Xf5z3k4Tj81EHswViQyEEldX/YQriZOrA3s=;
	b=IuWBl2AJnputiQsLjiYerCkgbf/joeL6+VepzRgt6q4UOV664Ncb7pvDZVDtF4hYsPBw
	 jnVAeLOXZH0yZKPmX+s2Khfd0wVMENICy1weUpRvKa8WizccWovGnDq3xCjJed0zj1hjL
	 AU2dlk4+FHNbshCQtccPPApp7B6NAZycj4dinbLT4qHfar/XSwet2qip1zOgrRUGASS54
	 XZ/a4nKvZ3KM07a0A6J4cL9SbAwDISJcE2T+19M4gCX2w1rJ1t4LKdS8FR95w0Lb86Lpe
	 jflskQd4LSyWZACNzPtNJizVtxLnlcPRdaJ3hMYatwjy2hDqV6jdWvDKlVpn85BV19A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=duIFM0IX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.20
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013020.outbound.protection.outlook.com [40.107.201.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55ADB606A32F;
	Sun, 13 Dec 2026 13:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55ADB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=duIFM0IX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KeLXnSpQQB5dGkFrx8P+32zt/DsWVHJZOp5oYFu/qmamU2qPlvapwQVCt7cO2D7JKSlFunR6W5ptkIBGjkkD6cT2g8Dpc0p1FmWfK0520hsazaFpDC4V/fH1AuwlbGsPjPQRbXK2lxAUp9OHmHhfrHIbn+/kuxs+8Tle1Su/ign94lR9k291Up1RB2a7GyDzfxnjK69p/k20qC7t62i3NIwzkmqx3sve31iYgkQNTIpwgbTiAHbP33HlEkYh14MHGvGXN4njWaK30ehZfEMv/Mg0KP6ccDQgJAFr1c7en1QqD7J3+eiDu8TQe0S0vYUOJsyskxa6lJ7czo0mNx9VbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wLusZwO1Xf5z3k4Tj81EHswViQyEEldX/YQriZOrA3s=;
 b=yPNytfQe2QPOoJBsd8wYWJUvOgIuELm0eO37rA2BPOQ85iDC563pbIA41drxOmpQlzH7Fez8SSHFnnE0yrizTt9qoBQJqsp5py4Br7OoTOkH1Sh6y+jkmPHasreWqslO2m16VkC/f/NqP6OCzNWGz58OBwwmoN5/EpGISukqMnJsp1Th2Ss/lNEXR93TAUC+F/qXD8nK+c8tkz9QV8XFER2OmzhHIJcki9oLdCM+Jw2zAIQ63RhfLd/TGBN9fNkf97Oupnu4OEiWGdZBjGuuGnkEVWLz4/TETWiCpNCZuSdwDZTk9Ui391AyN9nxmWf6xeZJwCYEnDN5dlnFjA4pww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wLusZwO1Xf5z3k4Tj81EHswViQyEEldX/YQriZOrA3s=;
 b=duIFM0IX3xCTsF5WuyBpXunmEhFg74CBL3QLgU3NaPKrN+YBj7whr/E/AGvsrToJBZpMrno1nU/I9QBfrN2eR+9Pa1pDbEc7BidhIWpvso6TFalaAO4lsOwycYSIEIB9wEzy2At28e08h1eF3vSwDDaSgAkuULdfaE/koNaHxP8=
Received: from CH5PR02CA0014.namprd02.prod.outlook.com (2603:10b6:610:1ed::18)
 by BN7PPF9E4583E15.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6dc) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Sun, 13 Dec
 2026 13:10:01 +0000
Received: from CH2PEPF00016D4A.namprd02.prod.outlook.com
 (2603:10b6:610:1ed:cafe::4f) by CH5PR02CA0014.outlook.office365.com
 (2603:10b6:610:1ed::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:10:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D4A.mail.protection.outlook.com (10.167.244.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:10:00 +0000
Received: from dryer.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 12:44:14 -0600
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
Subject: [PATCH v2 2/3] x86/sev: Report distinct termination reasons in do_vc_no_ghcb()
Date: Fri, 11 Dec 2026 12:42:42 -0600
Message-ID: <20261211184243.149740-3-kim.phillips@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4A:EE_|BN7PPF9E4583E15:EE_
X-MS-Office365-Filtering-Correlation-Id: b104dd8d-f3e8-40cb-e2ea-08df591a64f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|7416014|376014|82310400026|18002099003|22082099003|921020|10067099003|261022075727099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	VhZFY7gRyMzRy6jP7m/uYeH//0EYKVfwxNdS4naJk4sxPblIcZurE6eD5fCTqqCdVCIwbsAfyLEDaWUVOhuxjn1ilJqJhaeO8r5KBUq5e5RrreHXHnrJLiK0Ds+/GrskgGom9ScF40Bf96Q7crZTp/N9xO2apb2GtsQfxq/MJsx3YQpozaexTexVsXvElVFsOBHMIQ+5bxcn6vKvWouggNmovnBIavSTGqlg7nYy5wzMa7SLJOvMFVNzToQ6MGUEs4WyJwXSBbtjszJo3pFjAr+Fdkg17TU3HhBDj48+dqa5un8XSD51JsEsA5+429hT/DGO5jYJHCu3TlqEhGKE3ZSPic8E4MHYC8PIezGKelxMLuD7q5GkuvdH8NGoqKpYxHar4frutlEC84e7i5tqBxG056/bZjUdY/5aVy9RoRmlPHR30Ns1GQmG8PC4qf7IMdZbWd6dw2PhwocQeDnbWXK9nUICTFWben61lQ/TJzOfzY2W8GaydSzYYUGW4JPoB3fNoviihRtsYyNtY9v7si2T2NlkEnqhVh2bi7XvPQfaij0bfjg7eJ5NSULkjZHyWv3N5yrQNkgd31e+0JEL403mozaf8aH2PN6pssfS3q3m/R6D5RfYdy4P2In+kgW7g+dnXAL2o94HWzJ7djNicgIZU9aAHuEW+G/jO1W9G/Fu8deBoRdeGv/ArkV0i7pI2W8q1hrgIE8yNxaHl0qFQyDI0hR/9W6bg4+Gq/MTpXf5AWFXrVMWY1yqTwPvGtVP
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(7416014)(376014)(82310400026)(18002099003)(22082099003)(921020)(10067099003)(261022075727099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	QrDg/Xg4qf2wupuWew2l/r9NXtPiSr4I61zHEwxT9YNjE5IN9y/8TYmHST4AMowXvnNoGKfVEtcVA6sxLVNn7ILP1jXrk7rWvNEie7H2Oz9DdwVmDCGb7EDcigXamfZjUNmmGb3Lc+GmGl9gepS4MC4HuyU7EmmlPNbsaCastQbrwzkbm+yFSB82bnJs2d2r1EX68uUYGc+kaKtW+6XMCcAM1iPIHYBnIHFZ7alJtDHIEPNlAAEZvX8+3F2UKMp08TPVMDXenq3f3Yr8tctIoG6ebB3LCsSNS4CIBV0YbCVPtgXt0V8JkzhEE5KG43gudOQg8j2Ea8AW1tTmVjgLA9amEvp1/n5HyscG7jigpSMMv5I6a4NsdF7sFgZVtsdCTzevyWfMRoCZ6yJO11SNt9vrTznSAo4eK/aM97HnNRyR0qW9KDBnHkxBKniAba6A
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:10:00.7462
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b104dd8d-f3e8-40cb-e2ea-08df591a64f9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF9E4583E15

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

Signed-off-by: Kim Phillips <kim.phillips@amd.com>
---
 arch/x86/boot/startup/sev-shared.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/arch/x86/boot/startup/sev-shared.c b/arch/x86/boot/startup/sev-shared.c
index 1e4fef117171..9ffe04dfb28c 100644
--- a/arch/x86/boot/startup/sev-shared.c
+++ b/arch/x86/boot/startup/sev-shared.c
@@ -470,14 +470,14 @@ void do_vc_no_ghcb(struct pt_regs *regs, unsigned long exit_code)
 		goto cpuid_done;
 
 	if (ret != -EOPNOTSUPP)
-		goto fail;
+		goto fail_cpuid;
 
 	/*
 	 * This is reached by a SEV-ES guest and needs to invoke the HV for
 	 * the CPUID data.
 	 */
 	if (__sev_cpuid_hv_msr(&leaf))
-		goto fail;
+		sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_CPUID_HV);
 
 cpuid_done:
 	regs->ax = leaf.eax;
@@ -502,16 +502,20 @@ void do_vc_no_ghcb(struct pt_regs *regs, unsigned long exit_code)
 
 	if (fn == 0x80000000 && (regs->ax < 0x8000001f))
 		/* SEV leaf check */
-		goto fail;
+		goto fail_cpuid;
 	else if ((fn == 0x8000001f && !(regs->ax & BIT(1))))
 		/* SEV bit */
-		goto fail;
+		goto fail_cpuid;
 
 	/* Skip over the CPUID two-byte opcode */
 	regs->ip += 2;
 
 	return;
 
+fail_cpuid:
+	/* Terminate the guest, blaming the CPUID handling */
+	sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_CPUID);
+
 fail:
 	/* Terminate the guest */
 	sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_VC_FAIL);
-- 
2.43.0

