Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452785;
	b=APmrOS3euaaZcEHlMur1iVZfXRnN7+mOM4F/dy3RPlfTxITLwkkbtsA5WJrsL2MMN+xt
	 UTcLIyzviPbt704KbhJMhxw5jSSlmwTSonmeDO4GrqUCYvGMtMWe/tdVwoqnvoAJsy5FW
	 6oi8QfhIpLygP1n4YVcFQRA8fe6l05Lwyl+rDrLjtQ8HSTykhFXLoiLxBjfMjRFUWd/Ic
	 MB3wpsUVG7q0B/uvTi+0Hrzgzcd9p4iHnubgZbi/H9lhtqmJKKPYQM5k1y/qr2dG0EeFL
	 I5Pz+TKMC2r072SAEoZe78BAW10ddDAu1dUxYRF+d27WWLSwA6E8YA80rM9GZ9IQEmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=L8idAouEPzqDCgpMgwweTGeyBvguhBJVlliysogR4Ew=;
	b=b/pt5erYjzbmG8ghDycz4tcjbMORuIcU4+BBT3uDTM2pCsrbIwV76YxSXRrWI1xqZlZH
	 qYN6DNM+7o3h4NHmMGdlLAq0j3n6nLsGBATcVRvMP2u5bjAC/8pFrHmytBcnfeO+18Qv3
	 aOu2E8X4tb6nGVncVmZz0H52k4ZYKLBH4t680XDEMkaJ0IPVfrxxmFOF3dT502obwHOVw
	 d0NvmFvTy0w+yxUlegXAN+ErptI8KbI/5jewSwQ89yoHBamOiNC/CAo4yVO4sj6N5a2u/
	 iRLXLd3UIsnx69cY0//rm4N6uVmYQ4EF9dk54TPQ+hwzfi99eImoRHSp6vAqq1DDU2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aaronlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=grKcm7uT;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD8C606A6B3
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 20:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD8C606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aaronlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=grKcm7uT
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57f046962e9so19589b6e.1
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797452779; x=1798057579; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L8idAouEPzqDCgpMgwweTGeyBvguhBJVlliysogR4Ew=;
        b=grKcm7uTsNyCblSdys4e3JF3OZLOcgO0kAkqKDUtbaIxmxMl+4C9EaGWKLZziH3f6Y
         RHQlydO+O9VCordMnZtYf4mz4BMnQsrstgwe6NfqPm9AotWA6qpMP9V4xbhUVfCShbj2
         pz9EgXMe40SZ6srqHa1EvFEyq35OYfhXjxCAU+1rp2Y2hccvPMlAlz3W90sjofoCKEDA
         N2AczlFQxGt7dv4o3Oqg7qKJFj2GzM/ALY+lglnkr/8p4txO+a5boyKVKdCOkM18p5Sa
         bn/ZIwH9fC/hPf0MluDYfQ2E6DQA80k+Fys/bgIpIfHfQ9JZh/aF0cZvTh/mFXZpaa6l
         v8+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452779; x=1798057579;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L8idAouEPzqDCgpMgwweTGeyBvguhBJVlliysogR4Ew=;
        b=hM6U3NwnVQofHa6JkI1N4FWCzL5CXpBaKIm92PXL6Fed1AF+L7c6F16tMGN06HTMXo
         eyMeYiQq5c7dgCeLGfGajYHg7lNgk6Nzn3nbLTx25GqhtRTNxkOs7HyDxPFG0GnzKFwp
         8C68IthsYBXhHoorthBfaoGNvhbLZ5BELrJ2NDx71HkpnmwPId1KmrD37Oz2UAYHt/32
         k5NhoqbGtnQslFk3aomQQTEra1ZKIHlOrJ61MJLTyIOIKBe6YELpV6kh72yHhR7Iz/cA
         dqr5Ypgb7zBMYfvwRdpHBNGQp2oKPc9ZPBpIoW7jI0+JcDKwCEA9tOOCXMQqXGAA13Kc
         EpTA==
X-Forwarded-Encrypted: i=1; AL+hErGDSilWXRlJAr+kmeO0JZIKsxM7bJsO6F/zCVbUD5c/QGu2YWQCOG7JAC13IRpb7pzWvYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uExnL1TTQr77d25h04FOkYwMtVNJvmApBM7lJfniX6i6Ct8oHPK
	Pwnu2UCZntVs1g8YgSzZLFQsonxncVffFZiCktbH30nYvZFjvIhbv4dZeDVGu2DWrNl6tiRonOQ
	qSUsr5s8q45VDe8E91xqUlw==
