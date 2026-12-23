Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996791;
	b=AIKFmEdH1QqzoRXTJbkYlislmtjLHvQVul4PUSbTuKTjo91Uj9lSpq3/EykTpkVA5nZk
	 KIBdcsDSxaGsdp/UStrvL06ocHz/s4dqq3Vc7NDhAAnHAa729pIPnrovOCbxa5g10P/1A
	 Yo9PVZvtxEMQKwDNHjiZU8cgEaY4HAvp4Rro5H+HLYgdLppAKngKlmokBxIo6elEIsADs
	 4CWKZPDd+LRDnu5ihcIE94zDYTuR1tflYcl7N2fWXUU9qb6NQ+mQhnpoBaBYLtodz5by2
	 ggxzrn+pvgIzodeygJgac01s5MCtROKfi8zD1LZI3/vUbtxX/JqmiF9XDvplLUqkheg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996791;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=+iL17JV0fhOBqrYNjeBG5VGWIroOr63j1fFRSzT+PYc=;
	b=BlJhPfuuh7GekW6hPmxXFUzXYEq+T3WX1BD4ENjKnx6HSxAL44R/uxsfN5tNN+kljU2L
	 RL8ercP5NP2Laskr3myjkeP0fxU+Gwt+O+ZVE5v9LA5fdXrmcjP58bUpvy8Ct9gsjMu/8
	 azdP+IuWNTrOwo/qVnYbrw4TiVSOptvKICEZyaJqW1wV9iRBwfiTJCyuItUH31+WROCw9
	 NVE8+pLfUWXv2ia/2cHE5bU2seIlI4SYBCVKcWv8ZViPuDRsKjkRoh327OY7h4LaUe25F
	 szDwVUfxfpWYcnYhdoyNgWlhFslk2dZsCOTipJVXoz1rGwAMp3X58m03I+IbPwE5fcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bQhWDe62;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D96260A3821
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 03:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D96260A3821
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bQhWDe62
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=+iL17JV0fhOBqrYNjeBG5VGWIroOr63j1fFRSzT+PYc=;
	b=bQhWDe62IqDw6TsNINICK8smLtySDNrtCJc8J9DlmFMYkOFJSjT+W4iHxRpz0JFMEjf1dJum7
	o8OEj/J7oTUhNCL68+fZTlrvdekJXMW8dW3NP90JE+mOHs37liDuqxwG/y2fBfJmOFBPSmSbZJF
	1pKHdO0pemtC39RxJfLLepY=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jvHbS70yTz1prM0;
	Wed, 23 Dec 2026 11:31:32 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 52BDD40561;
	Wed, 23 Dec 2026 11:33:09 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:33:07 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 85/86] KVM: arm64: pvm: Batch targeted invalidation of kernel shadow ranges
Date: Wed, 23 Dec 2026 11:29:33 +0800
Message-ID: <20261223032939.2588-86-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)

A kernel shadow can be cached under several ASIDs. Flushing the
context once per batch, as for user ASID invalidations, would flush
the entire EL1 TLB.

Collect kernel leaves with the selective walker and reuse the
reverse-map code to merge adjacent addresses and invalidate them
across all ASIDs. Wait for completion before dropping references or
retiring tables.

Unmap the entire kernel shadow root if tlbi_broad is set. Otherwise
use the ordinary unmap path for a single page or if scratch
allocation fails.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/pgtable.c |  2 +-
 arch/arm64/kvm/pvm/mmu.c     | 15 ++++++++++++++-
 arch/arm64/kvm/pvm/tlbi.c    | 19 +++++++++++++++++++
 arch/arm64/kvm/pvm/tlbi.h    |  4 ++++
 4 files changed, 38 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index ad9aa951cdf1..581fd2fd9117 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -1448,7 +1448,7 @@ static void stage2_unmap_drain(struct stage2_unmap_selected_data *data)
 		return;
 
 	/* Complete invalidation before cleaning memory or dropping references. */
-	kvm_call_hyp(__kvm_tlb_flush_vmid, data->pgt->mmu);
+	kvm_pvm_flush_shadow_tlb_entries(data->pgt->mmu, data->batch, data->nr);
 	for (i = 0; i < data->nr; i++)
 		stage2_unmap_one(&data->batch[i], KVM_PGTABLE_WALK_LEAF, true);
 	data->nr = 0;
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index 92d72cb9ccf2..dc2a82d7890f 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -805,6 +805,7 @@ void kvm_pvm_unmap_shadows(struct kvm *kvm, bool may_block)
 void kvm_pvm_unmap_shadow_range(struct kvm *kvm, u64 addr, u64 size)
 {
 	struct kvm_arch *arch = &kvm->arch;
+	struct kvm_pgtable_visit_ctx *batch = NULL;
 	bool kernel = addr >= PVM_SHADOW_S1_KERNEL_BASE;
 	size_t i, nr = kernel ? arch->skern_mmus_size : arch->suser_mmus_size;
 
@@ -816,6 +817,9 @@ void kvm_pvm_unmap_shadow_range(struct kvm *kvm, u64 addr, u64 size)
 		kvm_pvm_unmap_shadows(kvm, true);
 		return;
 	}
