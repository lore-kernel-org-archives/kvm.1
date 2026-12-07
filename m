Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644690;
	b=OmJVFLdeJRUj8d+Y/wb31lXV6Wt9pcQLVngfD2hL3Q+5JRHtbwWoYY/nOQkhcvjw+4tS
	 qYC92rbXGwZNNzVVXYajc6+RSf3PH/+CvL7arYz56mKq5+jgFTV5YQgsXlaHbImayL+da
	 rz5kBCcY4NwfqHi73BBW5f2RF56ecsPuvvMXZm909FgTdk+lKhvP47sT2o6Qe+nuVTdJu
	 iGNwuwRvBd2zrFg/pqQcweNCbNn7tALTYqim5tnsEknw5buPE5S4DX2GaLkC2RuQz9i51
	 0NCcBml59CGqk22YdUudgEgOqJVF8Pb6M1tBYzDIp6TJG1TK36Y3doG0EcPo1e/dkHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644690;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8ftz9AzdNJx5aX7YCS4swwlDDBEwKvdpAE/nCu2k+zA=;
	b=uKNpCU5CjNOwsbYDT0y2OSDC5LR1jqpoF92zyb775G2xzslFuuuyOf1b+OeOVhpYFxeO
	 vnj9ZtZ5ldkQaJWAd+9qLkbpopvCEb8FIf/1uNka8vrnUKsmFoyNp6opKOUvGzSTu+Xj0
	 1KqK1rPSVacgpS2Ps0LyIxmrqsQTAgkriu6lYd7NnCWqZ61m+mW6UNidIKZaeeznuwV4N
	 GmVqKY5+VGTCiwfZyJWw3o5kea5uVfHvzEWkAC7ylhZRyAt6zIt0+wSE5vTsUXIF6+9Tb
	 nA1y0dIRhhsmgkt49P8OFPkd0lCL17CrfBe2lWVG16RrcvtWmrhaN67EAwKzr5lnQBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=dh8t9WPf;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D17606E451;
	Mon,  7 Dec 2026 11:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61D17606E451
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=dh8t9WPf
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644686; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=8ftz9AzdNJx5aX7YCS4swwlDDBEwKvdpAE/nCu2k+zA=;
	b=dh8t9WPfxV7ZycJp4q1cGhyIlcso9FuCaYM1Yf/Fyjebl8BzeW8T4SwHefxRZtnPmi+OFodWVkQuzgjzr2jP9yYCwEIknwjy2d1PwS4rUAPwU4hMrccojHEjeD1yly39fcbWZyDTb8sTv0fWdvdpPasITlZ+WCwi1UeDzxA/4iA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpuNT_1796644682;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpuNT_1796644682 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:58:03 +0800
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
Subject: [PATCH v4 31/33] iommu/io-pgtable-arm-v7s: remove deprecated iova_to_phys wrapper
Date: Mon,  7 Dec 2026 19:56:49 +0800
Message-ID: <20261207115651.989223-32-guanghuifeng@linux.alibaba.com>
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

Remove the iova_to_phys wrapper function and .iova_to_phys assignment
from ARM v7s io-pgtable, as all callers now use iova_to_phys_length.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/io-pgtable-arm-v7s.c | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/drivers/iommu/io-pgtable-arm-v7s.c b/drivers/iommu/io-pgtable-arm-v7s.c
index 00f3c8f957ad..6cd31997ac58 100644
--- a/drivers/iommu/io-pgtable-arm-v7s.c
+++ b/drivers/iommu/io-pgtable-arm-v7s.c
@@ -679,14 +679,6 @@ static phys_addr_t arm_v7s_iova_to_phys_length(struct io_pgtable_ops *ops,
 	return iopte_to_paddr(pte, lvl, &data->iop.cfg) | (iova & ~mask);
 }
 
-static phys_addr_t arm_v7s_iova_to_phys(struct io_pgtable_ops *ops,
-					unsigned long iova)
-{
-	phys_addr_t phys = arm_v7s_iova_to_phys_length(ops, iova, iova, NULL);
-
-	return (phys == PHYS_ADDR_MAX) ? 0 : phys;
-}
-
 static struct io_pgtable *arm_v7s_alloc_pgtable(struct io_pgtable_cfg *cfg,
 						void *cookie)
 {
@@ -736,8 +728,7 @@ static struct io_pgtable *arm_v7s_alloc_pgtable(struct io_pgtable_cfg *cfg,
 	data->iop.ops = (struct io_pgtable_ops) {
 		.map_pages	= arm_v7s_map_pages,
 		.unmap_pages	= arm_v7s_unmap_pages,
-		.iova_to_phys	= arm_v7s_iova_to_phys,
-		.iova_to_phys_length = arm_v7s_iova_to_phys_length,
+		.iova_to_phys_length	= arm_v7s_iova_to_phys_length,
 	};
 
 	/* We have to do this early for __arm_v7s_alloc_table to work... */
-- 
2.43.7

