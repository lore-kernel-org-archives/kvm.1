Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543497;
	b=J7/1yJEFCIP4y/VrLafeWAgBNYhy8KN35QnNFvQwRZ1ebKwZk1g6Ex+qBR1PNbATldxX
	 m2emqshNXrD6u0UlvWGOuPow3sgqDHipaIFcCP99K2UZk4xXFeJufXIJiSREAqT8pcg2y
	 ZIjHYudboaW+vA/lX1HRUYpAPYvzMsj+iT5uzVIrvfKg+pIksx7rg4ZW2BXysGWpdnaCV
	 5t4UtISo2elSFDmAZU82aFfIapHCrRdFsemJK2BHDUfVsO3YtFB+hXHIMYsvhhKFi8Te6
	 aEnfEiIupuQ5nfYBlj465WU2vtOzWvIAHlUOTqVfWl+A4txERk0517hDTpGhRuqFk4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=btUbetnuXJs/xXAN/qzDAKN55zdtCIUFJdsrBrK8sZE=;
	b=CsYtowga4U+jaUN10uDBE8hbX7Js5J006zjAnPeR8A9CfD05z7kvzOtuXcpvVBxAebYP
	 jhSGxMz5EH2+4Ym4iXnWMg5BAiphSSOU7zFIS+j8UVudNHca8qVa3OnTtdTSI8I3pqm70
	 Ux2tg+AlF4axog43LEdiqjYV0S3jDWaJ3fToXhzVnrMku/XhP6oN1XE7ZAZIJgt/Xx4+K
	 mi3foZleh2hq/wk33452D+eZ7xKZSVnOtDgkaAtJogQ2LLJirfVMFnJn6H9RYezCpzDjy
	 Du6CSizHlklqWYFNe0PzZutdCNnf4WSVFYfcwxHsKwg09h3aZPxwbZXI0HVrAtrJHLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jAVrPTpg;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65ECF606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65ECF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jAVrPTpg
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so565394a91.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543497; x=1798148297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btUbetnuXJs/xXAN/qzDAKN55zdtCIUFJdsrBrK8sZE=;
        b=jAVrPTpgNqVBNVGrUJOoXhiAGsefsakMhR2Bbul5Q/OHxGzsDahD87xvYAah7LUREg
         27u5WQVI/nWwVvw0JanAalAUJ4FOG/SyRA1+NQOyBP7+Jw8yC/r/Eze5wmw90lX7hW6M
         I+/P1BRrjR+YZ5gviWYbHz2wj34/os1COH9iIpGibj5TQVfdtMUrgYYX0S7iaEg4LrE7
         NmfQ2hhKvWr5CLgjJkN0GFINqgoJcogxR059RxyBB78oFbzgGEHmnwDz1uTCwz6MGdat
         vSlsBHz5pdkkXBKqOO1gfDtlsU/lgFRNeF8uctUqB/OEAzOxs10jIH+A4D1DJO23F9mG
         ohYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543497; x=1798148297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=btUbetnuXJs/xXAN/qzDAKN55zdtCIUFJdsrBrK8sZE=;
        b=PNMkbgzBzpC9GQeE+qjyP9vJWLvdw6oAUxmrbZrnhLjLz8Lt60vfooW8jk8fEjyskp
         9IW3+wA0Hn8eSlPkArGUEF5NxbJ5JOHn3VT9miwKIO8a73UUJL7JlrNPHuw3NwOGB8Po
         4IVdyvtM3+tay1lyDrAE45gSUclflV89pZ7hkLkp2Bmrw2WMx86BH1+/UINhbNIs5PG5
         gmuJb8yOo3ZObkbbCOJcT69JzZUlZ5K/3wUVCd63qRpe8+wgJM93U1Ys7/BlB7kMfzxD
         FDYVMW4asNqt48gHWi3Yk7f3ZJGwq+VQwmpO6YvgyUrUAiQI4wP2R4ujUMmeRbKcY6ZV
         jkZQ==
X-Forwarded-Encrypted: i=1; AL+hErGwpmzYEKPAtdRZXaRDY8P8a4GmH2DXrPAIhGh48XDbiB5sQWCa2heHTcxIhgkpH1RyKVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR8YU5Lb4e1RPSX26ASbdQjQGidaThuaNP7M8Q504wLocQBFNy
	nVtFwYdkxT/zYw9tl52S6aVd4Txf+WAfJxx320i6HlPwPXcU6ZTR8Ju50vohIkq2vnU=