+	if (kernel && size > PAGE_SIZE)
+		batch = kmalloc_array(KVM_PVM_UNMAP_BATCH_SIZE, sizeof(*batch),
+				      GFP_NOWAIT);
 	arch->invalidating++;
 	arch->invalidate_seq++;
 	for (i = 0; i < nr; i++) {
@@ -830,13 +834,22 @@ void kvm_pvm_unmap_shadow_range(struct kvm *kvm, u64 addr, u64 size)
 			pvm_unmap_mmu(mmu, false);
 		} else {
 			limit = BIT_ULL(mmu->mmu.pgt->ia_bits);
-			if (addr < limit)
+			if (addr < limit && batch) {
+				u64 range_size = min(size, limit - addr);
+				int ret;
+
+				ret = kvm_pvm_unmap_shadow_selected(mmu->mmu.pgt,
+								    addr, range_size, 0, batch);
+				if (ret)
+					pvm_unmap_mmu(mmu, false);
+			} else if (addr < limit)
 				kvm_stage2_unmap_range(&mmu->mmu, addr,
 						   min(size, limit - addr), false);
 		}
 	}
 	arch->invalidate_seq++;
 	arch->invalidating--;
+	kfree(batch);
 }
 
 static bool pvm_asid_matches(struct kvm_pvm_mmu *mmu, u16 asid)
diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
index 4518f4ca9627..013dc816ae67 100644
--- a/arch/arm64/kvm/pvm/tlbi.c
+++ b/arch/arm64/kvm/pvm/tlbi.c
@@ -139,6 +139,25 @@ void kvm_pvm_flush_shadow_tlb(struct kvm_s2_mmu *mmu)
 	}
 }
 
+/* Complete leaf invalidation before the saved walk records are cleaned up. */
+void kvm_pvm_flush_shadow_tlb_entries(struct kvm_s2_mmu *mmu,
+				      struct kvm_pgtable_visit_ctx *entries,
+				      unsigned int nr)
+{
+	struct kvm_pvm_unmap_page pages[KVM_PVM_UNMAP_BATCH_SIZE];
+	unsigned int i;
+
+	if (!pvm_mmu_is_kernel(mmu)) {
+		kvm_pvm_flush_shadow_tlb(mmu);
+		return;
+	}
+	for (i = 0; i < nr; i++) {
+		pages[i].pgt = mmu->pgt;
+		pages[i].addr = entries[i].addr;
+	}
+	kvm_pvm_flush_shadow_tlb_batch(pages, nr);
+}
+
 /**
  * kvm_pvm_flush_shadow_tlb_ipa() - Invalidate a shadow mapping or subtree
  * @mmu: Shadow translation context owning the mapping.
diff --git a/arch/arm64/kvm/pvm/tlbi.h b/arch/arm64/kvm/pvm/tlbi.h
index f28573591433..05a54ef4302b 100644
--- a/arch/arm64/kvm/pvm/tlbi.h
+++ b/arch/arm64/kvm/pvm/tlbi.h
@@ -12,6 +12,7 @@
 struct kvm_vcpu;
 
 struct kvm_s2_mmu;
+struct kvm_pgtable_visit_ctx;
 struct kvm_pvm_unmap_page;
 
 void kvm_pvm_note_shadow_leaf(struct kvm_s2_mmu *mmu, u64 pte);
@@ -19,6 +20,9 @@ void kvm_pvm_flush_tlb_asid(u16 asid);
 void kvm_pvm_flush_shadow_tlb_batch(struct kvm_pvm_unmap_page *pages,
 				    unsigned int nr);
 void kvm_pvm_flush_shadow_tlb(struct kvm_s2_mmu *mmu);
+void kvm_pvm_flush_shadow_tlb_entries(struct kvm_s2_mmu *mmu,
+				      struct kvm_pgtable_visit_ctx *entries,
+				      unsigned int nr);
 void kvm_pvm_flush_shadow_tlb_ipa(struct kvm_s2_mmu *mmu, u64 addr, int level);
 void kvm_pvm_flush_shadow_tlb_ipa_nsh(struct kvm_s2_mmu *mmu, u64 addr, int level);
 
