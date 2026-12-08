Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757601;
	b=uduoJPL+1kDyymPtFQvmSeAbcI1TlIDbByvtnp5o2UlcxSUjtpwaWna+TALIDk0Ro2Xl
	 xQzoaqx4846XMihUrWSQ9wVibcRtMHfgbzf45Qge9JQ1u2tgCSX3irXV171rZhxLeAgKb
	 iAfu3rJ7ELuri74MhsadmfwnF58EW2gaWU82x4lx3Pm/dafHNgiN6W1ELm+fbPLwFIbN3
	 y0IBpLY/lwdxt3nnHd/Fq9Bg88LCzmBTDorCT3jJJmdmN1MurCrn8HkeeWCkUwa4K0ZOr
	 SXVJs8b1c4DfFfHl8x5VAV9UtPq1iOoKPfEDK9JiLKGGmM0sMSjJ6O7KHy0FkpfWYmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ciFZCpwOSjZCCQsa8wmtgfMXFoAvglkoZ5jeLvInTzw=;
	b=MKlRvS+GB5pax7J+BRHavl60CvIstJCVhhwO7CtlwHi95xt81c8V5iQK5cBLdRhsfQqv
	 Pgpctm4+lAk7wVbKUNADVjVldPJD4pJzKdSxbtcORpq1oXMwNZvYGV3/tBTRmY47ZRTjL
	 SdozGEjnhpsBTGi/+ULrcxfzGXbnxKlDbf+ndKuWOtaRt36VZOedN3hpZ2Kj7BMCpmDJ9
	 P0QyrxuA9DFLIQBVR6PXeqjpRFHValyPnBDqx+vHzAYrLUlD4CjhzvZb0MTTsnuUQpuht
	 9VwUd1iRGMqQXXhSLMyhpXr1ELr1BG7QmDlP4opXH5uShEX/BEtepRM3Kk5q2ixN56Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="o2/e2qpg";
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D06606A333
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 19:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D06606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o2/e2qpg
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so100999b3a.1
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 11:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796757600; x=1797362400; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ciFZCpwOSjZCCQsa8wmtgfMXFoAvglkoZ5jeLvInTzw=;
        b=o2/e2qpgkxsGFjGATLVBryBg4fLu5sPLHZuByD1GDGip/pz25OcFVOBy2SmBVVfHvT
         57EWnOv3qozz0xe3u2mmkH+5UWSm7ZrhBKuQIhQb62JHp/0iLtq1nUW0e1YsTaKxkBY/
         t6I5xLXYxxOmbeAIzmWQ08iPIW/MXvVT7M8V2kFHTYp8gIX35iZgquAhozo2mDEkV8Qu
         e79XcM6ayCnCLX+JyMcPPudDui93SZGNKMpvPvl+bFENcGTS/8uoE0lFs0D8e/pdnjYj
         x/DXzx/V07GmvKmQpgGhEfCmgma1zd77g5HuXbo7nsyTrZxm+PxwVtBxVekCHcch7+hj
         As2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757600; x=1797362400;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ciFZCpwOSjZCCQsa8wmtgfMXFoAvglkoZ5jeLvInTzw=;
        b=e8OYcIdBGe1IBb8yutKlXInb0GakjaQLmByKgC0QklJoYHEcvz6umqSP1WMD09jd21
         2UWUuaB9cZNJ1mt8AAYncJ7gKoAjmxiQCo5kCRoe8cJ2PjBI2a4YtVns6VG7sMS/dmG9
         l7SNLSl989AxWjMzf5CsJwaem/KuwbaI3KzhNzCD3gQXUaJc8TgTTyZfNIqaNyhPb+WH
         /DD9VAlrTabJU0xzerRg+mHdS4eZSVanwrq/Vh0SsI4PO7ekGwJBjsgNH2tnvfYv2QPt
         BSpMgCPBuprLfY3IjuUgylNVUJFb5SqR9nWCVU0coBaqEm8ezYdgL5YnCgUANt7Tuw2G
         MO/A==
X-Forwarded-Encrypted: i=1; AL+hErHuvVjwiE31Gr1AajVPK4uYKPuAQV8qkEngZV87HR+11HA9Mb/7X0vyXs+rVuNabsTn5tU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnFX7NdTWXBFOUENx6gVtoBNVXjwiQ0Sdbs7d93c5PQnjRh1it
	6jkzYv3dqP6p1pAANwlxenH4w4/vgBgjwYxRmpWPoyuTguyeaZPtd/xz2ugiN0cQdR6QuWTG4yf
	+9rLEDxRDa4HlsDySEJRyFg==
X-Received: from pfbfb41.prod.google.com ([2002:a05:6a00:2da9:b0:8a0:ecf:f0fa])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:9290:b0:8e1:899b:ebf8 with SMTP id d2e1a72fcca58-8e4fb4c02e1mr578790b3a.5.1796757599780;
 Tue, 08 Dec 2026 11:19:59 -0800 (PST)
Date: Tue,  8 Dec 2026 19:19:43 +0000
In-Reply-To: <20261208191945.2481980-1-jthoughton@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208191945.2481980-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208191945.2481980-2-jthoughton@google.com>
Subject: [PATCH 1/3] vfio/type1: Don't unpin pages on iommu_unmap() failure in vfio_iommu_replay()
From: James Houghton <jthoughton@google.com>
To: Alex Williamson <alex@shazbot.org>
Cc: Cornelia Huck <cohuck@redhat.com>, Samiullah Khawaja <skhawaja@google.com>, 
	James Houghton <jthoughton@google.com>, kvm@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In vfio_iommu_replay()'s error unwind path, iommu_unmap()'s return value
is ignored before calling vfio_unpin_pages_remote(). If iommu_unmap()
fails or only partially unmaps the range, pages that are still mapped in
the IOMMU get unpinned (risking DMA UAF), and because pos is not
advanced when iommu_iova_to_phys() remains non-zero, the unwind loop
spins indefinitely and repeatedly unpins the same pages.

Only unpin the pages that were actually unmapped, and WARN_ON_ONCE and
break out of the unwind loop if unmapped != size, matching the error
handling pattern used in unmap_unpin_slow().

Fixes: aae7a75a821a ("vfio/type1: Add proper error unwind for vfio_iommu_replay()")
Cc: stable@vger.kernel.org
Signed-off-by: James Houghton <jthoughton@google.com>
---
 drivers/vfio/vfio_iommu_type1.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_type1.c
index f7addfbe1aab..00d4d2a6e977 100644
--- a/drivers/vfio/vfio_iommu_type1.c
+++ b/drivers/vfio/vfio_iommu_type1.c
@@ -1919,7 +1919,7 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
 		while (pos < dma->size) {
 			dma_addr_t iova = dma->iova + pos;
 			phys_addr_t phys, p;
-			size_t size;
+			size_t size, unmapped;
 			dma_addr_t i;
 
 			phys = iommu_iova_to_phys(domain->domain, iova);
@@ -1938,9 +1938,14 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
 				i += PAGE_SIZE;
 			}
 
-			iommu_unmap(domain->domain, iova, size);
-			vfio_unpin_pages_remote(dma, iova, phys >> PAGE_SHIFT,
-						size >> PAGE_SHIFT, true);
+			unmapped = iommu_unmap(domain->domain, iova, size);
+			if (unmapped)
+				vfio_unpin_pages_remote(dma, iova,
+							phys >> PAGE_SHIFT,
+							unmapped >> PAGE_SHIFT,
+							true);
+			if (WARN_ON_ONCE(unmapped != size))
+				break;
 		}
 	}
 
-- 
2.56.1.987.g2ec0ab4260-goog

