Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506832;
	b=KDhgslTy3ygetrzfoXSfCWS3A3K5ZW4v969z3ZkDCn/O7sJ2osCJPm//raWOtHlsSTVR
	 dZcYlMP75b+B1MXK6yn1q090To2eSSN0L1rlQl0ErVay+HReVtaYOZyr6NntWPRpdQWQP
	 Nb8BOan2PRMfdxrGR/HTYCZxHJvi/IVB9/C1bNNhzvcc1l9XdWUAp6raT32e1d5+M8aZy
	 0uApvoX+ypLjVhZh3v2+SxfGqiEX/239FMN18qV3whQMNR1U5TPwHbYl+pnSrGGhvnhu0
	 0C0cORgvDOBqp5BigxFKwnFxBU6bWfU+wC/KwtmNWSp89d7xcAmTMHsNDaFwdjO3YTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506832;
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
	bh=pfPnxyGuHz0SONd3gbmpn44Xeuqgq9jXPNXYC6myCY8=;
	b=38s+aVDLfl54p1xC7ZPuAi9pZ4E+Pe7ijdc5vgz+Z57IXC+QcmbWMTEaV9vbfd5Ns4hl
	 dPk1wAdqUhbIDbg9273/er0yN3o1gryL8tk710e/qgWFyEqwPm7jfvkIjc+q+pUTz0W1x
	 XwdIl50XTxUVRwZDjdxOhcrDm5+CHah4Ckg6wTYFKG2nmZ5RzfzLYxoe66iL7M7ynLHp7
	 6608gp3rhq4N4hOa7CustG8FW5khTIIDnfQDr9DshHlaQCguWcGPH4xnoTu6UhgDsd+fA
	 iq2x3KU2Ti6hZBTdZL7Hpuex2fnWVcDxt86E90nzMKNY9az93jJvHNhAmcfRWBIY11Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RzYhuDN5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.63
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013063.outbound.protection.outlook.com [40.93.196.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A90606A322
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 21:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A90606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RzYhuDN5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RKs0+UYGXb+Hr/yBewrnQbWsUik4MyDviikF4O8+foyOHWTH958ScG8OdLPR+lJsP1DfC99wljkjn3F0XP7JODry653L/1sRTGlMcI7xFKQ5aaCkS2WWBGFsraq0NiTkDU3ej7Zw2ElPQgsofn23qdLyEJQxJxpVVxnDietKpXya44c6wkIR8Rt/bBCvovK9R4UdkfLd7Vn7ydlTu6fi61dRmWAyji5aySU7IUnljhDlu1XLEIEamaHIMk05tGvM/Dw0AaVSQLCJOm19TNwa24+gUgkip2NL/IQkDNnGIlb3OdoiyMvMRCJ2zuN1hOfON8LqASg/rmrNm7tWYoXCRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pfPnxyGuHz0SONd3gbmpn44Xeuqgq9jXPNXYC6myCY8=;
 b=CWxrYui12CzpLRbAfcBauGRzl8eBt7+T5/mwuXaIbuu3/t+q+qcA1ubsmfYP/bnBBOd3REbZmQAvj+VUz44a0a+2NzpoISZ9plkdW7/TIE5DYNWdTJiRQRbFAyXLBfFYidsIPHTAncYwwMleTZu72IAYTNzcERuq5xRTgw2nCynXkzMZ2DnzY79yXpRYYyJjzB2SvhKJCTWIcSqrOsUKWx955EtofOesevB8TCGmWC3jS/xRvhfz0lb+o5Y5YZOeplndVDJRRNgnGXcpCaEazNXQmhEmc4ZrV1mJOI4hNevZ0qIadqrcb4H1L7nB8ANX5fqoce+8L7qxZsicLZq/Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pfPnxyGuHz0SONd3gbmpn44Xeuqgq9jXPNXYC6myCY8=;
 b=RzYhuDN5svASBkfDW9j9CGjdtN9uEnfee8uLBnZ8LHX7daf+GspcyK5x6BfTWFWAKLrLM6tnDhf0kust0aKUkMhgOg0LbxHMRuE7jErWgIQQU+bjL1TDOG0MrZYGRbkhEYpuVF51eowu8oc5hQ8+sTbqEapKJxGnsko4aSf+sY8=
Received: from MW4PR04CA0151.namprd04.prod.outlook.com (2603:10b6:303:85::6)
 by DS0PR12MB6582.namprd12.prod.outlook.com (2603:10b6:8:d2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 21:40:25 +0000
Received: from MWH0EPF000C6193.namprd02.prod.outlook.com
 (2603:10b6:303:85:cafe::1a) by MW4PR04CA0151.outlook.office365.com
 (2603:10b6:303:85::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sat, 5
 Dec 2026 21:40:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000C6193.mail.protection.outlook.com (10.167.249.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sat, 5 Dec 2026 21:40:25 +0000
Received: from speedway8455host.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 5 Dec
 2026 15:40:24 -0600
From: "Pratik R. Sampat" <prsampat@amd.com>
To: <qemu-devel@nongnu.org>
CC: <kvm@vger.kernel.org>, <michael.roth@amd.com>, <thomas.lendacky@amd.com>,
	<ashish.kalra@amd.com>, <pbonzini@redhat.com>, <prsampat@amd.com>
Subject: [Patch v2 3/4] i386/sev: Add core scheduling for SMT Protection
Date: Sat, 5 Dec 2026 21:39:40 +0000
Message-ID: <6ad77d15f6bd33e1dbd84d9618a2374e5899943e.1796503814.git.prsampat@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6193:EE_|DS0PR12MB6582:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ac0337c-2513-4aec-d5a8-08df53185f2b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|82310400026|1800799024|261009223027099003|261026121527099003|10067099003|56012099006|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	CQIY25RXWEswDBjDzGnqt7L8j3wBOpf6j3A3ggAmcPD2VJsqgqugU9DN5wBNKdIxW2MzaA+f+GbvdhTlA9MT1PJC9L/sZdADNCJ/aEJ17tqbB1l3+gW6YL4U3HrXGoAAP8DCKcYTKm0TXu8L/Wo1J84JHiU0teq6Wxw5tf9+xtHJIimwn0+VxDS4TNRSMDfZzL4bW/uKrYLz+YoyNbYUnHlyq6gPmG1qVufI0J+N1vAj5EMZurQ38ON4KvHSwmRVj8FHY54RHARRkJMt9WMOfCqIII78a9yLoiTX8UOu6aufAa9YPDvMp+y8utOcDvaCqMeqMNcrb5F97ncwbmQIE96yl+b54LD6nowAirlsdXM1pSYynsNYP6i0EuZ8hqgPlkpcXWqMrDlDy3szwmGXPHXFAL2Cr3gmjdv7bgIWlz5A9D3niw8LnAF8WQFKyr1+zhw75UTeLzihZH2dV3FKLI4fm2yEdB09DoG2WHc1qd3htx8cDWF3G4OKBuBAQAp0BAfDsV5Dh4JrS19iYZmGSkjRyLCn5o5A8c974AubSGHEHlmXyY9JCBbCBys7woEC0t/EA9d4PyDkZGsdizwnQoBEmLNYvwa9/dw3zcUmW6Zvm+/Qzpg1fde254rVJEi0uvKoVxpYUcInAsC0CLI05EPjtriJel+S4X2Romsbt2caHVUM8eGRxz5p72CIozGNeP26zjNe28ShXu7vtadSwA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(82310400026)(1800799024)(261009223027099003)(261026121527099003)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WebMpFWpcxl8LmdZHz+p626TjnjTkVyoD74EHivLqm13zNPdgVz+Zv641EWmoXa4wPzWaZUU4lXyd4HN541ugay1QB7Hy7hLbF9aSL27yos/E1nFm2VkxcX74Wx9vLTSi1dUBS4Dt6tqKwfs57vJtbk+5Jqrq2xDh3dokoxP20RC9sAD4wtopjlPbE+xOSKcZ7RGR48KKqQNpboMpQWyBmzGe+bT2oNszfm8K9WEd77W946dym3rYeSVKDtgzEY5k6Ayr9KpERO0xS+GAHy2ZoEjTVc5O4tmTuWZ4ZPfL4TgF9PUP21hwUIKqufusD//a5NXd/mjI3moHZyAOuDsai/1TEVSJtZA0sBmh6gBz+MEtdeYDzIMZyoK0pSMKFyCiOloh1MWYZaDuBnStY7GshWvD69ZT1Ur/+ad5dHZy7iUna1khtFTChzV0gjaR5vi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 21:40:25.0118
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ac0337c-2513-4aec-d5a8-08df53185f2b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000C6193.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6582

Mint a new cookie for each vCPU thread. A vCPU with a unique cookie is
never scheduled concurrently on the sibling thread of the same core. So,
while one CPU thread runs, the scheduler forces the sibling to idle.

The core scheduling mechanism cannot affect isolation. Hardware enforces
the requirement that while a vCPU is in the guest mode, the sibling
thread is in idle.

It does decide whether the guest makes progress even when the vCPU
threads are scheduled or pinned on the same core without being stalled
in a KVM VMEXIT_IDLE_REQUIRED retry loop.

Signed-off-by: Pratik R. Sampat <prsampat@amd.com>
---
 target/i386/sev.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/target/i386/sev.c b/target/i386/sev.c
index 1b5b833974cc..711d28780983 100644
--- a/target/i386/sev.c
+++ b/target/i386/sev.c
@@ -18,6 +18,7 @@
 #include <linux/psp-sev.h>
 
 #include <sys/ioctl.h>
+#include <sys/prctl.h>
 
 #include "qapi/error.h"
 #include "qapi/qapi-type-infos-common.h"
@@ -2040,6 +2041,31 @@ static int sev_kvm_init(ConfidentialGuestSupport *cgs, Error **errp)
     return 0;
 }
 
+static void smtp_core_sched_setup(CPUState *leader, run_on_cpu_data arg)
+{
+    CPUState *cpu;
+    int ret;
+
+    CPU_FOREACH(cpu) {
+        ret = prctl(PR_SCHED_CORE, PR_SCHED_CORE_CREATE, cpu->thread_id,
+                    PR_SCHED_CORE_SCOPE_THREAD, 0);
+        if (ret < 0) {
+            error_report("vCPU %lu: failed to create core-sched cookie: %s",
+                         kvm_arch_vcpu_id(cpu), strerror(errno));
+            return;
+        }
+    }
+}
+
+static void smtp_core_sched_notify(Notifier *notifier, void *data)
+{
+    run_on_cpu(first_cpu, smtp_core_sched_setup, RUN_ON_CPU_NULL);
+}
+
+static Notifier sev_snp_smtp_notify = {
+    .notify = smtp_core_sched_notify,
+};
+
 static int sev_snp_kvm_init(ConfidentialGuestSupport *cgs, Error **errp)
 {
     MachineState *ms = MACHINE(qdev_get_machine());
@@ -2058,6 +2084,11 @@ static int sev_snp_kvm_init(ConfidentialGuestSupport *cgs, Error **errp)
     g_free(sev_snp_guest->kernel_hashes_data);
     sev_snp_guest->kernel_hashes_data = NULL;
 
+    /* Setup core scheduling cookies for SMTP after the vCPUs are all up */
+    if (is_sev_feature_set(sev_common, SVM_SEV_FEAT_SMTP)) {
+        qemu_add_machine_init_done_notifier(&sev_snp_smtp_notify);
+    }
+
     return 0;
 }
 
-- 
2.43.0

