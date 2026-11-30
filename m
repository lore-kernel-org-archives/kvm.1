Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033791;
	b=p6FDQXd+cZqzbSvm6pGEmgYXaS24beEthXiJuQRdwE4krBhiSBoveEZkeeNpsRAE8RXR
	 BC60EOK1wCsty6JPQKUSc4aJcws1adzRR4gn869RIC8e94mE6g+0DYGghJKjpZseSQD/V
	 52muK55UYAZxfjzkjAiiChdyvwpw/IyBJquLMBy0vwTmzUxqmVM7wiauq95ukGju58GsI
	 uOoU+fifQPLp+AgPV4n7nije4UOysw9Xje5pPMCGGnCRRaIeZ6/5UhZ+/9gb+iQFZG5n8
	 O7zUc8iJWTchA4/ajIqVRkTE4K7vnHfEnRHGbDw/mq7NfmCpGcHhOEm47dmE6NqqwCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033791;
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
	bh=ADQ9m9Jr0zBL+n1eFIm1NEBkIUXOarQcOeufm31WXow=;
	b=2WS+d/5hjUCwzU5bW4FNiKD2d4bQES4IAC/aQCSI/tVtZZ325rvHZJretJGEEEd/ONT7
	 a1U+E8ObT+s4FddTUV1+CJui5yjexFLjUO9haMJs7wGqmy/8UhpP9Yg9ORPRZv5tYSC+4
	 K/rD9KLCaFw6deyzfXiM9SkSoFy/Z/BaovDoWo3+vOC1anq+ukFCH20YYYe/4um4aX3qY
	 18IQcFrucr6m2MrV3+yQ1/lG+WFRAwaH2x6uxsrRjeDC1aRfkz3B7MlICkDzB7FcH1aSq
	 bDGFtqssDnKQii1OjGZO3pVhqUUNExsrp7YicrUdB8CykRHkNQx8bLNHEgNcp0k4fRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="nh/TRjz/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010058.outbound.protection.outlook.com [52.101.85.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC46A606A327
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 10:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC46A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nh/TRjz/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xef2nwuQwFSjPTVr4a25k73hNlF+w/UAMqHEeUUOeVIhWuEKgaG1lAK/kGONTDtLVpNJA7eARMv+c7fEMMQSb9UMy7+3WrewLqXI9m8OC4ec8BrlnerN83fLDVDAk8eWPGLt0Q2bO+UKXA9WIChRuYvw/nwM3B/9zJDJtM7BmZpWfGwdQxk1BatuCpyeS3cyFBVtOJYIIoqUob2SUgzmGy9KfgXwnvqXnulG+XtgIFP8PjuxsxI6omyQsmvYaugLOwfr6LKmFSrV8OsikJLS2Ja3C559OrInk3b1hT3GNUQ2dT3EgA+Sv7KWA0I0gsl7Q8NcaAdnMNNeMbnEWH5PAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ADQ9m9Jr0zBL+n1eFIm1NEBkIUXOarQcOeufm31WXow=;
 b=jLcJM8tOCTEwajb9O6KlM+56+YhcwItT9VMrudcelWsMVVyNCtTWl9HoISrTHZiY6EkxM+1cS+Fc/2sJkhHtiHv/0RddVzeqKbdcLj1HpjUb4z3pXRjxiFkvMroh0Rj//XLtO7zheM2vzFhplIY4YgxFyvY3S+DA6KnbiAgxbk8wCSStQcPDNpAuDuSi3iL4okVBGherbiLHZIYtDtRqlQ0BvtpAMRt3LB1o24BAgvEPEGlIO2S2/8qIbR6jc9uvxSbg9LH5+2Rlky8fegE5RHpJ1Y08Jzx6JUEgO+9FWlUfvdHu7OB+XWIysGl1WBTYDA9VlpHcnfhZpLEft0fOMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bull.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ADQ9m9Jr0zBL+n1eFIm1NEBkIUXOarQcOeufm31WXow=;
 b=nh/TRjz/Z90AjSuED5fXQ3QsTsETdZZPXI+gMnTJX+KFo0BQ2G1gzwN4TVgkQuZ1x1vq+41+SNWq0IRLzpNg0RuSUOToOZYwU14cWaImBYOchgm401/y/606Znzdb3/Ilxb6552OBgAxDyy/IMFsO/rRJTVTkmPwfZZ3++dYaZk=
