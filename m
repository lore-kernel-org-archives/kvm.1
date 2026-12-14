Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211024;
	b=5mVSc1lQ8LKOBSvs4gSdYYjU7xmI8lFolyDrPnLXPkWGwF2VA5/5rXp5cjqZszuKW+Ef
	 reOX1q0BmwN5oKKDgB06OdLd67ba0/Fx2OpK8kSyIFQFiEUOT7Fv4WxkAkx5aYUghjNIL
	 Z8j0/UJDoCiV+O8WGnZ+uZaLN2g4AgZKxeSBCIcIi0X4jistQBcsJiTRdCG4JRpkBTOXl
	 UDPcLg9TSVmPr+/XoqFefWRlvACuAp1HnDJGpSOa9g8IIwSpH6QFO6mQ33lbkk12mENBZ
	 DmUqsbwV4kquobTvq8y5VcaMIkiFQFp2WV1fTJR5qV9w1+CO+E4kg2Izk+RUQGfQ+1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=bsfMa6j1YNC0hYZxfenShsvGmMRar18rRtcgrnVErMs=;
	b=tP/tQ2bXwb2VeYM5f5gtevz2t853wuSSOXWlyFz5ALu0I/zpy397xZHf7HjkcyTZ3MMn
	 xYrNZqsMKtHegSGaG8MJyPhhd8nA4vmr8JW2biywi/CzpJYiRkjdNSLJe5h8s9JMVZk/H
	 NPHDVq2rBdWal2PW8GJP1BkvYSKe0JHx8xrEUnKNLlKKjKEjoblEQR9Vu2eQcVxzqMxue
	 kZ0fNTr/k6gDMgf1krGkbWlTvj8WRHmQY2P7mNsINftHqajL0n5lIo9RzFYGRLNxfT7uV
	 c3Y5Q0j6BRxQLEmu3LMBjwyHsSgNgNTLawol2MUysQ/wLlh1tcrmKBc4QF7saOm4wmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RLfX9jzg;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2102B60A6F70
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2102B60A6F70
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RLfX9jzg
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71ade585746so3696492eaf.0
        for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 17:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211023; x=1797815823; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bsfMa6j1YNC0hYZxfenShsvGmMRar18rRtcgrnVErMs=;
        b=RLfX9jzgRc5FoQz0GlsJ2tE1gSituvLcc5vRVE0VgTbdLW7rUq4vh8NYIBs5+muGGQ
         bLNloA87Lb0jCijYoyMgdOWLvVNIgM3n4XDg+c/mWhhf/UAfZlqSQQDFEW3W3qW01DjG
         h6Rugmf3tQlknsydMPI+9npB5Daq6ZJ+VJp1XCG5DyLZbjrFTTNj5o+HlfuZ33O0J/GE
         j8Oaj9mteNjmW0OMO9iWDVZGIiR0ZhxZQdY3XreGe3OK5fytRZEB0moESDwgTg6ZL3D6
         DSPMXbKtiU1Z5WvTsFsfpgxDp8zWO7DgMx/N5a0VMN+5ZVbxHVvuAx3F1WrkZD9RWaVz
         kwkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211023; x=1797815823;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bsfMa6j1YNC0hYZxfenShsvGmMRar18rRtcgrnVErMs=;
        b=DWezU5Gua8+rXdzWGek/88ClnzL7Bw0l2lZS9TwlJMtgKqH0z5dK+R3midWz2gfDRD
         MeBoB/iGG7B4cNsHZ2XGQqZaYdcxQiMpZPRW1wrfWfySNgoMY1U5ao4DYt0Brw5j6bS4
         HjN5ol0emd5miMi0eacxVbbuRXurtruJau8yoM3dJUBQHKuchr8zO5gyECV202euAoo7
         SaPaCH7GAyjQkFfgmB702TOOstaUYEyTVS2oKNbbC8vfGYP5bxR6UP0LoIH7qTvyFbxA
         4TPpLkWiJxx0dRi3L8RJ6kC1kJ7eGADhq4uR7lN31JTkyy4+qdjYjEmzlb1v4+p1pDh7
         mxyg==
X-Forwarded-Encrypted: i=1; AL+hErH40teFAGHUSqluVQH03BMyG2nglO9rbLF2ZC51Mumow2C7U8iu9wrcxgdz+AB6MhjQ0qA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xujQ79aunL825mBaB3MGv9adXUKWhIdZAFqfWzhwlIYPRl05u
	CCv5irbdP9uaHkt2Fbs0QFwr/25e5A2SVaKlSrP85RhV1vXtUrVOCOyUQ70V7WkHRYV7B0coXAI
	77bKUEamK+3yXDA==
