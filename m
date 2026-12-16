Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452779;
	b=u0Aw9iV3Bl5p1ppolFUmcWdHVANKmRmCKTbDmjPg827GTcgM4CGLJvGIALn8RQZyAAKz
	 LQTtoXvvCewE29TaEZek7uwGqtFT0qzf+xC5+Gw7QPHt0bCPamGHfjKFetOKsACjnK3mv
	 vzC5rPxKxTBRyzs89WSx/xw4o7eOm+/zkJ/at4bGMSBhUr3Mkd6MvHuXrgGdPaASzQAvX
	 WVGOG0dEyhqd+x10A6W8IOg1TqPTm0Qjz9EjOSn7Vo4Ri7vsqt4eHuVWYHffMEE90hQV3
	 DxYuEsNcbamVIQNcaMoEiL7YegvF8E+Glq/xvaC0VEnJgKCF+rRnhbkmUvub4GjOzkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PBt/ygWKl3zX2gtiWZnhuU8qq7+g0xQwovwwd/yrymE=;
	b=fTrV0rR2Y6IX1oRWej4u6sdGlhrjsyOA76am2vd3cIQzL/BSceCsTkFjmHvQmi04dwLr
	 d8uAdekhkHIZLsbSvDtRmcojZcNzBSQ1k1W1QmHBlcwJMqq6pxamO+rPoJFkPyG6ZYIi7
	 CqYjAIteN2kl9LHAjXyOv9ZZySYAG8NgSjnf+D9zokLE8OOIAJI142e5KUF9HMRc264mk
	 nQ0qTYTGAjDUUG+mnHzcI3QOHrEZZ7oW2UN57Nhi4vhmQ1m6EUYsG6r4LUPcx3CyWaw4q
	 Y+fWZ2u4MXJEIBkVemz+et549nNCJnB50jcHnl6hCF11eyAwyv/0FYwA5N8TPtbtWhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aaronlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rkx2IxFa;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C857A606A69E
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 20:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C857A606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aaronlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rkx2IxFa
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-375bac6bd21so374272eec.0
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797452776; x=1798057576; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PBt/ygWKl3zX2gtiWZnhuU8qq7+g0xQwovwwd/yrymE=;
        b=Rkx2IxFa9RIHqyCZ/zIaK27TAGlzCxarBLW9Ova/SsCUjzGIoodn4BZv62d3JEyFg5
         jHku8ZgIiOqngdVUXY/b0uR7gpyGlFCoNi7ADrh5/pqIktzxIPE1vZFsGoyi1xXND6yX
         d9mlDY+L/HKKf1hDGTBWoAAZdhZzLz5kwlSXl6DMRNc/4v4mWGuyg3rQWxOzT7MXtBho
         GS9SKCYytWg9wcde13A7ZR/pLnM2jIxDC9hMGkHYahPL54I0Rn2gIXgnRWbJsugCpql9
         ykbvkdqk2Y7xXgdHb0WAbS3fILIqkoYEWtIkMWO0EBUntOQx5q0sbCBxuOBWDYnPAPh9
         cqVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452776; x=1798057576;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PBt/ygWKl3zX2gtiWZnhuU8qq7+g0xQwovwwd/yrymE=;
        b=HttQTWAL8Z5H4R/kOIpPfbRi9P9vRRlcQiBq4viXP9yP1F4KdY7Qh3qAfmgW8u54N2
         bDl/Ab05T3yOWYIsb3jjR29Iv22S5fksHXu+JELTO/rXCfCaCZdn62ouoZrAHE+1QLMo
         2fEpiDIAVRuHVwoY6Gr2RDJxSb/kGOdrTjlLWjVkfORK0Z4qHh700a1/9ELtTIJvX/Rh
         xxhT2AIjhTbkXPVWnicwk138B3rZLoM9fLMsbArAkv7ong4kwxLJyXhGH7Go/mbzHQEk
         f+GhrEczngIUplto+Kg16UbsCE2hxRH2f30a42uXGZIHssECog+Ay3+kAn/LjuWN1dLo
         iYLg==
X-Forwarded-Encrypted: i=1; AL+hErHY3SjvUGQQ6MBD94CVtx8Tq4N3Jv1nv3VJyI/B8O7rT6UQpraQ5zgkiBCYBXZE/EJQT/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjq9w0sD/93630vDpZJ0jPr0QTZUzOBWY10/TgNqRMOXU+YOlR
	2UfxBXpPaQ/QKordaZrIiyTnobAsk1p/52AjzupHKNSovKChoGitXfDxrAt+8mqAh9Z4DMqqtu6
	KuUrj3nZpqCnSgfTrgnrK6g==
