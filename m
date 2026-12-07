Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644676;
	b=rnzDNBznssqcjc2zKPo9A58FmogNTw9D4BSVRlAzY4oOGjkgTiGg5g1OXjjjhISAimVQ
	 MYispyILrEge6pBDAiLUWf6C2uwxEZaaUycEYLgDPGDSDOBQnIL/twh2bmpquyk0/oihT
	 virumEH/aXrSUjfWqpAeqE1+J+B8BKk5cVO22UHLFsEew5g7e/LV7BjoBsN/pEmz9C7nm
	 ee+0zHJQHHbixxE+oVNRuPsp6t7DfVT8fgaU59ZEzwdR0qS5zIYVe9QlCMNVXlEsg9Q5k
	 NiD4ahrLs7iw6jISSM7Tp3iCmz7lTiCkLua3RUUtXOPhC55xnNOKUZyzNPD2fr2wePw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644676;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j3kV94zE7pCRX/607PYfv4CiTDbzljq/CBdum9w3sGc=;
	b=Wa/3tlt8XDj8DVF/oVCuoJeVHR4MlY6HhPKgRMm5dgZqV37F4PCsjl+KFyRQYxzeNbHB
	 U8UitHv+SOWX9TFz6NIb/PtKcE92FaBrxSCyh52+Ko5I57DnfZVKyNVsQ2aSM9RZvjZLV
	 DmM6WteYkJTsIqRJUHH4PEA4+FYUR8lgaUBTFm2CuodLIiVWjdGTHQoiI5f98S8lbBOXO
	 eobzh55+l5+DmaxO26qclmgFUWMNQJZz+Hutl8i8OMb9K+8gMUTjXWjWVnsOYXjJTgJRb
	 gjpAmMnHi07Q4IlSyDV0xSNkmlPpuie/uqbN7092YbFNKb1VvQPARpTezP6k2euUFoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qUczwV5x;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E7260A5BE5;
	Mon,  7 Dec 2026 11:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E7260A5BE5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qUczwV5x
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644672; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=j3kV94zE7pCRX/607PYfv4CiTDbzljq/CBdum9w3sGc=;
	b=qUczwV5xEiMOGAAJ8YYGOb7J41jgodiQky64pVRbwU7pl0NAvM1NStNdH9H36Y+jkmPm7z70kcYxo00aNCRgLnu7CBOgrd2sesniH4oZ5HmRq090SMzTYxIrmoHX5T/3KqkJ5sZyICAeXx9RdDRPTe+4uLrm1laAmU/gXVQ0zYU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpu9Z_1796644667;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpu9Z_1796644667 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:48 +0800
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
Subject: [PATCH v4 16/33] iommu/omap: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:34 +0800
Message-ID: <20261207115651.989223-17-guanghuifeng@linux.alibaba.com>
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

Implement iova_to_phys_length for OMAP IOMMU driver, returning the
contiguous length from @iova within the current mapping entry.

The reported length is measured from @da to the end of the entry
that translates it, clamped to @last_iova, and a failed translation
returns PHYS_ADDR_MAX instead of 0.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/omap-iommu.c | 44 ++++++++++++++++++++++++++------------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/drivers/iommu/omap-iommu.c b/drivers/iommu/omap-iommu.c
index 8231d7d6bb6a..28b938486860 100644
--- a/drivers/iommu/omap-iommu.c
+++ b/drivers/iommu/omap-iommu.c
@@ -1592,15 +1592,18 @@ static void omap_iommu_domain_free(struct iommu_domain *domain)
 	kfree(omap_domain);
 }
 
-static phys_addr_t omap_iommu_iova_to_phys(struct iommu_domain *domain,
-					   dma_addr_t da)
+static phys_addr_t omap_iommu_iova_to_phys_length(struct iommu_domain *domain,
+						  dma_addr_t da,
+						  dma_addr_t last_iova,
+						  size_t *mapped_length)
 {
 	struct omap_iommu_domain *omap_domain = to_omap_domain(domain);
 	struct omap_iommu_device *iommu = omap_domain->iommus;
 	struct omap_iommu *oiommu = iommu->iommu_dev;
 	struct device *dev = oiommu->dev;
 	u32 *pgd, *pte;
-	phys_addr_t ret = 0;
+	size_t entry_size = 0;
+	phys_addr_t ret = PHYS_ADDR_MAX;
 
 	/*
 	 * all the iommus within the domain will have identical programming,
@@ -1609,23 +1612,36 @@ static phys_addr_t omap_iommu_iova_to_phys(struct iommu_domain *domain,
 	iopgtable_lookup_entry(oiommu, da, &pgd, &pte);
 
 	if (pte) {
-		if (iopte_is_small(*pte))
+		if (iopte_is_small(*pte)) {
 			ret = omap_iommu_translate(*pte, da, IOPTE_MASK);
-		else if (iopte_is_large(*pte))
+			entry_size = IOPTE_SIZE;
+		} else if (iopte_is_large(*pte)) {
 			ret = omap_iommu_translate(*pte, da, IOLARGE_MASK);
-		else
-			dev_err(dev, "bogus pte 0x%x, da 0x%llx", *pte,
-				(unsigned long long)da);
+			entry_size = IOLARGE_SIZE;
+		} else
+			dev_err_ratelimited(dev, "bogus pte 0x%x, da 0x%llx",
+					    *pte, (unsigned long long)da);
 	} else {
-		if (iopgd_is_section(*pgd))
+		if (iopgd_is_section(*pgd)) {
 			ret = omap_iommu_translate(*pgd, da, IOSECTION_MASK);
-		else if (iopgd_is_super(*pgd))
+			entry_size = IOSECTION_SIZE;
+		} else if (iopgd_is_super(*pgd)) {
 			ret = omap_iommu_translate(*pgd, da, IOSUPER_MASK);
-		else
-			dev_err(dev, "bogus pgd 0x%x, da 0x%llx", *pgd,
-				(unsigned long long)da);
+			entry_size = IOSUPER_SIZE;
+		} else
+			dev_err_ratelimited(dev, "bogus pgd 0x%x, da 0x%llx",
+					    *pgd, (unsigned long long)da);
 	}
 
+	/*
+	 * The reported length is measured from @da to the end of the entry
+	 * that translates it, clamped to @last_iova.
+	 */
+	if (mapped_length && entry_size)
+		*mapped_length = min_t(size_t,
+				       entry_size - (da & (entry_size - 1)),
+				       last_iova - da + 1);
+
 	return ret;
 }
 
@@ -1723,7 +1739,7 @@ static const struct iommu_ops omap_iommu_ops = {
 		.attach_dev	= omap_iommu_attach_dev,
 		.map_pages	= omap_iommu_map,
 		.unmap_pages	= omap_iommu_unmap,
-		.iova_to_phys	= omap_iommu_iova_to_phys,
+		.iova_to_phys_length	= omap_iommu_iova_to_phys_length,
 		.free		= omap_iommu_domain_free,
 	}
 };
-- 
2.43.7