X-Received: from oij15.prod.google.com ([2002:a05:6808:848f:b0:4f3:6b7c:ed41])
 (user=aaronlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:309a:b0:573:f2e:2bee with SMTP id 5614622812f47-581e571b789mr3672621b6e.37.1797452779009;
 Wed, 16 Dec 2026 12:26:19 -0800 (PST)
Date: Wed, 16 Dec 2026 20:25:54 +0000
In-Reply-To: <20261216202556.4078576-1-aaronlewis@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216202556.4078576-1-aaronlewis@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216202556.4078576-5-aaronlewis@google.com>
Subject: [PATCH v2 4/5] vfio/type1: Track PFNMAP ranges to fix mixed-mapping
 pin leaks
From: Aaron Lewis <aaronlewis@google.com>
To: alex@shazbot.org, kvm@vger.kernel.org
Cc: vipinsh@google.com, jgg@nvidia.com, dmatlack@google.com, 
	Aaron Lewis <aaronlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Tracking GUP vs PFNMAP with per-vfio_dma boolean flags (has_pfnmap and
has_gup_pinned) still falls back to put_pfn() when a single vfio_dma
mixes both types, which fails to unpin reserved GUP-pinned pages such as
device-dax in that mixed mapping.

Replace has_pfnmap and has_gup_pinned with an interval tree
(pfnmap_ranges) on struct vfio_dma that records the IOVA page ranges
obtained via VM_PFNMAP, and have vfio_unpin_pages_remote() unpin every
page outside those ranges via put_gup_pfns().

PFNMAP runs are added in ascending IOVA order and adjacent runs extend
the previous node, so the tree stays small (typically one node per BAR)
and empty for pure GUP-backed mappings. Nodes are allocated with
GFP_KERNEL_ACCOUNT and freed whenever pins are dropped in
vfio_unmap_unpin(), vfio_remove_dma(), and vfio_iommu_replay() unwind.

With the mixed-mapping fallback gone, drop put_pfn(), which has no
remaining callers.

Fixes: 3565fce3a659 ("mm, x86: get_user_pages() for dax mappings")
Co-developed-by: Vipin Sharma <vipinsh@google.com>
Signed-off-by: Vipin Sharma <vipinsh@google.com>
Signed-off-by: Aaron Lewis <aaronlewis@google.com>
---
 drivers/vfio/vfio_iommu_type1.c | 119 ++++++++++++++++++++------------
 1 file changed, 76 insertions(+), 43 deletions(-)

diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_type1.c
index ba22d5d776f5..7d1c802feb54 100644
--- a/drivers/vfio/vfio_iommu_type1.c
+++ b/drivers/vfio/vfio_iommu_type1.c
@@ -25,6 +25,7 @@
 #include <linux/device.h>
 #include <linux/fs.h>
 #include <linux/highmem.h>
+#include <linux/interval_tree.h>
 #include <linux/iommu.h>
 #include <linux/module.h>
 #include <linux/mm.h>
@@ -93,10 +94,9 @@ struct vfio_dma {
 	bool			iommu_mapped;
 	bool			lock_cap;	/* capable(CAP_IPC_LOCK) */
 	bool			vaddr_invalid;
-	bool			has_pfnmap;	/* has 1 or more pfnmap pfns */
-	bool			has_gup_pinned;	/* has 1 or more GUP-pinned pfns */
 	struct task_struct	*task;
 	struct rb_root		pfn_list;	/* Ex-user pinned pfn list */
+	struct rb_root_cached	pfnmap_ranges;	/* PFNMAP page ranges */
 	unsigned long		*bitmap;
 	struct mm_struct	*mm;
 	size_t			locked_vm;
@@ -135,6 +135,7 @@ struct vfio_pfn {
 
 struct vfio_regions {
 	struct list_head list;
+	dma_addr_t iova;
 	phys_addr_t phys;
 	size_t len;
 };
@@ -487,17 +488,6 @@ static bool is_invalid_reserved_pfn(unsigned long pfn)
 	return true;
 }
 
-static int put_pfn(unsigned long pfn, int prot)
-{
-	if (!is_invalid_reserved_pfn(pfn)) {
-		struct page *page = pfn_to_page(pfn);
-
-		unpin_user_pages_dirty_lock(&page, 1, prot & IOMMU_WRITE);
-		return 1;
-	}
-	return 0;
-}
-
 #define VFIO_BATCH_MAX_CAPACITY (PAGE_SIZE / sizeof(struct page *))
 
 static void __vfio_batch_init(struct vfio_batch *batch, bool single)
@@ -704,6 +694,47 @@ static bool vfio_batch_is_pfnmap(const struct vfio_batch *batch)
 	return batch->size == 0;
 }
 
+/*
+ * Pfns from VM_PFNMAP mappings are not pinned and must be skipped on unpin.
+ * The IOMMU page table can't say how a pfn was obtained, so record the page
+ * ranges, relative to the start of the vfio_dma, that were PFNMAP.
+ */
+static int vfio_dma_add_pfnmap(struct vfio_dma *dma, dma_addr_t iova,
+			       unsigned long npage)
+{
+	unsigned long start = (iova - dma->iova) >> PAGE_SHIFT;
+	struct interval_tree_node *node = NULL;
+
+	/* Runs are added in ascending order, so extend an adjacent one. */
+	if (start)
+		node = interval_tree_iter_first(&dma->pfnmap_ranges, start - 1,
+						start - 1);
+	if (node) {
+		interval_tree_remove(node, &dma->pfnmap_ranges);
+	} else {
+		node = kzalloc_obj(*node, GFP_KERNEL_ACCOUNT);
+		if (!node)
+			return -ENOMEM;
+		node->start = start;
+	}
+
+	node->last = start + npage - 1;
+	interval_tree_insert(node, &dma->pfnmap_ranges);
+
+	return 0;
+}
+
+static void vfio_dma_free_pfnmap(struct vfio_dma *dma)
+{
+	struct interval_tree_node *node;
+
+	while ((node = interval_tree_iter_first(&dma->pfnmap_ranges, 0,
+						ULONG_MAX))) {
+		interval_tree_remove(node, &dma->pfnmap_ranges);
+		kfree(node);
+	}
+}
+
 /*
  * Attempt to pin pages.  We really don't want to track all the pfns and
  * the iommu can only map chunks of consecutive pfns anyway, so get the
@@ -718,6 +749,7 @@ static long vfio_pin_pages_remote(struct vfio_dma *dma, unsigned long vaddr,
 	long ret, pinned = 0, lock_acct = 0;
 	bool pfnmap = false;
 	dma_addr_t iova = vaddr - dma->vaddr + dma->iova;
+	dma_addr_t iova_start = iova;
 
 	/* This code path is only user initiated */
 	if (!mm)
@@ -821,6 +853,8 @@ static long vfio_pin_pages_remote(struct vfio_dma *dma, unsigned long vaddr,
 
 out:
 	ret = vfio_lock_acct(dma, lock_acct, false);
+	if (!ret && pfnmap)
+		ret = vfio_dma_add_pfnmap(dma, iova_start, pinned);
 
 unpin_out:
 	if (ret < 0) {
@@ -831,32 +865,28 @@ static long vfio_pin_pages_remote(struct vfio_dma *dma, unsigned long vaddr,
 		return ret;
 	}
 
-	dma->has_pfnmap |= pfnmap;
-	dma->has_gup_pinned |= !pfnmap;
-
 	return pinned;
 }
 
-static void vfio_unpin_pages_remote(struct vfio_dma *dma, unsigned long pfn,
-				    unsigned long npage)
+static void vfio_unpin_pages_remote(struct vfio_dma *dma, dma_addr_t iova,
+				    unsigned long pfn, unsigned long npage)
 {
-	if (dma->has_pfnmap) {
-		if (dma->has_gup_pinned) {
-			unsigned long i;
+	unsigned long first = (iova - dma->iova) >> PAGE_SHIFT;
+	unsigned long last = first + npage - 1;
+	unsigned long next = first;
+	struct interval_tree_node *node;
 
-			/*
-			 * Because there is no way to tell if this DMA region
-			 * was PFNMAP or GUP-pinned, fall back to the
-			 * heuristic in put_pfn() of skipping invalid and
-			 * reserved pfns, which fails to unpin reserved pages
-			 * that were GUP-pinned.
-			 */
-			for (i = 0; i < npage; i++)
-				put_pfn(pfn++, dma->prot);
-		}
-	} else {
-		put_gup_pfns(pfn, npage, dma->prot);
+	/* Unpin every page in [first, last] that is not in a PFNMAP range. */
+	for (node = interval_tree_iter_first(&dma->pfnmap_ranges, first, last);
+	     node; node = interval_tree_iter_next(node, first, last)) {
+		if (node->start > next)
+			put_gup_pfns(pfn + (next - first), node->start - next,
+				     dma->prot);
+		next = node->last + 1;
 	}
+
+	if (next <= last)
+		put_gup_pfns(pfn + (next - first), last - next + 1, dma->prot);
 }
 
 static int vfio_pin_page_external(struct vfio_dma *dma, unsigned long vaddr,
@@ -1095,6 +1125,7 @@ static void vfio_sync_unpin(struct vfio_dma *dma, struct vfio_domain *domain,
 
 	list_for_each_entry_safe(entry, next, regions, list) {
 		vfio_unpin_pages_remote(dma,
+					entry->iova,
 					entry->phys >> PAGE_SHIFT,
 					entry->len >> PAGE_SHIFT);
 		list_del(&entry->list);
@@ -1130,6 +1161,7 @@ static size_t unmap_unpin_fast(struct vfio_domain *domain,
 		if (!unmapped) {
 			kfree(entry);
 		} else {
+			entry->iova = iova;
 			entry->phys = phys;
 			entry->len  = unmapped;
 			list_add_tail(&entry->list, unmapped_list);
@@ -1157,7 +1189,7 @@ static size_t unmap_unpin_slow(struct vfio_domain *domain,
 	size_t unmapped = iommu_unmap(domain->domain, iova, len);
 
 	if (unmapped) {
-		vfio_unpin_pages_remote(dma, phys >> PAGE_SHIFT,
+		vfio_unpin_pages_remote(dma, iova, phys >> PAGE_SHIFT,
 					unmapped >> PAGE_SHIFT);
 		cond_resched();
 	}
@@ -1241,14 +1273,14 @@ static void vfio_unmap_unpin(struct vfio_iommu *iommu, struct vfio_dma *dma)
 		vfio_sync_unpin(dma, domain, &unmapped_region_list,
 				&iotlb_gather);
 
-	dma->has_pfnmap = false;
-	dma->has_gup_pinned = false;
+	vfio_dma_free_pfnmap(dma);
 }
 
 static void vfio_remove_dma(struct vfio_iommu *iommu, struct vfio_dma *dma)
 {
 	WARN_ON_ONCE(!RB_EMPTY_ROOT(&dma->pfn_list));
 	vfio_unmap_unpin(iommu, dma);
+	vfio_dma_free_pfnmap(dma);
 	vfio_lock_acct(dma, -(long)dma->locked_vm, true);
 	vfio_unlink_dma(iommu, dma);
 	put_task_struct(dma->task);
@@ -1623,7 +1655,8 @@ static int vfio_pin_map_dma(struct vfio_iommu *iommu, struct vfio_dma *dma,
 		ret = vfio_iommu_map(iommu, iova + dma->size, pfn, npage,
 				     dma->prot);
 		if (ret) {
-			vfio_unpin_pages_remote(dma, pfn, npage);
+			vfio_unpin_pages_remote(dma, iova + dma->size, pfn,
+						npage);
 			vfio_batch_unpin(&batch, dma);
 			break;
 		}
@@ -1796,6 +1829,7 @@ static int vfio_dma_do_map(struct vfio_iommu *iommu,
 	mmgrab(dma->mm);
 
 	dma->pfn_list = RB_ROOT;
+	dma->pfnmap_ranges = RB_ROOT_CACHED;
 
 	/* Insert zero-sized and grow as we map chunks of it */
 	vfio_link_dma(iommu, dma);
@@ -1896,9 +1930,9 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
 					GFP_KERNEL_ACCOUNT);
 			if (ret) {
 				if (!dma->iommu_mapped) {
-					vfio_unpin_pages_remote(dma,
-							phys >> PAGE_SHIFT,
-							size >> PAGE_SHIFT);
+					vfio_unpin_pages_remote(dma, iova,
+								phys >> PAGE_SHIFT,
+								size >> PAGE_SHIFT);
 					vfio_batch_unpin(&batch, dma);
 				}
 				goto unwind;
@@ -1954,15 +1988,14 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
 			if (WARN_ON_ONCE(!unmapped))
 				break;
 
-			vfio_unpin_pages_remote(dma, phys >> PAGE_SHIFT,
+			vfio_unpin_pages_remote(dma, iova, phys >> PAGE_SHIFT,
 						unmapped >> PAGE_SHIFT);
 			pos += unmapped;
 		}
 
 		vfio_lock_acct(dma, vfio_dma_ext_locked(dma) -
 			       (long)dma->locked_vm, true);
-		dma->has_pfnmap = false;
-		dma->has_gup_pinned = false;
+		vfio_dma_free_pfnmap(dma);
 	}
 
 	vfio_batch_fini(&batch);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

