Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506823;
	b=FmaOfOfFh5p+5nUcLuV+wM4SRGUQWDBvcpAaYaPSxKYsp4K1zT0zqevtxKYpeL+Vt55Q
	 UmsS6f24+yygc3b9uvbfZfZxPkZGtkrB/cjhhh5621JjH5PMwq9MnjgqkkOJ72K6cWYHJ
	 DtrImrvqCOoi2YycSG1wC+69XGdmmjR6k6xf/V8k3J2r4WfsIW7mMC/+UstzNMxdJ/05d
	 X0iP26ltFBMyv2tAxcajiKnpH6K8FCWvvnh/xWXxg0gfWTPGu/rA2WXhQf38LcKs+9gnc
	 NYOyCWWKTtadmZULhzs63HHn3XB0HQMFe4ZAAxs2pFSmXSx1Ifb6VS+bvPg+Sx4kPrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506823;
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
	bh=OJ0j5OeACyHCxvBaFGY63HuToeaGvPjq0a31bFv5Zmc=;
	b=KxQpTYRuJfcQWR3znFqReDLMJ/uX99nGFwHvN1N8D+/eJyfea2Wl2plbzg03DYyAJiiJ
	 AK27bMSGvYMzS5qr+1UUuv1vfJ7Mk+erYQloCoIdXAWWxnTZwNNETU//Xk1/ocXuYqgmC
	 bIESOFc8bT8vsVimQHXijxVGS6Wo3I+erUjQMEvjbG9iq9ZU1OOWCf02VluTCtd35kGAY
	 9lvrGr4kxFfci29gu9FSwGzxHDyZ8xs7uzEFR6xuajqDqY3LAcdOve3rqvozgev0PcvQI
	 RSsCz1MYn8bJNAA/t54whrbvruvXvYOYrOu9As+qFGIu4M9hDsbSk9JKcDk4l74OUFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y+2IccBS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.44
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012044.outbound.protection.outlook.com [40.93.195.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A541606A31F
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 21:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A541606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y+2IccBS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aYDa9B6iSXnuGTsS8mwaYX5UvLde5YOkoJ7uQpa5393xQueuBGBI+fEeZ0Hco9Wol9l8REbvjTaSAD8PSF9EddPC86D1insUDNUsmNoPuyD1uNP2YLSCVF7uKOMJ2BWBdvw2iAjawIxnga4skMgTNfVeaGJMluecohJdTdNEb6+4iPPsjW5ug5QkRSh9oOlEJqA6E/AKBbtUId88+glel+94jqE9zSNx72rfv8kcF9aXE0QOTwMG05suuM/uYZFIIOAXkrle1XEV/gZU6LGLhhxhD15iM5xxgJi33VqrehAYTsUNiID5F74apegD9dt5V7KYTeg4aNL4BqhDz6LxSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OJ0j5OeACyHCxvBaFGY63HuToeaGvPjq0a31bFv5Zmc=;
 b=tQgBh3+aQdbx3rmzDIGekog61wYSHUGobj110V3kkzV2IdjXL/0SIlkqekZLdMZG1PmmdPn/lUh7u7MXTBhYi8sgarfLedA5Nxx9Dto8YBwhlc+9MkUjUcaov0g8uULjVtQkUATh8LcxyOsx0IvTM8G9vigd6/NsMaR8jyuyN+M9sOLVulW6qi4A8pfq30CKRSzowB8r8vs21tb5LLtxrr6lk3Clpe4sGGc0sYKG+7EMyB+AEyJ8oEpz22s23XtcTzIZ4MOSyFO0CtPx/KKTH01lw3wlkavy/FKwDgSrADidZr3sTYlXF7IxQxRRLvJOje3IQCYpgQ8UnZawWXqQmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OJ0j5OeACyHCxvBaFGY63HuToeaGvPjq0a31bFv5Zmc=;
 b=y+2IccBSvZAZ13eYUmtnX46JaWnUISyeYSCZRjRtcFNyhHHgWzuHHgaPv9s5THbt6PgKDTd0ZdlDoI+cOBvEY4ASuNh9u6WY6MFqtn/ijdiAmRJpS1BF2ZspeHBhIzjFEymDO53IqhzpC6eyMqyyCqoXVzS9e7PxQ9b4XppXU5M=
Received: from MW4PR04CA0378.namprd04.prod.outlook.com (2603:10b6:303:81::23)
 by DS0PR12MB8246.namprd12.prod.outlook.com (2603:10b6:8:de::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 21:40:15 +0000
Received: from MWH0EPF000C618F.namprd02.prod.outlook.com
 (2603:10b6:303:81:cafe::4a) by MW4PR04CA0378.outlook.office365.com
 (2603:10b6:303:81::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sat, 5
 Dec 2026 21:40:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000C618F.mail.protection.outlook.com (10.167.249.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sat, 5 Dec 2026 21:40:14 +0000
Received: from speedway8455host.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 5 Dec
 2026 15:40:13 -0600
From: "Pratik R. Sampat" <prsampat@amd.com>
To: <qemu-devel@nongnu.org>
CC: <kvm@vger.kernel.org>, <michael.roth@amd.com>, <thomas.lendacky@amd.com>,
	<ashish.kalra@amd.com>, <pbonzini@redhat.com>, <prsampat@amd.com>
Subject: [Patch v2 2/4] i386/sev: Introduce Enhanced SMT Protection for SEV-SNP
Date: Sat, 5 Dec 2026 21:39:39 +0000
Message-ID: <7ad4c5de198790a82a09e4bd31179d0744108c03.1796503814.git.prsampat@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796503814.git.prsampat@amd.com>
References: <cover.1796503814.git.prsampat@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000C618F:EE_|DS0PR12MB8246:EE_
X-MS-Office365-Filtering-Correlation-Id: 00129584-7eb5-4fa5-4554-08df531858ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|11063799006|261009223027099003|18002099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|10067099003|261021123027099003|261021121427099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	V9CZeYM1Y2Nuf2tZrx4WfbVFK/G8tOiFmQO6mkTzvThP1RmtDHX1vinayTS0/dFJVQRUzkfdQaWEtdI8uEVcqc1h8B1yma1Uz2IfnKLaDLxC8hVdEZcQupW4sADEvs8942/9bcfwdHDo/4wzgghadCUywdsfUiccxqKZ2UOH7TUqtCQsw5jcvAg0bBMImXmgcKn7zbvfVqurOIIxducjhNWjm7EyByYuwgvSad2QwJon9lQSLPtqY7RMXt4tsmMvS6/dVxMZNI2gAmRJywPnKsHXF7yL3yJ5DSol/rcy/bmVxxkd//fdgRZBccgsgA3OuP36juRKbrmQmL/BOScl/z2GAYF7LdJGbaFiEhN3HfXPliv6y/njc4vN3ArG6bwsnoi/bN4Muez/O94lANApFZHXuFohkSPiW/bYFHABMPNQVTpq5C2vT0yyj/btKgd43UC/SeZhbVCTwjqAHwcXMa05YTxPTHGddzGo51yKQo5RpSkm/Pg3q2gvt+ekrjJh4Y0jJ+Ewj7LNkb8e3tWKsWEkM5K3+/ceNH2j5U5vlyFCKyfXq7jActwMZYTtFNeN06RPNqMiEwEDuCQCxGT/4pYF2qLY/arUbuQJ8cokdEJkK5rYGO5PqHNivfBB8qrxh/p0QdoyE9ENxxCuK6Fv502Jju0txhhUt+KeKETY+k7pbo2l66M08OLkS2wgNZ04VmEphpOHIwYzHzBg3XqG/Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(11063799006)(261009223027099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(10067099003)(261021123027099003)(261021121427099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OvSLTl2gQ5KwTKPJhNyIFc2ewCB4kik4r3t6VjzOEIw55t99G9QLCaJyjRYy34mPP1YvNhrOxmW9yoHE+FdJS8JeFzOT8vUxJhMAVn1UjS81Cqbx/cqGdpnM+P9Rz6in9/IZuwt07BktVJMYSbqafto7QocYIk9qND52p0VN5pD1IvDGGM0AcSthucpPwWqVQbrr9b3nna2wNMBpyrJR2gSQJeUevakOBzpcHx+3eKbhsFowCaMVnTPLcyUIv3KXlDCGEjMq37qlFPwatrfVgRK192WRRxr/eR0djuMymOvC4+XXr8WYG4X4Zwuo4Zx093Ke8PW4EULgLa5ZIcE/41tDCvyO3EoRF5lzd617H8CH9m+4qYJ0QBnsESA1K7rjAvjce0GUa7fKhPge1sac+0RjZnKFef4Lv65GDd3VfX6WQLnhwyCoseQIkZ9A34aC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 21:40:14.0983
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 00129584-7eb5-4fa5-4554-08df531858ab
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000C618F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8246

Enhanced SMT Protection (ESMTP) protects an SEV-SNP guest from sibling
side channels by requiring that, while a vCPU is in guest mode, its SMT
sibling thread is either idle in host mode or executing a vCPU the guest
has declared to be a legal sibling.

Add an "esmtp" property to request and use it to advertize this feature
for KVM to write it into the launch-time VMSAs.

Sample command-line:
  -object sev-snp-guest,id=sev0,policy=0xb0000,cbitpos=51,reduced-phys-bits=1,esmtp=on

Signed-off-by: Pratik R. Sampat <prsampat@amd.com>
---
 qapi/qom.json     |  9 ++++++++-
 target/i386/sev.c | 21 +++++++++++++++++++++
 target/i386/sev.h |  1 +
 3 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/qapi/qom.json b/qapi/qom.json
index 3e270895a6d6..d60936a56be1 100644
--- a/qapi/qom.json
+++ b/qapi/qom.json
@@ -1107,6 +1107,12 @@
 #     provides additional protection but with runtime overhead.
 #     (default: false)
 #
+# @esmtp: Enable Enhanced SMT Protection support for the guest.  Adds
+#     corresponding VMSA feature bit to KVM_SEV_INIT2 vmsa_features so
+#     the host applies it to each vCPU's VMSA.  Opt-in feature as it
+#     provides additional protection but with runtime overhead.
+#     (default: false) (since 11.2)
+#
 # Features:
 #
 # @confidential-guest-reset: If present, the hypervisor supports
@@ -1126,7 +1132,8 @@
             '*vcek-disabled': 'bool',
             '*secure-tsc': 'bool',
             '*tsc-frequency': 'uint32',
-            '*smtp': 'bool' },
+            '*smtp': 'bool',
+            '*esmtp': 'bool' },
   'features': [ 'confidential-guest-reset' ] }
 
 ##
diff --git a/target/i386/sev.c b/target/i386/sev.c
index 845f0b1f37f2..1b5b833974cc 100644
--- a/target/i386/sev.c
+++ b/target/i386/sev.c
@@ -545,6 +545,12 @@ static int check_sev_features(SevCommonState *sev_common, uint64_t sev_features,
                        "SEV: TSC frequency can only be set if Secure TSC is enabled");
             return -1;
         }
