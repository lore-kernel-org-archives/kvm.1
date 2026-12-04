Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396984;
	b=TAKrSlZoREzozYZG0AjBFdDaPC0MuboLq3AFVKcDXSX2gcA9+Kzl7C8Xztixf9nfdYeW
	 K0Fbu45Y0/wZibfMPraSkOaPYZujqF83tXCfzwh+zYzHf05HKeXudt7wmtM2/Sfd2oohu
	 /7YVQheM3GESV0O0R37chKmJECGMWpuuHXLxMLZJCmrF4NW/L0eu96w7PNmYb6JKH9AKD
	 ZRWkT/1Z1YAJYOjFxqRFDpbpdKECMP0hn8baYyd6LESLmvQd4uP8e4Fq9cf+YgCnlhr5c
	 Y4RC4bipmToEq6WHp8U6B+MKz/Zb8mCfQPGNu2MRpxkU9jD7euDQedL21iFm16mIhWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396984;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=+syjX3H72b9NH7g71aqpnYmBFF7iuGfNi3nnwW6DLSY=;
	b=mEVWabTHS6MNssH5nNzf4d7fOUkrWqjxtxjCetn7OFVFIp7lJgTHfJxPOPmz5ZMYbfKG
	 wNeeCDOTT1wsTxfno1fH5eFErOlxzLR8iBBJCtW7MYV4CDnoRpuLvs2QkrrcN9kh1j0XF
	 PgcX4MiiBN3e3t2FCuqbabDTaLlwh8LUZ/V8awA8LFh41NWzOpJOxyynZeEEDhSaUVWKu
	 /SlvghGEBlZjH7NdLGbsANY7lBDxcwBIDeJsmXeycPEUJzwPAMT7f99XI6bickwsVt9kD
	 nTtQatYVgR14Vx0xvFmCnYD6bsPEbkAajGzs4pdnokqTvsi8EQgIyjOTmDPR+wwN3rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=afkzJqex;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265EF606A32C
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 15:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 265EF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=afkzJqex
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=+s
	yjX3H72b9NH7g71aqpnYmBFF7iuGfNi3nnwW6DLSY=; b=afkzJqexmYxgoQUqgY
	VX92PevzJJfTQG9T9wO7/fUcC0ZMRXNuk1qh1SW4868JZXK9LikQlWajYi8Y2MHP
	jAMmAFRlaOeNFrkytZyWoN5PrO7/4krC0SYyoiFdU+GuIt68etveSKFv2+9hB63/
	O9fO9AqW+i+98OYEGsopD1QxU=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBnxHia1xJr1SZzIw--.30418S2;
	Fri, 04 Dec 2026 23:09:16 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: tpearson@raptorengineering.com,
	alex@shazbot.org
Cc: kvm@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] vfio/spapr: Remove the redundant TCE page containment check
Date: Fri,  4 Dec 2026 23:09:13 +0800
Message-Id: <20261204150913.1928978-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PCgvCgBnxHia1xJr1SZzIw--.30418S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Gry8CFWkGF1UCFyrCryUJrb_yoW8Jryrpr
	W3CrWxuw1xJw1SkF12yF4qva98X3ZY9FyUW347WwsY9F4UAayIkF4YyFWjy34rGrWrA3W7
	JFWYyr1DuFWktr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ziDPE3UUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7hx8HGsS15xwQAAA3Q

tce_iommu_build() uses a default DMA window with 4 KB TCE pages. A
successfully pinned system page is at least 4 KB, so the containment
check always succeeds for system memory. The device memory case requires
a region registered through mm_iommu_newdev(), which has no in-tree
callers since the removal of the NVLink2 driver.

Remove the redundant check from tce_iommu_build(). The v2 mapping path
still needs the check because it supports larger TCE pages.

Found by self-developed static analysis tool and compile-test passed.

Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/vfio/vfio_iommu_spapr_tce.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/vfio/vfio_iommu_spapr_tce.c b/drivers/vfio/vfio_iommu_spapr_tce.c
index 1c0eec228cc6..ea1509d93005 100644
--- a/drivers/vfio/vfio_iommu_spapr_tce.c
+++ b/drivers/vfio/vfio_iommu_spapr_tce.c
@@ -512,12 +512,6 @@ static long tce_iommu_build(struct tce_container *container,
 		if (ret)
 			break;
 
-		if (!tce_page_is_contained(container->mm, hpa,
-				tbl->it_page_shift)) {
-			ret = -EPERM;
-			break;
-		}
-
 		hpa |= offset;
 		dirtmp = direction;
 		ret = iommu_tce_xchg_no_kill(container->mm, tbl, entry + i,
-- 
2.25.1

