Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378174;
	b=VmiGQmd/lT1RWqTGs9UDHBPvWPpmXRmQfh9jpu4udSTppnJ+/X0tFEQlj4ryTD6TqmJ4
	 9Dz3BsA55uZVRBXmALq73Py66JOaPNnI5nHUUlGg0inklO7tdnRXMs9XQvxRESF4s0yGj
	 4d/28U1AP0sfiU8gk4wWDLdxTArN1zxWv0J+BXP/YZ7Ni1uczfHefBjdzN2agVV/57Fqp
	 u6elEBNP8odLUlM032BmUt819ZAhh6emETUuq4ji/5EZDW91Nu8fMY85gGwNmYvZQ5GzK
	 bqaRqAdY0TaxpW8SOJhjGv99ueX62ktc9x+EcKhtycVt/nE7LctJ8u7Nc/KuCvi/xoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378174;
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
	b=tvoknPxQFXBIRKkjEHHb0lbC4o1q2EKLCNlcPcRP6yltQpR/AVc8hl7/OIK0zKPgNPZb
	 4dYrie1c0odZz2GZ4JmjpcN8fYeEHurJk1FWbmM26lfQD+yFKSbGtAdGHsyE73m3qSVV7
	 7MjPPzAE5QXPAo86rjQxJjdiC5z/nwetu4ikJfXQrSVnzYTvu+i7d1xs2A0wsKjgq5DOq
	 sdVmOY/Imo6J8rFigH5pFyw+yPIQTjYNPSumDhqfSTuDcqp2M2kwQ6TYz/u/hMpDvvekV
	 vRaNzhWnYcJEgrwWaWaOyesc9a8VjDyPMD2Ma98Wru2M1RH8pP/oAyJBh2vDZ6l0/Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fMfDEVR2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.11
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013011.outbound.protection.outlook.com [40.93.201.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9790A606A32D;
	Tue, 15 Dec 2026 23:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9790A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fMfDEVR2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t56JUUhgH/lhPNHJF4OLWOommcBDIxEtlRKHwiU8dg7O1xZfI8eatQ76n5XPbFOlDdpYEnbhWDPKsDIWCg2KV41aLzIvQjwZGCLtsb3r/J+ljakvnnrZ+m6mPtka0SDAV13TzjdvcDKZjueyxj15vZyAWBwTGsqHmC7LHj7dv9G+or1ZLVDDB73BvVRmvoND52gedrsmI5bibeHTCz4B3ajtTeHOLiw9AdEiZtEl9uD+65aKo3EMUabdLFr/BdUQCVjlCtYsfN4KSnSgQAQqQ05YEjSIoli8oY+ZNRHHO81do84D8wGk9WLwFiQ1giGGNVexHAGsOMnz99Jxb9tNHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7XzbrxM5m+53XPp7rAMdJ3OQmiKbqHRn5td0CQnCuD0=;
 b=OYlAMgHNfAmPdHj/DVGnZYk6p6mH2bkfJeydvmtANA2nHUIkEXYZu08oXtS/Ga/FVhKSWk5/AtSfcbz/AnjgfmICbzfdd89DZRJFpo7bYJNaf06oEFRzzMGddedbMxZLqZEfT4tTEZuQZYQrZc2l56Febi2o1ZReac5TMb6UATM3xaIbwrs1VkctA5ggdQ7WNRfCiXtDEFTA/3hnw4VwDpvNqsERIRTWzOE05oUBlCyc9Ub3eNELC3fSi4w7h5urXl2osPV87f5yyw+uQaNTnYgM2vEgF3oiDRw/v5iL9mUQ82qofn2Ob0ReYs7BCmoQZpIG77LJ+n/yaAkEfhLPNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7XzbrxM5m+53XPp7rAMdJ3OQmiKbqHRn5td0CQnCuD0=;
 b=fMfDEVR2Z8HIC0tU4JU3GM5GH9z6ZgxXsj/JywPq/WXinIs2Z+19sX0c2oJbMIUn7csHN3Z6vyFtr5boH1GxhdETuJ/j6XWLCUatvm5TR32x/4ZE1gwO3LTxz5yAGNAe0Tr2jHOCL5ngKgZe9jbyEJxQzRSdYy3HX/bIlLmDi/8=
Received: from CH0PR03CA0320.namprd03.prod.outlook.com (2603:10b6:610:118::25)
 by DM4PR12MB9735.namprd12.prod.outlook.com (2603:10b6:8:225::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 23:42:50 +0000
Received: from CH2PEPF000166C5.namprd04.prod.outlook.com
 (2603:10b6:610:118:cafe::89) by CH0PR03CA0320.outlook.office365.com
 (2603:10b6:610:118::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 23:42:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF000166C5.mail.protection.outlook.com (10.167.244.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 23:42:50 +0000
Received: from dryer.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 17:42:49 -0600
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
Subject: [PATCH v3 3/3] x86/sev: Distinguish CC-blob failures from generic SNP-unsupported
Date: Tue, 15 Dec 2026 17:42:07 -0600
Message-ID: <20261215234207.841214-4-kim.phillips@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C5:EE_|DM4PR12MB9735:EE_
X-MS-Office365-Filtering-Correlation-Id: f6eefb92-957c-475c-dce9-08df5b052166
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|7416014|56012099006|11063799006|921020|18002099003|22082099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022115727099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xMRBo22lNxuZskek1Kh1HP1NmfHOL0cnSPThQWXXYxdy9zk7etXGZ/iGpwt+V6hM8G71sVUFPVfBz4zdWJWHkRSOsBwEtnjgXFJIwfEg7rgTLwTJNdx+igzCs/zbeojl0G8xUFW2gKPCmyvdZPyB7/8+BnRzLpSly36gUeULhq2fGte5V8VV6ZyAJeq+k8BbKuiMrRUt+X4ZiRA4MiQTxAknVRp2O//eHW5lN5FyiK9UjRolbYB4GCPPRvBdGNLg0ezjqXs6R5m7sntfnOoESZAPGqUW+/wBkozfHGX4rx9v/b7YVif/x9TkzKODA+SVmW8hiR6/vRmxOltD6UTdin/RvrT548oQ2mC0C9OzidB0iIsqADlZb36EWviD+BDXm8TUMv3V4m4Mu108AwrjYf51pNgfdPot1rXM41ts1rJ0jiydm3ujHTDtusDOys3ie8SHsjyc5nFGcpKexQOh1snZ9w7Pq/YS8ebGGTM2zt046/IOUrNAprbxpXYhGOJjx3N3TntXnyovs9yheMCaUtxEwXg8VQkrI1lA0aklANj5lsdTN1uyVDNH51LYIE8YJ01YVyj2VhUmmcrWYDvLK0VUz6JdwW5uNLoEzHV3cF+3nyUfcIIgF5izUzK4YAUqYxkEvimzUXMi/JtGmF1PODZD8bxwxtE6KJjF9keB4LzO7yA5wRInn/RbxAx5B/cMlIpSlBhcomfvBJGK0nXUVE09b44h32OOWxFitpuftpWm7Lp/zQJV/A2QiLumglmi
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(7416014)(56012099006)(11063799006)(921020)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022115727099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	33jm4pfybGbtJQSqDJr1rNw+/QO5dQO7e2jcqmXFScLsS5SyMy0WqKQ/59XVtZmrM0e2/RrMeROzBkvODSw3pp9eD3qwhOBcMO3wnHOWCUjz/iFpI66d3S8SLFl0B7r2EuINRkYxFu3vxFRflvLkjU8GizljJ+CuWf4/tJWkkMjmj/I2uW+MLvDILyWPy8SLxC7hIH5XTmt1jxC6iLnKMpl6SzLbJOXqcXYgDmsj+kVSp6bDCS7fHfFsu8vPV19ajBqW9Y4wmY7P8qe+21A2zpmEhTHd9mR66UieBjr3+cI6C7W09B1l6MgpYADLp+Y6potQ9Er7pnXxwE7YwcVErl5E7VnjK45DOHg92uodtthJ3yANC76DbPzX0mTOzogpfsvqkCHtv0+LKBY6JSFzzW11mkO03gxiuiB8xwSX3YjUsjc1KMX1Lx2HXoVjCwGE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:42:50.2701
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f6eefb92-957c-475c-dce9-08df5b052166
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166C5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB9735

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

