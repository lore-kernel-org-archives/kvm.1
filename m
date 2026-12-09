Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847421;
	b=nrosCTFoGtqKXbVmx0s5QhFDpfwclPz3XPV2cXN6i+Au8Vrr+NQuC2PjunnaQx2q87aP
	 ACd6OcE3G93f+TWw+04tqsypX3ORH9wr2U8GL3jnJZy6tGFnVKfxOaHqovn0UXQ+AuQ57
	 2ub9T2CAOer4pzx9y+bwBDoW/ApSZhrVnPTkI0r2FMF3g+oiX0MY9MO3/gV12+MQgwNtF
	 WrQF3MhQ+5eJzZmqRLutAwgky4w7J8y2/1VvehOjiuot/D9/AYaDvwQZ7MvWE4SmPBree
	 xlXfhZObHcL73JcXO7nymtKMGUh3TpsUcd7wgFj+lvXMNHiNokooSyYcgRmS2PG9xSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wKgrrb+rx7HuVm9Uxl9r0pUFMwYXtZRcBhcO70ngG2o=;
	b=u/DHzhmR9Yf6SpZHANI+hIq6LTpDY7drooRU9YY3WcZxRs4rt02X98wkINnj3To8lake
	 UpDfe6XWbNegNtNnhgmD6YljhWFT1VMAipi9uC0PhATowni27ou1/rnOjrInCCd/shI1V
	 Bi1mbemc1MAswNpQo18u/TdWdHpiIcT5Xfp96oW8katNmj5+KgcWk7QUZUvUzGIZubWWh
	 nRUdzqxVuTP7uF7iDAEpj1bFCS/OPlkTS2hPBvq2hFac8NIKBO3Lo++FXNL5OQXes2cmu
	 LUTBfmDBkGUqIRwPKholDuCJQH0x1ZOOm5K9pE+sqr6LK3im9kOcZOMzPBtdbb+isHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kK9Yanb4;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9D6606A32E
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D9D6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kK9Yanb4
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f066274caeso8269325ad.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847420; x=1797452220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wKgrrb+rx7HuVm9Uxl9r0pUFMwYXtZRcBhcO70ngG2o=;
        b=kK9Yanb496CpbQUJe0PLSeIDcbxhBOvd3BsXQKCKiJuk+9/8U/PrJTicqsGV8Xc64t
         5lhng3EQWGPUX+5kLcCkZWJnRRJKAfvNypKY5g/kN/5QjaV3gfw/VVMXRArz09AqhYL2
         CS9ZsLQAU0nsBeED7MqX5wXhP38APDS/nFvJZratf12/EaLnJPphSLTPcsAS0WS22w1Z
         DVS0LnTie/2PUOO8lgEW+CJHASDg+y5mD6Y/cHIW9VfjjKgBfiiXQdb9TQ5UFXzgtLrY
         9xrr15N08YNRtaeWJUy1U2NrRxl5cjM4+jZ8x3UOc5Pw3tDBCQBBfsF/sctyvTP/WdjC
         BASQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847420; x=1797452220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wKgrrb+rx7HuVm9Uxl9r0pUFMwYXtZRcBhcO70ngG2o=;
        b=ZEjRa2esYvxKasadvLYI/JgunpMq/b1XzkrZaDU3urwmiBDuwTTPudGAvxdeDb2qNm
         ywb6MGLbvbHqK5HSAiQNCe27YFM4hggaKMn6uwrgculDoX4K+33uExfyIau1FHXfq0sZ
         fJsjJykueLBkgPlfsasnhcjMSXdl/QoBMOBdTh6n+v2HGxcluudhM+tcD25aKOUuQAG7
         yutAbzys2rlH/icbILtLm/kje2oejdHyQ4gCF1mi5nBLDharypUDntL4IFcnBxAciEeQ
         tWWoDAQHPZmZEDCl66+JpcSic4GWq7zYSIMpp//FZZBFC5BGSxIuP4FU7/mpsvFTiJEn
         KD+A==
X-Forwarded-Encrypted: i=1; AL+hErGuX/WZJnvgDaXT8dGLGIRNS68vI/JEoL+FgD5j+L57OVEQ9oK61b6cyJBA1kt+WJKq740=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmlc/kecW7l67XYvnXN1ADIAADPdVKWSOkS5E0kF0MMOkHgwX4
	Q57LSy0T/M0MiotSIadwLJ3Ma5Ws8GL8MLbq5wEykLdO14qu2+s1nhBjGSAl8c6JAuM=
