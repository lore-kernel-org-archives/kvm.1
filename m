Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771038;
	b=JEes0FEb3Z94nHjmle7iDLsSFpDe4BQB3s3Xq7Iz9u+UB/rNYzgGOImkeYVqjpPUwkDg
	 YVS0e1h5BZWMSMV/63tORmrdehgKTM9wytLOn3FTOu4Y4XUfpNUsnunKCRPGB9dinmUZp
	 8gayZU5VfZrR+8H3wmZ+379Fago5eMnmlEMypbRYXEcZSTqpEbg6yqGiz6s+ClyjHU/J2
	 kWnbWb3zU6LTJdN+NeODp4k97HfAn846t7N4x6IJxN6w2b4cWLB/ig0mMH6v6GZaJ7dmu
	 CaFazpj5tnDjgQw0D6JJBcaryAmIRdrRKvlp29GmGP91DaWPez4RlvRTJhL2T/Gc/gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GQ9S4+/waKL6LNMXlY5vw/LvmD6dKujTXaeyC/6pk90=;
	b=N5F27+uZ8h7tyJ/B4DJxDs0dn1RrGKwT4yoGfNGkfyPlqxjtyoidQyBsz3W5GQb+lKR3
	 dysk2fx/h1xnRRfeXBYguIEwdRDpxwnGAxpQTz4hPVTAoSR7i+UhE3YhtJl/zxR+DHbA4
	 w+leA0EWeK7LlWfykPg2brQ5E6gCDe6XUesNP6FnDbZWT9tHvH1eQyOgqJ+Mr0KffrCGb
	 O17xjW+5qNhuj0NPW+eszYhl8npBUyRbTATX3YQfUVVEqIloZgwK3RR1cOh5kUBKjsOYP
	 Ai9I6FJRQx1SKkk0YnA20Pr57IdDSlss4xELhXovN0v3jafW63RDrEwJxhELRPaMvvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpLegwii;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3722606A32F
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 23:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3722606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpLegwii
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4dab94dc3e7so446391b6e.0
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 15:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771037; x=1797375837; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GQ9S4+/waKL6LNMXlY5vw/LvmD6dKujTXaeyC/6pk90=;
        b=HpLegwiiviEuyLCVmla+R6PdRMqiBwowatoZ87YIoO7PNk56mrnzNNZ/4zVYZxuTwk
         MAxnZPd68zA8LHfqtbztnswY3bHepjGiZTVxDt4Bv7oBDut7moGH5JBWVPmMo6hG8Gr1
         wbM0/VkI8NUxSvQ25EfVCyq+s6bWFwp2mfJXkSzwAd/owtWw3cNhYLm/TdcMrq117u/V
         gCFAKBgkw+pVg0tovZi2XgaoYX+7MJt9lpW8oWj3gjYUwpHfoaW3YLzhYr3+4Vf1yTWT
         S9Re+vOdk6DHdCwaCdhdTuVqM32S3ispO+vx+b8Hueq4tNXlu3kwXuionCPeNsS8S9uk
         Xi1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771037; x=1797375837;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQ9S4+/waKL6LNMXlY5vw/LvmD6dKujTXaeyC/6pk90=;
        b=epGh4uboPW45dP4yhI+CoqM1hJ6r8NJP6bUnak1kmw/A7RO25IwsPsuhURZXFWn6Zf
         +6f2/BhPtBuYh5/UVojOOQ9T43F4SuqfuVNSeSKWT9jeO2HLf0JSWJVdVn7iMHZ+f3i0
         Ha6p/HaGOlYfgGDa5K1K+BcYjskKvT8LZa1SHmZTjobtXeR8KxVvnumVfU+OJ7ICb6iU
         lUg3PGX8Mr3t/IfKMEMqnuWHIVh+1pIs6p8ajLbIo+yBTw7k8FoJp2Aqrx8bkxOKrP/I
         S2D0rOuL4UJkUytHt6X8xMKteSIhSc0z75DgeeFGOIwzOcanm4VRIlyzXObWlvUdXXpz
         iQSw==
X-Forwarded-Encrypted: i=1; AL+hErGQTIc0phjEVw4b9xBlfarrKPs6BxZ/xwxoBy2mNWyU23gdebENvDUdvdUGAgGrNAoi/1E=@vger.kernel.org
X-Gm-Message-State: APuU4Z83PN+l7NfvPf/naqp9uzSe1vM7HFyx14YaRjGB0GOqYk5SJbLv
	uL8m8MQ/xE0PXRaR9OaX5gEvCzkemKn2yP6rmJorn4L/ZQkkPsGLbQhA7yXivsHuRXhLN+syatQ
	Pd8HcGJjtvQbv52g9Se4qnPAdQQ==
