Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452784;
	b=0Xa5qqsX3T9Bp2T14ltdQWK9ho2E+ysIe9Tivo2wO8qxaLXzuQ9Yl1i46fh1qTCjeWy2
	 PcW/fFVppGocpOtAlXBpFIGjK6EsPFIuZF1xoj40GD4gkUhJa/wZSkwMFzeJboqxqryw+
	 eAHFvlSV6dRSke6nosYkPE4cJQ4INR2U+Ch2lJLb51SuseNItH8EZm6W9dopcdK8pQU4T
	 xyFHZUaJWONECKXmE/vuL3vfjbu8tlqWYbQ2JTaG8dFTQBmq0HkRFfCan7dc6qoMzPWqq
	 ot91wTewcmEEA1BSPz8vuo1EY1mAJC4hRxa6wsuwV9wCu/fasBandMtLfO26wrBSZmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hJ/xiE6D1CYc8+2795vNQDe6BawTZoB+CJt+hd4LtOo=;
	b=q8To7INAfeHdoBoysRoXph4PHV8wexkXB96+FO56BdgZW9ZvQ+d21txM/IKkhMCTOmm5
	 2PaD/MhfB6tzauLPAyXqAqK7OOFtEGazwCzI/UEgVqesMus6vo9a9bk+t3TeKbfeD9SNs
	 JaFmYrgfSIi4frS2dBbgD8wkT8PEX70R+CrpefzFmm4BgEYZZ1+O8GHAja7Gu7/RRvOe4
	 qNOuxeKrMxd+XCvJdEtLM2hmpc+3lPInJsGzGBp7MtgOpk+GBHBsoHKPE+T9FIdpSHR5H
	 sSidiUmRDQjb2xUKZJZ73pQarvTPP2LFG3ZtlWMPXdSwQuoRCX3Xb25tsorvEjZdmpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aaronlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AV9k0iT3;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A1D606A68F
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 20:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A1D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aaronlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AV9k0iT3
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2718970eec.0
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797452774; x=1798057574; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hJ/xiE6D1CYc8+2795vNQDe6BawTZoB+CJt+hd4LtOo=;
        b=AV9k0iT37T1h+H++WuHfDYRi+3N+4lZnWc/i+kSTmVjcR+aO+VrMJAZ2uAvP5bBiai
         L9xOE0s4JVDoPzntPKlHrtcLTYFXL2Px+OY+p6LoHmfDSjSZFtkJyOMtYb7D99Bgtjul
         d6jpqsX5LV3jgvLXwi1VlwuInL8Ll1C72yWbhNuAW8nKM3mUgPKWY4RNIaMZjmQVY9bw
         9NQkw4UC2Fr+dE+sOFq/rQKKLHa/w6FHs/ODPWR/2+/2f4SuD+ni4iKxZflRVzLlDLhC
         ZGJGpErN4EjenG+7jIZfP3+4JFUJgAFB9VGnf35MbfPiwJnDA4cJW02nkCi4LfePuBN6
         z/2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452774; x=1798057574;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJ/xiE6D1CYc8+2795vNQDe6BawTZoB+CJt+hd4LtOo=;
        b=vvYrYLKMGwvRB2eZlh7Se0QV8Lf3Zf7EvYoM0yTkuRRna5dzeipBO2bmI3RvYdIKKM
         JxlpT8cTmlhBNYnBej/nIMLwGNltKKf1Ifrt1Hi1c52mn1Wq+jaLxPFxgPz6Xjs8inht
         QuMYEVBZyxVo6tGB89K4s4SWFZUU92t4RPK27HKlvYS/hiuIknYqy4aK1KfFoqyIU7lB
         1mrHa1+oNaFI/ZLelKJy1UsFk5PSz/uz/HII1q2MckgA3kVgJYBLhyk77jRKtWsP833X
         V6N1WUgG1TF8A2C7LyzjKNJUv0FoxQAYzhkMvBmVskYcQefeQ4lBYwJV0npgJBcIZS5N
         7kBA==
X-Forwarded-Encrypted: i=1; AL+hErG+BwqovdqDc2HEh1OShSOgBuu+Fm9skS9yVx7qXb1a3SfCnYf9IS5/+7BLfaBofaSMkn0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPtJMja54W9mdVbCdoPwnUtlOFqdNyi5+5xCCaj8JiVi4Rgd8q
	yV4EyFuZ8lercAVBp7kXCphYdat2ktWEr+ZHHKQ/2hd+3T7+HrefkQUbnhV15yN8tW9nP8goV38
	ND1dZGCoCrtaxfQ/Qql0lug==
