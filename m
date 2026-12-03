Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306663;
	b=IjriOx6cho1oP0VDfcF7Xy33Y2uRSr75GWyZ5IFlaApM35wqEIg4uA8/jNfScxavrDKB
	 h1w5HByeKzurBdYroYPKfLRmLg41HA/m/arDSinPei/BGtKRMpYOUgjiJTQcL1T2CZ6Pu
	 KiLDlL8m+bl0x38JhSQUxqE9f0KQu2sU6qBTYNRm3+6X7bt6tonfN46iwQ0OX1Doqm+Ly
	 8xKtKDrRkOrQSY/z68mSnXEJ0WsKnDeR6GqFB9ZyKNI6liMP42mc/BVsu4/34S6+n6T7e
	 4xXaZqeT0hNBsA6NulVOdsu2xQLel+cc1Imz9QLNEuMcatwdUbsL8cJ/G/AgoI3Rblw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3e3Mcsi+3XFHsa1DMZwb6SdtvsFfh0tlFSZFPudF3gY=;
	b=EIdoN3K0hkKnffj07Nc3gXUT2eMRcN3QbBmmEsmXYUe3vNmQFiOimEl4Mdwb2E1ugse+
	 An9GiM3mW65zVPUvdin//P6ZJnikYJ2+BYbZrVhWWGT4yqVIPZ3y6wXcJ7q1CrG3bLSAc
	 0SzenSrukfAIrU90knTrI+8n0d2lYklhN7hyu7rfCAaDRtWixhWHZdRYQTPGLsIlhQm3l
	 f3vvQTfEsEyfggzTUQS2IRWk8BTFRwBdx05ih8Ie3+T4DFcGV6DS+Vz1/t2yx7mq/4bM7
	 TsIVREz6OnLaTAdft+yMATsQEiXKFee0SEfM5P15CTcTlND8SVkxx7KnsezrhwbkjPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ObtSTv/p";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF778606A322
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 14:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF778606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObtSTv/p
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so9023337a91.3
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 06:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796306662; x=1796911462; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3e3Mcsi+3XFHsa1DMZwb6SdtvsFfh0tlFSZFPudF3gY=;
        b=ObtSTv/pXX8ddkgrPQIFrTWasSj4jxy0+T6JX87y7FBgnkAtVjegAIODKm6itbbDkM
         Fx9xiGMliZX/nSD4E/BhN1aZe7PfjpQ0ZZUomRJxs0dGvFw1oolU8L79o3FgfC18TL3e
         EeAq15Pkz4Pri6VeAkSc5QpbZV45UmACzb9HxpqVFvtzM/OpS0xDVS4ILqb3tKmHCVEF
         z8PQPvWFUBjDlLyoM315cl9KvZ3Vu48v4aXUtxtpQqrzsv3ZunloY+gzHdyx9Zq6jM4I
         Zc4KodPkx5+hUAMKrMUJaA9RMm6qmAVu7AJD2hbIs6w8O4MSwu4yVbxaYhseLDmUrIei
         Vf5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306662; x=1796911462;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3e3Mcsi+3XFHsa1DMZwb6SdtvsFfh0tlFSZFPudF3gY=;
        b=OZsSBFa9AbFUcZGUn1N61V9c1ONUnmrYpggTHCL48LxpZVfsAK0pVK2DyZMs2gkOm9
         qEfqVSKGq2XvEFnNof4mT7bCZWoq4C9vBcgf7ws3obdqWi6MSoZ6zfh/feTdq+hqslsI
         o5ethWEijYiGHJENHNiHf8fpPAzaDemIBV2HR09t3qr6XuJ2KmlfVAoqLv8OS4CO3Y+I
         D15jugY3WZRDnSOoK+vdxJvshlAoB9xIalOsaG1uhPzix2MsJddAfDmBnu15jvEPnQmK
         +fqRMUE4TI4IV1Ke0EpuOOFfZuLyBZhmKwVdXxTYui75kzrTepF5GeKmeGeBb09rSpgJ
         HjlQ==
X-Gm-Message-State: APuU4Z8S7Zo2aM/weJF/kxr2zH8MY7Fz16/vH5efmEbOpY/VOOFvtoL2
	SUTrILHSNBcFLQ0fHQbD0A8RlurKxZOSXaf0/qfKAiwzts8jBJXy130P
