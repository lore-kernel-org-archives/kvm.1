Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757603;
	b=eQt0B5uQ7I4m1XITJr5jShM7LFrAd7jF3FZYDllsJqcncI4MEM4GJ+Q2eDpa/kGaOSAL
	 KSVi3pS6KnKbtusPYzTkl0V21r4x3WRsqLAouWwOo1p8Db3dRZG2bCocmcXJ7I3cza2zg
	 H/xls/dWuNF30t5SCQ4qIWtiAdcP9o7s6kGCwMmGmt/s7fWpwAgFwR/Mf1SKS8Ez0lNM3
	 TGtircRpparNp/1KYo8iAYBowjIiwkzr/FEcjoy17gLExqddd2l1blZ1nlDqGsezfi1aj
	 cWpjhQO2+Kx65MqcAeMS5h5v5oBa7SjxlkuuOH0bq6TaOk5MJs3aCDv2E8gkU1SnbAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=kZnG+S1ejjWH85O80QUblrnoUoXtdGvGuoDAuDbTEeU=;
	b=PvyhsPxPxCc3Fe7EtLKmMkExco4cxydWrxn8TtKqhBFDwVPGcvS0PyFRkvMQ/HKgjcy5
	 JyM30smPdU3IfzG/aqDBnEdfOfFDRBolnsaSCOJ5bLRhlQY73V5J33iQTksv8dChOiuK/
	 vKOaFzxoKou+LFa6MNVO7lkVnK4NC87Pk8Zd/rwTMAhcOC3NUnktMwogiAt6kdOVWy4Ar
	 VC9LME9cJFVSbJveFN+6dYved6kA6eKUFYUvHgd+mJTNdDDubl2MUo8n0+fs6bHhjo2IG
	 EFozINqCWkLCNA+ExOHpg+fnT6Z3AFw7/Kgbaqv00SmwIg7Jqyi0nvjWnbfAbmoDQdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OdxKHbY1;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BB8606A32D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 19:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BB8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OdxKHbY1
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso98151a91.3
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 11:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796757602; x=1797362402; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZnG+S1ejjWH85O80QUblrnoUoXtdGvGuoDAuDbTEeU=;
        b=OdxKHbY11+Z/kkhtZiBUXArAHzHn/GnyxzSaCFQJQS+vfwFYLFmVWC05wILeAHOvYG
         eTNEmJYg5AmBcU+ZCYgbNMgSOlIAjAW78dJv/hetKFh+ZBZiPl/XPmaE084d6rC8aaEH
         +4ygw0WggBTtzlDFwNUjRYKc4cOSKaqJZ4uvQRQ3J23wJQYSe+hDTqjepuBgJlH/rjw+
         cQsyWCOl4T5Q2OQ2yBL3Dsby6SGkOgBNH3djK7XEI6fAJtcE79zWZd4gwITj3Oj+wk7K
         15eWt9vwmElThj4Od+PRL7AiZKotQGkiRJMOGr7yOWIrWWXXchyYb3f4IYqBPBPB17JC
         ROOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757602; x=1797362402;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kZnG+S1ejjWH85O80QUblrnoUoXtdGvGuoDAuDbTEeU=;
        b=Zs6JsidSzJLcKKm4eFXa2gZE0aBRdlzTRlqPp5xvY5v6sNrOyRtzUlssl0n2rZTgyV
         kGV3MoEzhbKHhLPka5UayE22F8xeGqYswYLjPaZOzWOm6VUEFsdpeD9IrqOUPnxl0c3l
         IKAIWH4FwlkZltcW/isyEYULKVH+u/F7B3HjVlej8+nUhZPNqiYk7QdeJDzWWSzoSXPE
         TJv7QpMW9mx8wm5/s/PvK8ryUvRNHqkUfVcgJS4hL2KchlTL8MGnfNuIH88uRIQeL4R/
         3GnPR4C/D1N94e9MR1q/UEaBgUaPv/jKoELagwCNB3SaUwSET2t1ehfOrYOzWzTLzvo7
         V5bw==
X-Forwarded-Encrypted: i=1; AL+hErGCDDrfHDYenl34Nmv6dv42mNhB2Pr3nfqVjgt7BClgYFIjwdi45wQ4CWo22sPRSFjoKdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGo5pgFWweDUzjRxXRICJwtIbOIw9BJY4ZaHpyUFqvL6pqsWuFk
	KzQzfZ6NHLh54D3OWQBfM1LFfl1joA8d7b8qLsIQ8vFI9Zh4ldMaXFr3ZDdq9NUttcoemVpNnDL
	S9gaRwRmYc5vLo5Ih5bKjTw==
