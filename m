Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847405;
	b=1hTH9xqWD1nlQm9p64jtIT2zzacGYEOn3DGNDhbCxa0wYZ1CsJmUwki9bH+25gnmUFyG
	 w38wzHKbzNV5IL7XFpW8yeGE7eqmySfbKI/z12k+rgxOF/4f75kP3hQS+nJjsOw9fzmi5
	 NuK/Jafxx4bQSeZa25n4yELhCNM7gm8v0x4GE+7JcIwQjkOBwa5EDbTxP8XumMSh95sdg
	 Q43wXPRU2J3c++7hOP7k/MXTRZra+LZLb6aelEs8OM+3kUA8RVHHrY/XRWtPfbsD8i3qA
	 gMhuA+wU7F6aJq3Qf+GqMQK6E6crMRfdHAtD2tXGYHjOeFF52tTAR+EzWTeALV/p/LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=btUbetnuXJs/xXAN/qzDAKN55zdtCIUFJdsrBrK8sZE=;
	b=5I6W18tHFiae8swNkJe9Wh4w6gYCs0oLMflcCtpLApkrRmNdjraqHsMTHmsnyKop9L9Y
	 NRDscTN9y15ZX+7ppS/ksYXmy+GdDqfJjg4t630VLcgYuhx5Rf6YbfiiyibMjJG23X7nM
	 7nlM22hKusmrY+RUe97yOjZs94/iKneZiH1aWq5hoWAVRa8nbq3P5jeEz2mJ0RCvsinXg
	 PN9hNxVby5op9B7tBwYK2q8OBzBpKh+Drd9yoI64GMsxRPxbPznPLnqGa3NQ5ygN9W0UA
	 RI3TryTviTAyiqs2wXoeo2Iyr8a+NnsHHq9UMUD5g95QVyrMa8Q9R/ONHlfCqjUYWoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iEmH1X0h;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD5C606A335
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD5C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iEmH1X0h
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0481b35c9so9931675ad.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847404; x=1797452204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btUbetnuXJs/xXAN/qzDAKN55zdtCIUFJdsrBrK8sZE=;
        b=iEmH1X0hLYQfU8Y02P6+93QUsqJiZgGsToqoa23DKi8SwqXr0gfJdnSqCCDAOJWw/3
         1CZVwvlHDyqKcfj8MWA93PZXYtrZ+CB92Fj4MgKWuMRYmic11w4ehs1/79oV/8sY8urZ
         FvM3huzkmNj4iNj2pX3Ah6iz0WlfhxKReBRAlRI8mrjff646tpBrt0vk6v25lyOFO8jh
         zcl5O45xO1dcz2sl2L3AyuZEjY5jGIUBQqUDGeoOFRFk4Ki4aEHtpABzKOLsZ92gofJU
         MuasRC10YtXtrCWoOqWzaI27x42J3QoKczYA/zj2QjDlN4tY5obwzS3stXO3f/PlcJXL
         VWQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847404; x=1797452204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=btUbetnuXJs/xXAN/qzDAKN55zdtCIUFJdsrBrK8sZE=;
        b=dBmnrcKkzuCVaRqdLn82YPuR9xkNbsYijyJTLJpBwpLCnkIRH1NwwZcz6v//5PH7s1
         2IWBVwurCRI5RjjXa55AhmULefzPs3rsccnhDjA2Qj56Tu49j4yql4Nq6B6x1xsEwkdG
         jwP7jw+qbKA1EPAZlkTgSvKWixd/8p95+eNHLgSNoX1r9pxKGzCk4QmpPE5kzcOPiG1Y
         FZTWChY26db551PJphjIZ8nMuW4yTnzXbcb0DBoocgxNvR7ugR/8QtjHjoN4LVr5sPyP
         4WxU8xGjTqedxrjGdDQ0ujTjCn+XHaQEt2R2uuTYc4Ihi/HO6YVqumVJB4dUkrMg8ggX
         OF6w==
X-Forwarded-Encrypted: i=1; AL+hErHJP1Ru4DiyHL4KvxI9oaEdw82GZHAyIoqMREvc42FbYiEGSwRKGytK6XwUWb+VTLG/axg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX9vpVVvuuTzCaH6iB6CEyE+T5BR2tswCJ18295PHRhRSNAqO9
	p4cJAcIeiSQVlg4w9M9y7PZc9Ge544actTul84WeonDX6w2NLZ18dsw9ikEXO7rMzic=
X-Gm-Gg: AZFdTZdq02vvO3Pbg5F54pQFos0/CEPythoNEmikWDsK2O3YaCEhUHNABJPbfTEXxcm
	en0k0BhE+6sqtnD6zxU0DAVscLUNwYTiEFtVkJujhNOOJ7794IuNLP+dU10ZHJFisvvsVOUDP2m
	0lrxl8u3VyVrQoWV5DbFdOSfyWTcsS8ovsZ4CsUCCvkm+IzgglTBwB0isSJwkS4O2jCLe3w38Eu
	8S/XKpBOxXhvEQHDZIbKBl4zzEyB9NyVHQlMU95EF9qBW/e/I/j1ywaNBEodtF0N3cLNtAa6boU
	6+dYuV8Fsu0E3uByEcxzUwd1p1wyzFr3Ln/VUdrtVqs0YKBm9Xacwpk4n/9kYR2v6o9vni1MVNx
	CyL9wt077iEx4tJn4InP1FqQcMfxrZ8sLYYR8krEfGJVce9L5LZFxo3PBuS/b3ntt/f4dnWChRB
	290D2M5WgZbolnzXE6HrGuqfJihZMnbzkO4/UKgePXFlk8XroieaNOCqmYdMJ1chwEprT8Nn+H0
	z0pjaKn6a7kouSmXyJnlflBKwbS15ALc+2CVaF+p0KBDZiV3Wng2WS+agrGY47ub/bL8i9vFAlg
	T30U/61wmGboryWBGTe5t3nBp4WquzrV72SyIkZSnTQ8o5i4Xlgkvno=
X-Received: by 2002:a17:902:f650:b0:2e8:4f3f:60dd with SMTP id d9443c01a7336-2f42c5389c2mr33021435ad.37.1796847404479;
        Wed, 09 Dec 2026 12:16:44 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:44 -0800 (PST)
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
Subject: [PATCH v7 10/24] target/arm/kvm-rme: Populate Realm with runtime images
Date: Wed,  9 Dec 2026 14:16:13 -0600
Message-ID: <20261209201627.358877-11-mathieu.poirier@linaro.org>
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