X-Gm-Gg: AZFdTZeOTyQgmXHe6MhFkmiVjfO+VVDUrtaDg7+PrCphOJs15j6kikEeOl7scqgQZ/Z
	ji8hj9ah2EpLd++WDR0U7NXGGpKqxVbF62I1D09EvW7iS04hmdGH+a4BVIhoyr4K+OBQestWPwm
	Rk+onNQrzbtqBkRcYKowPHRRlPRJemAOqk+rLBnKYUaH8Rbzkf5PzdlNTimKqEpQE6m02vQ8ydd
	L++yV+Vt0opUo2x3gTEYy/4VZArxlApcPpBRqI4LbeSETj9X0h2lW+JtgNNe6KyNMDJW9lpjKO4
	66frukv14gwhfuP6fqXlxd3rIpC/wyaZL7XRx9SeVYlWykQJG3rr5cWhJ0NAJuW6Wlgw/JVZmTq
	O1yE7X0xf04s+WM13pkCHbAc+NPmmdffAPOwxOB4e3TzmVI/BiLfZD3cRXYjWGeZsuNwfKxr/U2
	fqc9Z639aZmnHJXPpeC+NFXEgY4oggqdHCzCj7O7VVrKC+K34ZHpoNEX4tAGvEP3ofpH4UlDiLw
	rju0MZzQxWHXpSG24A/QFZd4BlLiaT9wlj1Iu5MprwkJ7MAo4wAdjrwjtAYJCh/OgnjRXk/wEgS
	mp4f8UF0wsXpdFru5OjXrPv1rgnEd674tEkr2lPTGPS3ohleReJjAC6EtfNAajCQelluejseaO3
	c
X-Received: by 2002:a17:90a:c10f:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b98f68edcfmr19340a91.27.1797543496635;
        Thu, 17 Dec 2026 13:38:16 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:16 -0800 (PST)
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
Subject: [PATCH v8 10/24] target/arm/kvm-rme: Populate Realm with runtime images
Date: Thu, 17 Dec 2026 15:37:43 -0600
Message-ID: <20261217213757.2945959-11-mathieu.poirier@linaro.org>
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

Once the Realm descriptor has been created, tell KVM to transfer runtime
images (kernel, DT, and rootfs) from guest memory to Realm memory.

This patch was originally authored by Jean-Philippe Brucker
<jean-philippe@linaro.org> and updated to account for guest-memfd
convert-in-place by Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>.
It was later completely refactored by the current author.

Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm-rme.c | 166 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 166 insertions(+)

diff --git a/target/arm/kvm-rme.c b/target/arm/kvm-rme.c
index ca90bf5af890..0996cddf0849 100644
--- a/target/arm/kvm-rme.c
+++ b/target/arm/kvm-rme.c
@@ -15,6 +15,7 @@
 #include "migration/blocker.h"
 #include "qapi/error.h"
 #include "qemu/error-report.h"
+#include "qemu/memalign.h"
 #include "qom/object_interfaces.h"
 #include "system/confidential-guest-support.h"
 #include "system/kvm.h"
@@ -29,18 +30,182 @@ struct RmeGuest {
     GSList *ram_regions;
 };
 
+typedef struct RmeAlignedSlab {
+    hwaddr aligned_start, aligned_end;
+    hwaddr end;
+    GList *region_list;
+} RmeAlignedSlab;
+
 OBJECT_DEFINE_SIMPLE_TYPE_WITH_INTERFACES(RmeGuest, rme_guest, RME_GUEST,
                                           CONFIDENTIAL_GUEST_SUPPORT,
                                           { TYPE_USER_CREATABLE }, { })
 
 static RmeGuest *rme_guest;
 
