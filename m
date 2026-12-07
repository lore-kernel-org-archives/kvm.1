Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644677;
	b=zlc57pLY+7phkAlsaTFDkNqRB8a7TuzQNUkbwKr6NNzFSvTGhgEkF1MOZEdOj/8jlD6+
	 YH+bXMKQEqWP1ZNfwET2m7FmIQQG6sVv5OGo41uHrbzkuagbcXEbJiV+u78buuoIAg7XS
	 +YzR4FqgNiu+GyR1F4TT6O4tLELjjTsNildSUz1Jc5UZfM6NQZnHypqV45cjPXFizBKXT
	 iDmm7UDNYDWd7G/+nRL0FwuH7IADPymu7QAZPipGVrcfMIAEF71ogjsn5h2l162rKq8ij
	 EAj1vdmcFTRKGh5IWQJsFmgAz1brJG5q/Wlfo1QP5/LROdVASvEMQZUwCVxcIX2DyRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644677;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HpY/HbWbG3tDOwIhe4FYBtq2nosFg5vtWul/tuhAyc0=;
	b=ybdqtRe96Xr7aD1WOx93F5Xm3ma3pHbcHG5i2hq8iy4R9ZRTqZFULP2JT7nQ76b3/qN+
	 ReGk1KUug9x1quHnbYBHZp9r9mYLHHOn3mZ/QbbXy+w1m5MYHkbZHf5dXFoRNPBE4gooB
	 +ou45gBpX3cj5ZyPjz8ERlnHGhW0x00zY5JQppk0BHr4iABroXPZIvxxaN9A1hLabdJfW
	 Xk8zoJqLTR5q+fr6e76fjzn1+uRQoZXyeuAsZTmmx69E9pBMKbaHzm0m5GFrF8JnQgT2V
	 d9OyKu5tnE3RIFTFjnjgYwnM6SRGUlv4Y20F0o56YF6XaKZc/Q/DAejgZKF1FoOk1gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=d9dhwpPM;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6784660A6F63;
	Mon,  7 Dec 2026 11:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6784660A6F63
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=d9dhwpPM
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644673; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=HpY/HbWbG3tDOwIhe4FYBtq2nosFg5vtWul/tuhAyc0=;
	b=d9dhwpPMjANVOwuZlTuVfhCVCOhUuLDvNe0Bw4ZBbRSILQdshtUuwlmW3sBLMHYg3RbuoKJ/xuT+EX1WouamddTbcLECQvI0xIaH86hCQeJstCCHexwBypwbSW/cAFjAG0fMlO3Q41t2td1ZHNuuZsIhJw+EW7RS4uFch5sxRn4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpuCx_1796644670;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpuCx_1796644670 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:51 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: guanghuifeng@linux.alibaba.com
Cc: adrian.larumbe@collabora.com,
	airlied@gmail.com,
	alex@shazbot.org,
	alikernel-developer@linux.alibaba.com,
	baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com,
	dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org,
	iommu@lists.linux.dev,
	jgg@ziepe.ca,
	joro@8bytes.org,
	kevin.tian@intel.com,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	oliver.yang@linux.alibaba.com,
	robh@kernel.org,
	robin.murphy@arm.com,
	shiyu.zsq@linux.alibaba.com,
	steven.price@arm.com,
	suravee.suthikulpanit@amd.com,
	tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com,
	will@kernel.org,
	xlpang@linux.alibaba.com
Subject: [PATCH v4 19/33] iommu/sprd: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:37 +0800
Message-ID: <20261207115651.989223-20-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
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

Implement iova_to_phys_length for Spreadtrum IOMMU driver, returning the
contiguous length from @iova within the current mapping entry.

The reported length is measured from @iova to the end of the page,
clamped to @last_iova, and a failed translation returns
PHYS_ADDR_MAX instead of 0.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/sprd-iommu.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/sprd-iommu.c b/drivers/iommu/sprd-iommu.c
index 39af62f960aa..4fa782595ff3 100644
--- a/drivers/iommu/sprd-iommu.c
+++ b/drivers/iommu/sprd-iommu.c
@@ -366,23 +366,40 @@ static void sprd_iommu_sync(struct iommu_domain *domain,
 	sprd_iommu_sync_map(domain, 0, 0);
 }
 
-static phys_addr_t sprd_iommu_iova_to_phys(struct iommu_domain *domain,
-					   dma_addr_t iova)
+static phys_addr_t sprd_iommu_iova_to_phys_length(struct iommu_domain *domain,
+						  dma_addr_t iova,
+						  dma_addr_t last_iova,
+						  size_t *mapped_length)
 {
 	struct sprd_iommu_domain *dom = to_sprd_domain(domain);
 	unsigned long flags;
 	phys_addr_t pa;
 	unsigned long start = domain->geometry.aperture_start;
 	unsigned long end = domain->geometry.aperture_end;
+	unsigned long offset;
 
 	if (WARN_ON(iova < start || iova > end))
-		return 0;
+		return PHYS_ADDR_MAX;
 
 	spin_lock_irqsave(&dom->pgtlock, flags);
 	pa = *(dom->pgt_va + ((iova - start) >> SPRD_IOMMU_PAGE_SHIFT));
-	pa = (pa << SPRD_IOMMU_PAGE_SHIFT) + ((iova - start) & (SPRD_IOMMU_PAGE_SIZE - 1));
 	spin_unlock_irqrestore(&dom->pgtlock, flags);
 
+	if (!pa)
+		return PHYS_ADDR_MAX;
+
+	offset = (iova - start) & (SPRD_IOMMU_PAGE_SIZE - 1);
+	pa = (pa << SPRD_IOMMU_PAGE_SHIFT) + offset;
+
+	/*
+	 * The reported length is measured from @iova to the end of the
+	 * page, clamped to @last_iova.
+	 */
+	if (mapped_length)
+		*mapped_length = min_t(size_t,
+				       SPRD_IOMMU_PAGE_SIZE - offset,
+				       last_iova - iova + 1);
+
 	return pa;
 }
 
@@ -420,7 +437,7 @@ static const struct iommu_ops sprd_iommu_ops = {
 		.unmap_pages	= sprd_iommu_unmap,
 		.iotlb_sync_map	= sprd_iommu_sync_map,
 		.iotlb_sync	= sprd_iommu_sync,
-		.iova_to_phys	= sprd_iommu_iova_to_phys,
+		.iova_to_phys_length	= sprd_iommu_iova_to_phys_length,
 		.free		= sprd_iommu_domain_free,
 	}
 };
-- 
2.43.7