X-Received: from jats9.prod.google.com ([2002:a05:6638:2589:b0:619:e71d:8104])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:e84:b0:4bb:ac05:9ebf with SMTP id 5614622812f47-57f93e2dd00mr746444b6e.14.1796771036473;
 Tue, 08 Dec 2026 15:03:56 -0800 (PST)
Date: Tue,  8 Dec 2026 23:03:52 +0000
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
Message-ID: <20261208230353.1005512-2-coltonlewis@google.com>
Subject: [PATCH v4 1/2] KVM: arm64: nv: Remove unmapped guest stage-2 mapping entries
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

kvm_pgtable_stage2_unmap_tracked() can be called with a size smaller than
a tracked block mapping (for example, from a TLBI RIPAS2E1IS range or a
TLBI IPAS2E1IS with a 4kB TTL hint on a 2MB block).
kvm_pgtable_stage2_unmap() clears the entire block in the shadow stage-2
page table, but kvm_remove_guest_s2_mappings() only removes tracking
entries fully enclosed by the unmap range, leaving a stale
kvm_guest_s2_mapping entry behind in guest_s2_mappings.

Partially overlapping entries cannot be removed unconditionally, because
the tracked range may instead contain smaller page mappings in a child
table (such as under dirty logging) that remain valid outside the
unmapped range.

On a partial overlap, look up nested_start in the shadow page table with
kvm_pgtable_get_leaf() and remove the tracking entry when no valid PTE or
child table remains at its tracked granule size (!kvm_pte_valid(pte) &&
kvm_granule_size(level) >= map_size). Since kvm_pgtable_stage2_unmap()
has already unlinked any empty child tables, a single lookup at
nested_start is enough to tell whether the entire tracked range is empty.

Fixes: 5491980c1a41 ("KVM: arm64: nv: Track guest stage-2 mapping removal")
Signed-off-by: Colton Lewis <coltonlewis@google.com>
Reviewed-by: Wei-Lin Chang <weilin.chang@arm.com>
---
 arch/arm64/kvm/nested.c | 37 ++++++++++++++++++++++++++++++++-----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 78d5b18dbd2d6..3dcf2ea54873e 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -928,6 +928,27 @@ void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
 	interval_tree_insert(&mapping->canonical, &kvm->arch.mmu.guest_s2_mappings);
 }
 
+/*
+ * Each tracked range [nested_start, nested_start + map_size - 1] is aligned
+ * to one host stage-2 granule. After kvm_pgtable_stage2_unmap() unlinks any
+ * empty child tables, an invalid leaf at or above that granule level means
+ * neither a block mapping nor a child table remains in the tracked range.
+ */
+static bool guest_s2_mapping_unmapped(struct kvm_s2_mmu *mmu,
+				      gpa_t nested_start, size_t map_size)
+{
+	kvm_pte_t pte;
+	s8 level;
+
+	if (!mmu->pgt)
+		return true;
+
+	if (kvm_pgtable_get_leaf(mmu->pgt, nested_start, &pte, &level, 0))
+		return false;
+
+	return !kvm_pte_valid(pte) && kvm_granule_size(level) >= map_size;
+}
+
 void kvm_remove_guest_s2_mappings(struct kvm_s2_mmu *mmu, gpa_t nipa,
 				  size_t size)
 {
@@ -944,18 +965,24 @@ void kvm_remove_guest_s2_mappings(struct kvm_s2_mmu *mmu, gpa_t nipa,
 
 	node = interval_tree_iter_first(&mmu->guest_s2_mappings, nipa, nipa_end);
 	while (node) {
-		unsigned long nested_start;
+		unsigned long nested_start, nested_end;
+		size_t map_size;
 
 		next = interval_tree_iter_next(node, nipa, nipa_end);
 		mapping = container_of(node, struct kvm_guest_s2_mapping,
 				       nested);
 		/*
-		 * Tracking must be conservative on removal, only remove
-		 * mappings that are within the unmap range.
+		 * Remove the tracking entry if it is fully enclosed by the
+		 * unmap range, or if a partial unmap left no shadow mappings
+		 * anywhere in its tracked range.
 		 */
 		nested_start = s2_mapping_to_nested_start(mapping);
-		if (nipa <= nested_start && nipa_end >= mapping->nested.last) {
-			interval_tree_remove(&mapping->nested, &mmu->guest_s2_mappings);
+		nested_end = mapping->nested.last;
+		map_size = nested_end - nested_start + 1;
+		if ((nipa <= nested_start && nipa_end >= nested_end) ||
+		    guest_s2_mapping_unmapped(mmu, nested_start, map_size)) {
+			interval_tree_remove(&mapping->nested,
+					     &mmu->guest_s2_mappings);
 			interval_tree_remove(&mapping->canonical,
 					     &kvm->arch.mmu.guest_s2_mappings);
 			kfree(mapping);
-- 
2.56.1.987.g2ec0ab4260-goog