X-Gm-Gg: AZFdTZdE016u3DsjBcweGzq0YbKymBIh8IzKbQ29D+r+Wu9tuNW+7o0CcOkWcKAtdYo
	knk2RYQTFDJqRCE7b3azCKSYiAPWsBSYUzbWCtO82UJqpwsh4rj9TJUZgsGvKC4WSsuPVwA++SL
	2lY2Vhy8bGyXW84ZOeRvidsfDLQ3nHOWsJ6p+XIucM9+OUmZz9IdI8P2WPJiCoKNX57fTy3Sdbz
	1AyOgbc1PVNeHGGbXD+Om5Sp/doNJAtHRDI34Ky2USxCVgbNFeYX8EytVnyPvwJdupXxoLjbjhk
	Wog3D2Q1wl4H9vU5Htw4roq5lPteCwBDKSJoCBo1Z2pzCP3kySJW/wPnVJjQj5ys2R7HxRssYea
	LQcjJdlVY0ldPgt+SCHf2TiLBNMvCuaaJ/M2bwLW/Tyk9koopoO1KEbVB+C0qfsL+O3fqoaDBHV
	JIcJh7qj+5wbnQyAiuRD/zuIW0oMesgfjfJOpzptMDguGz9RtyJqEQvNFhN3/eyVEput6AFKRV/
	z6TA8FL7yq8JYFnLi08Uk56mUjDHEXpCg28zC3vSQBImpxmFLcMKH56LnymZ7XtQCksdiEUq87Y
	YeUIP8DuYteKScq29FjZ9SdnSQ0UPi32KwzV1MK2l0rJBJWj4jfoY6s=
X-Received: by 2002:a17:902:f786:b0:2f1:3a0d:b4b with SMTP id d9443c01a7336-2f42c577080mr38661595ad.24.1796847420318;
        Wed, 09 Dec 2026 12:17:00 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:59 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com,
	kchamart@redhat.com,
	pierrick.bouvier@oss.qualcomm.com,
	peter.maydell@linaro.org,
	mst@redhat.com,
	cohuck@redhat.com,
	pbonzini@redhat.com,
	eblake@redhat.com,
	armbru@redhat.com,
	enju.kohei@fujitsu.com,
	lorenzo.pieralisi@linaro.org,
	gshan@redhat.com,
	michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 21/24] target/arm/kvm-rme: Add DMA remapping for the shared memory region
Date: Wed,  9 Dec 2026 14:16:24 -0600
Message-ID: <20261209201627.358877-22-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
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

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

In Arm CCA, the guest-physical address space is split in half. The top
half represents memory shared between guest and host, and the bottom
half is private to the guest. From QEMU's point of view, the two halves
are merged into a single region, and pages within this region are either
shared or private.

Virtual devices implemented by the host are only allowed to access the
top half. For emulated MMIO, KVM strips the GPA before returning to
QEMU, so the GPA already belongs to QEMU's merged view of guest memory.
However DMA addresses cannot be stripped this way and need special
handling by the VMM.

When emulating DMA the VMM needs to translate the addresses into its
merged view. Add an IOMMU memory region on the top half, that
retargets DMA accesses to the merged sysmem.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/virt.c         |   2 +
 target/arm/kvm-rme.c  | 106 ++++++++++++++++++++++++++++++++++++++++++
 target/arm/kvm-stub.c |   4 ++
 target/arm/kvm_arm.h  |  10 ++++
 4 files changed, 122 insertions(+)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index dbb5d2d6fc0c..db39d08c8831 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -3338,6 +3338,8 @@ static void machvirt_init(MachineState *machine)
                                vms->fw_cfg, OBJECT(vms));
     }
 
+    kvm_arm_rme_init_gpa_space(vms->highest_gpa, vms->bus);
+
     vms->bootinfo.ram_size = machine->ram_size;
     vms->bootinfo.board_id = -1;
     vms->bootinfo.loader_start = vms->memmap[VIRT_MEM].base;
diff --git a/target/arm/kvm-rme.c b/target/arm/kvm-rme.c
index 0996cddf0849..3676e34c494e 100644
--- a/target/arm/kvm-rme.c
+++ b/target/arm/kvm-rme.c
@@ -11,11 +11,13 @@
 #include "hw/core/boards.h"
 #include "hw/core/cpu.h"
 #include "hw/core/loader.h"
+#include "hw/pci/pci.h"
 #include "kvm_arm.h"
 #include "migration/blocker.h"
 #include "qapi/error.h"
 #include "qemu/error-report.h"
 #include "qemu/memalign.h"
+#include "qemu/units.h"
 #include "qom/object_interfaces.h"
 #include "system/confidential-guest-support.h"
 #include "system/kvm.h"
@@ -24,10 +26,31 @@
 #define TYPE_RME_GUEST "rme-guest"
 OBJECT_DECLARE_SIMPLE_TYPE(RmeGuest, RME_GUEST)
 
