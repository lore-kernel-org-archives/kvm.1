Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798434358;
	b=FmBkVPGSxiksogRs8sgWvxl9I9HsSnRBEYnEz/Mm7uQYHhyc9MMaZ6mnPwDj87au5OEA
	 omKY+Yu8IK8Rd7uus16w4KavoeDJHyw+Vzp31o/4LPrjBfRjDWdugvOCXQzjIC7xBLqBT
	 HaSuIZygx8a//MW+f+7889IWRO4j0pujLSwar5dr+ha812ioGS8bPz9BMGWwROVpwbjEG
	 AKsB345y36mEknOOaGIOi2gj4S2eNimJxTdRnkF/zU5u4Sk6gHtU8CRGbYb8jQIDJ5f95
	 fJ4qd9o7TguvqUPr/gqUghNuOIrpH4t6ZIqsgeXWmT8efpkyJxSPXnfvUSCjuP0vOhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798434358;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dr3rtTvI4KYS89gVOcU8kbBr9MuRqWRkfyEPO18yyXo=;
	b=AHXe1W99iyEITY7WNevT4mGQGvOplSr4LavcttiG0r9StSAV+dn3RfL9HuGV7LpoXY5F
	 5guzdR97HRSVkz/wtikqquCwbX9afePOkYFSns+TxC4Z6VUkNxibF62cXL6AcNJt4CYyC
	 9G8lon2poPY1dY9SkV4v4q8401SHUefpoqBJUq32RSjHlC9bHKbjTODyRx9tjr42OhAfF
	 YV4QDbj7eO2FjeMAAQAcde/LjlAtEhl5INMOY32ceK+ij5ADGR8bM9EmbL30XQtt+pAKb
	 2/SoWaN9VRaaM6mefN2C/9q65Nk1TUi69lj2iPh8hCB3QvXffQxuOSsahjU9gnwG+Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	arc=none smtp.remote-ip=109.224.244.25
Received: from mail-24425.protonmail.ch (mail-24425.protonmail.ch [109.224.244.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4811606A31F
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 05:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4811606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=a63xwmgwsve53dnnu2omwj5poq.protonmail2; t=1798434354;
	x=1798693554; bh=dr3rtTvI4KYS89gVOcU8kbBr9MuRqWRkfyEPO18yyXo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=RhdPgbEkxL6UOsrTIobgMfa4MHTm/fDT2UJ1cg9+A0MGOYx5v+EtpIzxGPZ2VFJ9S
	 a2BdsynEoxG6inPo/G6SegrM4WQ26UBWiaqZ/0dZEtY4SP+Dze2codUZFWrOWSjXaf
	 l6En5iX4NkLbym+hWuGpqSz+pfLsIWIWKK3/7fajTrSsNajwpY1FLsPN7qUK+9kINX
	 3IusrkxHcgc20KxK8pUNm0ia+UOAEj0s1eLyWVtce6W89VBSJl6tCs4V7DPcfbBA7Q
	 sLfwuLBZoqhVWBctMBh5bLHt4T5zHRlzcWEBMYTJeF03vA2uxCfq3xtwkxPMKi3J1V
	 95ECwNvfswQzg==
Date: Mon, 28 Dec 2026 05:05:48 +0000
To: "seanjc@google.com" <seanjc@google.com>, "pbonzini@redhat.com" <pbonzini@redhat.com>
From: Yuma Kurogome <yuma.kurogome@proton.me>
Cc: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] KVM: x86/mmu: Don't eagerly split huge pages that are being invalidated
Message-ID: <40x2LAZjIf4hFW2_cA5cB-ZzdnnT6a8Oy6ueB43WQCn97L0HiLdpE30IacCR2fS2W3aBmb0NNOkmBGA5kY-cZBfL4Odq-93-IEoutzZyyfw=@proton.me>
Feedback-ID: 204489101:user:proton
X-Pm-Message-ID: 88b3e69bebdcb52830074d500936666efa319935
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Skip huge pages that overlap an in-progress mmu_notifier invalidation when
splitting huge pages in the shadow MMU.

kvm_unmap_gfn_range() walks the rmaps from 4KiB up to the largest level,
and may drop mmu_lock along the way.  If a huge page is split after its
4KiB rmaps have been processed, the invalidation sees neither the new 4KiB
SPTEs nor the huge SPTE that they replaced.  The SPTEs then outlive the
invalidation.

Splitting is best effort, and huge SPTEs that weren't split are
write-protected afterwards.

Fixes: 548f87f667a3 ("KVM: x86/mmu: Honor NEED_RESCHED when zapping rmaps a=
nd blocking is allowed")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yuma Kurogome <yuma.kurogome@proton.me>
---
 arch/x86/kvm/mmu/mmu.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 9a5c13e67536c..37f9bdc88cffc 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -7505,6 +7505,7 @@ static bool shadow_mmu_try_split_huge_pages(struct kv=
m *kvm,
 =09struct rmap_iterator iter;
 =09struct kvm_mmu_page *sp;
 =09u64 *huge_sptep;
+=09gfn_t gfn;
 =09int r;
=20
 restart:
@@ -7527,6 +7528,21 @@ restart:
 =09=09if (sp->role.invalid)
 =09=09=09continue;
=20
+=09=09/*
+=09=09 * Don't split huge pages that are being invalidated.  The
+=09=09 * invalidation walks rmaps from 4KiB up to the largest level
+=09=09 * and may drop mmu_lock along the way, i.e. it may have already
+=09=09 * processed the 4KiB rmaps and so would never see, and never
+=09=09 * zap, the new SPTEs.  Splitting is best effort, skipping a
+=09=09 * huge page is ok as it is still write-protected afterwards.
+=09=09 */
+=09=09gfn =3D kvm_mmu_page_get_gfn(sp, spte_index(huge_sptep));
+=09=09if (kvm->mmu_invalidate_in_progress &&
+=09=09    gfn < kvm->mmu_invalidate_range_end &&
+=09=09    gfn + KVM_PAGES_PER_HPAGE(sp->role.level) >
+=09=09    kvm->mmu_invalidate_range_start)
+=09=09=09continue;
+
 =09=09r =3D shadow_mmu_try_split_huge_page(kvm, slot, huge_sptep);
=20
 =09=09/*

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
--=20
2.34.1


