Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319981;
	b=RuECujRcB2V0HMCN8b6OGcHm6bNzOlIi9hL0UGWIoh5yCnUEEuJof7V9D0p3HIYdDMGD
	 WBeS+J4fIXwpQGvrBwA2c3iW91vrBeM4iOz+uOkPkktk8/KN4ypPdDexS/zzr6Rb/6Q9f
	 N8D5qy65BrHUTCrQirFGaOmADSNTmnO1O+O5DTZjt6MmZaL1qlfEgWG5EYoOl9gsbn3ZR
	 8QcIwrXSq7FJ8Nuki5lmnx+JeWhu8XvWkNpdsYrfaYGaQhfFiH6Dl/e0KC+MiMS44lkbf
	 bbNiZ6rqFEZ1SZUSS1C5C+z724160+9nomH0rZ8a0jD/mT9uGbVekN0hcZyJXThyclw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XXLvFEr2XaI5u/TQFWsjkt1Y4X5e5vy8ypAi6lkcVFQ=;
	b=DWaPiCZl7kH88ESFYQ2ElYHnssEKZpbzJ40gLNjdn/Tva4ao07GWetII3bFBTFoJ3/Yc
	 Dax4KhWB4ePdC020FETs5E7Epm/Fb83LT1/pPpar+ckeT/PjWoN5dDIZSys4mdCu+gBF+
	 M8Va67PCGz96UTSesDVtntNBSlJ4naPhdabZW+ax5NaHtTsgCCMXnFz/z5fJqBG2FTg2K
	 uw/yfox1KqwH5ClE7N1jxfr8zda+WlfkNJxTHr6QjgPHS2OLhhry+NufJaSJRTvS3pT78
	 QRpJG6s+lLrw61ODRAgM0KxGA6XBbacbajl++YmqBHIQaYy5VT5K7j1CoHg+NV28BMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsTivITv;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8D6606A324
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 21:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF8D6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsTivITv
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f14dee8137so1374179f8f.0
        for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 13:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319979; x=1798924779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXLvFEr2XaI5u/TQFWsjkt1Y4X5e5vy8ypAi6lkcVFQ=;
        b=jsTivITv0SECjrt182Zznc2Q/fQjIFFRvPPo/hVv7IneMuM/jfde3jsebmJaVQb9Ke
         N+VZqM2iG3qSnj8f9OTMME7YZya5Ax4YUegHXBdwU6K9TBuxcXetJz9hCxwClP3PBlV/
         o+0Q331P7U9TaBx7yfMkaFb+LzC1CmAm4yTwkPkQbV/i1bRzLU5aJZWeqa8j80X5EmiH
         q8kCtj2DW0vXkkMAf0QP+2J8N+bvdRKHmMLEvOGJLojAeS2V3g25Sox+Gmzpr73NwmVO
         2c+3XKGq4sX5ttziwEZ9X0/WTX45e7qtAGLKVqyRw3SmEnXojBpoKFTbW3COAB6vdAk2
         SWDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319979; x=1798924779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXLvFEr2XaI5u/TQFWsjkt1Y4X5e5vy8ypAi6lkcVFQ=;
        b=S6ZIjQLT+f2/KNn/qr83hUfpvZ2y/42J5gDj8Cn1N/yYEa5LH9mfUlfLGd3XJGzZWo
         K/u9A6mpC3S/pg7jCsobZIDox4N5a9vsJj+i/CzthQKBQefgcKmTI0R7G8SKvsL3pjGz
         pVfKDFuRw6jvuMy99RO5eqrpsCd/2rh911MxNtIKt0ElHGwBZ3oeywDw0i30RUjmT8Dy
         i8aFWrEdpdMPe/l67p3oVG/4kTJ0OUiyuJtz8ABZ1QKwuyUjp+6pR+7p27pFBkecMN9z
         xbyx6d0wOfX2EBMskZ0jtP/Ucozdo9WgPE+2QzW3N+wv44/BcxHyTC0A0zcj7c4+JpCV
         AVFg==
X-Gm-Message-State: AB4q+uF3hNQHUX0V/gkJLzhv+SqbVuBAMrPoFQLPD/OmFeb3sDsHCSKm
	t+di3mPCwyXv7HzXKwLENgxK70vr/HQV1ns7GMircKK44L6Y8zjS5t4j
