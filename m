Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796740146;
	b=NtRm03vDbA9RFHhm2+KBrHoCbVNoQK2cnVGldeisttFQce8IN8XjpzEyWo6V1dR0h8sC
	 3ogOpBBRd9TYKw3uZRRqMLIBZ5wWgSJ1x6EHo0cVP9zNoB7fxW57nclkzLwOUhP3tG24o
	 1VOQbyWgqvbvD3Xw9JVohu9H5ZvRYKUI8VtjCbwuLm4WtD+mbYwjbAVorDa8xRJjl1H+N
	 Usjva79Z0r7CmzDrbehMI6dDyUXFwYJpUq6Pi84Ak5c5///0e4cOJEwaU7U1H+PlqCOxW
	 /g7o0hNbHclrHhsb/a1ogkuc3eun3YN3CKrURp9JNndpS0MUakmIBblJR0fKpv7u4NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740146;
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
	bh=ymbE5by0HAFhcpQ6GdK5dtqHYGlfGSITHOA6hUSq/1s=;
	b=IGJ4lXnEfv1UT8Fqcmb+lnX7mirXAd4vjo72O2Pe0LQPsTaj3cFUX0wt4HI91SZAUlOD
	 UDue9WTnKP8CbgkKdMOqrXJKEJ0SAUO2+GO8mhs1+fkuvbBNgGoT5b0U7MqgtKLSFYs56
	 6zY6MFrRnjv5Px21L5uqT7EG8wjCtNVPQrtMR9qn6AS8FMHbXcbkgwsqqzQRo/Pmdg963
	 /MSjXB7sY0sXyMPsKzeSqqmlqLoU3AnZK0USkvWv5Tp31kONOeONa7fiMndSeGzhTfm4w
	 UIkpOb7XO+tgItFjRuoB7pQfuM39G/OF0LtvugB2yY1NWt0Gy+nDZ0BekNECTow0dVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Pdo0Zhp/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.61
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013061.outbound.protection.outlook.com [40.107.201.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F266D606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 14:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F266D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pdo0Zhp/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e1jZtmZxDuANapX2zhFLX/mWAd7S0KcLwNfkLxDRkk4Xd2sBoXuNRi5+BZ6YmUiaVaeZ5rUgdgqK/CAb2yZX7SIMZcMLZH7dF+yinwrpm54zTYeW0ipCP04KYp6riHAWUvoRU/MtgtOpMO/afwArY4x/Mxo6cAxtsFMV5LALkHs5I8poZ4petorOZxuszkL4QRC2n/GM1iZkTyK7KeL/DRvasF9XTScwIyLyvwXyt3mnSW1LAJX1aoIcLRnk7u19jZ59BqBtV7UnhzqZDOyKjn86hkYnVFLRFYCcApFdf3nD1ygFsempnE+qNF7V14foCShZzXPg2potR3w81QTXkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ymbE5by0HAFhcpQ6GdK5dtqHYGlfGSITHOA6hUSq/1s=;
 b=eAeBdpKVi8gP9EtqoBZpP/yoxMEGNM88gHTyULWnb9xe/KKh7Hmnvag7vEHErtEo+A2bSOgSVJ8W5ZUYiIkKRwRs7mhoUySWysy+caq19TwQH15UhS8WiX49GJTgofi5x7fdBOvOZSlCGE3YIWtK6HFmHUMYOtmXtWzmXpV1egIF9VHqZsigoNlD3hv6r0j/XE+ykSNYtRm7pzuiDMXlw5KVFdArFl97AEmPwzmu/b+uY2651SjM2+rOVB5OGXIiIYOEi8S4qlwsiUHR0gylz0G1rT989uf/TOlP/8/zueOFGIlQm+VseNfls0rH3bfWTFegR8tONTORaO5mHE35bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ymbE5by0HAFhcpQ6GdK5dtqHYGlfGSITHOA6hUSq/1s=;
 b=Pdo0Zhp/UA9nJZxfjFyncmSbpZXjHRwe7dEp9K6eTYsljlcizNFkLaXrLTlwW8RNUQdCMnSenAX2wO6wEWpinR5zh1yvVNb/m056yZuc7YWlHKec6I1mW6WqWYOiHTOiVNN9Pu5N6EtZjF9UpuPj16P1lk03Jb5a6n7rMdFOU+Q=
Received: from DS7PR03CA0198.namprd03.prod.outlook.com (2603:10b6:5:3b6::23)
 by MW4PR12MB7000.namprd12.prod.outlook.com (2603:10b6:303:208::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 14:28:57 +0000
Received: from DS8PEPF000000E3.namprd05.prod.outlook.com
 (2603:10b6:5:3b6:cafe::43) by DS7PR03CA0198.outlook.office365.com
 (2603:10b6:5:3b6::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 14:28:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS8PEPF000000E3.mail.protection.outlook.com (10.167.23.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 14:28:57 +0000
Received: from localhost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 08:28:56 -0600
From: Michael Roth <michael.roth@amd.com>
To: <qemu-devel@nongnu.org>
CC: <qemu-stable@nongnu.org>, Paolo Bonzini <pbonzini@redhat.com>, Marcelo
 Tosatti <mtosatti@redhat.com>, Zhao Liu <zhao1.liu@intel.com>, Ani Sinha
	<anisinha@redhat.com>, <kvm@vger.kernel.org>
Subject: [PATCH] i386/sev: Fix AP launch measurement across confidential reset
Date: Tue, 8 Dec 2026 08:28:28 -0600
Message-ID: <20261208142828.16653-1-michael.roth@amd.com>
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E3:EE_|MW4PR12MB7000:EE_
X-MS-Office365-Filtering-Correlation-Id: 4bf9cf3c-9366-40dc-a89c-08df55379813
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|36860700016|30052699003|82310400026|10067099003|261028144727099003|56012099006|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261026121527099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	NGOK4c3NhqcVdvlPL2AOfFYDu7fNoiRQKrC1obRnJSlHKbQ2AB/RF9RG61GDYAXoVFQUR3NyUuQzfZZ799I53ZaBbd4fkbGXWJ/Oca+kyLMUKthHjqs2e1Pi6ze2IBZzxIbMZSRqxobM6rdFt6k6G8sYdGtYofTn+CaHXfAx4PZDKQnc/6JLNs2o+L4NO68w7oNYstSjjajMuiOOsYGiZmq7HS79eRQvTQo4FaGvaY+svX+3IgPs9f02kG2kqAb5T3uRGD7gWgd2A5AJFuYFJEhBFoq2er72bpxgmecyLscx64Hjwux5Rza1XIQY6vPyJd/ltwoBIiRckzDTCuhTzoyPExC3hhPxrUF8bQOD2STkw/13RZQmg3lp3YSxE3xJ2Y0sb2wzcmxUjMJSkkVISd/Lt/x4Q0jgCcM0psQ+vup3hIijASTEu+ylNRmGfBUn4Ky7EWiZsmukEos/UFbt49VRt8uEMk4EQl1OaUKkWPXLrAFtaghYA/vCEDalTwJz0FPd3FGgvnkZ4Foe4iqCHURZNo3znhJfz7yQ5T6LuuFqIT3UdRHEwL2v3quGaO1RcusJE257G3JTnBI/viMUrolKE4/ZpqxBq1Wzm/cqjE+9EFoh2kaOn59ZSV1AQqPQaoHnzdxdwzlYQJscgmPDuUzcCgpkBwGJGOGmk0/WRxlzX+NeFLEhnFGZmo2lfoPB94NT33+D5lNTvmMXaSDt6Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(36860700016)(30052699003)(82310400026)(10067099003)(261028144727099003)(56012099006)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261026121527099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mVKJGoiVNzQpgmaLbR3PuvLcbhb3t9ZbqUIiBy+FOSlGxGJ3o4VZUvEaIQYYwi4GnPjOtZMFalvcGQnEYr5eNBguPXZVpX/kjPwrOVRDmvwSVVy3HyQEYtsCeZnXSH0z92Kl8KH+V5yWohV6Td4oN90+WwU7UDcgs7fOgo6VB27ry1OzliDF1N8HikMPeJY0KK/pSJ2avVigVBXjXxUoMwG5dO+SwlL66QbZ7y4RVLkNLXwYRIeZxWCS5sjj89gHMd5oayxFWDF4c5EqSpXM/ZoMfS9Li6rqBOFcX6fREEa+V1AXdNRAlFC9V4IxtgO9ZzaLAzQgEn0JNVk9oLaFo5wwj4jA6uIJh8dLKNRTn2ZDanN/4BDFWO0EjSyGfHm1s5CGFHE5bPwdwbwoSSpxxSFu54rkM+/kHlkg3q/w/pITtPp9mADsEX6M3hcXZkiE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:28:57.2092
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4bf9cf3c-9366-40dc-a89c-08df55379813
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E3.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7000

Currently the reset vector for APs (non-boot vCPUs) is scanned for (in
the OVMF firmware binary) in sev_es_save_reset_vector(), which saves the
result in the AP's VMSA structure, along with the vCPU's reset-time
register state. sev_es_set_reset_vector() will then later sync that
VMSA state to the actual vCPU state prior to launching the guest. So the
guest launches with the vCPUs in the expected reset state, and the
measurement of that register state as recorded by the host will match
the expected measurement based on the VMSA values.

However, on confidential reset, the firmware will be reloaded and
re-scanned for the reset vector via sev_es_save_reset_vector(), which
will then be sync'd into the VMSA for the vCPU along with all the rest
of the vCPU registers. However, the vCPU will not be in a reset state at
this point, so stale register values from before the reset will be
stored into the VMSA. Then when sev_es_set_reset_vector() is called
later, these stale VMSA values will be synced back to the vCPU register
state prior to re-launching the guest. This causes the measurement to
potentially change after each reset, which is generally a fatal
situation for the guest owner.

Fix this by 1) no longer relying on the VMSA to store the reset vector
and instead storing it in the sev-es-guest/sev-snp-guest object common
state, and 2) always doing an explicit reset of the vCPU before
initializing a fresh VMSA structure so that the VMSA will contain the
reset-time vCPU state just like it did for the boot-time launch of the
guest.

Fixes: 98884e0cc109 ("accel/kvm: add changes required to support KVM VM file descriptor change")
Cc: qemu-stable@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Marcelo Tosatti <mtosatti@redhat.com>
Cc: Zhao Liu <zhao1.liu@intel.com>
Cc: Ani Sinha <anisinha@redhat.com>
Cc: kvm@vger.kernel.org
Signed-off-by: Michael Roth <michael.roth@amd.com>
---
 accel/kvm/kvm-all.c | 10 +++++++++
 target/i386/sev.c   | 54 +++++++++++++++++++++++++++------------------
 2 files changed, 43 insertions(+), 21 deletions(-)

diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
index 411f28dde2..2ccda083eb 100644
--- a/accel/kvm/kvm-all.c
+++ b/accel/kvm/kvm-all.c
@@ -2900,8 +2900,18 @@ static int kvm_reset_vmfd(MachineState *ms)
      * for confidential guest, this is the last possible place where we
      * can call synchronize_all_post_init() to sync all vcpu states to
      * kvm.
+     *
+     * That also means this is the last chance to reset vCPUs prior to
+     * relaunching the guest, so go ahead and do that here too since the
+     * normal reset that happens later will be too late for confidential VMs.
      */
     if (ms->cgs) {
+        CPUState *cpu;
+
+        CPU_FOREACH(cpu) {
+            cpu_reset(cpu);
+        }
+
         cpu_synchronize_all_post_init();
     }
     trace_kvm_reset_vmfd();
diff --git a/target/i386/sev.c b/target/i386/sev.c
index 604c2255ac..f7eb7c5295 100644
--- a/target/i386/sev.c
+++ b/target/i386/sev.c
@@ -139,6 +139,8 @@ struct SevCommonState {
     int sev_fd;
     SevState state;
     ResettableState reset_state;
+    uint32_t reset_addr;
+    bool reset_addr_valid;
 
     QTAILQ_HEAD(, SevLaunchVmsa) launch_vmsa;
 };
@@ -2333,48 +2335,61 @@ static void initialize_vmsa(const CPUState *cpu, struct sev_es_save_area *vmsa)
     vmsa->rflags = env->eflags;
 }
 
-static void sev_es_set_ap_context(uint32_t reset_addr)
+static void sev_es_set_ap_context(CPUState *cpu, uint32_t reset_addr)
 {
-    CPUState *cpu;
     struct sev_es_save_area vmsa;
     SegmentCache cs;
 
+    if (cpu->cpu_index == 0) {
+        /* Do not update the BSP reset state */
+        return;
+    }
+
     cs.selector = 0xf000;
     cs.base = reset_addr & 0xffff0000;
     cs.limit = 0xffff;
     cs.flags = DESC_P_MASK | DESC_S_MASK | DESC_CS_MASK | DESC_R_MASK |
                DESC_A_MASK;
 
-    CPU_FOREACH(cpu) {
-        if (cpu->cpu_index == 0) {
-            /* Do not update the BSP reset state */
-            continue;
-        }
-        initialize_vmsa(cpu, &vmsa);
-        seg_to_vmsa(&cs, &vmsa.cs);
-        vmsa.rip = reset_addr & 0x0000ffff;
-        sev_set_cpu_context(cpu->cpu_index, &vmsa,
-                            sizeof(struct sev_es_save_area),
-                            0, &error_fatal);
-    }
+    initialize_vmsa(cpu, &vmsa);
+    seg_to_vmsa(&cs, &vmsa.cs);
+    vmsa.rip = reset_addr & 0x0000ffff;
+    sev_set_cpu_context(cpu->cpu_index, &vmsa,
+                        sizeof(struct sev_es_save_area),
+                        0, &error_fatal);
 }
 
 void sev_es_set_reset_vector(CPUState *cpu)
 {
     if (sev_enabled()) {
-        sev_apply_cpu_context(cpu);
+        SevCommonState *sev_common =
+            SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
+
+        /*
+         * For non-IGVM APs, update the CPUState fields relating to initial
+         * reset vector. For others (IGVM/BSP), the value will come directly
+         * from the VMSA.
+         */
+        if (sev_common->reset_addr_valid && cpu->cpu_index != 0) {
+            sev_es_set_ap_context(cpu, sev_common->reset_addr);
+        } else {
+            sev_apply_cpu_context(cpu);
+        }
     }
 }
 
 int sev_es_save_reset_vector(void *flash_ptr, uint64_t flash_size)
 {
+    SevCommonState *sev_common;
     uint32_t addr;
     int ret;
 
-    if (!sev_es_enabled()) {
+    if (!sev_es_enabled() || sev_common->reset_addr_valid) {
         return 0;
     }
 
+    sev_common = SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
+
     addr = 0;
     ret = sev_es_find_reset_vector(flash_ptr, flash_size,
                                    &addr);
@@ -2382,12 +2397,9 @@ int sev_es_save_reset_vector(void *flash_ptr, uint64_t flash_size)
         return ret;
     }
 
-    /*
-     * The reset vector is saved into a CPU context for each AP but not for
-     * the BSP. This is applied during guest startup or when the CPU is reset.
-     */
     if (addr) {
-        sev_es_set_ap_context(addr);
+        sev_common->reset_addr_valid = true;
+        sev_common->reset_addr = addr;
     }
 
     return 0;
-- 
2.43.0