Received: from SJ0PR05CA0069.namprd05.prod.outlook.com (2603:10b6:a03:332::14)
 by LV3PR12MB9096.namprd12.prod.outlook.com (2603:10b6:408:198::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 10:16:25 +0000
Received: from SJ1PEPF00002322.namprd03.prod.outlook.com
 (2603:10b6:a03:332:cafe::e) by SJ0PR05CA0069.outlook.office365.com
 (2603:10b6:a03:332::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.3 via Frontend Transport; Mon, 30
 Nov 2026 10:16:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF00002322.mail.protection.outlook.com (10.167.242.84) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 10:16:25 +0000
Received: from BLR-L1-SARUNKOD.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 04:16:20 -0600
From: Sairaj Kodilkar <sarunkod@amd.com>
To: =?UTF-8?q?Cl=C3=A9ment=20Mathieu--Drif?= <clement.mathieu--drif@bull.com>,
	"Michael S. Tsirkin" <mst@redhat.com>, Alejandro Jimenez
	<alejandro.j.jimenez@oracle.com>, Ani Sinha <anisinha@redhat.com>, "Igor
 Mammedov" <imammedo@redhat.com>, Jason Wang <jasowangio@gmail.com>, "Marcelo
 Tosatti" <mtosatti@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, "Richard
 Henderson" <richard.henderson@linaro.org>, Sairaj Kodilkar
	<sarunkod@amd.com>, Yi Liu <yi.l.liu@intel.com>, <kvm@vger.kernel.org>,
	<qemu-devel@nongnu.org>
CC: <Vasant.Hegde@amd.com>, <Suravee.Suthikulpanit@amd.com>
Subject: [PATCH 1/6] hw/i386: Track the IOMMU to which IOAPIC is attached
Date: Mon, 30 Nov 2026 15:42:32 +0530
Message-ID: <20261130101237.1416-2-sarunkod@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101237.1416-1-sarunkod@amd.com>
References: <20261130101237.1416-1-sarunkod@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002322:EE_|LV3PR12MB9096:EE_
X-MS-Office365-Filtering-Correlation-Id: dac98b02-0765-4ac0-a0e9-08df4ecafd98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|7416014|376014|23010399003|82310400026|921020|10067099003|56012099006|11063799006|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	XOYAYi80OecfWsGhgEXE0JdiarJZozk6QMvOEczox0RVMO5Uana24RNshHCVIOP+AdUjQiCOG0bVNIyfzhOQyFTDmN5meXQX/ICgGjQhVNpbPiY2XKfloRLIxU4DrtIsORuF+KjZxai1sX8aPspCmDCHsAxmG4dJlmtfDCM4j4VB/JiptBDHo48hqPtEML+4Ksrven45H74ND1Zg80K9Yqlv1vB/4Cppgi/0o4ayIeiop3IqgsUJG6rU+WYwwlS3nweI/b/0nNkQmdNxJStotg0WGRIoyRojqDQCivWoAAcAtjU38ydTfSpImpFebDD7FNQbDECkFI4EEyWKxNh6FccZBV3gv0jMub7AMh9XPoi7aCQqX2W2dCs93B3mad284Row3fFVxb0pjya3TWYigMt3WrAWESku14x5Q2JEjmBBDGoS7FFhgKFZdtWfT8MD3YaL8kdJtqnoInkF/QWCMJGR1XtzS+kqJVBB7HIHMZPHAp2P4KHyTjB5VSBz6zC8TVv2n3iy/8YAzwKPnrWtgXuGA0uV+bipwrKJILC6mj7LNvdCcqcswHZGHuMwxmojFV5eRxBB2YedryI8W/XtnVWGZRhpZx5wwDtSRgnuZBV8zI9i8ChFSS1WMbD0F2T3pyPaJ9oEv41TNekCy4BBB0NuTcUd/GUqINnQpGMEZETuN+Bp/Lt+W50ErjmE72fIG9KedrmMh11m9jCKhB649/cX7cpUL8bgeM3EA4YEaWzGoOE8GeEHOHqxJh88j7B0
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(7416014)(376014)(23010399003)(82310400026)(921020)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	c3WegYsW4FXUa/9Fg41S9jOB5VOh6DR5Q+9Ocr+aEEcWHS58Askv3LoGTvsuS+7spYs84/ZIJdQMpK5IWHc9mfw6LJMOaEpKA6eY8PfxpVlC3tDIaxlkESdJFUrHkFnJkUUBKoPkvDKYOoMXvwKwXcmX7kipvwUd/BRcVpNBYXhwrqbapPjt6Tv21TBVquuB+pWK5Kl1zuAUiOV9f7a152AiEQDz7kchs6pKqEFsKyWv0O/zOp+R1Ss6E3MBX7OOfhFmOVM1wZTDuQkNW0uFpP1oi8PIcn/1RfRJavuAxBTYcEmIo/GmxD/itEcD1QeNf7IzKHzU6BaOqowtaOIQIiRqLkZbecW2GXmeAjT6OwHd3bpZfH29ACwYK0VRq926NNN7q7nfpvsSS7YS2ASTnHOovH10H1v/NIvWUEI2E3aGOXnz2MYnhnvLlPRFFoV5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:16:25.4236
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dac98b02-0765-4ac0-a0e9-08df4ecafd98
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002322.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9096

Hardware accelerated vIOMMU on AMD requires one vIOMMU per host IOMMU
that backs assigned devices, so a guest can have multiple AMD vIOMMUs.

The IOAPIC sits outside the PCI hierarchy, so its IOMMU cannot be
looked up from a PCI bus. With multiple vIOMMUs, x86_iommu_get_default()
no longer identifies it, yet KVM MSI route fixup, IVRS construction and
the IEC notifier registration all need the IOMMU that remaps IOAPIC
interrupts.

Record it in the x86 machine state when the IOMMU is realized.

Signed-off-by: Sairaj Kodilkar <sarunkod@amd.com>
---
 hw/i386/acpi-build.c  |  4 +++-
 hw/i386/amd_iommu.c   |  4 +++-
 hw/i386/intel_iommu.c |  1 +
 hw/i386/pc.c          |  1 +
 hw/intc/ioapic.c      | 18 +++++++++---------
 include/hw/i386/x86.h |  4 ++++
 target/i386/kvm/kvm.c |  4 ++--
 7 files changed, 23 insertions(+), 13 deletions(-)

diff --git a/hw/i386/acpi-build.c b/hw/i386/acpi-build.c
index 84a8b14d83a6..a2a04de15ba1 100644
--- a/hw/i386/acpi-build.c
+++ b/hw/i386/acpi-build.c
@@ -1885,6 +1885,8 @@ build_amd_iommu(GArray *table_data, BIOSLinker *linker, const char *oem_id,
 {
     AMDVIState *s = AMD_IOMMU_DEVICE(x86_iommu_get_default());
     GArray *ivhd_blob = g_array_new(false, true, 1);
+    X86IOMMUState *x86_iommu = X86_IOMMU_DEVICE(s);
+    X86MachineState *x86ms = X86_MACHINE(qdev_get_machine());
     AcpiTable table = { .sig = "IVRS", .rev = 1, .oem_id = oem_id,
                         .oem_table_id = oem_table_id };
     uint16_t iommu_devid = pci_get_bdf(&s->pci->dev);
@@ -1930,7 +1932,7 @@ build_amd_iommu(GArray *table_data, BIOSLinker *linker, const char *oem_id,
      * Linux IOMMU driver checks for the special IVHD device (type IO-APIC).
      * See Linux kernel commit 'c2ff5cf5294bcbd7fa50f7d860e90a66db7e5059'
      */
-    if (x86_iommu_ir_supported(x86_iommu_get_default())) {
+    if (x86ms->ioapic_iommu == x86_iommu) {
         build_append_int_noprefix(ivhd_blob,
                                  (0x1ull << 56) |           /* type IOAPIC */
                                  (IOAPIC_SB_DEVID << 40) |  /* IOAPIC devid */
diff --git a/hw/i386/amd_iommu.c b/hw/i386/amd_iommu.c
index be4b9b28ef60..031ecbdb3de5 100644
--- a/hw/i386/amd_iommu.c
+++ b/hw/i386/amd_iommu.c
@@ -2732,6 +2732,7 @@ static void amdvi_sysbus_realize(DeviceState *dev, Error **errp)
     MachineState *ms = MACHINE(qdev_get_machine());
     PCMachineState *pcms = PC_MACHINE(ms);
     X86MachineState *x86ms = X86_MACHINE(ms);
+    X86IOMMUState *x86_iommu = X86_IOMMU_DEVICE(s);
     PCIBus *iommu_bus;
 
     if (s->pci_id) {
@@ -2796,9 +2797,10 @@ static void amdvi_sysbus_realize(DeviceState *dev, Error **errp)
      * AMD IOMMU IVRS, hence create a ioapic_as with root bus even though AMD
      * IOMMU is not serving devices attached to root bus.
      */
-    if (x86_iommu_ir_supported(X86_IOMMU_DEVICE(s))) {
+    if (!x86ms->ioapic_iommu && x86_iommu_ir_supported(X86_IOMMU_DEVICE(s))) {
         x86ms->ioapic_as = amdvi_host_dma_iommu(pcms->pcibus, s,
                                                 AMDVI_IOAPIC_SB_DEVID);
+        x86ms->ioapic_iommu = x86_iommu;
     }
 
     if (kvm_enabled() && x86ms->apic_id_limit > 255 && !s->xtsup) {
diff --git a/hw/i386/intel_iommu.c b/hw/i386/intel_iommu.c
index 01befad9a55b..5c1afeaa3940 100644
--- a/hw/i386/intel_iommu.c
+++ b/hw/i386/intel_iommu.c
@@ -5704,6 +5704,7 @@ static void vtd_realize(DeviceState *dev, Error **errp)
     pci_setup_iommu(bus, &vtd_iommu_ops, dev);
     /* Pseudo address space under root PCI bus. */
     x86ms->ioapic_as = vtd_host_dma_iommu(bus, s, Q35_PSEUDO_DEVFN_IOAPIC);
+    x86ms->ioapic_iommu = X86_IOMMU_DEVICE(dev);
 }
 
 static void vtd_class_init(ObjectClass *klass, const void *data)
diff --git a/hw/i386/pc.c b/hw/i386/pc.c
index 4737eb471c14..f36fd02e9823 100644
--- a/hw/i386/pc.c
+++ b/hw/i386/pc.c
@@ -920,6 +920,7 @@ void pc_memory_init(PCMachineState *pcms,
 
     /* Init default IOAPIC address space */
     x86ms->ioapic_as = &address_space_memory;
+    x86ms->ioapic_iommu = NULL;
 
     /* Init ACPI memory hotplug IO base address */
     pcms->memhp_io_base = ACPI_MEMORY_HOTPLUG_BASE;
diff --git a/hw/intc/ioapic.c b/hw/intc/ioapic.c
index e171cf843247..2f0b4b3dcce4 100644
--- a/hw/intc/ioapic.c
+++ b/hw/intc/ioapic.c
@@ -439,15 +439,15 @@ static void ioapic_machine_done_notify(Notifier *notifier, void *data)
     IOAPICCommonState *s = container_of(notifier, IOAPICCommonState,
                                         machine_done);
     X86MachineState *x86ms = X86_MACHINE(qdev_get_machine());
-
-    if (accel_irqchip_is_split() && x86ms->ioapic_as != &address_space_memory) {
-        X86IOMMUState *iommu = x86_iommu_get_default();
-        if (iommu) {
-            /* Register this IOAPIC with IOMMU IEC notifier, so that
-             * when there are IR invalidates, we can be notified to
-             * update kernel IR cache. */
-            x86_iommu_iec_register_notifier(iommu, ioapic_iec_notifier, s);
-        }
+    X86IOMMUState *iommu = x86ms->ioapic_iommu;
+
+    if (accel_irqchip_is_split() && iommu) {
+        /*
+         * Register this IOAPIC with IOMMU IEC notifier, so that
+         * when there are IR invalidates, we can be notified to
+         * update kernel IR cache.
+         */
+        x86_iommu_iec_register_notifier(iommu, ioapic_iec_notifier, s);
     }
 #endif
 }
diff --git a/include/hw/i386/x86.h b/include/hw/i386/x86.h
index abb073ca47d3..43da8ced1933 100644
--- a/include/hw/i386/x86.h
+++ b/include/hw/i386/x86.h
@@ -26,6 +26,7 @@
 #include "hw/isa/isa.h"
 #include "qom/object.h"
 #include "system/igvm-cfg.h"
+#include "hw/i386/x86-iommu.h"
 
 struct X86MachineClass {
     MachineClass parent;
@@ -85,6 +86,9 @@ struct X86MachineState {
      */
     AddressSpace *ioapic_as;
 
+    /* IOMMU used by IOAPIC */
+    X86IOMMUState *ioapic_iommu;
+
     /*
      * Ratelimit enforced on detected bus locks in guest.
      * The default value of the bus_lock_ratelimit is 0 per second,
diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
index 76528f1123f4..9bedf1fe680b 100644
--- a/target/i386/kvm/kvm.c
+++ b/target/i386/kvm/kvm.c
@@ -6771,8 +6771,8 @@ int kvm_arch_fixup_msi_route(struct kvm_irq_routing_entry *route,
 
     if (dev) {
         iommu = x86_iommu_device_get(dev);
-    } else if (x86ms->ioapic_as != &address_space_memory) {
-        iommu = x86_iommu_get_default();
+    } else if (x86ms->ioapic_iommu) {
+        iommu = x86ms->ioapic_iommu;
     }
 
     if (iommu) {
-- 
2.34.1

