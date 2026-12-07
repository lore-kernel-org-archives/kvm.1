Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644673;
	b=peMHJ6kSDZZXnbIswYtjXup3o/iB3dVzSKVzkvDvuW1kNiSuLQYVGd0PPGbfR3wXeVw3
	 KdLU77rh60V2eTMioz/t3k8rA/QMFHJixtO1hPwfMVq2rkaq2LpYZbqWVEbkc5PRTUhgB
	 1UYvnARFnUCFm/srlO2unn568407P5MkqNAQ0aUEj2cjn9e4l+1XNxRcEwDZyoNzwaaFJ
	 3AUh8WY1yoBYNxbiL3XwwDcAxrT2szwNw9Tws6DMBen0bH2EKczX52/fAEPtht8TxJg0e
	 IcVyt3byuSKSJpVyYg1fL40+Ed9fHEykn1DZiQYKkWN+HxtEk0/3Bj28oLZy1+sG1Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644673;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eaMpxjdY6NXmhhvCnBFtmyizdWZA+Z5M0j/sQmJ32Xg=;
	b=ndXg/ikNsLPhMo7m7T3fP3srCGJMTfDEXgXmfanNKcSSDSmRNd4U82vhqMx3a6JbR/eX
	 plLa/9+aY/R8JBsMf3VqPWkgaWuZhP3lCsXM4E3du8EZWlAFDdBdOKyOS5hKepC02q0in
	 QUFYufF+XE4ttJ1yf+zHr09WFeUmp0z8xxtGQeUadIwZE+HFKyGE4P8Q455DrZA6YrhD5
	 ERxQUYlao4HeIGvPnLorulwn+OacTLyA0huXPrxb2YdRD/d5uVDcCSKyvVU9bYRQOIQse
	 fxq5A9HbNtKOtqmrb7+GghWBJZMiutYFFlv8jOx78cbKqulLLA+ayhYk6RU9cMqz2Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=e1DQa3++;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDED606A69B;
	Mon,  7 Dec 2026 11:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEDED606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=e1DQa3++
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644669; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=eaMpxjdY6NXmhhvCnBFtmyizdWZA+Z5M0j/sQmJ32Xg=;
	b=e1DQa3++1ryznwrq6R7DOJc6uDPZ08BF6iSpZKUdV6dl6q3sVAn4GNNzbPwmzB2B5AXb41EFOs3CYdoB83JJ4RmpflQGbz6iuJJySIk2mvmC5BrVD0xWby88lb6PpEjSx5CEdODMpw0qFZN536VO5CL8hQRSBCi09U1GvtJwi0U=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R681e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpu87_1796644666;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpu87_1796644666 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:47 +0800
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
Subject: [PATCH v4 15/33] iommu/mtk_v1: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:33 +0800
Message-ID: <20261207115651.989223-16-guanghuifeng@linux.alibaba.com>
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

Implement iova_to_phys_length for MediaTek v1 IOMMU driver, returning the
contiguous length from @iova within the current mapping entry.
Also fix pre-existing bug: add page offset to physical address.

The reported length is measured from @iova to the end of the page
that translates it, clamped to @last_iova, and a failed translation
returns PHYS_ADDR_MAX instead of 0.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/mtk_iommu_v1.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/mtk_iommu_v1.c b/drivers/iommu/mtk_iommu_v1.c
index 66df5bb67a47..9b04d1c6c3fe 100644
--- a/drivers/iommu/mtk_iommu_v1.c
+++ b/drivers/iommu/mtk_iommu_v1.c
@@ -393,7 +393,10 @@ static size_t mtk_iommu_v1_unmap(struct iommu_domain *domain, unsigned long iova
 	return size;
 }
 
-static phys_addr_t mtk_iommu_v1_iova_to_phys(struct iommu_domain *domain, dma_addr_t iova)
+static phys_addr_t
+mtk_iommu_v1_iova_to_phys_length(struct iommu_domain *domain,
+				   dma_addr_t iova, dma_addr_t last_iova,
+				   size_t *mapped_length)
 {
 	struct mtk_iommu_v1_domain *dom = to_mtk_domain(domain);
 	unsigned long flags;
@@ -401,9 +404,25 @@ static phys_addr_t mtk_iommu_v1_iova_to_phys(struct iommu_domain *domain, dma_ad
 
 	spin_lock_irqsave(&dom->pgtlock, flags);
 	pa = *(dom->pgt_va + (iova >> MT2701_IOMMU_PAGE_SHIFT));
+	/*
+	 * A valid descriptor with a physical address of 0 (a raw PTE
+	 * of e.g. 0xa) is legal, check the validity bit on the raw
+	 * PTE before masking the address out of it.
+	 */
+	if (!(pa & F_DESC_VALID)) {
+		spin_unlock_irqrestore(&dom->pgtlock, flags);
+		return PHYS_ADDR_MAX;
+	}
 	pa = pa & (~(MT2701_IOMMU_PAGE_SIZE - 1));
 	spin_unlock_irqrestore(&dom->pgtlock, flags);
 
+	pa |= (iova & (MT2701_IOMMU_PAGE_SIZE - 1));
+	if (mapped_length)
+		*mapped_length = min_t(size_t,
+				MT2701_IOMMU_PAGE_SIZE -
+				(iova & (MT2701_IOMMU_PAGE_SIZE - 1)),
+				last_iova - iova + 1);
+
 	return pa;
 }
 
@@ -590,7 +609,7 @@ static const struct iommu_ops mtk_iommu_v1_ops = {
 		.attach_dev	= mtk_iommu_v1_attach_device,
 		.map_pages	= mtk_iommu_v1_map,
 		.unmap_pages	= mtk_iommu_v1_unmap,
-		.iova_to_phys	= mtk_iommu_v1_iova_to_phys,
+		.iova_to_phys_length = mtk_iommu_v1_iova_to_phys_length,
 		.free		= mtk_iommu_v1_domain_free,
 	}
 };
-- 
2.43.7