X-Received: from iocny17-n2.prod.google.com ([2002:a05:6602:c751:20b0:9ea:2162:c663])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1629:b0:6c0:7620:fccf with SMTP id 006d021491bc7-71c623d22c8mr5272386eaf.57.1797211022981;
 Sun, 13 Dec 2026 17:17:02 -0800 (PST)
Date: Mon, 14 Dec 2026 01:16:40 +0000
In-Reply-To: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214011648.1324877-11-skhawaja@google.com>
Subject: [PATCH v9 10/18] iommu/vt-d: Combine disable_dmar_iommu() and free_dmar_iommu()
From: Samiullah Khawaja <skhawaja@google.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>
Cc: Samiullah Khawaja <skhawaja@google.com>, Robin Murphy <robin.murphy@arm.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Pranjal Shrivastava <praan@google.com>, Vipin Sharma <vipinsh@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Content-Type: text/plain; charset="UTF-8"

Every caller of disable_dmar_iommu() immediately follows it with a call
to free_dmar_iommu(). Combine the two helpers into release_dmar_iommu()
and simplify the teardown and error paths in init_dmars(),
intel_iommu_add(), and dmar_iommu_hotplug().

Also drop the early return when
WARN_ON(!ida_is_empty(&iommu->domain_ida)) triggers so translation is
still disabled before freeing the IOMMU resources.

Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/iommu.c | 30 ++++++++++--------------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index b880eea48eff..d7bbf21059a1 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -985,21 +985,17 @@ static void iommu_disable_translation(struct intel_iommu *iommu)
 	raw_spin_unlock_irqrestore(&iommu->register_lock, flag);
 }
 
-static void disable_dmar_iommu(struct intel_iommu *iommu)
+static void release_dmar_iommu(struct intel_iommu *iommu)
 {
 	/*
 	 * All iommu domains must have been detached from the devices,
 	 * hence there should be no domain IDs in use.
 	 */
-	if (WARN_ON(!ida_is_empty(&iommu->domain_ida)))
-		return;
+	WARN_ON(!ida_is_empty(&iommu->domain_ida));
 
 	if (iommu->gcmd & DMA_GCMD_TE)
 		iommu_disable_translation(iommu);
-}
 
-static void free_dmar_iommu(struct intel_iommu *iommu)
-{
 	if (iommu->copied_tables) {
 		bitmap_free(iommu->copied_tables);
 		iommu->copied_tables = NULL;
@@ -1867,10 +1863,8 @@ static int __init init_dmars(void)
 	return 0;
 
 free_iommu:
-	for_each_active_iommu(iommu, drhd) {
-		disable_dmar_iommu(iommu);
-		free_dmar_iommu(iommu);
-	}
+	for_each_active_iommu(iommu, drhd)
+		release_dmar_iommu(iommu);
 
 	return ret;
 }
@@ -2280,12 +2274,12 @@ static int intel_iommu_add(struct dmar_drhd_unit *dmaru)
 	if (ecap_prs(iommu->ecap)) {
 		ret = intel_iommu_enable_prq(iommu);
 		if (ret)
-			goto disable_iommu;
+			goto out;
 	}
 
 	ret = dmar_set_interrupt(iommu);
 	if (ret)
-		goto disable_iommu;
+		goto out;
 
 	iommu_set_root_entry(iommu);
 	iommu_enable_translation(iommu);
@@ -2293,10 +2287,8 @@ static int intel_iommu_add(struct dmar_drhd_unit *dmaru)
 	iommu_disable_protect_mem_regions(iommu);
 	return 0;
 
-disable_iommu:
-	disable_dmar_iommu(iommu);
 out:
-	free_dmar_iommu(iommu);
+	release_dmar_iommu(iommu);
 	return ret;
 }
 
@@ -2310,12 +2302,10 @@ int dmar_iommu_hotplug(struct dmar_drhd_unit *dmaru, bool insert)
 	if (iommu == NULL)
 		return -EINVAL;
 
-	if (insert) {
+	if (insert)
 		ret = intel_iommu_add(dmaru);
-	} else {
-		disable_dmar_iommu(iommu);
-		free_dmar_iommu(iommu);
-	}
+	else
+		release_dmar_iommu(iommu);
 
 	return ret;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

