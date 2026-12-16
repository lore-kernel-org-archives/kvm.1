Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452780;
	b=ySIfEZesZpCBpJhgsC3l+/o4M441BRD9O80W98ysOfJmIjXXRmTTDMqOlYDE+Bk0d6e7
	 fkPI/02sKlEurE7+xsdNzzGotVURppzUArzsSvFOZbo3Jf252Fo+224pAGo2tBzA3wEwm
	 uiETbXpKEN9Hk2C4lXajs1qfTUp8lN4Rip874XDhbZssvRfAM1hg+/eiaAcrZqG30C0Uj
	 V4Q6DXoZ5CihYuQTUeIffNm8q1fEACpKXT72+XLibZj7Wr2I7huYB26s/IiWjaIACoW57
	 EtUID8UAMYO9sF/JauJh4+xqSTXRUR47LyZ2cg2CjeErBTtlJRkD+7TwqzhPEUrXpfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=O1IFhzcj6povfaNNlHlbAwxJ13XPtrpbcXIOhOANGdc=;
	b=4Tgu7ESXTfWTS0S/Xeab8ddn/NxsD62NdoyJLcorFiXyIhUsfCIc1p11w5DiRqXbEtkz
	 E6YDGn+g9c/zNJtUYG95Cy8EpL7gviUgTL4C9LS1QUvu3RbYoII7v0kH8DAmGUUNTEJk2
	 xVcWX0e4pIeh8vQ0rJ+/oaTruaA0JBU53bE1hrxJtq+rEvy9mpVWncXJdsu/CWQH7ci14
	 qShoYZUM2W/XLxCRu0QSe1cdvLNjPaDybVlH/QqWBfzfYEqohnF4s8ANxFF5seyvhdjPd
	 HL2Y4Hs2LGRuRRimRHd7BOP8rAU7I1ojDeneH12t8a7q8C1bAR2vz697XaB3C3afRaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aaronlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SjCneLzo;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68261606A33A
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 20:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68261606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aaronlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SjCneLzo
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386df943355so261491eec.1
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797452771; x=1798057571; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1IFhzcj6povfaNNlHlbAwxJ13XPtrpbcXIOhOANGdc=;
        b=SjCneLzog1lM68sLPjJBZwSXEeeQhQiAeYYUsK5zk5Tm+Olsm32U/H0oT7ucwvbKMU
         hvwswCT2BHLaoU9yqseHkfIljW/CjC/kMcKPOjZXJA1oBvfwbGjRDlNR0oTdToQxp13P
         OTmfnThUdsEZJyo6cd9cYiIW1YHpvw9OAQN94z/sqIehFwWzN16tbqSte+cv2IrMtDtV
         oQ/xEYdkoYvgTVbuefoy1jLydkTs3rZvvmuYhD654Vn6zbzkM57BtVp6znHshtr/tEhd
         HyVBPGbL4oSgZZ7aN6RHKer8WTfr5RTELSAIN1twCY3Tai92XUBHixBw8lHHDHDSVe+w
         /FWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452771; x=1798057571;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O1IFhzcj6povfaNNlHlbAwxJ13XPtrpbcXIOhOANGdc=;
        b=HDEdNZIPjQDd3+UaYY1JO+qyg5KT7QOt2yZrP5CWd72awXotiYsMuNEF0wP9gpraLA
         CMUJ1ZZv02p+JdTBzZeE8Ej8TOWswIdcXeBYusKJbu/k0aip//N0951EPX61BlAF6TWr
         GrkTBd/BC+FagtO8PvHlOn4uByF3DUomBcYo/1/QBGlJlKbySbE2c8bcKs0kfnLJaMVV
         1RqADZkOYht4GCMljv0PPzxhQ5XSHySK+UTQm8xagd8BXa3ILm/g9ZJ/oTceItkyWzG0
         CbSTRe0B9PStEsbXFDXt09WIVmYLL+hPmDsMv6mbQR1OzdBVONc1MxJbm9QuJJ2eSLEq
         fp6A==
