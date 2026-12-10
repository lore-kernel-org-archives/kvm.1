Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929586;
	b=kb5GQD9uziHavuowWPjbJbIdkO7gOAYJ5f51VtVfMm4IFxcFZxIyZBYjwkKHlmZyZuLT
	 9qSWzzgWAbRAwwBHjtAtr3I1iyvLpWJVtJ+kg78WHNVEJ6LcMut4Ye1y8IPBS615oc7sp
	 VbMvaWAbsIQSzr9tC6qyz3AqvdnKclztkpExlt9Np3B0y3U+SVQ8ZXEWupdrzn6qdPh1e
	 5VWffzuhO/EK9sZRnsMJZAo+IkOV7ep9KVkI8hkqLW5n0kwPqGhBq6Q61z6ncoGfk4RI1
	 guC17C/gJC5Zfq7NQAo9R/T3+yRGZLCC2LXGup10olEZzb8q9dOTo+RRSPvliyb90iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=MCGJxRGcg3/8CUhlPkGNj65FKVjuW+ig3CmWsMotH+w=;
	b=gZAr2aZsVPAo3fQSjjYWVZm6zP1mGBvt9ty6BdPCITQmsQXYlawDss6CwsxJ17oRDo47
	 bJ/RaeMsPhPZE0lV/gELCSQ+1mL0/7aab4WrArc55rdWQXhHu4XzbG8YAw8bz0SzK5SqQ
	 bhyGw+SxudoHwAv33uH4X0e/NhuStKyuNekdv7WfsDQIRLrGPpbTKAvIDlWnGKQ4UWpha
	 zEkwzojETCTyVJlzRu1LsorKxcTckEsFHsdz16WKbSxC/9gAmC1kTkuv1eLigKKhF9hkD
	 /BO3C5ZzaLw7WewfjPxGhlf2fjVa6P9YMvLtQVOBKfM3evt9D/4LF3oBmwuxaziU69A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmattson.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZXk63xfJ;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA51606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 19:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BA51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmattson.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZXk63xfJ
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-45e6091d8a1so1843515fac.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 11:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796929584; x=1797534384; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MCGJxRGcg3/8CUhlPkGNj65FKVjuW+ig3CmWsMotH+w=;
        b=ZXk63xfJwNFahIMmZoWZo7UZgyUAGVKXma2U7bgcFCbRs4koEc3n1XUifx+0ApqGB1
         BOw0qajtKQalKYYvDFb0pqdav6EC2EeRIacM4qBpqNsOs55mIZj1h5GLOUiZajtW57XD
         9CHmom9Bsobun+KNTwt1Z1kbWjCBHHR2U0XViL/I4ARfC7k2yU1CqKufftIm7R7kXRif
         Ld+1BjtpZX0lJRwtByYzRxZ7PoNbt/tcrCLHk1VR8rNioFHdJ4ZEHeJbmTXw7uqcnBwp
         0xXRE7DrubPbHWlyv0zRMMrt7NFoQsO+R1Pv3tZ3g5uDIPT5BP515Y2xG+7/zl4r6sJH
         pxHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929584; x=1797534384;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MCGJxRGcg3/8CUhlPkGNj65FKVjuW+ig3CmWsMotH+w=;
        b=I9cO8wnqbBxNpzvE3QOQ3t7+sM+lewEM2MxK744VLD+rROQZ4MMF4ZQxdX2jQ/r4fs
         WbI5FuJ5IR3c5db5ihqSQ/KqRvfbZFOvygPcsbYir1li2bcZ8erpu1A3P5rFLXW9g251
         ALqGYD1eQeln6Kwf5czbkH/pqN1muPrgaitWTMuR+KgGwgBS/RYG+FLPvJcJwIUNsu63
         gw3JiVqVj34fXDCgQy+vk8IJ0UBnX6UrPPRVFx0girtZGKpDlBV2X622WgeXvjRc+9p4
         CV1pn5j7OWmJ8SYMw3whSGNWZ7Z7DnNUcHjbuYlKbCnx+JxNga9p4/KI3CHSct/IunGQ
         JYNA==
X-Gm-Message-State: APuU4Z8xGO2B1Ehj3+US0IoyoHWU2uaWH4PMwhA4XhrrhqQHDclCSwe/
	vvtPKvrkEXVieJ3g9118IyuQhvR0fzP+lC8BWfgSw7VgsbEjEvJF4vDtt9+T4NxownT+z34eP28
	irlAxAMEyPDlKgQ==
X-Received: from ilnt16.prod.google.com ([2002:a92:dc10:0:b0:549:da41:90bc])
 (user=jmattson job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c2aa:b0:55c:928:6a0f with SMTP id 5614622812f47-57fc6386640mr317257b6e.52.1796929584030;
 Thu, 10 Dec 2026 11:06:24 -0800 (PST)
Date: Thu, 10 Dec 2026 11:06:15 -0800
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
Message-ID: <20261210190615.1152287-1-jmattson@google.com>
Subject: [PATCH] KVM: x86/mmu: Use _sptep_ parameter in for_each_rmap_spte_lockless()
From: Jim Mattson <jmattson@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jim Mattson <jmattson@google.com>
Content-Type: text/plain; charset="UTF-8"

Pass the macro parameter _sptep_ to mmu_spte_get_lockless() instead of
hardcoding the identifier "sptep".

This currently compiles and works only because the sole caller,
kvm_rmap_age_gfn_range(), happens to name its iterator variable "sptep".

While touching the macro, also move the assignment to _spte_ out of the
if-condition and into the for-loop condition (matching
for_each_shadow_entry_lockless()) to satisfy checkpatch.pl.

Fixes: bb6c7749ccee ("KVM: x86/mmu: Add support for lockless walks of rmap SPTEs")
Signed-off-by: Jim Mattson <jmattson@google.com>
---
 arch/x86/kvm/mmu/mmu.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 842945fb18d2..3c43a5b563a2 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1349,8 +1349,9 @@ static u64 *rmap_get_next(struct rmap_iterator *iter)
 
 #define for_each_rmap_spte_lockless(_rmap_val_, _iter_, _sptep_, _spte_)	\
 	for (_sptep_ = __rmap_get_first(_rmap_val_, _iter_);			\
-	     _sptep_; _sptep_ = rmap_get_next(_iter_))				\
-		if (is_shadow_present_pte(_spte_ = mmu_spte_get_lockless(sptep)))
+	     _sptep_ && ({ _spte_ = mmu_spte_get_lockless(_sptep_); 1; });	\
+	     _sptep_ = rmap_get_next(_iter_))					\
+		if (is_shadow_present_pte(_spte_))
 
 static void drop_spte(struct kvm *kvm, u64 *sptep)
 {
-- 
2.56.1.987.g2ec0ab4260-goog