+static void rme_populate_slab(gpointer data, gpointer err)
+{
+    RmeAlignedSlab *slab = data;
+    hwaddr aligned_start = slab->aligned_start;
+    hwaddr aligned_end = slab->aligned_end;
+    unsigned long page_size = qemu_real_host_page_size();
+    size_t aligned_size = aligned_end - aligned_start;
+    struct kvm_arm_rmi_populate populate_args;
+    GList *list = slab->region_list;
+    Error **errp = err;
+    void *buffer;
+    int ret;
+
+    if (*errp) {
+        goto out;
+    }
+
+    ret = kvm_set_memory_attributes_private(aligned_start, aligned_size);
+    if (ret) {
+        error_setg_errno(errp, -ret, "RME: failed to configure initial"
+                         "private guest memory");
+        goto out;
+    }
+
+    /* Allocate page-aligned memory */
+    buffer = qemu_memalign(page_size, aligned_size);
+    if (!buffer) {
+        goto out;
+    }
+
+    memset(buffer, 0, aligned_size);
+
+    for (GList *elem = g_list_first(list); elem; elem = g_list_next(elem)) {
+        RomLoaderNotifyData *region = elem->data;
+        hwaddr offset = region->addr - aligned_start;
+        memcpy(buffer + offset, region->data, region->len);
+    }
+
+    populate_args = (struct kvm_arm_rmi_populate) {
+        .base = aligned_start,
+        .size = aligned_size,
+        .source_uaddr = (uintptr_t)buffer,
+        .flags = KVM_ARM_RMI_POPULATE_FLAGS_MEASURE,
+    };
+
+    while (populate_args.size > 0) {
+        ret = kvm_vm_ioctl(kvm_state, KVM_ARM_RMI_POPULATE, &populate_args, 0);
+        if (ret) {
+            error_setg_errno(errp, -ret,
+                "failed to populate realm [0x%"HWADDR_PRIx", 0x%"HWADDR_PRIx")",
+                aligned_start, aligned_end);
+            break;
+        }
+    }
+
+    qemu_vfree(buffer);
+out:
+    g_list_free_full(g_steal_pointer(&slab->region_list), g_free);
+}
+
+static RmeAlignedSlab *
+rme_init_aligned_slab(RomLoaderNotifyData *region)
+{
+    RmeAlignedSlab *slab = g_malloc0(sizeof(RmeAlignedSlab));
+    unsigned long page_size = qemu_real_host_page_size();
+    hwaddr base = region->addr;
+    hwaddr size = region->len;
+
+    slab->aligned_start = QEMU_ALIGN_DOWN(base, page_size);
+    slab->aligned_end = QEMU_ALIGN_UP(base + size, page_size);
+    slab->end = base + size;
+
+    slab->region_list = g_list_append(slab->region_list, region);
+
+    return slab;
+}
+
+static void rme_insert_in_aligned_slab(RmeAlignedSlab *slab,
+                                       RomLoaderNotifyData *region)
+{
+    slab->end = region->addr + region->len;
+    slab->region_list = g_list_append(slab->region_list, region);
+}
+
+static GList *rme_swizzle_memory_regions(void)
+{
+    GSList *tmp, *node = g_steal_pointer(&rme_guest->ram_regions);
+    GList *slab_list = NULL;
+    RomLoaderNotifyData *region;
+    RmeAlignedSlab *slab;
+
+    /* Memory regions, i.e @node, appear in ascending order */
+    while (node) {
+        region = (RomLoaderNotifyData *)node->data;
+        tmp = node;
+        node = g_slist_remove_link(node, tmp);
+        g_slist_free(tmp);
+
+        /*
+         * The slab list is empty, so simply create a slab based on the first
+         * entry we got from @rme_guest->ram_regions.  Since ->ram_regions are
+         * sorted, we are guaranteed to start with the lowest region.
+         */
+        if (!slab_list) {
+            slab = rme_init_aligned_slab(region);
+            slab_list = g_list_append(slab_list, slab);
+            continue;
+        }
+
+        /*
+         * Slabs and ->ram_regions are sorted, so we know the last slab in the
+         * list is always the current one.
+         */
+        slab = g_list_last(slab_list)->data;
+
+        /*
+         * TODO: Add support for memory region that straddle two pages if we
+         * think it is important.  Doing so may lead to large memory areas that
+         * may not be accommodated easily by qemu_memalign() in
+         * rme_populate_slab().
+         */
+        if (region->addr < slab->aligned_end &&
+            region->addr + region->len > slab->aligned_end) {
+            error_report("Memory region [0x%"HWADDR_PRIx", 0x%lx]"
+                         "straddles two pages",
+                         region->addr, region->len);
+            g_free(region);
+            continue;
+        }
+
+        /* Add the memory region in the current slab if it fits */
+        if (region->addr >= slab->end &&
+            region->addr + region->len <= slab->aligned_end) {
+            rme_insert_in_aligned_slab(slab, region);
+            continue;
+        }
+
+        /*
+         * Allocate a new page aligned slab if the region can't be fitted
+         * in the current slab.
+         */
+        slab = rme_init_aligned_slab(region);
+        slab_list = g_list_append(slab_list, slab);
+    }
+
+    return slab_list;
+}
+
 static void rme_vm_state_change(void *opaque, bool running, RunState state)
 {
+    Error *errp = NULL;
+    GList *slab_list;
+
     if (!running) {
         return;
     }
 
+    slab_list = rme_swizzle_memory_regions();
+    g_list_foreach(slab_list, rme_populate_slab, &errp);
+    g_list_free_full(slab_list, g_free);
+    if (errp) {
+        return;
+    }
+
     kvm_mark_guest_state_protected();
 }
 
@@ -55,6 +220,7 @@ static gint rme_compare_ram_regions(gconstpointer a, gconstpointer b)
 
 static void rme_rom_load_notify(Notifier *notifier, void *data)
 {
+    /* Each memory region is free'ed in rme_populate_slab() */
     RomLoaderNotifyData *region = g_memdup2(data,
                                             sizeof(struct RomLoaderNotifyData));
 
-- 
2.53.0

