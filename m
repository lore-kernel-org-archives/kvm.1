Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644676;
	b=o5eU1aZEadInOdPAfPlclcc8b0IYvhQElY07r65bYtVQ/tXKV3atrm0udEXD7/waLYQR
	 TDDMmxMd0DAcedcuaogxyKl1JSY9zPEucfts7d13v8bN9J5JMqX6L24kzRlwzcM1TcFW/
	 AGc5P80K15GZvZBPthBJUGzoLEfSKpFAqwXjpRB2FsnRxb92fwe0DmZSmv4Um3nL4cdX0
	 XBEX6MCq9jWy4kcASCbBwl4ci9guUnQX9ZkpQ0udolVwmP3/Yi9T5WkYmu5eLdV/qbQHm
	 GOEofUvXdXxXIVZLNV9Y/XhxlEqR+H3ndXvU89l7kThBjAvQSdII7we/0OU7H4mphoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644676;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=09fkPmBNXfkr4+WjijLSDx0dTZMftbOgDkcLXoiTPSw=;
	b=Is9fqkZRHRAzjH0TMd8GmwlvAafHQRGFWCsrfv6WE/d2Ku3KISZ1Mz4tb2c7vQ1GPyQr
	 SSuglHbGxm/DiQjEdqWcI+TPrn9ErzixV41XEwa0WRWO9hlC6KFiAf9dEuwf14DIyBZaw
	 ta0v6ENzZe7MxG6kdAgP99FGNu401I7wnyCHNKB+c2kaegvLQBlvDPbnM4OxKgu3LC5FP
	 A9g5IWklvyvfR5DHwiNqpizn4ElOE1+EWJKnmBTyKBxKMo6asF4q3eR4aFu6+DGvAsE45
	 CcmEeiuOizTWw4gHcWfiWgX5dIDQb1N5vk1LsAo3xyCbPVqyDWuqMbZY9lLr3QAR5Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RAoHentk;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C59160A5BD1;
	Mon,  7 Dec 2026 11:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C59160A5BD1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RAoHentk
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644671; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=09fkPmBNXfkr4+WjijLSDx0dTZMftbOgDkcLXoiTPSw=;
	b=RAoHentkz1UCa58hQx+v0WtHrhMYYRzbDmpjIMf8e4nHymdi6a5/0ClJ2f8BT+oqqp0DHf3qSo0i7Pnrp73gEWUMGKYW4FLnEM46LXIWpGUFOcBXBshL6Kvm8nm+OStxtrdB+UsW86NsD8A8OeCYhRg+QSKpyfRWKFwE+B7kCFs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpuAG_1796644668;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpuAG_1796644668 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:49 +0800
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
Subject: [PATCH v4 17/33] iommu/rockchip: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:35 +0800
Message-ID: <20261207115651.989223-18-guanghuifeng@linux.alibaba.com>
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

Implement iova_to_phys_length for Rockchip IOMMU driver, returning the
contiguous length from @iova within the current mapping entry.

The reported length is measured from @iova to the end of the page,
clamped to @last_iova, and a failed translation returns
PHYS_ADDR_MAX instead of 0.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/rockchip-iommu.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b142a..8ec74350c23f 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -659,12 +659,14 @@ static irqreturn_t rk_iommu_irq(int irq, void *dev_id)
 	return ret;
 }
 
-static phys_addr_t rk_iommu_iova_to_phys(struct iommu_domain *domain,
-					 dma_addr_t iova)
+static phys_addr_t rk_iommu_iova_to_phys_length(struct iommu_domain *domain,
+						 dma_addr_t iova,
+						 dma_addr_t last_iova,
+						 size_t *mapped_length)
 {
 	struct rk_iommu_domain *rk_domain = to_rk_domain(domain);
 	unsigned long flags;
-	phys_addr_t pt_phys, phys = 0;
+	phys_addr_t pt_phys, phys = PHYS_ADDR_MAX;
 	u32 dte, pte;
 	u32 *page_table;
 
@@ -681,6 +683,15 @@ static phys_addr_t rk_iommu_iova_to_phys(struct iommu_domain *domain,
 		goto out;
 
 	phys = rk_domain->rk_ops->pt_address(pte) + rk_iova_page_offset(iova);
+
+	/*
+	 * The reported length is measured from @iova to the end of the
+	 * page, clamped to @last_iova.
+	 */
+	if (mapped_length)
+		*mapped_length = min_t(size_t,
+				       SPAGE_SIZE - rk_iova_page_offset(iova),
+				       last_iova - iova + 1);
 out:
 	spin_unlock_irqrestore(&rk_domain->dt_lock, flags);
 
@@ -1209,7 +1220,7 @@ static const struct iommu_ops rk_iommu_ops = {
 		.attach_dev	= rk_iommu_attach_device,
 		.map_pages	= rk_iommu_map,
 		.unmap_pages	= rk_iommu_unmap,
-		.iova_to_phys	= rk_iommu_iova_to_phys,
+		.iova_to_phys_length	= rk_iommu_iova_to_phys_length,
 		.free		= rk_iommu_domain_free,
 	}
 };
-- 
2.43.7