+/*
+ * Realms have a split guest-physical address space: the bottom half is private
+ * to the realm, and the top half is shared with the host. Within QEMU, we use a
+ * merged view of both halves. Most of RAM is private to the guest and not
+ * accessible to us, but the guest shares some pages with us.
+ *
+ * RealmDmaRegion performs remapping of top-half accesses to system memory.
+ */
+struct RealmDmaRegion {
+    IOMMUMemoryRegion parent_obj;
+};
+
+#define TYPE_REALM_DMA_REGION "realm-dma-region"
+OBJECT_DECLARE_SIMPLE_TYPE(RealmDmaRegion, REALM_DMA_REGION)
+OBJECT_DEFINE_SIMPLE_TYPE(RealmDmaRegion, realm_dma_region,
+                          REALM_DMA_REGION, IOMMU_MEMORY_REGION);
+
 struct RmeGuest {
     ConfidentialGuestSupport parent_obj;
     Notifier rom_load_notifier;
     GSList *ram_regions;
+    uint8_t ipa_bits;
+
+    RealmDmaRegion *dma_region;
+    AddressSpace dma_as;
 };
 
 typedef struct RmeAlignedSlab {
@@ -287,3 +310,86 @@ static void rme_guest_init(Object *obj)
 static void rme_guest_finalize(Object *obj)
 {
 }
+
+static AddressSpace *rme_dma_get_address_space(PCIBus *bus, void *opaque,
+                                               int devfn)
+{
+    return &rme_guest->dma_as;
+}
+
+static const PCIIOMMUOps rme_dma_ops = {
+    .get_address_space = rme_dma_get_address_space,
+};
+
+void kvm_arm_rme_init_gpa_space(hwaddr highest_gpa, PCIBus *pci_bus)
+{
+    RealmDmaRegion *dma_region;
+    const unsigned int ipa_bits = 64 - clz64(highest_gpa) + 1;
+
+    if (!rme_guest) {
+        return;
+    }
+
+    assert(ipa_bits < 64);
+
+    /*
+     * Setup a DMA translation from the shared top half of the guest-physical
+     * address space to our merged view of RAM.
+     */
+    dma_region = g_new0(RealmDmaRegion, 1);
+
+    memory_region_init_iommu(dma_region, sizeof(*dma_region),
+                             TYPE_REALM_DMA_REGION, OBJECT(rme_guest),
+                             "realm-dma-region", 1ULL << ipa_bits);
+    address_space_init(&rme_guest->dma_as, MEMORY_REGION(dma_region),
+                       TYPE_REALM_DMA_REGION);
+    rme_guest->dma_region = dma_region;
+    rme_guest->ipa_bits = ipa_bits;
+
+    pci_setup_iommu(pci_bus, &rme_dma_ops, NULL);
+}
+
+static void realm_dma_region_init(Object *obj)
+{
+}
+
+static IOMMUTLBEntry realm_dma_region_translate(IOMMUMemoryRegion *mr,
+                                                hwaddr addr,
+                                                IOMMUAccessFlags flag,
+                                                int iommu_idx)
+{
+    const hwaddr address_mask = MAKE_64BIT_MASK(0, rme_guest->ipa_bits - 1);
+    IOMMUTLBEntry entry = {
+        .target_as = &address_space_memory,
+        .iova = addr,
+        .translated_addr = addr & address_mask,
+        /*
+         * Somewhat arbitrary granule for users that need one, such as
+         * address_space_get_iotlb_entry(). Should be relatively large to
+         * avoid frequent TLB misses. It can't be larger than memory region
+         * alignment (eg. address_mask) because that would mask the whole
+         * address, preventing vhost from finding the correct memory region.
+         */
+        .addr_mask = 4 * KiB - 1,
+        .perm = IOMMU_RW,
+    };
+
+    return entry;
+}
+
+static void realm_dma_region_replay(IOMMUMemoryRegion *mr, IOMMUNotifier *n)
+{
+    /* Nothing is shared at boot */
+}
+
+static void realm_dma_region_finalize(Object *obj)
+{
+}
+
+static void realm_dma_region_class_init(ObjectClass *oc, const void *data)
+{
+    IOMMUMemoryRegionClass *imrc = IOMMU_MEMORY_REGION_CLASS(oc);
+
+    imrc->translate = realm_dma_region_translate;
+    imrc->replay = realm_dma_region_replay;
+}
diff --git a/target/arm/kvm-stub.c b/target/arm/kvm-stub.c
index 88cbe8d85c41..d17980cc8043 100644
--- a/target/arm/kvm-stub.c
+++ b/target/arm/kvm-stub.c
@@ -42,6 +42,10 @@ bool kvm_arm_el2_supported(void)
     return false;
 }
 
+void kvm_arm_rme_init_gpa_space(hwaddr highest_gpa, PCIBus *pci_bus)
+{
+}
+
 /*
  * These functions should never actually be called without KVM support.
  */
diff --git a/target/arm/kvm_arm.h b/target/arm/kvm_arm.h
index 9c7e7f654a0b..4dcb661e4447 100644
--- a/target/arm/kvm_arm.h
+++ b/target/arm/kvm_arm.h
@@ -241,4 +241,14 @@ void arm_gic_cap_kvm_probe(GICCapability *v2, GICCapability *v3);
  */
 char *kvm_print_register_name(uint64_t regidx);
 
+/**
+ * kvm_arm_rme_setup_gpa
+ * @highest_gpa: highest address of the lower half of the guest address space
+ * @pci_bus: The main PCI bus, for which PCI queries DMA address spaces
+ *
+ * Setup the guest-physical address space for a Realm. Install a memory region
+ * and notifier to manage the shared upper half of the address space.
+ */
+void kvm_arm_rme_init_gpa_space(hwaddr highest_gpa, PCIBus *pci_bus);
+
 #endif
-- 
2.53.0

