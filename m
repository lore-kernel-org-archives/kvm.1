Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506811;
	b=F+hjuS0DJoz2uSIFjfFyUfx2NObMf1bZc58LFgBCE6ZRMuVXiXA1DiZc2rIbR79TZ61O
	 V5kUtpWrApqWK3eGZ6rHyLRrUORP+fHQtQ5msSs/T5UEZGYWg5RXFo0dTdLDpcMlsPLUB
	 2bb6cevbKrkQVCWz0rmeTOk8jwjGPJvYSdoYA9Ip/pLLN60Z6ww4+Ow9UGySY+Hz+MCg9
	 pwvgawFRMNl3GEkJIYopwZj5XJKyFAUWYnuh7DVjCGDlOzy41N/XzB1OFs2aDpJBVyPbO
	 pUq9O5tXBSs3umArjZtIhIM7czuT4zi/P5L92coxPqcUGDTxTC0xcK8pDlDFV57MKbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506811;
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
	bh=Ger04Am0EiryKJvJJ0zgRHF6FVPCPFM1sFEOi6jJaTs=;
	b=W3OpOOO1qKfiW1Y0DWQPSTLeOE/FM48gW2MgbbpeU4W73KNErWxKyZuAxScX9XdKos7g
	 bkTZft7wSMp3aijLRC4PN/sB+F8kt5q6kh5ti9QR/1HsMO13LfDD1b65xwyvUY4YOgtXS
	 Hs7zANYX2zCZAgX9PjLXVNJnbPMVkXi8rsvQYb3Eq27ynl6k3uHpSMH6W2esPkNqMQiQd
	 XHVDpAqPKA5tlp/zsJZcBVDtP3Pw6+lUtJjjTGo1yZFncwbpog2OAcqoELVFv6Dm7qcLj
	 JGNzzQUnVwZALHQkma3wIQGsTap8Ihl09kIOc3jGruuzhJAqEOAJiUD7VVIlB9IlmzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DRTqDRSd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.23
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012023.outbound.protection.outlook.com [40.93.195.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC337606A31F
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 21:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC337606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DRTqDRSd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GG20m4nhxNM32Jrq9QW05xUMRRbe+KGRGvkvNrNxL101jD/9j9CuebqLIrqVcT1jn3W7tYlWV2h3wD62uaHRemsXaCtdnTTCVF/YBN3FkvHcAui/r3W4zB9ftNHxpPJb6htizon2XIFK0IVCnfxmIsZTE9d3LL2PHUxUwmfkb7aJMVvyfLjgcIWSNQ8ramjoSP2Qq+KR5TXT4I8F6E8CUUACsMaftiRCfwoS5MY6/rzltVR6Fd/TjXImEj/AvMjQvQk7rBf9pXb4/hC8L46hC0gqpzyc17AaIP6VX/bEMcInsr+SUsoHf0IKC4Z5VLHnMwICRG5XYKNaY8Phh83L6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ger04Am0EiryKJvJJ0zgRHF6FVPCPFM1sFEOi6jJaTs=;
 b=vEtL1/EC5eD2S4WaGkepif9tPaX9jTuZEC9z3YAN72FaLLgWP9Sa3PbvMol2Xra40gxJsK6iPNkwctgJDLO3pk+JaUQxjXpAcQa9ycNw+XqeCG/donOWG6mctP4TXf9d/N1HtHI203q7N3X0XKz6xHtC05CrT4iwM3qjyFGle1N8QKrz7yqRbSPTnyh6v+UvT66EmbWhHZIJFCc5LO/o7cyC1q/IATPYXEomoMhTKUeg31vNdcESEbhIeVRYS62UMdYYrrEspl5D72Kr8AGx0ZSXPURPVShmc5/jFohh+UAYDDGq+1rYETwrh3k7nXjOllmtqkWp+ICy24eegx7EPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ger04Am0EiryKJvJJ0zgRHF6FVPCPFM1sFEOi6jJaTs=;
 b=DRTqDRSdQmxRLiKfUVdg3phreMZrJN6KyFD2R5rMcpSfyIkFvm130xaT3G8HFZC4PZCZoYq9qAGquGL9fatllhPXFSFTPxYp90Hr46bugZsdUn3s9uBtla32DLGmvo0L0r0xuNF4N9LqqpZ2VFL4OHBupDHeCm2PM62b5aOtCqs=
Received: from MW4PR04CA0180.namprd04.prod.outlook.com (2603:10b6:303:85::35)
 by SA3PR12MB888877.namprd12.prod.outlook.com (2603:10b6:806:533::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 21:40:06 +0000
Received: from MWH0EPF000C6193.namprd02.prod.outlook.com
 (2603:10b6:303:85:cafe::93) by MW4PR04CA0180.outlook.office365.com
 (2603:10b6:303:85::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sat, 5
 Dec 2026 21:40:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000C6193.mail.protection.outlook.com (10.167.249.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sat, 5 Dec 2026 21:40:05 +0000
Received: from speedway8455host.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 5 Dec
 2026 15:40:02 -0600
From: "Pratik R. Sampat" <prsampat@amd.com>
To: <qemu-devel@nongnu.org>
CC: <kvm@vger.kernel.org>, <michael.roth@amd.com>, <thomas.lendacky@amd.com>,
	<ashish.kalra@amd.com>, <pbonzini@redhat.com>, <prsampat@amd.com>
Subject: [Patch v2 1/4] i386/sev: Introduce SMT Protection for SEV-SNP
Date: Sat, 5 Dec 2026 21:39:38 +0000
Message-ID: <1e3d1d4c88ae940f6e4a5197cae5ea2aefd8fc02.1796503814.git.prsampat@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6193:EE_|SA3PR12MB888877:EE_
X-MS-Office365-Filtering-Correlation-Id: 08478359-4c46-4554-6b7f-08df5318535b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|82310400026|23010399003|1800799024|261009223027099003|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261102123227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	78isqscUxVo14YO/o8+Lq6sRRhtpXczT7w6+WOVpjhyNDWH5uvWMlkut4LUda+48LpOHeeLpM87HRFIXauB3E2gwuaUP0oaIauSvAl+OpqkhTE02cRTB+erbKe+5NxA4/oiKKaFBjySIcjaiarl1Ur2K6UxcdDRGfhYRqMuo/kprq2KyNGakCNubpjRyY5lYGzpkvavqCDJFUaFtLGGoE0SnGi27p4wgmcDeyeOv387EUjyn/DIRYx7HCKKuJWFn3T8vEeT2Z1o8mgdH4Rh//1iWMEmHBSsK1N+r5ckh/P/jjKQlA3hUgOTQMQMrZme7d3iqtxZzw7q42hDQVLfIZvKIadZgQsuS30s0JVldjqld9wE2TKjl1skUp1kFsEey9ExzlQ89P/YMyiliE5IaV/3iesUzxf//SRDyqHmYSlw1+JkJWCMAnToK6StIlQVQ5EujST3PCGCagLBliYe6zhrxEMpl/9JRKhfjIhUwz5V6TzQJf1cvMonxnSpdC+Vzlogde5CD64b+7iAJEb9ns4AeUGlGw2+0uUSxLY3NAR0YukU00dAekpWtINO8YB51YlP9LVV+UpX4glY9wsKgdzTSYJLsuiElk1LDUf5JnEu9ef7IpEnAz2zx3xmgq4F8NwYaJ8xyPgbpnG9eo7Ki+F0/HoUQe/MN+MAA4uOt8uAkTWliqgDD9cDydGWvayXsnslsKoAspzWwRWXXj1sBmA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(82310400026)(23010399003)(1800799024)(261009223027099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261102123227099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	W47L388WJdp/rr4HywZC7jbKTr3VJDhNBZ/WBSMbPXNfk6ih0LqF7U4oST+vujj+sBwasuRGYjEIa4jeKAf+CnQQlzDYORZy8bhvczBVxoPeLhAs84whu5aG717XQgCOmyxdy2NqUQJ6mnF51LQABOYWBAUw4A8o/kvZNH28jivKhrz/0zYhPkohrVbv0qhIDPWpZBJhGR4tDUyldj0uBOGfm5+Hn59AqMNrKyKZox3HkCNdhrJWzlunyakvYaWitqcNYW7etE2e1N88Uy9Q/zCWx9XRyu/IO7dBxqEtEjCbmMi+SD7McQxrmY+nRzdNoTIr0l5V5qYucWtK4NoJsVNDQT1QPlus+MZ402QxT3yHncktpoyJCGCLX3OFrLyVQxLBGT1MPIKbDvn/kx6cFhf0YS5qoaBt9AzvjTlzyrkpv3yrkLEhRZ4cWVH14Kc1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 21:40:05.1917
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 08478359-4c46-4554-6b7f-08df5318535b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000C6193.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB888877

SMT Protection (SMTP) protects an SEV-SNP guest from sibling side
channels by requiring that, while one of its vCPUs is in guest mode,
every SMT sibling thread on that physical core is HLT idle in host mode.

Add an "smtp" property to request and use it to advertize this
feature for KVM to write it into the launch-time VMSAs.

Sample command-line:
  -object sev-snp-guest,id=sev0,policy=0xb0000,cbitpos=51,reduced-phys-bits=1,smtp=on

Signed-off-by: Pratik R. Sampat <prsampat@amd.com>
---
 qapi/qom.json     |  9 ++++++++-
 target/i386/sev.c | 15 +++++++++++++++
 target/i386/sev.h |  1 +
 3 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/qapi/qom.json b/qapi/qom.json
index b8237a94be01..3e270895a6d6 100644
--- a/qapi/qom.json
+++ b/qapi/qom.json
@@ -1101,6 +1101,12 @@
 # @tsc-frequency: set secure TSC frequency.  Only valid if Secure TSC
 #     is enabled (default: zero) (since 11.1)
 #
+# @smtp: Enable SMT Protection support for the guest.  Adds
+#     corresponding VMSA feature bit to KVM_SEV_INIT2 vmsa_features so
+#     the host applies it to each vCPU's VMSA.  Opt-in feature as it
+#     provides additional protection but with runtime overhead.
+#     (default: false)
+#
 # Features:
 #
 # @confidential-guest-reset: If present, the hypervisor supports
@@ -1119,7 +1125,8 @@
             '*host-data': 'str',
             '*vcek-disabled': 'bool',
             '*secure-tsc': 'bool',
-            '*tsc-frequency': 'uint32' },
+            '*tsc-frequency': 'uint32',
+            '*smtp': 'bool' },
   'features': [ 'confidential-guest-reset' ] }
 
 ##
diff --git a/target/i386/sev.c b/target/i386/sev.c
index 604c2255ac04..845f0b1f37f2 100644
--- a/target/i386/sev.c
+++ b/target/i386/sev.c
@@ -3316,6 +3316,18 @@ sev_snp_guest_set_tsc_frequency(Object *obj, Visitor *v, const char *name,
     SEV_SNP_GUEST(obj)->tsc_khz = value / 1000;
 }
 
+static bool
+sev_snp_guest_get_smtp(Object *obj, Error **errp)
+{
+    return is_sev_feature_set(SEV_COMMON(obj), SVM_SEV_FEAT_SMTP);
+}
+
+static void
+sev_snp_guest_set_smtp(Object *obj, bool value, Error **errp)
+{
+    sev_set_feature(SEV_COMMON(obj), SVM_SEV_FEAT_SMTP, value);
+}
+
 static void
 sev_snp_guest_class_init(ObjectClass *oc, const void *data)
 {
@@ -3357,6 +3369,9 @@ sev_snp_guest_class_init(ObjectClass *oc, const void *data)
     object_class_property_add(oc, "tsc-frequency", "uint32", &uint64_type_info,
                               sev_snp_guest_get_tsc_frequency,
                               sev_snp_guest_set_tsc_frequency, NULL, NULL);
+    object_class_property_add_bool(oc, "smtp",
+                                   sev_snp_guest_get_smtp,
+                                   sev_snp_guest_set_smtp);
 }
 
 static void
diff --git a/target/i386/sev.h b/target/i386/sev.h
index 7725f92e1959..2c16a73d9a61 100644
--- a/target/i386/sev.h
+++ b/target/i386/sev.h
@@ -49,6 +49,7 @@ bool sev_snp_enabled(void);
 #define SVM_SEV_FEAT_SNP_ACTIVE     BIT(0)
 #define SVM_SEV_FEAT_DEBUG_SWAP     BIT(5)
 #define SVM_SEV_FEAT_SECURE_TSC     BIT(9)
+#define SVM_SEV_FEAT_SMTP           BIT(15)
 
 typedef struct SevKernelLoaderContext {
     char *setup_data;
-- 
2.43.0

