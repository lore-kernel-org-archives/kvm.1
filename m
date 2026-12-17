Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543519;
	b=vyUQgN9ytCXKWSaW2v+8NnwycHrV4zNM6uy2xLhOLy5bPKXsbTRzq8dqL7Kq4NyJIiQz
	 CjOyuBYAg1+98swdVcjbSSQ2C01MEp5c2LmVXC/So5EdUXemSEjygsDdEMOfj2tIl8gWJ
	 u1i3/yWc87f0myRi1h+07ynX86t3eGuUP3XQkJrJvOjmiFb63wRqIL8grvxevLEDRv26a
	 AOzNoe7YlwuAV0tErdsOWIZ9ySFr5ZALy7TZqoiuy6fjeD3Q2inbRLUzooNfPaPHaIKhb
	 9NfAuxWSptkGPkQBw/WqVeqdbTJQwybV8SkwW1ay8hZVJ+uitaZtRdDj4TpBKMR+H4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wKgrrb+rx7HuVm9Uxl9r0pUFMwYXtZRcBhcO70ngG2o=;
	b=BoKW4cLgRodWJePw0SMtSREx/rq/7L+srlVWVz0ntuPb0WtoQmleE6TzLQn9dnRd4BsB
	 5XTY+S5gAMX6b+IH1rJV/iMbPsvQzGweALgmhOlBH/ZtNANrql8xrsfjsRlxec/NGK9dL
	 y1nxFbPbImZmpzJczWCULi7ckKz0kpp8F979nBdJFqu1AN3fGi/cSnL9gQO7NaBwcUIJM
	 O5JUeQOPZIwcG4ZxywCpRI9trw9MqE5QcgKO25NgK+gWQd+flZdoEhTpXW50kLn//g++w
	 02MQ6tBZPa/5fe6uZOAPsGI+dnSxANLIpocmL0TYRRSJfNmq1Qd2a/alZh7PwoxMwjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uCI6HR6r;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698A9606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 698A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uCI6HR6r
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso564518a91.0
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543519; x=1798148319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wKgrrb+rx7HuVm9Uxl9r0pUFMwYXtZRcBhcO70ngG2o=;
        b=uCI6HR6rT8u+5xysgSnnlEvmvKwKmdAEtdKKhXWvv+o8fWbjKRorsJjzWw9Hgyqzxg
         7zGFYRji4SkpBznviqJTGljqOH2S9IcQJbERPLEjljmvhhQ++GiQlHh9oVlzvVmPAtVZ
         u/wVC/umXs5yM3XoGRrF0yXsV5S3eu8k3tvGFUZeacFAQDY1SduZcBryz9b5RDWlF4Nh
         +fWKzTDkHugHMVOuUpvkYsLXODresWBHxr4WG9u0yz8Fag2taUBRZJGf4k2uscyPc6Zx
         Avy8HY+eQyfsw36vQ6VypQXv5WXU6yXTgy8+Al37nxcAVorTSgMAxdOBQEHam5LXchD8
         6lcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543519; x=1798148319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wKgrrb+rx7HuVm9Uxl9r0pUFMwYXtZRcBhcO70ngG2o=;
        b=xqrW8nnhqT3Oln4JnK83z8597eAH87Xk3YmzDVeCD+sERcnDs2DeJFdXiHcaf3kN0i
         LL2PyF6FvGxpjr1Fj34O4oQYN/fjmnVkdcOjO1t0Z65CeeRe223HnNrTHsYG2mt7SHGc
         NV7BQxHlxQAgw4Yc+XNih/2Ladl7HsXAoLe1zKe0TAQT+RkMFV8JhAouxAwtj5vMVaIt
         tG3y9hAAjVhwx3qpo2Vto5uJYY+Q+VoNhCEus7WTTq6Z1n5B3/alGKPWETT+dQmOgtPl
         PF5UAXezIi0hOmadEJiuS0jre7PRR6w4Y+wS7CqErxBLyXql791nCUJMoZxJgrjwOUgt
         RbRw==
X-Forwarded-Encrypted: i=1; AL+hErHnt3Zib11bb+vIoTx0CIKZ9bMcgk3qIMSZuiHazG4A+srm8AFadGyyu3IhTJcP/j9Usmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWXWLhTpzufzNL7IUDYL9okpiiaeOKv7JEhF3CLtKL5UibwW+Q
	m0A59M02q+BIBSZuPgZq3wQ1B+4IAXL3RxPbF+wE5URsamhVeJ7t/L9SLbD+ZWEyxuI=
X-Gm-Gg: AZFdTZfyqpHPxTuSEdJU1yts8UXm8tTUltgouyktxSqmM1dA5SrJC3Llwa6QBdsdKpS
	DveLc5+Yahy/otxdcq9ZQaoguWrPzxLJuys7iLlMPeO70UivMzA017gNoxSaVYZnAPBg2RVWrPy
	cMBoX4rsgV2WxxyFm4IxvYShL5p6Kh1vGJ6GFI1tsnhh3DoXQY1X45IYAfQhsejLU7jIIRSD7G9
	+n1NOfVGWB5KxDuGRESSC5xvWJbNuJkC7vGoqTAvXBV2D1xmYkifCwkdPwUXnQoHZsMHCCzLK4R
	vxJinAMlBvodgvIIuy3egUr/YZWG0iFnWJgVAIL/2T2PXUVOu5NNC6yFsfEG14V9GJNm78PKrha
	0W4fyCYv0o2tJhRe91yKHnn2s8bc8mSnbm+UDjbmIGQ4JFM0D2Ef6LqjKgIOgK6nCi9ZaMG4U10
	qGyZs7oSqGNkw0Xxzdp8lUdlj6FmI5oa+akKKmP5+pFhsoQ193LrI5o/ORNHtLFCMVKWqMD0fvC
	r5fCJMquT/6AIsBXBY7vmvDkiblqeHCkJNGUXUNeV/X8zzWJQGmI66jyNUnqUxgi9tgPr3udCpq
	CeLdUGXgSyL/s5YE2c3rQnaXeCbA3DLEDdRxkLmzu3K664pCzywmEEGjQNJBKArpiI8uhyKEvbD
	tvZLj6BWsV3DmAMCmAXWpAg==
X-Received: by 2002:a17:90a:6c97:b0:3b9:8904:e355 with SMTP id 98e67ed59e1d1-3b98904eb55mr495840a91.26.1797543518539;
        Thu, 17 Dec 2026 13:38:38 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:37 -0800 (PST)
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
Subject: [PATCH v8 21/24] target/arm/kvm-rme: Add DMA remapping for the shared memory region
Date: Thu, 17 Dec 2026 15:37:54 -0600
Message-ID: <20261217213757.2945959-22-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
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