X-Received: from dybts15.prod.google.com ([2002:a05:7300:f58f:b0:386:b9bf:ecab])
 (user=aaronlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:a504:b0:383:9f52:e54d with SMTP id 5a478bee46e88-38a658019aemr1705608eec.8.1797452775395;
 Wed, 16 Dec 2026 12:26:15 -0800 (PST)
Date: Wed, 16 Dec 2026 20:25:53 +0000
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
Message-ID: <20261216202556.4078576-4-aaronlewis@google.com>
Subject: [PATCH v2 3/5] vfio/type1: Track GUP vs PFNMAP in external page pinning
From: Aaron Lewis <aaronlewis@google.com>
To: alex@shazbot.org, kvm@vger.kernel.org
Cc: vipinsh@google.com, jgg@nvidia.com, dmatlack@google.com, 
	Aaron Lewis <aaronlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Like the DMA map/unmap path, external page pinning for emulated IOMMU
drivers (vfio_iommu_type1_pin_pages()) uses the same heuristic
(is_invalid_reserved_pfn()) to infer if a struct vfio_pfn was PFNMAP'd
or GUP-pinned in vaddr_get_pfns().

That heuristic falls apart for reserved GUP-pinned mappings such as
device-dax. They are treated as PFNMAP, so they are never unpinned,
which leaks page pins and refcounts. They are also left out of locked_vm
accounting.

Record in struct vfio_pfn whether vaddr_get_pfns() used the PFNMAP path,
and use that (vpfn->pfnmap) across all external pinning, unpinning, and
locked_vm accounting paths instead of inferring it.

As with the DMA map/unmap path, GUP-pinned reserved pages are now
charged against RLIMIT_MEMLOCK. When no IOMMU-backed domain is present,
vfio_pin_pages() on such memory can now fail with -ENOMEM where it
previously bypassed the limit.

Opportunistically, drop the forward declaration of put_pfn(), which is
no longer needed.

Fixes: a54eb55045ae ("vfio iommu type1: Add support for mediated devices")
Signed-off-by: Aaron Lewis <aaronlewis@google.com>
---
 drivers/vfio/vfio_iommu_type1.c | 39 ++++++++++++++++++++-------------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_type1.c
index d29f24b00a53..ba22d5d776f5 100644
--- a/drivers/vfio/vfio_iommu_type1.c
+++ b/drivers/vfio/vfio_iommu_type1.c
@@ -130,6 +130,7 @@ struct vfio_pfn {
 	dma_addr_t		iova;		/* Device address */
 	unsigned long		pfn;		/* Host pfn */
 	unsigned int		ref_count;
+	bool			pfnmap;
 };
 
 struct vfio_regions {
@@ -151,8 +152,6 @@ struct vfio_regions {
 #define DIRTY_BITMAP_PAGES_MAX	 ((u64)INT_MAX)
 #define DIRTY_BITMAP_SIZE_MAX	 DIRTY_BITMAP_BYTES(DIRTY_BITMAP_PAGES_MAX)
 
-static int put_pfn(unsigned long pfn, int prot);
-
 static struct vfio_iommu_group*
 vfio_iommu_find_iommu_group(struct vfio_iommu *iommu,
 			    struct iommu_group *iommu_group);
@@ -383,7 +382,7 @@ static void vfio_unlink_pfn(struct vfio_dma *dma, struct vfio_pfn *old)
 }
 
 static int vfio_add_to_pfn_list(struct vfio_dma *dma, dma_addr_t iova,
-				unsigned long pfn)
+				unsigned long pfn, bool pfnmap)
 {
 	struct vfio_pfn *vpfn;
 
@@ -394,6 +393,7 @@ static int vfio_add_to_pfn_list(struct vfio_dma *dma, dma_addr_t iova,
 	vpfn->iova = iova;
 	vpfn->pfn = pfn;
 	vpfn->ref_count = 1;
+	vpfn->pfnmap = pfnmap;
 	vfio_link_pfn(dma, vpfn);
 	return 0;
 }
@@ -428,7 +428,10 @@ static int vfio_iova_put_vfio_pfn(struct vfio_dma *dma, struct vfio_pfn *vpfn)
 
 	vpfn->ref_count--;
 	if (!vpfn->ref_count) {
-		ret = put_pfn(vpfn->pfn, dma->prot);
+		if (!vpfn->pfnmap) {
+			put_gup_pfns(vpfn->pfn, 1, dma->prot);
+			ret = 1;
+		}
 		vfio_remove_from_pfn_list(dma, vpfn);
 	}
 	return ret;
@@ -654,7 +657,7 @@ static long vpfn_pages(struct vfio_dma *dma,
 	if (likely(!top))
 		return 0;
 
-	if (!is_invalid_reserved_pfn(top->pfn))
+	if (!top->pfnmap)
 		ret++;
 
 	prev = next = &top->node;
@@ -663,7 +666,7 @@ static long vpfn_pages(struct vfio_dma *dma,
 		vpfn = rb_entry(prev, struct vfio_pfn, node);
 		if (vpfn->iova < iova_start)
 			break;
-		if (!is_invalid_reserved_pfn(vpfn->pfn))
+		if (!vpfn->pfnmap)
 			ret++;
 	}
 
@@ -671,7 +674,7 @@ static long vpfn_pages(struct vfio_dma *dma,
 		vpfn = rb_entry(next, struct vfio_pfn, node);
 		if (vpfn->iova >= iova_end)
 			break;
-		if (!is_invalid_reserved_pfn(vpfn->pfn))
+		if (!vpfn->pfnmap)
 			ret++;
 	}
 
@@ -686,7 +689,7 @@ static long vfio_dma_ext_locked(struct vfio_dma *dma)
 	for (p = rb_first(&dma->pfn_list); p; p = rb_next(p)) {
 		struct vfio_pfn *vpfn = rb_entry(p, struct vfio_pfn, node);
 
-		if (!is_invalid_reserved_pfn(vpfn->pfn))
+		if (!vpfn->pfnmap)
 			locked++;
 	}
 	return locked;
@@ -857,7 +860,8 @@ static void vfio_unpin_pages_remote(struct vfio_dma *dma, unsigned long pfn,
 }
 
 static int vfio_pin_page_external(struct vfio_dma *dma, unsigned long vaddr,
-				  unsigned long *pfn_base, bool do_accounting)
+				  unsigned long *pfn_base, bool do_accounting,
+				  bool *pfnmap)
 {
 	struct vfio_batch batch;
 	struct mm_struct *mm;
@@ -873,12 +877,13 @@ static int vfio_pin_page_external(struct vfio_dma *dma, unsigned long vaddr,
 	if (ret != 1)
 		goto out;
 
+	*pfnmap = vfio_batch_is_pfnmap(&batch);
 	ret = 0;
 
-	if (do_accounting && !is_invalid_reserved_pfn(*pfn_base)) {
+	if (do_accounting && !*pfnmap) {
 		ret = vfio_lock_acct(dma, 1, false);
 		if (ret) {
-			put_pfn(*pfn_base, dma->prot);
+			put_gup_pfns(*pfn_base, 1, dma->prot);
 			if (ret == -ENOMEM)
 				pr_warn("%s: Task %s (%d) RLIMIT_MEMLOCK "
 					"(%ld) exceeded\n", __func__,
@@ -961,6 +966,7 @@ static int vfio_iommu_type1_pin_pages(void *iommu_data,
 		unsigned long phys_pfn;
 		dma_addr_t iova;
 		struct vfio_pfn *vpfn;
+		bool pfnmap;
 
 		iova = user_iova + PAGE_SIZE * i;
 		dma = vfio_find_dma(iommu, iova, PAGE_SIZE);
@@ -982,7 +988,7 @@ static int vfio_iommu_type1_pin_pages(void *iommu_data,
 
 		remote_vaddr = dma->vaddr + (iova - dma->iova);
 		ret = vfio_pin_page_external(dma, remote_vaddr, &phys_pfn,
-					     do_accounting);
+					     do_accounting, &pfnmap);
 		if (ret)
 			goto pin_unwind;
 
@@ -991,10 +997,13 @@ static int vfio_iommu_type1_pin_pages(void *iommu_data,
 			goto pin_unwind;
 		}
 
-		ret = vfio_add_to_pfn_list(dma, iova, phys_pfn);
+		ret = vfio_add_to_pfn_list(dma, iova, phys_pfn, pfnmap);
 		if (ret) {
-			if (put_pfn(phys_pfn, dma->prot) && do_accounting)
-				vfio_lock_acct(dma, -1, true);
+			if (!pfnmap) {
+				put_gup_pfns(phys_pfn, 1, dma->prot);
+				if (do_accounting)
+					vfio_lock_acct(dma, -1, true);
+			}
 			goto pin_unwind;
 		}
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