X-Forwarded-Encrypted: i=1; AL+hErFzZ+kdTuRwBNgNqm9aPPSzVfhVDN6V6W/St15XJ66kXkKhQGov+nkuoBS8mTNh3uImiIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCtNDDd+Mw/yOGMXD6g0IW3MqaBGBpbEMuePLMWQPIjWnyLudB
	zXql0urB5cHt+tMUDFXh4kEJC2VxdiYEz9ooWZ+Aff0rySWt+4F6NKeHcmSZ3Qo4HSBXRz+HzQA
	tBHOYR9rMZ2diRZ5UVpfyHg==
X-Received: from dloo28-n1.prod.google.com ([2002:a05:7023:a5c:10b0:1b5:d524:6395])
 (user=aaronlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cb85:10b0:1b6:1917:4c98 with SMTP id a92af1059eb24-1bacc8a2b1cmr1072935c88.11.1797452771089;
 Wed, 16 Dec 2026 12:26:11 -0800 (PST)
Date: Wed, 16 Dec 2026 20:25:51 +0000
In-Reply-To: <20261216202556.4078576-1-aaronlewis@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216202556.4078576-1-aaronlewis@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216202556.4078576-2-aaronlewis@google.com>
Subject: [PATCH v2 1/5] vfio/type1: Skip reserved PFNs in vpfn_pages()
From: Aaron Lewis <aaronlewis@google.com>
To: alex@shazbot.org, kvm@vger.kernel.org
Cc: vipinsh@google.com, jgg@nvidia.com, dmatlack@google.com, 
	Aaron Lewis <aaronlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

vpfn_pages() is used by vfio_pin_pages_remote() and
vfio_unpin_pages_remote() to count how many pages in an IOVA range are
already accounted in dma->locked_vm via external page pinning.

However, while vfio_pin_page_external() and
vfio_iommu_unmap_unpin_reaccount() skip invalid and reserved PFNs when
accounting dma->locked_vm, vpfn_pages() counts every entry in
dma->pfn_list indiscriminately. If a reserved PFN is externally pinned,
vpfn_pages() reports it as accounted in dma->locked_vm even though it
never was.

As a result, vfio_unpin_pages_remote() inflates locked_vm when it
unwinds a failed vfio_iommu_replay(). vfio_pin_pages_remote() would
under-account for the same reason, but today it only consults
vpfn_pages() for runs that start with a non-reserved PFN. A subsequent
patch removes that restriction and relies on vpfn_pages() being exact.

Check is_invalid_reserved_pfn() in vpfn_pages() so it only counts
externally pinned PFNs that were actually accounted.

Fixes: f6c84a52cc41 ("vfio/type1: optimize vfio_pin_pages_remote()")
Fixes: d10872050ffe ("vfio/type1: batch vfio_find_vpfn() in function vfio_unpin_pages_remote()")
Signed-off-by: Aaron Lewis <aaronlewis@google.com>
Reviewed-by: Vipin Sharma <vipinsh@google.com>
---
 drivers/vfio/vfio_iommu_type1.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_type1.c
index 7723682c9b89..02129930f300 100644
--- a/drivers/vfio/vfio_iommu_type1.c
+++ b/drivers/vfio/vfio_iommu_type1.c
@@ -641,7 +641,7 @@ static long vpfn_pages(struct vfio_dma *dma,
 {
 	dma_addr_t iova_end = iova_start + (nr_pages << PAGE_SHIFT);
 	struct vfio_pfn *top = vfio_find_vpfn_range(dma, iova_start, iova_end);
-	long ret = 1;
+	long ret = 0;
 	struct vfio_pfn *vpfn;
 	struct rb_node *prev;
 	struct rb_node *next;
@@ -649,20 +649,25 @@ static long vpfn_pages(struct vfio_dma *dma,
 	if (likely(!top))
 		return 0;
 
+	if (!is_invalid_reserved_pfn(top->pfn))
+		ret++;
+
 	prev = next = &top->node;
 
 	while ((prev = rb_prev(prev))) {
 		vpfn = rb_entry(prev, struct vfio_pfn, node);
 		if (vpfn->iova < iova_start)
 			break;
-		ret++;
+		if (!is_invalid_reserved_pfn(vpfn->pfn))
+			ret++;
 	}
 
 	while ((next = rb_next(next))) {
 		vpfn = rb_entry(next, struct vfio_pfn, node);
 		if (vpfn->iova >= iova_end)
 			break;
-		ret++;
+		if (!is_invalid_reserved_pfn(vpfn->pfn))
+			ret++;
 	}
 
 	return ret;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

