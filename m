Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644668;
	b=OiccL8llPjNAa7hfqvOd0ccRc5SpLuII2QMoWCIgnbr2pXubBMNnQBe3VeIkHylQUuiW
	 R/TAW+FKEPDbKU5qC+zXDlh/JTVmY6MvkceowR1DXN/ZFb9ay6yIU9EveWbbq4d3zXB00
	 +oXxmO8C6CxBRsDWe/WIX7PyxZXMTm6RrLfH5709y690xDH92Ljjv/pEi58oTKrLBUQZB
	 Jqu/MddjiP7gvwFDlKwsGlM11crhAp5qATsirrTT0iv6LZ+d8rkFPNcJLg7w4uoNFji08
	 8TU/gH9e3L3AixcwH8yqYUy+siGAKiDUtzPer0KhbUnmj5Fzig0saxJCBIKZQaEayzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644668;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nXAXW2x0iKu+wlZIoY2eLa12ikXhvmuYcBIVClb/iUc=;
	b=BKGcKxfG6mVjFwMZdp4DPrz59dfoCroR72LndphmjKjbt8EidIoGTZjzqIBqCdFSSYNX
	 gw7PWwgNLhmzeBIbBnTy7tePyXbUtmQVYNogoQeH663d/YueqJyr2rZ/YynQwq5FmNtFD
	 qGYYbzc8xNm8ObUVj8hCVQVEsLwsmdb5u/XW1TAxbdcmorHINPGyi2quvOBiDsOeeEDPA
	 IDlg5XdkTlbYtle3WLZnI+PrSuS7qkCa3T5lotqDZTVIEhwXe2Mr2jRVkz5Uln+GR1wPS
	 dBi+rx8XJGBL+2u2EHqOKLFG7M2AQjEuhs1d4dj3AK+vFNF6grQL5Q58n9mXG/w4UaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=EVPCy6m1;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE21C60A2607;
	Mon,  7 Dec 2026 11:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE21C60A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=EVPCy6m1
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644665; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=nXAXW2x0iKu+wlZIoY2eLa12ikXhvmuYcBIVClb/iUc=;
	b=EVPCy6m1qFSBnZrySNuqRRGjM+IS/Cq2qFgA4i6wvclc+xYhPPOKKjTuLT4FipXD70Lwq/YqIF0fTrcODbvDGKCGyaIcj8fgT0h2b54h8Bh6j7T4DXqVVApADXdrX8tfY8u0sbZSmRANN02Ihd9hO84DYNpe2qbXl+Oyw5zo3O8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R661e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpu2s_1796644662;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpu2s_1796644662 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:43 +0800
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
Subject: [PATCH v4 11/33] iommu/mtk_iommu: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:29 +0800
Message-ID: <20261207115651.989223-12-guanghuifeng@linux.alibaba.com>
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

Migrate MediaTek IOMMU to implement iova_to_phys_length, passing
through mapped_length from io-pgtable.

Adapt to the new callback signature that takes the range end
@last_iova: the length reported by the io-pgtable layer is measured
from @iova to the end of the entry, clamped to @last_iova, and a
failed translation now returns PHYS_ADDR_MAX instead of 0. The
4GB-mode remap fixup is skipped for failed translations, the
PHYS_ADDR_MAX failure marker must not pass through the remap base
check.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/mtk_iommu.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/mtk_iommu.c b/drivers/iommu/mtk_iommu.c
index e3d471701c2f..6f5a71bd18eb 100644
--- a/drivers/iommu/mtk_iommu.c
+++ b/drivers/iommu/mtk_iommu.c
@@ -858,17 +858,33 @@ static int mtk_iommu_sync_map(struct iommu_domain *domain, unsigned long iova,
 	return 0;
 }
 
-static phys_addr_t mtk_iommu_iova_to_phys(struct iommu_domain *domain,
-					  dma_addr_t iova)
+static phys_addr_t mtk_iommu_iova_to_phys_length(struct iommu_domain *domain,
+					  dma_addr_t iova,
+					  dma_addr_t last_iova,
+					  size_t *mapped_length)
 {
 	struct mtk_iommu_domain *dom = to_mtk_domain(domain);
 	phys_addr_t pa;
 
-	pa = dom->iop->iova_to_phys(dom->iop, iova);
+	pa = dom->iop->iova_to_phys_length(dom->iop, iova, last_iova,
+					    mapped_length);
+	if (pa == PHYS_ADDR_MAX)
+		return PHYS_ADDR_MAX;
+
 	if (IS_ENABLED(CONFIG_PHYS_ADDR_T_64BIT) &&
 	    dom->bank->parent_data->enable_4GB &&
-	    pa >= MTK_IOMMU_4GB_MODE_REMAP_BASE)
+	    pa >= MTK_IOMMU_4GB_MODE_REMAP_BASE) {
+		/*
+		 * The 4GB-mode remap clears bit 32, which acts as a uniform
+		 * shift only while the whole reported run stays inside the
+		 * bit-32 window [BIT(32), BIT(33)). Clamp @mapped_length so it
+		 * never claims contiguity past BIT(33), where the shift would
+		 * no longer map the tail of the run correctly.
+		 */
+		if (mapped_length && pa + *mapped_length > BIT_ULL(33))
+			*mapped_length = BIT_ULL(33) - pa;
 		pa &= ~BIT_ULL(32);
+	}
 
 	return pa;
 }
@@ -1070,7 +1086,7 @@ static const struct iommu_ops mtk_iommu_ops = {
 		.flush_iotlb_all = mtk_iommu_flush_iotlb_all,
 		.iotlb_sync	= mtk_iommu_iotlb_sync,
 		.iotlb_sync_map	= mtk_iommu_sync_map,
-		.iova_to_phys	= mtk_iommu_iova_to_phys,
+		.iova_to_phys_length = mtk_iommu_iova_to_phys_length,
 		.free		= mtk_iommu_domain_free,
 	}
 };
-- 
2.43.7