X-Gm-Gg: AZFdTZe7C6uVERKZv0uJO3akrAPkUF555RmqzwdUwYuj6nD97ugsPhBz4sby+5JVNKc
	PW0Wmyq5jwDP6vS9NMV8bgkf1jPaIQdpO4TdpqQh6la9P1D5zpFtK2IMu5GWm8hCrW0bXLlMge5
	EOgIOEwjJtlIsMht35ro1r9nGbDI8NUOztsxvpBgkLN0ZwtNpto/8r/yBrmpHHbFRRD9TDDJQN4
	+C+PSrVGxqMw2YjvWtIJIL3IWWbC6eBI6eiqrbqPHx/sDTRHvtbTBS3ysN9K9A0gK75MAgPXout
	7+r+wXxleSsthprENmtApXZoRrrINdXRIM2PwXSlqPCTGl1/Afh0LKNdEtXLcdewmMNjmNZrsP7
	gZbRV6XlGlCtdviV/aTBKLOdXYi/UkSuKQBE/OSPsNfWVOlgt5ToiX0G3bEjwBoO7fFxT5aOuJ0
	o00nHbULoa8Dbcaz/jY8Z/waZGfhtSqhEBFBixKBMXpu5K3gNdeR+rMQNWEU4u9LKkKDdZ3AbjU
	vQjal5KOUBWeWZdO13J8MyS84zJZalKMXRblGNbbrUZwPb2de35gRNfk0gTQT8ykwo3qYItcZdl
	N1wmbyFRdyhfOtTLRi138AgTG4XoBfvsNHcY5pAPNaFKwxOSz6Q72mdCxM29yRdnGPp3/24XCIQ
	ys404GCqiEf2ifcyWJ29F8Su6ELVotCE=
X-Received: by 2002:a05:6000:2f89:b0:4ef:e174:88e2 with SMTP id ffacd0b85a97d-4f00dee9eb6mr24415274f8f.23.1798319979451;
        Sat, 26 Dec 2026 13:19:39 -0800 (PST)
Received: from localhost.localdomain (93-38-67-64.ip69.fastwebnet.it. [93.38.67.64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm50850549f8f.17.2026.12.26.13.19.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 13:19:39 -0800 (PST)
From: Guido Iaquinti <guido.iaquinti@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guido Iaquinti <guido.iaquinti@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] KVM: x86/mmu: Reload PAE roots if a nested NPT PDPTE has changed
Date: Sat, 26 Dec 2026 22:19:24 +0100
Message-ID: <20261226211924.49393-3-guido.iaquinti@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226211924.49393-1-guido.iaquinti@gmail.com>
References: <20261226211924.49393-1-guido.iaquinti@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

KVM doesn't write-protect PDPTs, and reads nested NPT PDPTEs from guest
memory on every walk, i.e. a nested PDPTE can change after KVM loads the
PAE roots.  FNAME(fetch) assumes that the PAE root for the faulting
address shadows the page directory that the walk went through, but never
checks it:

 - If the PDPTE wasn't present when the roots were loaded, the PAE root is
   invalid, the shadow walk can't reach the target level, and KVM hits
   KVM_BUG_ON(it.level != fault->goal_level), killing the VM.

 - If the PDPTE now points at a different page directory, KVM installs
   SPTEs derived from that page directory in the shadow page of the old
   one, which other PAE roots may also use, i.e. the shadow page no longer
   reflects the page directory it shadows.

Free the roots and retry the fault if the PAE root for the faulting
address isn't valid or doesn't shadow the page directory used by the walk,
as is already done for dummy roots.  Note, this relies on the walker
rejecting PDPTEs with reserved bits, as KVM never shadows such PDPTEs and
would otherwise retry the fault indefinitely.

Found with property-based testing; fix written with an AI coding assistant.

Fixes: e4e517b4be01 ("KVM: MMU: Do not unconditionally read PDPTE from guest memory")
Cc: stable@vger.kernel.org
Signed-off-by: Guido Iaquinti <guido.iaquinti@gmail.com>
---
 arch/x86/kvm/mmu/paging_tmpl.h | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmpl.h
index 53cc1720b405..0cf0d97dacaa 100644
--- a/arch/x86/kvm/mmu/paging_tmpl.h
+++ b/arch/x86/kvm/mmu/paging_tmpl.h
@@ -704,6 +704,25 @@ static int FNAME(fetch)(struct kvm_vcpu *vcpu, struct kvm_page_fault *fault,
 		return RET_PF_RETRY;
 	}
 
+#if PTTYPE == 64
+	/*
+	 * Similarly, load new roots and retry if the PAE root for the faulting
+	 * address doesn't shadow the page directory used by the walk.  KVM
+	 * doesn't write-protect PDPTs, and reads nested NPT PDPTEs from guest
+	 * memory on every walk, i.e. a PDPTE can change after KVM loads the
+	 * roots.
+	 */
+	if (vcpu->arch.mmu->w->cpu_role.base.level == PT32E_ROOT_LEVEL) {
+		hpa_t pae_root = vcpu->arch.mmu->pae_root[(fault->addr >> 30) & 3];
+
+		if (!IS_VALID_PAE_ROOT(pae_root) ||
+		    spte_to_child_sp(pae_root)->gfn != gw->table_gfn[PT32_ROOT_LEVEL - 1]) {
+			kvm_make_request(KVM_REQ_MMU_FREE_OBSOLETE_ROOTS, vcpu);
+			return RET_PF_RETRY;
+		}
+	}
+#endif
+
 	for_each_shadow_entry(vcpu, fault->addr, it) {
 		gfn_t table_gfn;
 
-- 
2.98.0

