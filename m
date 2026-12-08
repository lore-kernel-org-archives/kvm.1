Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757600;
	b=ipDsLdtO7v84qzN+e8hYbnjuD+Sc26LhULLSEod7RsOklHoop6RGq0f7Nm+H/9YlZvxO
	 w2pFganKUIudUmTCT3na/7rXYjbbkJCtz+NqfhYW/3Yjb036D/QkdIHXWUugNJsIEsWZG
	 Ne58O5kfadBhCKkhP0b+iwTcnR6zyVsXP5Q2QVON9J+Rh5Ad8qf8ORR5PQ4Ohc6oLY856
	 5DtZXtETRbInDroY/9Fh67UW15gI/xn1dcbexcW2gPs2edjWV6dhxhYjbDRQsC7eqWvtq
	 WaIYxmQAcsVdQ7G7Y5LJIgc9XAkf5NGDTUQZHK7comPsNzDUAaiTEdYRKan9ic/pF0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Ba2o2hmhFiwINtksze7N3u5L/pndaVv6a6w7vGNmvBo=;
	b=ftdRUQyme+X2jGeU0T5wE6egvtO0knCb8/CrIJY2OQWN77dtkcw38VDtoZ6uozH6kvL/
	 Pd/VG9b3a4IUtRJUKxeiixJAh62wfdzB9RgmCPue5+43vJ7GOdfwlPVLi0LVlE/WbkJxX
	 4eIh5zQJnSmNu7IgcN2JZwYIvT953Sci8jYWtjHl5f4sB67aROzcw8pkqEgFv7GxkofQR
	 JFBAC5pKQroz/oiHCFL+EKRSuo/rzYHXPNUZ49CT0hidgnR/DXJDKrs7opFzKhbNWNiyn
	 kiOnbuH5BVmQBNgh5GoQHo/Eo7z8+xVtGYq52bWP2pR37AS4EC97nhDtQo9aqEwoZpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="eXr/W6Sk";
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2977606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 19:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2977606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eXr/W6Sk
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso113865a91.2
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 11:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796757599; x=1797362399; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ba2o2hmhFiwINtksze7N3u5L/pndaVv6a6w7vGNmvBo=;
        b=eXr/W6SkaLuncIJ3DCRshzDjmjV2s/ooEmhJMlGjqWautUsgWR0jwpK0o0/hMG/zV1
         ghQcO66hF0Mwekah87IoCVrJ99R6kmQvtqgRntQ7pqhXBRucs7aMLA6xz33DGGNm7Lql
         L5A6cyEq+O9eEFpu/oT2bpIacAj5LH5cAgUVDLsY5gkfZ2t74ZPHfEVAGEW8mcpmTNJG
         Ain6Xht5wwBEwq/exTRVM8z9AC+ZUj/sOPqVPQT9T/XFcExs/QPAwzxEaDltFVD3myqv
         6a3yC0+1n2fm4UBQnbnKZvAc4DXA/XoTeZXPUvSHrCK9GqjYb8CAthdPNa35taZetLIc
         +4+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757599; x=1797362399;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ba2o2hmhFiwINtksze7N3u5L/pndaVv6a6w7vGNmvBo=;
        b=SkNCPfkS7O156PW8ygORxmD/1H1gid0X8j/pY827103Dc9djvloIVo/PI64IkMDAaQ
         zoWQrn8BfN4dLDSsCW5bdZtceEY1KhrXezVyxaLaNydAhn1QZeiWhc7RM7JsKLuV+mhX
         1bDZZyRHAQ6ifmEPZm8OMxVm9NVxrscvcgIn5LhF2YLDOD/iin5U0DrOdVsR5Zh0ENGy
         XLG0PfFaaF3DeXn0C4XNDPrBHQ/CSo2LiBxrAfrbNd5fHlM83Hved0oDdKKwICpicDii
         QSKd9DRBja9B7Ni2H+Gu7fI4ktJyWMl3yo3nXJ7k1JaUygYh6iPxIE9cCvEZ6KEDfv/o
         SX7Q==
X-Forwarded-Encrypted: i=1; AL+hErEZuma5Y3K57BUODMtaD1aIpOOO5U1EqZO3pqFABRRu+shGkhHuFuVYNMSVZcVMEfswP5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzfy8ESKZNWcov9b8KsLwRB0lWRhOoNIrLG4O3omx3YPjTOAyb
	OC1O5QDf2GMl9g95RjZCoUjRSyjWfkJvWxo3XIwZdhdon7S0MT8ChfHbMutAFaJGnuUO0WPY+xY
	h4fjB76ENFLtVqPa1nnpZxQ==
X-Received: from pjrn21.prod.google.com ([2002:a17:90a:b815:b0:3b4:1c0c:6864])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:37c7:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b86f596c8amr487474a91.17.1796757598912;
 Tue, 08 Dec 2026 11:19:58 -0800 (PST)
Date: Tue,  8 Dec 2026 19:19:42 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208191945.2481980-1-jthoughton@google.com>
Subject: [PATCH 0/3] vfio/type1: Harden iommu_unmap() error handling and warnings
From: James Houghton <jthoughton@google.com>
To: Alex Williamson <alex@shazbot.org>
Cc: Cornelia Huck <cohuck@redhat.com>, Samiullah Khawaja <skhawaja@google.com>, 
	James Houghton <jthoughton@google.com>, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

This small series fixes an iommu_unmap() error-handling bug in
vfio_iommu_replay() and hardens warning checks in vfio_iommu_type1.c:

1. In vfio_iommu_replay()'s error unwind path, check iommu_unmap()'s
   return value before unpinning so still-mapped pages are not unpinned
   and the unwind loop does not spin indefinitely on failure.
2. Check iommu_unmap()'s return value with WARN_ON_ONCE() in
   vfio_unmap_unpin() (secondary domains) and vfio_iommu_map()'s error
   unwind path.
3. Convert the remaining WARN_ON() calls in vfio_iommu_type1.c to
   WARN_ON_ONCE() to avoid log flooding in per-page/per-DMA loops.

I found the issue that patch 1 fixes while doing some vfio-related work
in a downstream kernel (an internal Sashiko review found it). Then
patches 2 and 3 just seemed like natural improvements on top. I haven't
hit any of the fixed issues in production.

These patches have only been compile-tested.

I can't find anything like patch 1 with a brief peek at LKML; I hope
someone hasn't already posted the same fix!

Based on v7.4-rc5 (fe6ff8d5d675).

Thanks!

James Houghton (3):
  vfio/type1: Don't unpin pages on iommu_unmap() failure in
    vfio_iommu_replay()
  vfio/type1: Warn on iommu_unmap() failure in vfio_unmap_unpin() and
    vfio_iommu_map()
  vfio/type1: Use WARN_ON_ONCE() instead of WARN_ON()

 drivers/vfio/vfio_iommu_type1.c | 60 +++++++++++++++++++--------------
 1 file changed, 34 insertions(+), 26 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