+        if ((sev_features & SVM_SEV_FEAT_ESMTP) &&
+            (sev_features & SVM_SEV_FEAT_SMTP)) {
+            error_setg(errp,
+                       "SEV: SMT Protection and Enhanced SMT Protection are mutually exclusive");
+            return -1;
+        }
     } else {
         if (sev_features && sev_es_enabled()) {
             error_setg(errp,
@@ -3328,6 +3334,18 @@ sev_snp_guest_set_smtp(Object *obj, bool value, Error **errp)
     sev_set_feature(SEV_COMMON(obj), SVM_SEV_FEAT_SMTP, value);
 }
 
+static bool
+sev_snp_guest_get_esmtp(Object *obj, Error **errp)
+{
+    return is_sev_feature_set(SEV_COMMON(obj), SVM_SEV_FEAT_ESMTP);
+}
+
+static void
+sev_snp_guest_set_esmtp(Object *obj, bool value, Error **errp)
+{
+    sev_set_feature(SEV_COMMON(obj), SVM_SEV_FEAT_ESMTP, value);
+}
+
 static void
 sev_snp_guest_class_init(ObjectClass *oc, const void *data)
 {
@@ -3372,6 +3390,9 @@ sev_snp_guest_class_init(ObjectClass *oc, const void *data)
     object_class_property_add_bool(oc, "smtp",
                                    sev_snp_guest_get_smtp,
                                    sev_snp_guest_set_smtp);
+    object_class_property_add_bool(oc, "esmtp",
+                                   sev_snp_guest_get_esmtp,
+                                   sev_snp_guest_set_esmtp);
 }
 
 static void
diff --git a/target/i386/sev.h b/target/i386/sev.h
index 2c16a73d9a61..566155417de8 100644
--- a/target/i386/sev.h
+++ b/target/i386/sev.h
@@ -50,6 +50,7 @@ bool sev_snp_enabled(void);
 #define SVM_SEV_FEAT_DEBUG_SWAP     BIT(5)
 #define SVM_SEV_FEAT_SECURE_TSC     BIT(9)
 #define SVM_SEV_FEAT_SMTP           BIT(15)
+#define SVM_SEV_FEAT_ESMTP          BIT(17)
 
 typedef struct SevKernelLoaderContext {
     char *setup_data;
-- 
2.43.0

