Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771038;
	b=18MzAM2NdHrtCkr/l4tX59cgQl46A1yEzdjqwjK3yb4ZSAceIyRPrK7PMsp7kh9W+sNm
	 89ROTP7yr9CuUH+JKrVvAdMXvhLB0WroD5W3JTlzbPZvfbrk3QsBew/CdcaBHRZ1vrc+h
	 0wAn7sT7nMKotTiJblsu9uGHQST1ekzlArqFlGSvV8Zar4LqSSa6IRg6NCA1Qv/1nxmRP
	 ZF9WBamgPPKGB3RkXzbfs0osYBm6PiQuvL8MgFrmBhfTk1BbwUH9Rlqd/F0fQiuDxcd3M
	 mEvdA8WCpQvJvQG1JQWj+/oKUMmpBOGFhBzI0TjfwY5kJtovSmdTOA7yBlCC1uaN+AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=peE2uOvzaFQ8i3Fgs/Xc688UXnZasS1WRH+CkLb2h24=;
	b=ClBZROE0LdV0G2DrgfKB2+6lYRlftv3fy3UBIhO2sqTToKkDXgpDrc2NJ/z0uRdkHEoK
	 LtAGIUicbCZvuDPieZx00xMOvGWrRgI1MnbBNAsavRMtTC5Aq/eYKKwy3NwkZ+uqySqxM
	 0GxJK/mxYG3DTNl7jRCwtrzjgkUS70ovA1lRTDWBEPI7uOhwEICpdfb2jcRMkCy1oCLsm
	 ti/HyAiSXbRy9Zs12TbVmKceFtZsPG/fqHBhCwE1ZQkYDk3oLgXPocUc+6HLfRR8um0ud
	 UkiKZk5EaA4QNkf596+PbR2zagKe1z8Y8npkidNULmfsd0Ufp6uALxthzUOdjh8vRvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WvVE0qEh;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E55D606A68D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 23:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E55D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WvVE0qEh
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8642772b78fso136829a34.1
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 15:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771037; x=1797375837; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=peE2uOvzaFQ8i3Fgs/Xc688UXnZasS1WRH+CkLb2h24=;
        b=WvVE0qEhqiRlghlmfoVfbBxh/u1mfKWQe89ctSv9aKhgm/uZyRUoYitwpfTmWknRrD
         sk1bzr8q2fIWKJ4pZKG884xgFsQ2GHXUnXR9Lut3fKh/sjIkSeuVnEzvVNhMWroBTT3i
         qIcaVaky31ZR0aBuKa4OnaOhqymbg0fR8J329clCpZltkDXtIj3TqjNHuHmGrtupHDNP
         /t1SrIkYZooTWkT6rfUMReCVEn3LGz02+UDR8MTQkm+lmeqP2IRzkUzxCKYIlmtVHgZd
         JkPpnnlKrFUziDFvftz1SF+KQmHXv7sFCTKBVdquW2pn5K3QOBADPX6EOCvcEcfYC8Cj
         v/Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771037; x=1797375837;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=peE2uOvzaFQ8i3Fgs/Xc688UXnZasS1WRH+CkLb2h24=;
        b=Mr2RYSXFIMjupZ1Xmbpu0CJO4irsB9q65DfzjLy8ZUb/hcksi5TqUq7XSvvRQARQqd
         84Qg4B+77fP1djJWlXRt8AQTS3/Aiy6xBESoAZ0LFHlSH9FihQ8FN1wKBA/sp8u+icm2
         bXyOENyWkpQABmCCqmyk+YDqRHtFP7qlf4de/MggXmMp/5MFG48j99au7CH9nzvF8WRQ
         PSBW7c1eaJIWXDEPXy3Qe5u2QUdt/OKZ3/n2K7Ay2GtieuKaT9SdMqxIGZ66nvVGzzKG
         wIVxufifgu9urCxtfq2U6Z+tbYSVfpMpUKN74Wv3RZkrjjVraVnRsWo5d0AmxkbTGt6z
         6v3Q==
X-Forwarded-Encrypted: i=1; AL+hErG3Sn+8YmmVBYAorN4uAkU7ry7lh6DfP+G9wckBU4vZoMjBsge+FEPHB2aaMPk0ZblPNZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WJOKExfzZs2/7WFV2xjgQD3x1xUzfEXZjdi+VJSWuguFauk1N
	r1eqt9eyGIKR9RTNl1C/7UTlnyPTFXRn5mo1kiZAezoG/STd5OPYd6x7Ja/J+5fPN1BTG0gJvoq
	/AvPJUiuYa5nC7siy2nGSRNxrKA==
X-Received: from jabkq10.prod.google.com ([2002:a05:6638:900a:b0:624:4683:b9])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3a0b:b0:57e:6453:87cc with SMTP id 5614622812f47-57f93fc05dbmr759340b6e.66.1796771037209;
 Tue, 08 Dec 2026 15:03:57 -0800 (PST)
Date: Tue,  8 Dec 2026 23:03:53 +0000
In-Reply-To: <20261208230353.1005512-1-coltonlewis@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208230353.1005512-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208230353.1005512-3-coltonlewis@google.com>
Subject: [PATCH v4 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

kvm_record_guest_s2_mapping() unconditionally inserts a new entry into
both guest_s2_mappings interval trees. Parallel stage-2 faults on the
same IPA or retries after -EAGAIN can therefore insert identical
entries for the same nested and canonical IPA range.

Check mmu->guest_s2_mappings under guest_s2_tracking_lock before
inserting, querying mapping->nested.start to skip entries starting
later, and free the new entry if an identical one is already present.

Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/nested.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 3dcf2ea54873e..29ca039a90e9c 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -904,6 +904,30 @@ static unsigned long s2_mapping_to_nested_start(struct kvm_guest_s2_mapping *map
 	return mapping->nested.start & ~S2_MMU_IDX_MASK;
 }
 
+static bool guest_s2_mapping_exists(struct kvm_s2_mmu *mmu,
+				    struct kvm_guest_s2_mapping *mapping)
+{
+	struct interval_tree_node *node;
+
+	for (node = interval_tree_iter_first(&mmu->guest_s2_mappings,
+					     mapping->nested.start,
+					     mapping->nested.start);
+	     node;
+	     node = interval_tree_iter_next(node, mapping->nested.start,
+					    mapping->nested.start)) {
+		struct kvm_guest_s2_mapping *curr;
+
+		curr = container_of(node, struct kvm_guest_s2_mapping, nested);
+		if (curr->nested.start == mapping->nested.start &&
+		    curr->nested.last == mapping->nested.last &&
+		    curr->canonical.start == mapping->canonical.start &&
+		    curr->canonical.last == mapping->canonical.last)
+			return true;
+	}
+
+	return false;
+}
+
 void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
 				 gpa_t nested_ipa, size_t map_size,
 				 struct kvm_guest_s2_mapping *mapping)
@@ -924,6 +948,11 @@ void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
 	tag_s2_mapping_mmu(mapping, mmu);
 
 	guard(spinlock)(&kvm->arch.guest_s2_tracking_lock);
+	if (guest_s2_mapping_exists(mmu, mapping)) {
+		kfree(mapping);
+		return;
+	}
+
 	interval_tree_insert(&mapping->nested, &mmu->guest_s2_mappings);
 	interval_tree_insert(&mapping->canonical, &kvm->arch.mmu.guest_s2_mappings);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

