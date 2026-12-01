Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796104767;
	b=sd/yQcqk+oTY4WyGTTOW4H78dRLbEaLXzYi86VrvNzXdGf2q04JAAE3I7S6QKC94JDPi
	 efSV9+yr5e/zoXa55+/tPpnNbLfhrvfe6FJ2UvWFt/wCF/fy1onBCLxi/SlynxJF85EaZ
	 m5EGXBHYu3PeQZd4Xz/CLX7CA7hUxZ780n/nE2SpjsDMw4WlNEPPpfrwSYKOuUiF8FwDR
	 dpdC0Y8u4azYm0GyPRU0ZO+hin9JVweumJXGf0MIUrW2oAw35SGGx9rNbIQfLtObK1Z+L
	 GOCRCl1rK9Ici40isLg4yd3uKLzo7LH0GsjlvwpPSzeRMJERectNuHIO9/d3G8cdKzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104767;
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
	bh=BKiWtfTm4IiogOW6JlBl8xqTMrTSz2jRN2s9j3y5QDk=;
	b=FRo8Ko5xMst2Hq6aOeSe1wj0TCj4CfZC/C00mp24jtHgtpegspkP9s2us5U+JRUCrkSG
	 XRZJ1CkOERdhoqsf+tFLEJMe6jc8R3rPfoJZgDVsv4KGc46TFlTJ2C7DZDS3IR87FR6pO
	 G55imxiR9eyXLo+YgqG4GBJq0Gge8UL2giGRpS3L3bB4SAOEjH6AwLng4TV9P7Z2ibzn1
	 dMFfd+H4uakboxDCZ8vrEhYgLLNg+eQNxw3QIxX/crVn6Vb8g8V9TExlPVP+M049c2TA1
	 KrCFyavMZcImu/cGXkiMI81861i8FYUBejep9F3DY3tzWgSOKz9YjzeBPoqIEGcmt2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3QZheBSu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.15
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011015.outbound.protection.outlook.com [52.101.57.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47762606A69F;
	Tue,  1 Dec 2026 05:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47762606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3QZheBSu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IXEu5erEx9yv3H5JXr0B98s6Q1Iw7ZY0NqJg2aw+4zxFlKQUpbtzTLJrns9jQJDnGcw46KIp3LnXvAQJadoaY0FtJthfuechKlmk5Xzk1YnhJMNsbOEWCRfBeatGbkF+p1olB4+WlJxOwZ8JrzIIkevW2hUP5bXuow40SXgrKh0WY4c6Tm1uEurc3HrvspkFKunE8T6PobJMxdkZn+37/jspiL2cqxErVai7nU5oSd1neYI0zmh1v3lrLN8gSn8ROqkQCwvR1u8oxvOAtB2z4o6opVbgyxsWW/DxiklnFiM62rY8y6A95X4WFtdKnIlLFJiznJZ5H4X8vRPULphLnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BKiWtfTm4IiogOW6JlBl8xqTMrTSz2jRN2s9j3y5QDk=;
 b=kBRu/4XczoNv48duzdcUqjdnbpUpG6SrejArGDat2Nl/yQ+HX41c7KNO3k45zsW7WfARE+GD5IAOgHPaOOIh9uJ+8gmN6trRsUyEaXvkSdiaHQR9Rpsf38am10HCiwj/v9zmDGIC6vRwHB1qdwm+LBZeqCLEGN8O71iYWn40i/TNt1fY6xMPfEoU+9ip6OLAA0a36xDxiyiuDzIpCSdRoxNsR6xigcI2uSK1G5wryY+U/gGaJtMIHHxUXzIFcQoESU10iN+hsySs3DhdoV2LdQE9FNMi7AgShl6/8lOmeHnVdlUhmuIFr/WRN7IqUsTlzKwrtu6q2GxUyui59mvMjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=zytor.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BKiWtfTm4IiogOW6JlBl8xqTMrTSz2jRN2s9j3y5QDk=;
 b=3QZheBSu1ji6x4490ICNH/ibgWaIP7uc/ZI9saTqV2dgDv0kps9mOquG8foE1bB7eTti1tsiM2BNOJ8uGFLYumNHyFan+PW2dK58mIYVRfryKoSIuiZ7sbrVwRNmxFj2znE38ZaYNNWhxrnDzK4x0QzWIZKTOOI+aBPaAMHtGCU=
Received: from BY5PR17CA0072.namprd17.prod.outlook.com (2603:10b6:a03:1b8::40)
 by DS7PR12MB6071.namprd12.prod.outlook.com (2603:10b6:8:9d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 05:59:23 +0000
Received: from PH5PEPF0000002E.namprd04.prod.outlook.com
 (2603:10b6:a03:1b8:cafe::3c) by BY5PR17CA0072.outlook.office365.com
 (2603:10b6:a03:1b8::40) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 05:59:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH5PEPF0000002E.mail.protection.outlook.com (10.167.243.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 05:59:22 +0000
Received: from BLR-L1-SARUNKOD.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:59:17 -0600
From: Sairaj Kodilkar <sarunkod@amd.com>
To: "H. Peter Anvin" <hpa@zytor.com>, Borislav Petkov <bp@alien8.de>, "Dave
 Hansen" <dave.hansen@linux.intel.com>, Ingo Molnar <mingo@redhat.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>,
	Thomas Gleixner <tglx@kernel.org>, <kvm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <x86@kernel.org>
CC: <Vasant.Hegde@amd.com>, <Suravee.Suthikulpanit@amd.com>, Sairaj Kodilkar
	<sarunkod@amd.com>
Subject: [PATCH v3] x86/kvm: Use RCU for svm_vm_data_hash
Date: Tue, 1 Dec 2026 11:28:48 +0530
Message-ID: <20261201055848.4874-1-sarunkod@amd.com>
X-Mailer: git-send-email 2.34.1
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002E:EE_|DS7PR12MB6071:EE_
X-MS-Office365-Filtering-Correlation-Id: d9b36fbc-a388-4c26-ad25-08df4f703f56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|1800799024|36860700016|23010399003|11063799006|261009223027099003|18002099003|13003099007|921020|261026140227099003|10067099003|56012099006|261028144727099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	V1D+YZy4DtPKTs2ZtV2mzcrum4MS68TqhrFYuZ5+aurKP6gdxZVP8Y3JZ59q6RDeFK5P10U5ThvR9gWd4Xq2PETrF+Tf+VjFYOPX/Y8+9EOBlnUlrHIFV4YMDRbdFFuWZzx1OTDVrQ+pXiPNo1G3QB67GO2Hldg2WzoGED0pVnJPl0rHG37qa6gbqObjG/C+vMUAnUFu4+39gkUJ23Hnsd8BPkr8RYs9USxVSRbjuIOla6Ins8lLmKjdFNaaU0NI0UDJ/5R3XARGm+PtDRQoL0kM/y29m2Ky/32PzbwcYtUDpYFc1XgwoNo2Cz7GqzY0t2QOUGQeWK2Uxeef/EGAblNrrM6la3vs9MlvAFu3KrvC7rEQgd/lotVBdlcXXyLi+ANiuLrDB7w4mMRwKgusCigj5v8mu7JafGhReArUdNcIvoE5aa+tgyMgXkWBCZ9kzZehMv1qDzJBTqK8wJV0X6Lz91cRGYK5h9MbKRro+CTilW3EeImGq+1d332CMylkhjYwUXf/GA//qMYSvmFAW//NQ4CuPqWGOazWrcQU/vsULuzfxVeVxTOjrrhVixA+VGFtxLBXviz25mlsC3Co9q6jKDS0/7YEkfyZclMSIN2hfy+/v0cGusvTvj/n4XLGalLWExf1HJrOz1GuubEDsA5KIJXxY4NUXzm5kge7TBWFfdq8q4s1c+b5F2C7C+bx
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(1800799024)(36860700016)(23010399003)(11063799006)(261009223027099003)(18002099003)(13003099007)(921020)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rIA77tITJE1ua6ITkID58M6pOfR4V7TKa9je7d822S2u4cMNDb4iIbGFicB3VfyvTAaVHyYC1nkGG9mrvP2vBad83cqJMsbqpMcC0gMBSJG41uEv+paLH3qHMh/xNoJ7+Bj61v8X48ZL49QkzlirKVJshQIPSvoLxvcvKyXTH+skmR+cM6Ijx5AMfSGSHnn3rkxLQvsXqaEME/pByV9d3QzByWpsQarWDo8t5tYo4H4/KienV2RxB0ErbP+5V+7XzurAB8cnDrC5D+ZVwsqYn/eIMWq3JaVjTQCBB5cAknGuq2ablHfoo73SKIdfj48FeQ4aL64hczCOKpVnHQSiDxCefBFTTNKLN92j/jbjcE3mtvU5zC9mdE44xKLFJyEjK/m/iU+UHX8+EVly3sLH7urWdzcppWbiKAOXkzYZpsXBQ0zDIRNUxdJcJL0doPh8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:59:22.6340
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d9b36fbc-a388-4c26-ad25-08df4f703f56
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH5PEPF0000002E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6071

GALOG notifier iterates svm_vm_data_hash to find the `struct kvm_vcpu`
for the given vm id and vcpu id. Holding spinlock is not ideal here since
it allows only a single reader to iterate over the hash. This degrades
performance when interrupt rate is high and large number of readers are
waiting for the spinlock. Hence replace spinlock with the RCU.

Signed-off-by: Sairaj Kodilkar <sarunkod@amd.com>
---

Tested on a 2-socket AMD EPYC 9965 host against the same kernel without
this change:

  - 12 VMs, each with 32 vCPUs and one passed-through NVMe device
  - vCPUs pinned NUMA-local, at 1:1, 1:2, 1:3 and 1:4 pCPU:vCPU
  - fio in each guest: randread, bs=4k, iodepth=32, numjobs=32,
    ioengine=libaio, direct=1, 60s

Time spent in the hash lookup in avic_ga_log_notifier(), measured with
a temporary tracepoint around the lookup, averaged over 12 VMs and
3 runs:

             |         mean           |          p99         |
             |------------------------|----------------------|
  pCPU:vCPU  | spinlock  |     RCU    | spinlock  |     RCU  |
-------------|-----------|------------|-----------|----------|
  1:1        | 409.8 ns  |  132.6 ns  |   960 ns  |  750 ns  |
  1:2        | 977.3 ns  |   21.9 ns  |  3530 ns  |   30 ns  |
  1:3        | 747.5 ns  |   23.7 ns  |  2150 ns  |   40 ns  |
  1:4        | 614.8 ns  |   23.5 ns  |  1610 ns  |   40 ns  |

Total IOPS was unchanged at every ratio.

Changes since v2:
================
https://lore.kernel.org/all/20261111122128.12998-1-sarunkod@amd.com/
-Use scoped_guard(). [Sean]

Changes since v1:
================
https://lore.kernel.org/all/20261111100246.4425-1-sarunkod@amd.com/
- Restore spinlock guards. [Sashiko]
- Use synchronize_rcu() in destruction path. [Sashiko]

---
diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
index 96ca39c0045f..2b3294f3d1d4 100644
--- a/arch/x86/kvm/svm/avic.c
+++ b/arch/x86/kvm/svm/avic.c
@@ -250,7 +250,6 @@ static void avic_deactivate_vmcb(struct vcpu_svm *svm)
  */
 static int avic_ga_log_notifier(u32 ga_tag)
 {
-	unsigned long flags;
 	struct kvm_svm *kvm_svm;
 	struct kvm_vcpu *vcpu = NULL;
 	u32 vm_id = AVIC_GATAG_TO_VMID(ga_tag);
@@ -259,14 +258,13 @@ static int avic_ga_log_notifier(u32 ga_tag)
 	pr_debug("SVM: %s: vm_id=%#x, vcpu_idx=%#x\n", __func__, vm_id, vcpu_idx);
 	trace_kvm_avic_ga_log(vm_id, vcpu_idx);
 
-	spin_lock_irqsave(&svm_vm_data_hash_lock, flags);
-	hash_for_each_possible(svm_vm_data_hash, kvm_svm, hnode, vm_id) {
+	rcu_read_lock();
+	hash_for_each_possible_rcu(svm_vm_data_hash, kvm_svm, hnode, vm_id) {
 		if (kvm_svm->avic_vm_id != vm_id)
 			continue;
 		vcpu = kvm_get_vcpu(&kvm_svm->kvm, vcpu_idx);
 		break;
 	}
-	spin_unlock_irqrestore(&svm_vm_data_hash_lock, flags);
 
 	/* Note:
 	 * At this point, the IOMMU should have already set the pending
@@ -276,6 +274,8 @@ static int avic_ga_log_notifier(u32 ga_tag)
 	if (vcpu)
 		kvm_vcpu_wake_up(vcpu);
 
+	rcu_read_unlock();
+
 	return 0;
 }
 
@@ -340,7 +340,7 @@ static void avic_add_vm_to_ga_log_list(struct kvm *kvm)
 		}
 	}
 	kvm_svm->avic_vm_id = vm_id;
-	hash_add(svm_vm_data_hash, &kvm_svm->hnode, kvm_svm->avic_vm_id);
+	hash_add_rcu(svm_vm_data_hash, &kvm_svm->hnode, kvm_svm->avic_vm_id);
 }
 
 int avic_vcpu_precreate(struct kvm *kvm)
@@ -373,9 +373,10 @@ void avic_vm_pre_destroy(struct kvm *kvm)
 	if (WARN_ON_ONCE(!enable_apicv) || !kvm_svm->avic_vm_id)
 		return;
 
-	guard(spinlock_irqsave)(&svm_vm_data_hash_lock);
+	scoped_guard(spinlock_irqsave, &svm_vm_data_hash_lock)
+		hash_del_rcu(&kvm_svm->hnode);
 
-	hash_del(&kvm_svm->hnode);
+	synchronize_rcu();
 }
 
 void avic_vm_destroy(struct kvm *kvm)
-- 
2.34.1

