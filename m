Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644668;
	b=lzsHFSeaamPhA2jCgWT0MnskiHSmcTGpzbCbmGAlcoSCiFoPQdhneuEd00jLicty7uFc
	 i1MaKOpj8IAA1khqrCgHmWOrjh+gvPGcxQvY25IRnEPu+7ODGpq/hLcKcpQnaFC9JzSRJ
	 bzgbrT4WjPJRjVfb0ayYQ+3rTqyVa8MO99RIfNjX4a0nbSF65m9ESsJuXdU0IwyGZYCQ9
	 xIUBy9JbvxPMZ+vicDSqu5ZtSvdEbHUQcxcdcq4PlTDiGLBgn6tC/yw+2ZBWVgSOxzl3p
	 zKA3Sh71Wxe/xeTZ2wLUGxqSDAc2/Qu2vyY1znExAsE/TOVqSJwAkgqgw+x66rbmt0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644668;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bTPR6YzUx/2mAq93WAWre7FPWpKYeLublWXit1+X/uA=;
	b=1P1uplcM1ZOG/q91rvLGBKQaIwf+6q6+2DOdGwu3jzXh7qCZNgLrI/tqGbOw85PLuDZy
	 3Gf5M7rm/0HfFVzWOjSjzpdn2jMOdzWhFOS6/blGS3/PcGkGcTMFzBMz81fDaH7i2vG+7
	 iJ9aYK8JDt4JzK8gjh4CWkN8x0ld4um62uXbh90Hq3UbQH6wW1S5OVQxL3eLvKb+l36eu
	 tW2J7sxmjBgIMT78eyOswNAlY9X6dJ7eiItn7BS/X+3OhEFL0ho+VFt6QPWSQ8F1xqdVi
	 PghS+eINriRghC/jTxehsUUyb9zdEbk7JGDKMZgvoJsGSpRgYdf3U2wU4v/d2R2Jb5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cPrGAXYL;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE6860A2603;
	Mon,  7 Dec 2026 11:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE6860A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cPrGAXYL
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644665; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=bTPR6YzUx/2mAq93WAWre7FPWpKYeLublWXit1+X/uA=;
	b=cPrGAXYLXPVH+FrRWlR2c9c67iTYu6muUqIagWDfeJZlp3YZ0xhFGwMUEbUDpx9RS+DBibGSjYKzQZ82/bTDiXmTsH7043v4hLsAIeySCx3ZTyVeIiDTsYkJ90b6W6J3OEudrmoj+uGz1kOruqCa+oLVyufijJlxPGxQgOTz/OA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R331e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpu1e_1796644660;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpu1e_1796644660 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:41 +0800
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
Subject: [PATCH v4 09/33] iommu/apple-dart: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:27 +0800
Message-ID: <20261207115651.989223-10-guanghuifeng@linux.alibaba.com>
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

Migrate Apple DART to implement iova_to_phys_length, passing through
mapped_length from io-pgtable.

Adapt to the new callback signature that takes the range end
@last_iova: the length reported by the io-pgtable layer is measured
from @iova to the end of the entry, clamped to @last_iova, and a
failed translation now returns PHYS_ADDR_MAX instead of 0. Both
@iova and @last_iova are masked to the DART iova space, matching the
existing translation behavior.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/apple-dart.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/apple-dart.c b/drivers/iommu/apple-dart.c
index d8302128b465..3d1639e930d2 100644
--- a/drivers/iommu/apple-dart.c
+++ b/drivers/iommu/apple-dart.c
@@ -537,16 +537,30 @@ static int apple_dart_iotlb_sync_map(struct iommu_domain *domain,
 	return 0;
 }
 
-static phys_addr_t apple_dart_iova_to_phys(struct iommu_domain *domain,
-					   dma_addr_t iova)
+static phys_addr_t apple_dart_iova_to_phys_length(struct iommu_domain *domain,
+						   dma_addr_t iova,
+						   dma_addr_t last_iova,
+						   size_t *mapped_length)
 {
 	struct apple_dart_domain *dart_domain = to_dart_domain(domain);
 	struct io_pgtable_ops *ops = dart_domain->pgtbl_ops;
+	dma_addr_t masked_iova, masked_last;
 
 	if (!ops)
-		return 0;
+		return PHYS_ADDR_MAX;
 
-	return ops->iova_to_phys(ops, iova & dart_domain->mask);
+	masked_iova = iova & dart_domain->mask;
+	masked_last = last_iova & dart_domain->mask;
+
+	/*
+	 * Masking may fold the range if @iova and @last_iova fall in different
+	 * apertures; refuse to translate rather than report a bogus length.
+	 */
+	if (masked_last < masked_iova)
+		return PHYS_ADDR_MAX;
+
+	return ops->iova_to_phys_length(ops, masked_iova, masked_last,
+					mapped_length);
 }
 
 static int apple_dart_map_pages(struct iommu_domain *domain, unsigned long iova,
@@ -1074,7 +1088,7 @@ static const struct iommu_ops apple_dart_iommu_ops = {
 		.flush_iotlb_all = apple_dart_flush_iotlb_all,
 		.iotlb_sync	= apple_dart_iotlb_sync,
 		.iotlb_sync_map	= apple_dart_iotlb_sync_map,
-		.iova_to_phys	= apple_dart_iova_to_phys,
+		.iova_to_phys_length = apple_dart_iova_to_phys_length,
 		.free		= apple_dart_domain_free,
 	}
 };
-- 
2.43.7

