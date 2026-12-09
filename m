Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831489;
	b=D9jvxjq92yBvgaJAJu9sQ41ukL6sIWPLK+qoW7kihvrsggfTl0LKpkjiSYzOfPqSM+q4
	 04fxwKTls/vx68Q352Ou19kaXwGC0uRoQx39IbHYiXAcAFz322XSufHz8MxDwB00zCM/l
	 8QfR8LGd7PdMZ95ME/T+Enu101L31zWap8pTfMkUAWD+NDKg0AR/1lGZwnmMKwN1qNKcP
	 7l1NwChzD+h1MrdP4QkAw/M6aVlpOq5JqBoIlDH+Yn0pVSuBbTTLBf7kOLFMCscX1DSUH
	 5aZggo8zV0v9uw4SIIx9/OGZXYN2jnX9jONwJjLDP9XFZMRNJ2jW5bb/Ypoi5zFA4gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4/T+hb994qMsadFM+tqsRdnmsWU/+ke5UWDR2yklVyc=;
	b=oY86CE9yOJ4Do1KBB+aYQJCO3ADOlHWyeptSdVEcIIjF2jveGTyvIpVklT4avvb8fJq5
	 F8P6ODkh4LTgGioSpSMzc/ckMzXnWyeaCFFFPfun2v747CoOxWbH6IXp+oOfSZOPR+c+v
	 5FpNjJMFowvWS8OYQPbJKOO56DvEWe/405ZrGdM0g9EskChQ1emhlcRebbqbZCmo6wXv4
	 NnENGr1EJqI5FzgnDg2e1YNABKHU/aLeCmA75Ri4u9SrUnq5MrLquf9ear7Q5Kyik+L5+
	 6oP3ZETfhNNo2qX3EFc9nVJHzvJl7r2Y2Pm4B5qQUsDSuN+R4WenjMtI3nKBucnOqhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jLharxg5;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C02606A335
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 15:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C02606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jLharxg5
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd77f53db5so619347a12.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 07:51:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796831489; x=1797436289; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4/T+hb994qMsadFM+tqsRdnmsWU/+ke5UWDR2yklVyc=;
        b=jLharxg5RYqSTmnFG586d/cwd3q66v6/2O8d7EkDo/vlSPGGNFhH/4TSQt/qRl1gZJ
         UZ5vlvhTFfvLTfN1eRSp1My/CCSwlkXo5Ro/EE45C6JodyW549/0v6R+J8+SWa9X2ZWE
         asUx7tWYGBXZIigX1wkwjhRZ9OC6ZeMh6InKCX/U7rS/nipFn2u7zN5WrIF3qKYqYOK5
         TCrng7h7UkE+1QPEnf4MxkmANxIOuEnnd7rtzGL29x0YrFDWw3O5/ZJexLZZ7TooDMpE
         thkeoeHolMhNNTJ6KFc906SUD1SAY+SWew877eZ2AqiEqyQqVMOgBcRAZY13JL027HnM
         o3yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831489; x=1797436289;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4/T+hb994qMsadFM+tqsRdnmsWU/+ke5UWDR2yklVyc=;
        b=o2DtrIRMXSYiT8aIXR+kHCRw/robOTSQIPyQ1y6x3UHD9atFwoFje9ejnOvIed26r1
         xjoLL/kJ7QGj3Q7ZzmyeetsttVPQnzzP+GvFgGfD4N54Exo5esV6290YkJTixDqWK2BJ
         At3LPK1oahvj8G5o2GQ3o5LKPZCIOOgfs5I6g8mWDcwti2y8g0wJRGsf5aCRyeV1jfB/
         O3TKjaMZWW8KlROIIJey/V5MyaMfHIARVyHf0cqaTwCg5qU5rv6vrYSacNfciXsSsBfT
         IcYFq7tc/YUQZ9LMGEsWVb/RqlWto3B0jS1AqTOO616xB1hlzPY3zV8sz6iFpmlzS+zF
         Dieg==
X-Forwarded-Encrypted: i=1; AL+hErEoRUJxEW/396Y6oreBiVz+9KUKgwrAqHdZWjX7dxVep7axZIs64ObO85RLozEPvCapvZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qaRXwEhVAiCL3GsWB5GufjVHIYD3u/VsuWxj6NIbQs8EfanKJ
	T2GHaE++S4kPEH2nuicqwd8wOICdY3RkecBBOGVj/8AqbB1eyjs9TCGdOxelxi4qL8tKUhFXPTm
	dNpUfbNJBfwD628ucvyS4Og==
X-Received: from pgcko1-n2.prod.google.com ([2002:a05:6a02:8b41:20b0:ce1:4e13:19b2])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:10f6:b0:41b:2405:ce58 with SMTP id adf61e73a8af0-41c5c6a4836mr3706413637.49.1796831488556;
 Wed, 09 Dec 2026 07:51:28 -0800 (PST)
Date: Wed,  9 Dec 2026 15:51:22 +0000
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
Message-ID: <20261209155125.244575-1-jthoughton@google.com>
Subject: [PATCH v2 0/3] vfio/type1: Harden iommu_unmap() error handling and warnings
From: James Houghton <jthoughton@google.com>
To: Alex Williamson <alex@shazbot.org>
Cc: Cornelia Huck <cohuck@redhat.com>, Samiullah Khawaja <skhawaja@google.com>, 
	James Houghton <jthoughton@google.com>, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

This small series hardens iommu_unmap() error handling and warning
checks in vfio_iommu_type1.c:

1. In vfio_iommu_replay()'s error unwind path, check iommu_unmap()'s
   return value before unpinning, WARN_ON_ONCE(!unmapped) and break if
   nothing was unmapped, and advance pos by unmapped.
2. Check iommu_unmap()'s return value with WARN_ON_ONCE() in
   vfio_unmap_unpin() (secondary domains) and vfio_iommu_map()'s error
   unwind path.
3. Convert the remaining WARN_ON() calls in vfio_iommu_type1.c to
   WARN_ON_ONCE() to avoid log flooding in per-page/per-DMA loops.

I found the issue in patch 1 while doing some vfio-related work in a
downstream kernel (an internal Sashiko review found it), and patches 2
and 3 seemed like natural improvements on top. I haven't hit any of
these issues in production.

Changes in v2:
- Patch 1:
  - WARN_ON_ONCE() and break on !unmapped instead of unmapped != size,
    so partial unmaps continue making forward progress, and advance pos
    by unmapped. (Thanks Alex!)
  - Drop Cc: stable@vger.kernel.org.
- Patches 2 and 3 are unchanged.

v1: https://lore.kernel.org/kvm/20261208191945.2481980-1-jthoughton@google.com/

These patches have only been compile-tested.

Based on v7.4-rc5 (fe6ff8d5d675).

Thanks!

James Houghton (3):
  vfio/type1: Check iommu_unmap() return value in vfio_iommu_replay()
  vfio/type1: Warn on iommu_unmap() failure in vfio_unmap_unpin() and
    vfio_iommu_map()
  vfio/type1: Use WARN_ON_ONCE() instead of WARN_ON()

 drivers/vfio/vfio_iommu_type1.c | 57 ++++++++++++++++++---------------
 1 file changed, 32 insertions(+), 25 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

