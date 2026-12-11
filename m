Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167385;
	b=cewU11IPs1Vd+OaE286QjkGiMD66kpwXZHh7lWtYrrBOEZYX5G7qWb1shZtIx2CoFUbg
	 9zAAm9xGN6ivnYGjUk25kQDCZs7BsYRx1BpxVu4xW+ZMe8r/uXTw7nmTCex6reolP8zMZ
	 HMP0fRGHl3i+VpoP2IDyTJBj+7BR/8l4pU1iYZyvghNUAZOsxBHYXOmkE1uXDDGBzcmrA
	 t0sNoN4Y/3q0xjphf4t/pKtNCxe1fXF9ExhB0SZU9ft5WTSnnkM/e/jCjHGvZ7ccdl/Xg
	 1KWY8ozur27XIPPJ+hhtF+0GNPdwlq7L/itxJP1SsKctULqecXoI9A3c22zqTQHNdyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167385;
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
	bh=7XzbrxM5m+53XPp7rAMdJ3OQmiKbqHRn5td0CQnCuD0=;
	b=BI0n4YLZyYDDC6+joCp+Iu0D3CN1o9V4EwsEvZOMeTW+6oVyRUb1P5nORZSX8DI9GuuQ
	 oRIyA/7wDECnPjWKdG07+yLzwieFBsM1+4YfeJVruqCg0l1Wwg8ulrwBX/LXAvpFV4bPt
	 Uiaov+A8w5IdOtsZepYO9/w/OEY5YK4aDwhavLyq2AmVpC9DfaWTilqZyYkTDmlhjbJ01
	 YLSu1k6vIpewOZSV0Fh+0DhnzP3Qu8yth/SXT8zmSbw/gS42fnAE9GqDnxxocTP1AyQ3J
	 jeUFZpad+nNrSZ24QdDZV2j80rAG+aJZRhQHpCHpypsPm2cieY1aWK4HEb94mHDu/aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4tglJJ32;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.44
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012044.outbound.protection.outlook.com [52.101.48.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEC8606A32D;
	Sun, 13 Dec 2026 13:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEC8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4tglJJ32
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R+p36tDDrxe3oAww6Ux74BjyhQthTIvhzYD0d+oBUqrCW3BOJL3ul/38h8yvTijIB1hQcPzhZMNa/IeiG4vVpM/rQSnwd/O7VNHH4wkUkjPX5lMTxxRfvp6cKlh/wzv/OSF4eUjZEnxoFleRftRTh3XmB3MQip0QLIyWnQTQ/AyNGT3g5SO1MG3r9zYta/Zm/WetjjbJq0/vAiYG6J1mBJIJRBhTjofqEivn1I2fOtq5T/8392VxWXEJDhjEXrozNjtrCk6cxEOPE+P+4kmgP6VB2rxlg3qhcBDUi+m8VMkm7zIP6SQwuKwSNYaVI8TKZF3zWYfrEjBINTpx56go1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7XzbrxM5m+53XPp7rAMdJ3OQmiKbqHRn5td0CQnCuD0=;
 b=VastjOr6pFtnH/E7fAWMYeNwgyeTsH4dY91I6PafqWgpMA/IGvZ/Z+IT+yFrhpTP1npILI/gQ9s6XtWaTKOh5hxAjtq8Rctu/a5HGxG7w1EFdYKP8R8Oqa+hJItOxS96uaTP9kSs6S6FENu3QvB3UWUijvDsJbAYV2HAnFZhqTpHiGkmdyfwHAJLKjQlvnRoYv7mdsrf1cLfy6daxdxPSU3uw+2BlkqB6ILEw59vvjUKlSZA1c4DUd9/fSrvZfDhLSPwoXdcW3adt4EvU1dRRga36o1qUf5bWq0Fc3r0EhdjLmFGwoWMtBw5PxaHZRvwAyCuRFoQ/VpKTrJ/u7noBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7XzbrxM5m+53XPp7rAMdJ3OQmiKbqHRn5td0CQnCuD0=;
 b=4tglJJ32rK3dImviFlSF69730NUrdatqm4AFchl8S0TbND135wzKKlH59CL4ffPERajFCiMgd7GF4y2APlVTQnmWWBThxFBGChtwM09+GqJ8l9DKtgkoIksvt9tfUAZzz5zZdc91Da9SFvsH8dg0Oew6K0G2bEybS/R6EbBJues=
Received: from CH2PR11CA0017.namprd11.prod.outlook.com (2603:10b6:610:54::27)
 by CYXPR12MB9388.namprd12.prod.outlook.com (2603:10b6:930:e8::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 13:09:40 +0000
Received: from CH2PEPF00016D4B.namprd02.prod.outlook.com
 (2603:10b6:610:54:cafe::55) by CH2PR11CA0017.outlook.office365.com
 (2603:10b6:610:54::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sun,
 13 Dec 2026 13:09:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D4B.mail.protection.outlook.com (10.167.244.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:09:40 +0000
Received: from dryer.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 12:44:39 -0600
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
Subject: [PATCH v2 3/3] x86/sev: Distinguish CC-blob failures from generic SNP-unsupported
Date: Fri, 11 Dec 2026 12:42:43 -0600
Message-ID: <20261211184243.149740-4-kim.phillips@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4B:EE_|CYXPR12MB9388:EE_
X-MS-Office365-Filtering-Correlation-Id: e061081f-37c3-4b5d-917c-08df591a58f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|921020|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261022115727099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	7uExb8w7nr8qQCpZeQ89GDuAj4SRrgLKXB/ebr3wbnwTehH78DGxauedZY/+d9TvZN2e6c1jpGFTrh2XlDYspTf5NQ4le2FD3p1lJkkNCq77CVNsGyFCPEVZKwjIr4JfPFiNRoLDqENmxMEYmYwRicYS8LTb2z7iJCWsgZamU2742lodzWhQ7WVN/Fjfpf724qle6OQGcdrtBBlTigdi8hnYKwmIhI58sFlu0U3652RkJb/QGvNgPZuBH2/TuL0zT1gOd0EXFOTxYt3/rjv3fatnm8ukn+xiC+l0nck0kOwh5lc5e2ydbHGUQ0QxiuCIG5cBUlAsHffS89w0alp+/MEULfKU2Kel9cK5Ff5JFFzJpkqQeT1gWB4AKPR2hrvMMVuvw1th2GxNJXMPbZkn9+5lDuD0ToSuX9CmEeRyFxgqhW3q5LRnCPx3Uh5f1tZ94jA3giTbKM8trSAy7V1SeIsuUdcFSjyeJchcYT2cMf7v44bNXxktK8yqcup3J4P7V3HiHfpKmV7Sr8al7Fg3dVKyQcEXoih3PUSXPgw4MZkUpqw+Hh8+Kloh4HA0Y9fKp+hLeRmY3HUdEoTZ3boXIeEuiLWUBzb1+5OMucxUzxXwO8PfPQYRCPYfiiBRKTc0XW86jq2QwznfQkL6SeTX/JJ9/e+PU2CKPCtLwE9TMXgvOVKXd44kY4UyihVAonF3vCt7Ms+Clnussds/yXo0YmG9QABdgsqryXWFHgaH/0d5z9g1Y7OLiUnTXds9W2Gk
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261022115727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	g5qkAHCs+IhzLrqiOBy3smX3XU5Fd0BbKdacgBY52e4YnPJvj2uAatVXaWfiyuJyDF1kD7KpSRCOH8G40jm7upbC9Bra6fmbz1x6nlcFGQAtVMYDl7boSlXRMZ4f3aHPthGRoz1OMOH5JNWW43QfH2+JwSeXgw0mbsmQqhKkdvfaBS7fQ+ulye3Yyoi4SBbCH2YojWbT/7tiLLyyWOzDaFhl0FL5+0eS8Qq0OffdRtxsXO61IlDsvr9IG0jBVpEbfFbDKgFrPVR1hkyagwPPOPI7tfFWcXP8Lacr4A5BhcXMuYSiJs5mkxvbibTZfLeg3fvLtYlKrkLyu/ZINEKBt/Pw2Ib/EfOoehx/rEjloNdAcxsu1Ms2TkgNZsnWv56HPZoZyFCCBDcR3QBDyagYcvbR6FTY/arzc61YeklPS8e36nyb4h2NmjENmghEzyOd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:09:40.6050
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e061081f-37c3-4b5d-917c-08df591a58f8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9388

Both find_cc_blob() implementations terminate with GHCB_SNP_UNSUPPORTED
when the Confidential Computing blob they located has a bad header magic.
That reason code is otherwise used for a hypervisor that genuinely does
not support SNP, so a corrupt or misplaced blob - a firmware or bootloader
bug in the guest's own boot chain - is indistinguishable from an
unsupported host.

Add a GHCB_TERM_CC_BLOB Linux-specific reason code and use it for the two
invalid-blob-magic checks. The sites that truly represent an
unsupported-SNP hypervisor, including the CC-blob/SNP-enablement
discrepancy check in sme_enable(), are left on GHCB_SNP_UNSUPPORTED.

Signed-off-by: Kim Phillips <kim.phillips@amd.com>
---
 arch/x86/boot/compressed/sev.c      | 2 +-
 arch/x86/boot/startup/sev-startup.c | 2 +-
 arch/x86/include/asm/sev-common.h   | 1 +
 3 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/x86/boot/compressed/sev.c b/arch/x86/boot/compressed/sev.c
index c6512f2ea31e..2deaf8bfaaa7 100644
--- a/arch/x86/boot/compressed/sev.c
+++ b/arch/x86/boot/compressed/sev.c
@@ -274,7 +274,7 @@ static struct cc_blob_sev_info *find_cc_blob(struct boot_params *bp)
 
 found_cc_info:
 	if (cc_info->magic != CC_BLOB_SEV_HDR_MAGIC)
-		sev_es_terminate(SEV_TERM_SET_GEN, GHCB_SNP_UNSUPPORTED);
+		sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_CC_BLOB);
 
 	return cc_info;
 }
diff --git a/arch/x86/boot/startup/sev-startup.c b/arch/x86/boot/startup/sev-startup.c
index 789e99d38d17..75b40aefb856 100644
--- a/arch/x86/boot/startup/sev-startup.c
+++ b/arch/x86/boot/startup/sev-startup.c
@@ -145,7 +145,7 @@ static struct cc_blob_sev_info *__init find_cc_blob(struct boot_params *bp)
 
 found_cc_info:
 	if (cc_info->magic != CC_BLOB_SEV_HDR_MAGIC)
-		sev_es_terminate(SEV_TERM_SET_GEN, GHCB_SNP_UNSUPPORTED);
+		sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_CC_BLOB);
 
 	return cc_info;
 }
diff --git a/arch/x86/include/asm/sev-common.h b/arch/x86/include/asm/sev-common.h
index 3acd111a6de3..732e99878328 100644
--- a/arch/x86/include/asm/sev-common.h
+++ b/arch/x86/include/asm/sev-common.h
@@ -212,6 +212,7 @@ struct snp_psc_desc {
 #define GHCB_TERM_VC_NO_GHCB		13	/* #VC that can't be handled without a GHCB */
 #define GHCB_TERM_VC_FAIL		14	/* #VC exception handling failure */
 #define GHCB_TERM_GHCB_SETUP		15	/* GHCB setup/mapping failure */
+#define GHCB_TERM_CC_BLOB		16	/* CC blob header magic is invalid */
 
 #define GHCB_RESP_CODE(v)		((v) & GHCB_MSR_INFO_MASK)
 
-- 
2.43.0