X-Gm-Gg: AZFdTZdgwF+B0NaLeiw5LxgRVmWh07FOPI1qWoq5H1rznZwE5A0vFAWosYDy36tWXwt
	srMJ6n97GkOxtK1p/IKPyNrBLCNH0GPimR/8Ib47OCdbIWr4ulEaXKuTka1SmibNtg2MQkFHHBH
	xk6hQFj8Ma4LG+kvqY1dwcs8xLD4oXJLbGg2kbN/tHuVp9w4hjQ/QsFzn80U2VGOzBn12fvFJ6V
	qcIBSehiXhllLxDr+DecdrK9FEwP1oLZCuke89oU5/SFnHRMflwYs4+RmghZIab+8uQptusCINI
	af/3U28kMbms3/IJ4WpZXRKLEJCdLHXkhdXn5ZTybQrEdDvtmMWLhBd3JjZe423AawSJzxidD6o
	WZ+5CpzSi+kQ2fKGA19/AJAaCrbXsvH9auMn9TJoUba65ECUAuJXrLwerhK8hgXY+Ls/2fhMfWc
	Y8X228UYu66MD3L/Yo7F3kWAMKwt/Ui/BIvBOUxAReGk/lsKvIkDLQtJJHIsVJv0QsEb+rGv1jc
	D3+ZnpvIxFpAJ3LOePsSAk2rNHDWOk69yolw8IfQRZTgx+yZTCsyZZ6mjzJo8D1Evvocc6sNxG5
	kRj8A1Ld6WCUWbWoVOHkrdIDRuIS/Stb22EkqD8cRDftBNiI1rxq4X99eWAHEoYO1XzScGTOhNG
	ZQrOAFVm0ZzEahCWRi2NsbLsjSo35uEUIMs/lnJaGmUg0l8lwpw==
X-Received: by 2002:a17:90b:39a7:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b41c9b2d4fmr44182420a91.19.1796306661987;
        Thu, 03 Dec 2026 06:04:21 -0800 (PST)
Received: from [127.0.1.1] (M106072044160.v4.enabler.ne.jp. [106.72.44.160])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce0ea3d3402sm7873077a12.14.2026.12.03.06.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:04:21 -0800 (PST)
From: Krzysztof =?utf-8?q?Wo=C5=9B?= <krzysztof.wos@gmail.com>
To:
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] KVM: x86/mmu: Zap collapsible SPTEs on ranges with active
 invalidations
Date: Thu, 03 Dec 2026 13:51:59 +0000
Message-ID: <179630591906.459399.8619305795048760319@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Fall back to zapping a collapsible non-leaf TDP MMU SPTE in
recover_huge_pages_range() instead of promoting it in place when an
in-progress mmu_notifier invalidation overlaps the candidate hugepage
range [iter.gfn, iter.gfn + KVM_PAGES_PER_HPAGE(iter.level)).

Under host_pfn_mapping_level()'s documented contract in
arch/x86/kvm/mmu/mmu.c, installing a new mapping from the returned host
mapping level requires holding mmu_lock and ensuring no mmu_notifier
invalidation is in progress for the target range (or already holding a
valid mapping covering the entire range).  By contrast, using the host
mapping level solely to decide whether to zap an entry is safe even
during an invalidation.

Because tdp_mmu_make_huge_spte() synthesizes a huge SPTE as soon as any
single child leaf SPTE in the range is shadow-present, having a present
non-leaf parent SPTE does not guarantee the absence of an active
sub-range invalidation on sibling GFNs within that hugepage.  If
kvm_mmu_notifier_invalidate_range_start() zapped a 4 KiB sub-range and
released mmu_lock while mmu_invalidate_in_progress remains elevated and
before the primary MMU updates or splits the host mapping, in-place
promotion can transiently reinstall a huge SPTE over the invalidated
sub-range.  For non-THP huge mappings where no subsequent full-PMD
invalidation fires from __split_huge_pmd(), that stale mapping is not
re-zapped before invalidate_range_end().

Factor the locked [start, end) invalidation-overlap check out of
mmu_invalidate_retry_gfn() into kvm_mmu_invalidate_range_in_progress()
in include/linux/kvm_host.h.  When an active invalidation overlaps
[iter.gfn, iter.gfn + KVM_PAGES_PER_HPAGE(iter.level)) in
recover_huge_pages_range(), fall back to zapping the collapsible
non-leaf SPTE (SHADOW_NONPRESENT_VALUE) instead of promoting in place so
host_pfn_mapping_level()'s contract is honored without leaving pages
permanently fragmented at 4 KiB after the one-shot dirty-log disable
pass.

