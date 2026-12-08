Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757602;
	b=jeLluNv8VIe8TIJEqbodLsLAKoRI6dxBJXe3wtya47W01omg8rjthTwLk5VSgUUppMDr
	 SGNLB6x0yBgyPV8wBNkiNqE1ZmaSTxIFqoyUIU18hfmNCpv1yXFaydm7zJ2yFEJiFQ966
	 P6RTLamYF325sA7Rsuaal+aZ7gy1mu8Yhl99dRFoQlu6vI28PsS55ginHK16gxCwi92Dp
	 UjZL/2unqCk1M62pczdR9eZQahiupfzc3E1r/nRMgJkOWTQRybrmUjCXHsOfzEnEFbngy
	 D1znMAUpvFzkXsXUwa1Dp7VF+D2enbd+qCHEiKiEUeSMnhM+sky/O2jMk+yAz+5x91Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=TY5cKyaN16VS5yeoE7/KSNArJHSTNzs0x/aDzJkwLCg=;
	b=wbrwmUGIhsMOOltJpTacaEP0EYmGoP3gMANcrRSak8S0N7DzC+hn8tYQEYKpT8iLiiIh
	 TdQGunO/iiln0gNMJOTvAUH9PrOoEPT9VDwUe5GSTGwqVdXKG8XOkVilDxIgQis4Hxmct
	 YzK9YboPfp9ygVBfRv1jIcuHRWknvtxki/sHkV4cGrYvkmGCKvWagN0I6B3E52Z1+Ek4V
	 SQ6TlY+w60h8x/w+DEd41Hqhz6kd2gCiIYwvrP9eZyKXPcqyX2eOnkRTn3MY1JFELLPXY
	 mfIKWlJAb9nj5uB03ZF7U+4hw/MozNwfatzFdD7NGwnLQzbn9FqqLKKeanibw0YLFeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vg1l55fP;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7223606A336
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 19:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7223606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vg1l55fP
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so195208a91.0
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 11:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796757601; x=1797362401; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TY5cKyaN16VS5yeoE7/KSNArJHSTNzs0x/aDzJkwLCg=;
        b=Vg1l55fPF7bNCOWROFDG5kxBWIB25e4pRwJXLvBaXn6IEZA9KtJLERhT1I5bQbXj/p
         Z0hjHh5ZKTjmm8rDptXsrr9wqQ3SYKqgHBDa3tuifT/KOalB8RjLTHf257miOB/b/MCq
         bx2/p2ytYYzlVf5ZZwvmMWLLPEGMiYnyemF+B8l0Y4Rh6D+BRF+aCxcL26N3BL5g/trB
         uYuLdbIBhJ9MVBCzDaDd+CQbyheg5u2CDS0GUiDWI+r9h61nl+UBlj26OWKrfgioXdVb
         kS1qISOWe+WcKCONzE/htQ1mz791uKAABt/5PDDxM6Ahg/UOIeXKbWnF3SISGx1oasAe
         R7DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757601; x=1797362401;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TY5cKyaN16VS5yeoE7/KSNArJHSTNzs0x/aDzJkwLCg=;
        b=CRhndmaJ+ICrVqEsB+5oGInuFXUBcjP7b8sKiLOoA+jVV5kc9Hg6Jn2Z7SXACP0p3T
         HFHMIZTR0iIs2N4KFVUpsCRaNGFjUa7hERaEfUrJh/i5n1VwzlM+S9fuTaXTwOt5gZMf
         P0gWsWds43q7ZySlXfX+sLY9pwhJ+OuPp5iwXYxhn8BCQLKBOffzHWRwQyh6fPB4M0sl
         0EeKQ2SHAxJmsdPm4DaGdoCY7bxpZ3ZXwBYjMQpAEMAW3tfthyZ2wvSXn71JVKM1bQii
         UCmVjOlNb6OthFffiffjfGT5qwtJCW5Zk5+SSxRHMZJoTYGng3Eh34/6jz1s35hGUQRX
         wHmw==
X-Forwarded-Encrypted: i=1; AL+hErG3VZrT8ZAVMpltJLVDbznLtdkrQgvQhWRJs/TsdzXK+WOmv9rKhu62ABO6mEm+BpeTad0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuJCwUmcX+4j3P53K+efl+cvVxl73sK0NAxNNR18FAXOwSZq8C
	18pU3fGRdT9d6eeVtnJzGjrSlSIFTA1lBru/DnfhPrYvTfdNlpiD/fZzl9E5NCLBs+s8PAHgAy9
	6RGmAARZCsZhfR7azNFBeGQ==
X-Received: from pggo29-n1.prod.google.com ([2002:a05:6a02:829d:10b0:ce1:4f55:3e23])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:6cc:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b86ee11c14mr691671a91.0.1796757600894;
 Tue, 08 Dec 2026 11:20:00 -0800 (PST)
Date: Tue,  8 Dec 2026 19:19:44 +0000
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
Message-ID: <20261208191945.2481980-3-jthoughton@google.com>
Subject: [PATCH 2/3] vfio/type1: Warn on iommu_unmap() failure in
 vfio_unmap_unpin() and vfio_iommu_map()
From: James Houghton <jthoughton@google.com>
To: Alex Williamson <alex@shazbot.org>
Cc: Cornelia Huck <cohuck@redhat.com>, Samiullah Khawaja <skhawaja@google.com>, 
	James Houghton <jthoughton@google.com>, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In vfio_unmap_unpin() (for secondary domains) and vfio_iommu_map()'s
error unwind path, iommu_unmap() is called on ranges that are known to
be fully mapped, but its return value is ignored. If iommu_unmap() fails
or only partially unmaps the range, subsequent unpinning would leave
dangling IOMMU translations.

Check the return value of iommu_unmap() with WARN_ON_ONCE() at both
sites. (The dma->iommu_mapped unwind branch in vfio_iommu_replay() is
left unchanged because the first dma in the unwind walk may only have
been partially mapped.)

Signed-off-by: James Houghton <jthoughton@google.com>
---
 drivers/vfio/vfio_iommu_type1.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_type1.c
index 00d4d2a6e977..0f270dfa4947 100644
--- a/drivers/vfio/vfio_iommu_type1.c
+++ b/drivers/vfio/vfio_iommu_type1.c
@@ -1175,7 +1175,8 @@ static long vfio_unmap_unpin(struct vfio_iommu *iommu, struct vfio_dma *dma,
 				      struct vfio_domain, next);
 
 	list_for_each_entry_continue(d, &iommu->domain_list, next) {
-		iommu_unmap(d->domain, dma->iova, dma->size);
+		WARN_ON_ONCE(iommu_unmap(d->domain, dma->iova, dma->size) !=
+			     dma->size);
 		cond_resched();
 	}
 
@@ -1574,7 +1575,9 @@ static int vfio_iommu_map(struct vfio_iommu *iommu, dma_addr_t iova,
 
 unwind:
 	list_for_each_entry_continue_reverse(d, &iommu->domain_list, next) {
-		iommu_unmap(d->domain, iova, npage << PAGE_SHIFT);
+		size_t size = npage << PAGE_SHIFT;
+
+		WARN_ON_ONCE(iommu_unmap(d->domain, iova, size) != size);
 		cond_resched();
 	}
 
-- 
2.56.1.987.g2ec0ab4260-goog

