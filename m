Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831491;
	b=Et1/Fhpdtk+5V2beE+FGOMa2InSWzkiW5VpNCKddKOa1l/kBfojVn+Vjq9RgmiQYSXnC
	 /rTGcPp1wfiwnqMkyzbmM5zNl/kD4ogC4WPctyW/9MoGwsttBBki8ijqw+R7IzV6BEOd4
	 EHcTvzMdRweWgnT/sXvFp4ezXV21bRGALfEvcz7ELej9ilMxNXqkHnr+Av03pyJOevifw
	 dXOta5rj8d+Hx5ykNrwtjNibDcglJHJ5U7oK6zfX0z1LGowWAvc5tMTgYTk92WA9PR9sl
	 stF2VEeJ+rZQ2fcEOlEUFitqoequ+P1+cBG1b+dmTrJkS7F9CeawOLDcQhHA1XjvlkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XwFGA72lsUx07PKBz95HHBlYhpYhfJWwYYF+4IzvJVg=;
	b=eJfP8vBwrCGjo6VzmJwfwG2BSuU1msI92S60aokyYSzrMu/bNwoTT0s9GSQgawrXlLiP
	 i/ywkPBIi2OkNyR3TeQP9hO2AIVitgjEbuLVlBYcNxAv3DCkIZ9HcK1migRBFGRDCjINR
	 jqT1hUDTRN5HQU4lGVAv/sODX5LLiVdjRxsBJ3cQ2xm/UHbRawsYydhqmAzamMUiA6MOT
	 HV+MXKY/6v+tjBA0r9SxePnxlK605ASQ8RAcjudryzY7QtUiM1qZkVdyf6Op6OhFwqldj
	 R7iGibkjNKiqZoOXZgZoEOhEIf3tEgXO33MwodbYKXxbSSSi2Cnx8bFmvjWBldQ5aPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XFU+iOzV;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64695606A334
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 15:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64695606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XFU+iOzV
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05c68629cso8649035ad.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 07:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796831491; x=1797436291; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XwFGA72lsUx07PKBz95HHBlYhpYhfJWwYYF+4IzvJVg=;
        b=XFU+iOzVCpIml0DQph0iozrR/NVEvVyE58Ft2EeJfawBAvEfjKQ8ORKz8/VOVb7Dqh
         vlhAW1TgHQYELbSqZf0etVY4ykXA5k5jlcS74WkdoE4F6tjNjCEAWqQ7T5y2SfA0QDJ7
         ajU7MQLP3YMDIyRK72ZecnBvCfJJtBeR4XaS4Npr8R6+b7JpAlK8yckDH2ezKGI+JZ2R
         i2W9/utLv8jyaNmH8mV+CUqufLG7oBVCWMI34g0pazISv9k7C6Q0sYIZ91aMc1k/km1X
         O237o5c/azlnjYQ9Wg2AeItOfmac2XKvgII+bKYxBmLYs7VVkt2QUbhPy6Yhq4WLLrZ0
         4zJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831491; x=1797436291;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XwFGA72lsUx07PKBz95HHBlYhpYhfJWwYYF+4IzvJVg=;
        b=aVl/JTkroF1WTm6GWYZHgj8XF+NCGzfKArSSjbEy8zf2/0oiAilnU8FWtm2lUsUH8x
         NyK0f9Cc4Ng4TfyrSjPMqV2wfBQVOutDxY7hI8VSOCApEaRpa3eu1t3Zf5NLhAX1h27g
         3rHf8NkJrDA4QpzaeTxDfSHklfOGDGpR9VIbbvMcrrwhP7sn2QxDh55c8D/dX4zxMVqo
         3QIIkQu6RQz6qDmiEPl0hdYtdhmn60VCEzuqakCsSbmoPFeuH94ZbyIzCoOftTtGMnCL
         Fyr71oIdT/j3EgmZsg5fTa7ARKlhw98Juy5kNUCWUI541gmamgY1V9MnygeuGRX2ZCGG
         nBrg==
X-Forwarded-Encrypted: i=1; AL+hErFVxuBcXi7cMmcMQAPdyxUAhw7nfQwbSFPHjq29aI9F3qZefi9MLg+Rli0Sr4E64Tuj6eo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOv/oK6UPAdOWMVnaBUFwbdAnZCTnycnBXl/q5f6N3p/Znmp9U
	dSFd3YUIFuDWihwfTr9fVuttm5iJ/SeyLO/zhm7Y94tYhR6gk4g0IAMyVMR95TpXtwMyfV+Epm4
	fmX7bm0cf84QBmbSqOaq/yA==
X-Received: from plht7.prod.google.com ([2002:a17:903:2f07:b0:2f3:e6c3:e8b9])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:3903:b0:2ef:e97a:917c with SMTP id d9443c01a7336-2f42c33e808mr31942605ad.5.1796831490544;
 Wed, 09 Dec 2026 07:51:30 -0800 (PST)
Date: Wed,  9 Dec 2026 15:51:24 +0000
In-Reply-To: <20261209155125.244575-1-jthoughton@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209155125.244575-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209155125.244575-3-jthoughton@google.com>
Subject: [PATCH v2 2/3] vfio/type1: Warn on iommu_unmap() failure in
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
index bdefd1d02194..646c9bcb2641 100644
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