Fixes: 13e2e4f62a4b ("KVM: x86/mmu: Recover TDP MMU huge page mappings in-place instead of zapping")
Signed-off-by: Krzysztof Woś <krzysztof.wos@gmail.com>
---
Changes in v2:
- Fall back to zapping the collapsible non-leaf SPTE instead of skipping
  with continue when an invalidation overlaps the hugepage range,
  avoiding leaving unaffected pages in a merged invalidation bounding
  box fragmented at 4 KiB.
- Factor kvm_mmu_invalidate_range_in_progress() into
  include/linux/kvm_host.h and reuse it in mmu_invalidate_retry_gfn().
- Clarify commit message regarding __split_huge_pmd()'s nested full-PMD
  invalidation on THPs versus transient re-installation and non-THP
  sub-range invalidations.
- Link to v1: https://lore.kernel.org/kvm/179628525375.378593.18062933948337352088@gmail.com/

Build-tested on x86_64 (GCC 15.2.0) with W=1, CONFIG_WERROR=y,
CONFIG_KVM_WERROR=y, CONFIG_KVM_INTEL=m, CONFIG_KVM_AMD=m,
CONFIG_KVM_SMM=y, CONFIG_KVM_XEN=y, and CONFIG_PROVE_LOCKING=y.

Base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

 arch/x86/kvm/mmu/tdp_mmu.c | 18 ++++++++++++++++++
 include/linux/kvm_host.h   | 23 ++++++++++++++++-------
 2 files changed, 34 insertions(+), 7 deletions(-)

diff --git a/arch/x86/kvm/mmu/tdp_mmu.c b/arch/x86/kvm/mmu/tdp_mmu.c
index 44dad106f..af05a91b6 100644
--- a/arch/x86/kvm/mmu/tdp_mmu.c
+++ b/arch/x86/kvm/mmu/tdp_mmu.c
@@ -1800,6 +1800,24 @@ static void recover_huge_pages_range(struct kvm *kvm,
 		if (max_mapping_level < iter.level)
 			continue;
 
+		/*
+		 * If an in-progress mmu_notifier invalidation overlaps the
+		 * hugepage range, a subset of child SPTEs may have been zapped
+		 * while the host mapping is still huge, making in-place
+		 * promotion unsafe.  Fall back to zapping the collapsible
+		 * non-leaf SPTE, which obeys host_pfn_mapping_level()'s
+		 * contract and lets subsequent faults rebuild a huge SPTE once
+		 * the invalidation completes.
+		 */
+		if (kvm_mmu_invalidate_range_in_progress(kvm, iter.gfn,
+				iter.gfn + KVM_PAGES_PER_HPAGE(iter.level))) {
+			if (tdp_mmu_set_spte_atomic(kvm, &iter, SHADOW_NONPRESENT_VALUE))
+				goto retry;
+
+			flush = true;
+			continue;
+		}
+
 		r = tdp_mmu_make_huge_spte(kvm, &iter, &huge_spte);
 		if (r == -EAGAIN)
 			goto retry;
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index fe300a22a..e41136ae1 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -2196,9 +2196,8 @@ static inline int mmu_invalidate_retry(struct kvm *kvm, unsigned long mmu_seq)
 	return 0;
 }
 
-static inline int mmu_invalidate_retry_gfn(struct kvm *kvm,
-					   unsigned long mmu_seq,
-					   gfn_t gfn)
+static inline bool kvm_mmu_invalidate_range_in_progress(struct kvm *kvm,
+							gfn_t start, gfn_t end)
 {
 	lockdep_assert_held(&kvm->mmu_lock);
 	/*
@@ -2214,13 +2213,23 @@ static inline int mmu_invalidate_retry_gfn(struct kvm *kvm,
 		 */
 		if (WARN_ON_ONCE(kvm->mmu_invalidate_range_start == INVALID_GPA ||
 				 kvm->mmu_invalidate_range_end == INVALID_GPA))
-			return 1;
+			return true;
 
-		if (gfn >= kvm->mmu_invalidate_range_start &&
-		    gfn < kvm->mmu_invalidate_range_end)
-			return 1;
+		if (start < kvm->mmu_invalidate_range_end &&
+		    end > kvm->mmu_invalidate_range_start)
+			return true;
 	}
 
+	return false;
+}
+
+static inline int mmu_invalidate_retry_gfn(struct kvm *kvm,
+					   unsigned long mmu_seq,
+					   gfn_t gfn)
+{
+	if (kvm_mmu_invalidate_range_in_progress(kvm, gfn, gfn + 1))
+		return 1;
+
 	if (kvm->mmu_invalidate_seq != mmu_seq)
 		return 1;
 	return 0;
