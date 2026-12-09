Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831492;
	b=D4QYIHwGTgKS/kwXZHYtaAOx/JHbX/QyYa52tg0VIBk/JVCf/Zx6oTOiMwcIkgPoVC3d
	 7cnSsDi4CDV6PbUEJddZuS4wyjW2aRfpk6UZc6KZ8lOhOu4DsNxjOTlhlTcOA5Xd6EOMx
	 GAcje1r8qKVw1X6Xs0bvh81VJfmkk3UJKZ27AZc9zKUJH0XnYAHwIkd9FWhBRdKSqWA4e
	 MpuHCRFHiu00FcpOIBQp3ytNnaoLwHjysSRa9YMJi1So1uoNLxikVFWF7nSmVHnxGeJhZ
	 2cTE4N0Wjp3rKQBsSp38N/0uBuKq0qq9k15+quzQ5W6zld3Mn2jCQQ0jRQXrQbzdaAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1xZKmgWcjkrO4vgS84Gn8mTWYV6Ei2LUUXrafybRx74=;
	b=PiZzjsoMgAmEPJJ4KD0I4P0RyTFqoBiifmXYWiBlSqNLBxK5jORYwKmfTHZl44G5W8gK
	 U/Yw1Ammf+tUim5JV7222jhPMCQaYBO3OPRkEOk+uO3MYKBbu+WAErgz8hFze4H1jMVQo
	 9uqsWjgPrxSuCftWYxKW8QEYyXWS0K5GncjkGmMvgbz0f0SihwwRQSXu9A3YaU8UnwAZr
	 /TZGOM3TJcvQAtQGegcd/7N9Bge+a9ZCk1JvPbYeKq3KFvMbL3irelIKbf1dJyEg8x2Bo
	 mNkELZwQoNxSUAtqE9+A+dFda0zKP4M67lNY2hdX2tKGJpxHvP6nOVPq6nx6GGBB9ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ELCQ9/8v";
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1038C606A33A
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 15:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1038C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ELCQ9/8v
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce138b2a7c7so604552a12.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 07:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796831491; x=1797436291; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1xZKmgWcjkrO4vgS84Gn8mTWYV6Ei2LUUXrafybRx74=;
        b=ELCQ9/8vWCdsi9wYpBt3g+f6uV63gxdcXgb0OckY9/pkuH/OaECSFQCOwyud/uT9Ll
         r429OhEwwpj/Z548YgoWF3LBMDpIjmnBd+Sr9u+PZK/A5PB/wc5tGamTh/Xr0FFEKvg4
         b9g6FXF7TZZxGymyPEX4h5HlTHvEAss9lPIWDkqTyC5NK+RDreJnnvjzvgENI6KrHDDU
         kzLLGMj4X1plmfA4ImvrXt/dGtuuLaQ2/qbWKWOgtyO2g+5qNXP8uGaavlo2MEGSKOvW
         zUp0ct1NJ0VK67+fEJeVJT0O3tXyHcMUz5ItBps228HZB65Bn1Sc/adWbZkyE1jJ36dT
         Kq5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831491; x=1797436291;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1xZKmgWcjkrO4vgS84Gn8mTWYV6Ei2LUUXrafybRx74=;
        b=t+Ij0tskWcj+7rHhq9xx38CkfuTLe2c7ihygQCRviK31U6e7FnZcAiqTOpP/2GYk4l
         HLaZjGmNv7knxcF9AoaIYCPVM5S3Y2Q2trbkdvFUf0Wux7KaIOsGP2PB1Aq8EJ+XaVON
         mkLhKv5xiCK3lpWZM9rgoSwmG4q3f4tjVucHXzf6Ivak+xf5iLOvzx+pFI/1RJf7pojv
         yHb8J8ZQniYQz3kHNBsGy5Z4ur+GPWFYglwsZoapRePvfZTfwAUAdItNJfh8tCOJh4Z2
         RqHtomMIFQjqG1Nm2a41ZCbUiqFyqoYaR2momwDK/DS8KVDPD+sSEwcT1QR6G4Cz4oDp
         yoFA==
X-Forwarded-Encrypted: i=1; AL+hErH1EYVsY3aBKLLaKqf1bProjeZ+a4slEwvPZzRoSlyl26hna8bYTzib4ruCcKnv64r9BzE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Eq3y2b2DRew9CD3o1pKITy00oIRaDrASKpsqgW8Msr3lGDENt
	03danvokTCoPLButzy1w9lVHChOfgr9pqhPDo7woA4qiouUe+wCpyIfLAh9fNZfE2x17Lw0n1AV
	Atiltaxz3lyCbG/4n7sFCKg==
X-Received: from pgcle5-n2.prod.google.com ([2002:a05:6a02:8b85:20b0:cdb:5e5a:97a0])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:610b:b0:3fb:b38:38ad with SMTP id adf61e73a8af0-41c5b9d86c2mr3266135637.30.1796831491322;
 Wed, 09 Dec 2026 07:51:31 -0800 (PST)
Date: Wed,  9 Dec 2026 15:51:25 +0000
In-Reply-To: <20261209155125.244575-1-jthoughton@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209155125.244575-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209155125.244575-4-jthoughton@google.com>
Subject: [PATCH v2 3/3] vfio/type1: Use WARN_ON_ONCE() instead of WARN_ON()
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
index 646c9bcb2641..7723682c9b89 100644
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
@@ -2565,7 +2566,7 @@ static void vfio_iommu_type1_detach_group(void *iommu_data,
 
 		if (list_empty(&iommu->emulated_iommu_groups) &&
 		    list_empty(&iommu->domain_list)) {
-			WARN_ON(!list_empty(&iommu->device_list));
+			WARN_ON_ONCE(!list_empty(&iommu->device_list));
 			vfio_iommu_unmap_unpin_all(iommu);
 		}
 		goto detach_group_done;
@@ -2597,8 +2598,7 @@ static void vfio_iommu_type1_detach_group(void *iommu_data,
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