X-Received: from pfbcm5.prod.google.com ([2002:a05:6a00:3385:b0:8e3:1205:d3de])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:da8b:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b86f0eb7fbmr614772a91.1.1796757601894;
 Tue, 08 Dec 2026 11:20:01 -0800 (PST)
Date: Tue,  8 Dec 2026 19:19:45 +0000
In-Reply-To: <20261208191945.2481980-1-jthoughton@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208191945.2481980-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208191945.2481980-4-jthoughton@google.com>
Subject: [PATCH 3/3] vfio/type1: Use WARN_ON_ONCE() instead of WARN_ON()
From: James Houghton <jthoughton@google.com>
To: Alex Williamson <alex@shazbot.org>
Cc: Cornelia Huck <cohuck@redhat.com>, Samiullah Khawaja <skhawaja@google.com>, 
	James Houghton <jthoughton@google.com>, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Convert the remaining WARN_ON() calls in vfio_iommu_type1.c to
WARN_ON_ONCE(). Several of these sit inside per-page or per-DMA loops
(such as vfio_unmap_unpin() and vfio_iommu_replay()), where a single
inconsistent mapping could flood the kernel log, and the file already
uses WARN_ONCE() elsewhere.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 drivers/vfio/vfio_iommu_type1.c | 40 ++++++++++++++++-----------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_type1.c
index 0f270dfa4947..72f4b235adf9 100644
--- a/drivers/vfio/vfio_iommu_type1.c
+++ b/drivers/vfio/vfio_iommu_type1.c
@@ -168,7 +168,7 @@ static struct vfio_dma *vfio_find_dma(struct vfio_iommu *iommu,
 {
 	struct rb_node *node = iommu->dma_list.rb_node;
 
-	WARN_ON(!size);
+	WARN_ON_ONCE(!size);
 
 	while (node) {
 		struct vfio_dma *dma = rb_entry(node, struct vfio_dma, node);
@@ -192,7 +192,7 @@ static struct rb_node *vfio_find_dma_first_node(struct vfio_iommu *iommu,
 	struct rb_node *node = iommu->dma_list.rb_node;
 	struct vfio_dma *dma_res = NULL;
 
-	WARN_ON(end < start);
+	WARN_ON_ONCE(end < start);
 
 	while (node) {
 		struct vfio_dma *dma = rb_entry(node, struct vfio_dma, node);
@@ -217,7 +217,7 @@ static void vfio_link_dma(struct vfio_iommu *iommu, struct vfio_dma *new)
 	struct rb_node **link = &iommu->dma_list.rb_node, *parent = NULL;
 	struct vfio_dma *dma;
 
-	WARN_ON(new->size != 0);
+	WARN_ON_ONCE(new->size != 0);
 
 	while (*link) {
 		parent = *link;
@@ -1030,14 +1030,15 @@ static void vfio_iommu_type1_unpin_pages(void *iommu_data,
 	int i;
 
 	/* Supported for v2 version only */
-	if (WARN_ON(!iommu->v2))
+	if (WARN_ON_ONCE(!iommu->v2))
 		return;
 
-	if (WARN_ON(npage <= 0))
+	if (WARN_ON_ONCE(npage <= 0))
 		return;
 
-	if (WARN_ON(check_mul_overflow(npage, PAGE_SIZE, &iova_size) ||
-		    check_add_overflow(user_iova, iova_size - 1, &iova_end)))
+	if (WARN_ON_ONCE(check_mul_overflow(npage, PAGE_SIZE, &iova_size) ||
+			 check_add_overflow(user_iova, iova_size - 1,
+					    &iova_end)))
 		return;
 
 	mutex_lock(&iommu->lock);
@@ -1056,7 +1057,7 @@ static void vfio_iommu_type1_unpin_pages(void *iommu_data,
 
 	mutex_unlock(&iommu->lock);
 
-	WARN_ON(i != npage);
+	WARN_ON_ONCE(i != npage);
 }
 
 static long vfio_sync_unpin(struct vfio_dma *dma, struct vfio_domain *domain,
@@ -1187,7 +1188,7 @@ static long vfio_unmap_unpin(struct vfio_iommu *iommu, struct vfio_dma *dma,
 		dma_addr_t iova = dma->iova + pos;
 
 		phys = iommu_iova_to_phys(domain->domain, iova);
-		if (WARN_ON(!phys)) {
+		if (WARN_ON_ONCE(!phys)) {
 			pos += PAGE_SIZE;
 			continue;
 		}
@@ -1214,7 +1215,7 @@ static long vfio_unmap_unpin(struct vfio_iommu *iommu, struct vfio_dma *dma,
 		if (!unmapped) {
 			unmapped = unmap_unpin_slow(domain, dma, iova, len,
 						    phys, &unlocked);
-			if (WARN_ON(!unmapped))
+			if (WARN_ON_ONCE(!unmapped))
 				break;
 		}
 
@@ -1237,7 +1238,7 @@ static long vfio_unmap_unpin(struct vfio_iommu *iommu, struct vfio_dma *dma,
 
 static void vfio_remove_dma(struct vfio_iommu *iommu, struct vfio_dma *dma)
 {
-	WARN_ON(!RB_EMPTY_ROOT(&dma->pfn_list));
+	WARN_ON_ONCE(!RB_EMPTY_ROOT(&dma->pfn_list));
 	vfio_unmap_unpin(iommu, dma, true);
 	vfio_unlink_dma(iommu, dma);
 	put_task_struct(dma->task);
@@ -1447,7 +1448,7 @@ static int vfio_dma_do_unmap(struct vfio_iommu *iommu,
 		goto unlock;
 	}
 
-	WARN_ON((pgsize - 1) & PAGE_MASK);
+	WARN_ON_ONCE((pgsize - 1) & PAGE_MASK);
 again:
 	/*
 	 * vfio-iommu-type1 (v1) - User mappings were coalesced together to
@@ -1603,7 +1604,7 @@ static int vfio_pin_map_dma(struct vfio_iommu *iommu, struct vfio_dma *dma,
 					      size >> PAGE_SHIFT, &pfn, limit,
 					      &batch);
 		if (npage <= 0) {
-			WARN_ON(!npage);
+			WARN_ON_ONCE(!npage);
 			ret = (int)npage;
 			break;
 		}
@@ -1721,7 +1722,7 @@ static int vfio_dma_do_map(struct vfio_iommu *iommu,
 
 	pgsize = (size_t)1 << __ffs(iommu->pgsize_bitmap);
 
-	WARN_ON((pgsize - 1) & PAGE_MASK);
+	WARN_ON_ONCE((pgsize - 1) & PAGE_MASK);
 
 	if ((size | iova | vaddr) & (pgsize - 1)) {
 		ret = -EINVAL;
@@ -1840,14 +1841,14 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
 				phys_addr_t p;
 				dma_addr_t i;
 
-				if (WARN_ON(!d)) { /* mapped w/o a domain?! */
+				if (WARN_ON_ONCE(!d)) { /* mapped w/o a domain?! */
 					ret = -EINVAL;
 					goto unwind;
 				}
 
 				phys = iommu_iova_to_phys(d->domain, iova);
 
-				if (WARN_ON(!phys)) {
+				if (WARN_ON_ONCE(!phys)) {
 					pos += PAGE_SIZE;
 					continue;
 				}
@@ -1872,7 +1873,7 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
 							      &pfn, limit,
 							      &batch);
 				if (npage <= 0) {
-					WARN_ON(!npage);
+					WARN_ON_ONCE(!npage);
 					ret = (int)npage;
 					goto unwind;
 				}
@@ -2566,7 +2567,7 @@ static void vfio_iommu_type1_detach_group(void *iommu_data,
 
 		if (list_empty(&iommu->emulated_iommu_groups) &&
 		    list_empty(&iommu->domain_list)) {
-			WARN_ON(!list_empty(&iommu->device_list));
+			WARN_ON_ONCE(!list_empty(&iommu->device_list));
 			vfio_iommu_unmap_unpin_all(iommu);
 		}
 		goto detach_group_done;
@@ -2598,8 +2599,7 @@ static void vfio_iommu_type1_detach_group(void *iommu_data,
 		if (list_empty(&domain->group_list)) {
 			if (list_is_singular(&iommu->domain_list)) {
 				if (list_empty(&iommu->emulated_iommu_groups)) {
-					WARN_ON(!list_empty(
-						&iommu->device_list));
+					WARN_ON_ONCE(!list_empty(&iommu->device_list));
 					vfio_iommu_unmap_unpin_all(iommu);
 				} else {
 					vfio_iommu_unmap_unpin_reaccount(iommu);
-- 
2.56.1.987.g2ec0ab4260-goog