X-Received: from dycpp11.prod.google.com ([2002:a05:7301:dd8b:b0:387:4168:a9bb])
 (user=aaronlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:8189:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38a53e6cb71mr5317497eec.1.1797452773273;
 Wed, 16 Dec 2026 12:26:13 -0800 (PST)
Date: Wed, 16 Dec 2026 20:25:52 +0000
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
Message-ID: <20261216202556.4078576-3-aaronlewis@google.com>
Subject: [PATCH v2 2/5] vfio/type1: Track GUP vs PFNMAP in DMA map/unmap
From: Aaron Lewis <aaronlewis@google.com>
To: alex@shazbot.org, kvm@vger.kernel.org
Cc: vipinsh@google.com, jgg@nvidia.com, dmatlack@google.com, 
	Aaron Lewis <aaronlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Both vfio_pin_pages_remote() and vfio_unpin_pages_remote() use
PageReserved() as a heuristic to infer whether a page was PFNMAP'd or
GUP-pinned in vaddr_get_pfns(). That heuristic breaks down when the same
reserved struct pages can appear on both paths:

- DevDax pages mapped from /dev/dax* are reserved and GUP-pinned.
- Those same pages mapped from /dev/mem (PFNMAP) are also reserved,
  but they are *not* GUP-pinned.

Because of this, when unpinning the DMA region, vfio_unpin_pages_remote()
doesn't know whether those reserved pages were GUP-pinned and skips
unpinning them altogether, *leaking page pins and refcounts*.

Fix this by replacing has_rsvd and has_non_rsvd in struct vfio_dma with
has_pfnmap and has_gup_pinned, tracking which path vaddr_get_pfns()
actually used, and clearing them when a DMA range is unpinned. Since
PFNMAP pages bypass struct vfio_batch, this also fixes locked_vm
accounting and batch error-unwind unpinning for reserved GUP-pinned
pages.

Note that this is a user-visible change: reserved GUP-pinned pages are
now charged against RLIMIT_MEMLOCK like any other long-term pinned page,
so VFIO_IOMMU_MAP_DMA on such memory can now fail with -ENOMEM where it
previously bypassed the limit.

This isn't an exhaustive fix because mixed mappings are still allowed.
If a single DMA region contains both GUP-pinned and PFNMAP pages,
vfio_unpin_pages_remote() can't tell them apart and falls back to
put_pfn(), which still skips (and leaks pins on) reserved GUP-pinned
pages. To avoid introducing a new locked_vm leak in that case, reconcile
dma->locked_vm directly against the remaining externally pinned pages
(or zero on removal) in vfio_remove_dma(),
vfio_iommu_unmap_unpin_reaccount(), and vfio_iommu_replay() unwind
instead of tracking per-chunk unlocked counts during unpin. With that
in place, drop the now-unused do_accounting/unlocked plumbing (and
vfio_regions.iova) from vfio_unpin_pages_remote(), vfio_sync_unpin(),
unmap_unpin_fast(), unmap_unpin_slow(), and vfio_unmap_unpin().

Lastly, clear the new flags once a vfio_dma is fully unpinned. A vfio_dma
can outlive its pins and be pinned again later, after
vfio_iommu_unmap_unpin_reaccount() or a failed vfio_iommu_replay(), by
which time the user may have remapped the range. A stale has_rsvd only
selected the slower unpin path, but a stale has_pfnmap would send a
mapping that is now entirely GUP-pinned down the wrong unpin path.

Fixes: 3565fce3a659 ("mm, x86: get_user_pages() for dax mappings")
Signed-off-by: Aaron Lewis <aaronlewis@google.com>
---
 drivers/vfio/vfio_iommu_type1.c | 217 +++++++++++++++-----------------
 1 file changed, 104 insertions(+), 113 deletions(-)

diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_type1.c
index 02129930f300..d29f24b00a53 100644
--- a/drivers/vfio/vfio_iommu_type1.c
+++ b/drivers/vfio/vfio_iommu_type1.c
@@ -93,8 +93,8 @@ struct vfio_dma {
 	bool			iommu_mapped;
 	bool			lock_cap;	/* capable(CAP_IPC_LOCK) */
 	bool			vaddr_invalid;
-	bool			has_rsvd;	/* has 1 or more rsvd pfns */
-	bool			has_non_rsvd;	/* has 1 or more !rsvd pfns */
+	bool			has_pfnmap;	/* has 1 or more pfnmap pfns */
+	bool			has_gup_pinned;	/* has 1 or more GUP-pinned pfns */
 	struct task_struct	*task;
 	struct rb_root		pfn_list;	/* Ex-user pinned pfn list */
 	unsigned long		*bitmap;
@@ -134,7 +134,6 @@ struct vfio_pfn {
 
 struct vfio_regions {
 	struct list_head list;
-	dma_addr_t iova;
 	phys_addr_t phys;
 	size_t len;
 };
@@ -416,6 +415,13 @@ static struct vfio_pfn *vfio_iova_get_vfio_pfn(struct vfio_dma *dma,
 	return vpfn;
 }
 
+static inline void put_gup_pfns(unsigned long start_pfn, unsigned long npage,
+				int prot)
+{
+	unpin_user_page_range_dirty_lock(pfn_to_page(start_pfn), npage,
+					 prot & IOMMU_WRITE);
+}
+
 static int vfio_iova_put_vfio_pfn(struct vfio_dma *dma, struct vfio_pfn *vpfn)
 {
 	int ret = 0;
@@ -523,12 +529,11 @@ static void vfio_batch_init_single(struct vfio_batch *batch)
 
 static void vfio_batch_unpin(struct vfio_batch *batch, struct vfio_dma *dma)
 {
-	while (batch->size) {
-		unsigned long pfn = page_to_pfn(batch->pages[batch->offset]);
-
-		put_pfn(pfn, dma->prot);
-		batch->offset++;
-		batch->size--;
+	if (batch->size) {
+		unpin_user_pages_dirty_lock(&batch->pages[batch->offset],
+					    batch->size,
+					    dma->prot & IOMMU_WRITE);
+		batch->size = 0;
 	}
 }
 
@@ -673,6 +678,29 @@ static long vpfn_pages(struct vfio_dma *dma,
 	return ret;
 }
 
+static long vfio_dma_ext_locked(struct vfio_dma *dma)
+{
+	struct rb_node *p;
+	long locked = 0;
+
+	for (p = rb_first(&dma->pfn_list); p; p = rb_next(p)) {
+		struct vfio_pfn *vpfn = rb_entry(p, struct vfio_pfn, node);
+
+		if (!is_invalid_reserved_pfn(vpfn->pfn))
+			locked++;
+	}
+	return locked;
+}
+
+/*
+ * After a successful vaddr_get_pfns(), GUP populates batch->pages while
+ * VM_PFNMAP leaves the batch empty.
+ */
+static bool vfio_batch_is_pfnmap(const struct vfio_batch *batch)
+{
+	return batch->size == 0;
+}
+
 /*
  * Attempt to pin pages.  We really don't want to track all the pfns and
  * the iommu can only map chunks of consecutive pfns anyway, so get the
@@ -685,7 +713,7 @@ static long vfio_pin_pages_remote(struct vfio_dma *dma, unsigned long vaddr,
 	unsigned long pfn;
 	struct mm_struct *mm = current->mm;
 	long ret, pinned = 0, lock_acct = 0;
-	bool rsvd;
+	bool pfnmap = false;
 	dma_addr_t iova = vaddr - dma->vaddr + dma->iova;
 
 	/* This code path is only user initiated */
@@ -696,7 +724,6 @@ static long vfio_pin_pages_remote(struct vfio_dma *dma, unsigned long vaddr,
 		/* Leftover pages in batch from an earlier call. */
 		*pfn_base = page_to_pfn(batch->pages[batch->offset]);
 		pfn = *pfn_base;
-		rsvd = is_invalid_reserved_pfn(*pfn_base);
 	} else {
 		*pfn_base = 0;
 	}
@@ -721,12 +748,18 @@ static long vfio_pin_pages_remote(struct vfio_dma *dma, unsigned long vaddr,
 
 			if (!*pfn_base) {
 				*pfn_base = pfn;
-				rsvd = is_invalid_reserved_pfn(*pfn_base);
+				pfnmap = vfio_batch_is_pfnmap(batch);
+			} else if (pfnmap != vfio_batch_is_pfnmap(batch)) {
+				/*
+				 * Handle PFNMAP and GUP pages separately; any
+				 * GUP pages remain in batch for the next call.
+				 */
+				goto out;
 			}
 
 			/* Handle pfnmap */
-			if (!batch->size) {
-				if (pfn != *pfn_base + pinned || !rsvd)
+			if (pfnmap) {
+				if (pfn != *pfn_base + pinned)
 					goto out;
 
 				pinned += ret;
@@ -742,32 +775,20 @@ static long vfio_pin_pages_remote(struct vfio_dma *dma, unsigned long vaddr,
 		 * due to the fact that vaddr_get_pfns() needs to provide the
 		 * initial pfn for pfnmaps.  Therefore to reduce redundancy,
 		 * the next pfn is fetched at the end of the loop.
-		 * A PageReserved() page could still qualify as page backed
-		 * and rsvd here, and therefore continues to use the batch.
 		 */
 		while (true) {
-			long nr_pages, acct_pages = 0;
+			long nr_pages, acct_pages;
 
-			if (pfn != *pfn_base + pinned ||
-			    rsvd != is_invalid_reserved_pfn(pfn))
+			if (pfn != *pfn_base + pinned)
 				goto out;
 
-			/*
-			 * Using GUP with the FOLL_LONGTERM in
-			 * vaddr_get_pfns() will not return invalid
-			 * or reserved pages.
-			 */
 			nr_pages = num_pages_contiguous(
 					&batch->pages[batch->offset],
 					batch->size);
-			if (!rsvd) {
-				acct_pages = nr_pages;
-				acct_pages -= vpfn_pages(dma, iova, nr_pages);
-			}
+			acct_pages = nr_pages - vpfn_pages(dma, iova, nr_pages);
 
 			/*
-			 * Reserved pages aren't counted against the user,
-			 * externally pinned pages are already counted against
+			 * Externally pinned pages are already counted against
 			 * the user.
 			 */
 			if (acct_pages) {
@@ -796,53 +817,43 @@ static long vfio_pin_pages_remote(struct vfio_dma *dma, unsigned long vaddr,
 	}
 
 out:
-	dma->has_rsvd |= rsvd;
-	dma->has_non_rsvd |= !rsvd;
 	ret = vfio_lock_acct(dma, lock_acct, false);
 
 unpin_out:
 	if (ret < 0) {
-		if (pinned && !rsvd) {
-			for (pfn = *pfn_base ; pinned ; pfn++, pinned--)
-				put_pfn(pfn, dma->prot);
-		}
+		if (pinned && !pfnmap)
+			put_gup_pfns(*pfn_base, pinned, dma->prot);
 		vfio_batch_unpin(batch, dma);
 
 		return ret;
 	}
 
-	return pinned;
-}
+	dma->has_pfnmap |= pfnmap;
+	dma->has_gup_pinned |= !pfnmap;
 
-static inline void put_valid_unreserved_pfns(unsigned long start_pfn,
-		unsigned long npage, int prot)
-{
-	unpin_user_page_range_dirty_lock(pfn_to_page(start_pfn), npage,
-					 prot & IOMMU_WRITE);
+	return pinned;
 }
 
-static long vfio_unpin_pages_remote(struct vfio_dma *dma, dma_addr_t iova,
-				    unsigned long pfn, unsigned long npage,
-				    bool do_accounting)
+static void vfio_unpin_pages_remote(struct vfio_dma *dma, unsigned long pfn,
+				    unsigned long npage)
 {
-	long unlocked = 0, locked = vpfn_pages(dma, iova, npage);
-
-	if (dma->has_rsvd) {
-		if (dma->has_non_rsvd) {
+	if (dma->has_pfnmap) {
+		if (dma->has_gup_pinned) {
 			unsigned long i;
 
+			/*
+			 * Because there is no way to tell if this DMA region
+			 * was PFNMAP or GUP-pinned, fall back to the
+			 * heuristic in put_pfn() of skipping invalid and
+			 * reserved pfns, which fails to unpin reserved pages
+			 * that were GUP-pinned.
+			 */
 			for (i = 0; i < npage; i++)
-				if (put_pfn(pfn++, dma->prot))
-					unlocked++;
+				put_pfn(pfn++, dma->prot);
 		}
 	} else {
-		put_valid_unreserved_pfns(pfn, npage, dma->prot);
-		unlocked = npage;
+		put_gup_pfns(pfn, npage, dma->prot);
 	}
-	if (do_accounting)
-		vfio_lock_acct(dma, locked - unlocked, true);
-
-	return unlocked;
 }
 
 static int vfio_pin_page_external(struct vfio_dma *dma, unsigned long vaddr,
@@ -1065,28 +1076,23 @@ static void vfio_iommu_type1_unpin_pages(void *iommu_data,
 	WARN_ON_ONCE(i != npage);
 }
 
-static long vfio_sync_unpin(struct vfio_dma *dma, struct vfio_domain *domain,
+static void vfio_sync_unpin(struct vfio_dma *dma, struct vfio_domain *domain,
 			    struct list_head *regions,
 			    struct iommu_iotlb_gather *iotlb_gather)
 {
-	long unlocked = 0;
 	struct vfio_regions *entry, *next;
 
 	iommu_iotlb_sync(domain->domain, iotlb_gather);
 
 	list_for_each_entry_safe(entry, next, regions, list) {
-		unlocked += vfio_unpin_pages_remote(dma,
-						    entry->iova,
-						    entry->phys >> PAGE_SHIFT,
-						    entry->len >> PAGE_SHIFT,
-						    false);
+		vfio_unpin_pages_remote(dma,
+					entry->phys >> PAGE_SHIFT,
+					entry->len >> PAGE_SHIFT);
 		list_del(&entry->list);
 		kfree(entry);
 	}
 
 	cond_resched();
-
-	return unlocked;
 }
 
 /*
@@ -1100,7 +1106,7 @@ static long vfio_sync_unpin(struct vfio_dma *dma, struct vfio_domain *domain,
 
 static size_t unmap_unpin_fast(struct vfio_domain *domain,
 			       struct vfio_dma *dma, dma_addr_t iova,
-			       size_t len, phys_addr_t phys, long *unlocked,
+			       size_t len, phys_addr_t phys,
 			       struct list_head *unmapped_list,
 			       int *unmapped_cnt,
 			       struct iommu_iotlb_gather *iotlb_gather)
@@ -1115,7 +1121,6 @@ static size_t unmap_unpin_fast(struct vfio_domain *domain,
 		if (!unmapped) {
 			kfree(entry);
 		} else {
-			entry->iova = iova;
 			entry->phys = phys;
 			entry->len  = unmapped;
 			list_add_tail(&entry->list, unmapped_list);
@@ -1129,8 +1134,7 @@ static size_t unmap_unpin_fast(struct vfio_domain *domain,
 	 * or in case of errors.
 	 */
 	if (*unmapped_cnt >= VFIO_IOMMU_TLB_SYNC_MAX || !unmapped) {
-		*unlocked += vfio_sync_unpin(dma, domain, unmapped_list,
-					     iotlb_gather);
+		vfio_sync_unpin(dma, domain, unmapped_list, iotlb_gather);
 		*unmapped_cnt = 0;
 	}
 
@@ -1139,36 +1143,31 @@ static size_t unmap_unpin_fast(struct vfio_domain *domain,
 
 static size_t unmap_unpin_slow(struct vfio_domain *domain,
 			       struct vfio_dma *dma, dma_addr_t iova,
-			       size_t len, phys_addr_t phys,
-			       long *unlocked)
+			       size_t len, phys_addr_t phys)
 {
 	size_t unmapped = iommu_unmap(domain->domain, iova, len);
 
 	if (unmapped) {
-		*unlocked += vfio_unpin_pages_remote(dma, iova,
-						     phys >> PAGE_SHIFT,
-						     unmapped >> PAGE_SHIFT,
-						     false);
+		vfio_unpin_pages_remote(dma, phys >> PAGE_SHIFT,
+					unmapped >> PAGE_SHIFT);
 		cond_resched();
 	}
 	return unmapped;
 }
 
-static long vfio_unmap_unpin(struct vfio_iommu *iommu, struct vfio_dma *dma,
-			     bool do_accounting)
+static void vfio_unmap_unpin(struct vfio_iommu *iommu, struct vfio_dma *dma)
 {
 	struct vfio_domain *domain, *d;
 	LIST_HEAD(unmapped_region_list);
 	struct iommu_iotlb_gather iotlb_gather;
 	int unmapped_region_cnt = 0;
-	long unlocked = 0;
 	size_t pos = 0;
 
 	if (!dma->size)
-		return 0;
+		return;
 
 	if (list_empty(&iommu->domain_list))
-		return 0;
+		return;
 
 	/*
 	 * We use the IOMMU to track the physical addresses, otherwise we'd
@@ -1214,12 +1213,12 @@ static long vfio_unmap_unpin(struct vfio_iommu *iommu, struct vfio_dma *dma,
 		 * switch to slow unmap/unpin path.
 		 */
 		unmapped = unmap_unpin_fast(domain, dma, iova, len, phys,
-					    &unlocked, &unmapped_region_list,
+					    &unmapped_region_list,
 					    &unmapped_region_cnt,
 					    &iotlb_gather);
 		if (!unmapped) {
 			unmapped = unmap_unpin_slow(domain, dma, iova, len,
-						    phys, &unlocked);
+						    phys);
 			if (WARN_ON_ONCE(!unmapped))
 				break;
 		}
@@ -1229,22 +1228,19 @@ static long vfio_unmap_unpin(struct vfio_iommu *iommu, struct vfio_dma *dma,
 
 	dma->iommu_mapped = false;
 
-	if (unmapped_region_cnt) {
-		unlocked += vfio_sync_unpin(dma, domain, &unmapped_region_list,
-					    &iotlb_gather);
-	}
+	if (unmapped_region_cnt)
+		vfio_sync_unpin(dma, domain, &unmapped_region_list,
+				&iotlb_gather);
 
-	if (do_accounting) {
-		vfio_lock_acct(dma, -unlocked, true);
-		return 0;
-	}
-	return unlocked;
+	dma->has_pfnmap = false;
+	dma->has_gup_pinned = false;
 }
 
 static void vfio_remove_dma(struct vfio_iommu *iommu, struct vfio_dma *dma)
 {
 	WARN_ON_ONCE(!RB_EMPTY_ROOT(&dma->pfn_list));
-	vfio_unmap_unpin(iommu, dma, true);
+	vfio_unmap_unpin(iommu, dma);
+	vfio_lock_acct(dma, -(long)dma->locked_vm, true);
 	vfio_unlink_dma(iommu, dma);
 	put_task_struct(dma->task);
 	mmdrop(dma->mm);
@@ -1618,8 +1614,7 @@ static int vfio_pin_map_dma(struct vfio_iommu *iommu, struct vfio_dma *dma,
 		ret = vfio_iommu_map(iommu, iova + dma->size, pfn, npage,
 				     dma->prot);
 		if (ret) {
-			vfio_unpin_pages_remote(dma, iova + dma->size, pfn,
-						npage, true);
+			vfio_unpin_pages_remote(dma, pfn, npage);
 			vfio_batch_unpin(&batch, dma);
 			break;
 		}
@@ -1892,10 +1887,9 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
 					GFP_KERNEL_ACCOUNT);
 			if (ret) {
 				if (!dma->iommu_mapped) {
-					vfio_unpin_pages_remote(dma, iova,
+					vfio_unpin_pages_remote(dma,
 							phys >> PAGE_SHIFT,
-							size >> PAGE_SHIFT,
-							true);
+							size >> PAGE_SHIFT);
 					vfio_batch_unpin(&batch, dma);
 				}
 				goto unwind;
@@ -1951,10 +1945,15 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
 			if (WARN_ON_ONCE(!unmapped))
 				break;
 
-			vfio_unpin_pages_remote(dma, iova, phys >> PAGE_SHIFT,
-						unmapped >> PAGE_SHIFT, true);
+			vfio_unpin_pages_remote(dma, phys >> PAGE_SHIFT,
+						unmapped >> PAGE_SHIFT);
 			pos += unmapped;
 		}
+
+		vfio_lock_acct(dma, vfio_dma_ext_locked(dma) -
+			       (long)dma->locked_vm, true);
+		dma->has_pfnmap = false;
+		dma->has_gup_pinned = false;
 	}
 
 	vfio_batch_fini(&batch);
@@ -2452,24 +2451,16 @@ static void vfio_iommu_unmap_unpin_all(struct vfio_iommu *iommu)
 
 static void vfio_iommu_unmap_unpin_reaccount(struct vfio_iommu *iommu)
 {
-	struct rb_node *n, *p;
+	struct rb_node *n;
 
 	n = rb_first(&iommu->dma_list);
 	for (; n; n = rb_next(n)) {
 		struct vfio_dma *dma;
-		long locked = 0, unlocked = 0;
 
 		dma = rb_entry(n, struct vfio_dma, node);
-		unlocked += vfio_unmap_unpin(iommu, dma, false);
-		p = rb_first(&dma->pfn_list);
-		for (; p; p = rb_next(p)) {
-			struct vfio_pfn *vpfn = rb_entry(p, struct vfio_pfn,
-							 node);
-
-			if (!is_invalid_reserved_pfn(vpfn->pfn))
-				locked++;
-		}
-		vfio_lock_acct(dma, locked - unlocked, true);
+		vfio_unmap_unpin(iommu, dma);
+		vfio_lock_acct(dma, vfio_dma_ext_locked(dma) -
+			       (long)dma->locked_vm, true);
 	}
 }
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

