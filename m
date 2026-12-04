Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390853;
	b=D1pYBFeMUEqb5c/mPzOjgEDMMNv+pdoG8TbIjT72WogjslDh8I1BTRBZbBpKir3owmS1
	 +YgYNdQ7RoLUuc33njPzuF62P95CJh+cEcaFyn82N5cHlV6MY/0xFl3ICZM7X2Kn9cKZ7
	 2H8upZUqv3iEU1zM6wxOiamGtoxocN4YrywyCNTnpkiPAYryVjT40WYCb98LRapN2KrSS
	 BmHaFiEkDwlmnMLFETQ7owy9mBVvHKCNcpHymWRQC+BdQkXo4+8m93n+s0iZszw9Nng/t
	 JUTULy6Dmi3L9d1PEw2+gaLwyKHNeusSBBHlJPoiCHrHeOm9HlZVyf7+E9D+Xta/mnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ThgcogoUie5TwNZa/dvXJP0+V2Z3PNHKmbdUKdg3Xxg=;
	b=A8AXFgWIj1klDTjAlMAzXKTa3kDuGrybFWLxatIksQ6P/+XoJ90yXEJd005GF4zhzHSI
	 8tzfnJr8suBfSGuLg2uCKrW/vjI/b43QydcMy5smzZtGcXmLqGdKB9NERCiCLcb7+bFig
	 of/HxV65Pw9fb+ywRABU30Uz42E+XvYlJ0PwxoPhW7vX/4TgiA1IyQYok1vhoqnIed4lZ
	 pRpwm5RONp+WEybxrjzAhkjTUBJxFUdw4dsTahsYUaMKvBgLtEFQHEq7OrDASwfDNwhF0
	 yxexFl1hqetE1+hRdqWS2KEu4dL0X+9bT+Vo0HNm6cDrRPlbd7/UGxdzDMWILNHMJrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=skljavt2;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3565C606A330
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 13:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3565C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=skljavt2
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3b41c8d9767so401512a91.1
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 05:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390852; x=1796995652; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ThgcogoUie5TwNZa/dvXJP0+V2Z3PNHKmbdUKdg3Xxg=;
        b=skljavt2hEPTAjbUquGJdQkMeTRrzbyMoP3iGQdGWrUaZDU8FKYh/7ofQxAZNfi1m7
         b7S9oqmuzcQhPCKrdZy6+VnReVYpFzoocRsrMYZctB5PT7oskTo4oVA/j8aPx4xTArhi
         /XJ+xNkghpVMFWQc4yzpvqsm87naX79aPyf4YSnj91PnO4oCcc1BRtIwOhSZUioVIc4w
         pecnbwgCVkTwFcuLrVK6+F4cypaS3WQLUqTODmTRQ+aFKzCV46k9/vfGfVa6VlYVf+Md
         G3CMCyxZpwBJNyCqheslPP2g0FpXVW02RoYSzGZOS2vRE8net6n5dgfEQ5stP6TV3/Ea
         3wYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390852; x=1796995652;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ThgcogoUie5TwNZa/dvXJP0+V2Z3PNHKmbdUKdg3Xxg=;
        b=BZfnBWVcLvXSq97UBXG6vhfvZCoh5NeCrqocZlLHd8Cr8uHmvUZFRBZLYYXZFCNiEP
         b6PzYvaIquNd/UbyCo+S2SvZmITmuioKgkJApmmgxeAp0PBEPLTEArCzHpPzTkLJF+tG
         +ajCNEYknFEvCa9+aMuJqZ1F/cfsOI6+Km3SVBs1IUpYE8Ms0hIl3yGb5PXoKGKa7Ab4
         zB2qdqGwbhb6FwFJkwJv3IghuErx5AJstFZmcOlES0DSvGsF2OL/pRvIHH5C+taBf/QK
         +ToRKkGm0sxNNRf4nrmJR6rFbsrhxgUYvpJysY1FlEnE9VlL5795EvuiJVKZeuZGbepP
         exzQ==
X-Forwarded-Encrypted: i=1; AL+hErHXFa+LKBVbsDuv31MIrJxrnDaP0xA3ZrEGSzk4Y1BU/MgES4sk8TDS6KSD5SC6L5QXFuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpJ8mpdJqnZhsJPMg2uPNJunUoscOt4Ylfdr176DvgBuLlJ2va
	AfpMzjsKN1xDkJ5QR3CbQB9ajq/bbRgNgxgNcv/+WP7CyVu+hPPSmqiD
X-Gm-Gg: AZFdTZctxfrEhWGFAaKD3d4lNNyZw3ian7xC8mlEPWJJT1/KeDZbV7vgRZkbP3xE+kB
	0sro6KQ1uH03z7cnaZWOvkSkZam+IE5yPndxjd6Loa7lYeS6OTgQqPaH+4jZ/GbMWhHXv3tDPVl
	DxnTlxozVu8nBaWiCO52pvIhVD6b+fFDLk+O0l3ouNmulljhucrC6mjFmaUviBbLCuAecvHxZFW
	ttcJprB2FcV50qxpOYqwHRhLMSzji587J81JirH2/cm9uVhD5b0lMwynCoJ9AUcnevw9IsnCtsP
	FVH7BCChSQQGaPaUCtTMKPnHHAEkI5sj7Q948XHQn9fXTWWD+/fjbf72DPWSGwY6cjbm+pIG9cY
	em0chzIIfaL95pL67fashCBCQM4YkPFGqDHu1t3sXLmqZLA78/ud2fuXdAFREF9mM1F1luAiVWm
	9dOQY+qiCKeGUJklML2FP46QrTZ/RrsHWvWhRA33gEeAgp38cFT2Gby7XF8ifpj5nkzXpoAywkY
	gdbJoxEcOReV1RxiA2t55QctzCxGnKbLrToKOIjaYonZBaNb7uP8uEUHOoh/Et+Bkkdw479b3Kz
	EBegaqxjeFg32HYuAuELODDCnzkRDJU5
X-Received: by 2002:a17:90b:4b8f:b0:3b4:1714:5bfc with SMTP id 98e67ed59e1d1-3b5e06aae54mr1786361a91.61.1796390852382;
        Fri, 04 Dec 2026 05:27:32 -0800 (PST)
Received: from [127.0.1.1] ([2401:c080:1400:1cd5:5400:7ff:fe1a:9a4c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm4016860a91.9.2026.12.04.05.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:27:32 -0800 (PST)
From: "Bingyu.Xian" <shanbeeyoo@gmail.com>
To: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>
Cc: Andrew Jones <andrew.jones@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Shuah Khan <shuah@kernel.org>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	"Bingyu . Xian" <shanbeeyoo@gmail.com>,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] RISC-V: KVM: Expose G-stage page table and mapping stats
Date: Fri,  4 Dec 2026 21:26:50 +0800
Message-Id: <20261204132651.413976-2-shanbeeyoo@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204132651.413976-1-shanbeeyoo@gmail.com>
References: <20261204132651.413976-1-shanbeeyoo@gmail.com>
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

RISC-V KVM currently exposes only KVM_GENERIC_VM_STATS() in
kvm_vm_stats_desc[], leaving userspace VMMs without per-VM visibility
into G-stage page table consumption or leaf mapping granularity.

Add per-VM instantaneous counters to struct kvm_vm_stat:
  - pgtable_pages: total 4K pages allocated for the root PGD and
    lower-level G-stage page tables of the VM.
  - pages_4k, pages_2m, pages_1g (RV64) / pages_4k, pages_4m (RV32):
    number of active G-stage leaf mappings at each supported page size.

All counter updates happen under write_lock(&kvm->mmu_lock) (or during
VM initialization) and are skipped for KVM_GSTAGE_FLAGS_LOCAL contexts.
Page table pages are accounted synchronously when linked or unlinked
rather than inside RCU free callbacks, avoiding lifetime issues while
complementing global/cgroup SecPageTables accounting in commit
a92e6041c5e5 ("RISC-V: KVM: Account G-stage page table memory").

Matching the x86 pages_4k/pages_2m/pages_1g stat names also prepares
RISC-V for KVM selftests such as dirty_log_page_splitting_test.

Assisted-by: YuanSheng: deepseek-v4-pro
Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Bingyu.Xian <shanbeeyoo@gmail.com>
---
 arch/riscv/include/asm/kvm_host.h |  8 +++++
 arch/riscv/kvm/gstage.c           | 60 ++++++++++++++++++++++++++++---
 arch/riscv/kvm/mmu.c              |  2 ++
 arch/riscv/kvm/vm.c               | 10 +++++-
 4 files changed, 75 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_host.h b/arch/riscv/include/asm/kvm_host.h
index bdce08ca4..fd159ba05 100644
--- a/arch/riscv/include/asm/kvm_host.h
+++ b/arch/riscv/include/asm/kvm_host.h
@@ -58,6 +58,14 @@
 
 struct kvm_vm_stat {
 	struct kvm_vm_stat_generic generic;
+	u64 pgtable_pages;
+	u64 pages_4k;
+#ifdef CONFIG_64BIT
+	u64 pages_2m;
+	u64 pages_1g;
+#else
+	u64 pages_4m;
+#endif
 };
 
 struct kvm_vcpu_stat {
diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index 241f4c19c..dc311b77a 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -39,6 +39,41 @@ static void gstage_free_page_table(pte_t *table)
 	call_rcu(&virt_to_page(table)->rcu_head, gstage_free_page_table_rcu);
 }
 
+static void gstage_update_pgtable_stats(struct kvm_gstage *gstage, s64 delta)
+{
+	if ((gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) || !gstage->kvm)
+		return;
+
+	gstage->kvm->stat.pgtable_pages += delta;
+}
+
+static void gstage_update_leaf_stats(struct kvm_gstage *gstage, u32 level, s64 delta)
+{
+	if ((gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) || !gstage->kvm)
+		return;
+
+	switch (level) {
+	case 0:
+		gstage->kvm->stat.pages_4k += delta;
+		break;
+#ifdef CONFIG_64BIT
+	case 1:
+		gstage->kvm->stat.pages_2m += delta;
+		break;
+	case 2:
+		gstage->kvm->stat.pages_1g += delta;
+		break;
+#else
+	case 1:
+		gstage->kvm->stat.pages_4m += delta;
+		break;
+#endif
+	default:
+		WARN_ON_ONCE(1);
+		break;
+	}
+}
+
 static inline unsigned long gstage_pte_index(struct kvm_gstage *gstage,
 					     gpa_t addr, u32 level)
 {
@@ -167,6 +202,7 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstage,
 	u32 current_level = gstage->pgd_levels - 1;
 	pte_t *next_ptep = (pte_t *)gstage->pgd;
 	pte_t *ptep = &next_ptep[gstage_pte_index(gstage, map->addr, current_level)];
+	pte_t old_pte;
 
 	if (current_level < map->level)
 		return -EINVAL;
@@ -186,6 +222,7 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstage,
 			set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
 					      __pgprot(_PAGE_TABLE)));
 			kvm_account_pgtable_pages(next_ptep, 1);
+			gstage_update_pgtable_stats(gstage, 1);
 		} else {
 			next_ptep = (pte_t *)gstage_pte_page_vaddr(pte);
 		}
@@ -194,10 +231,18 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstage,
 		ptep = &next_ptep[gstage_pte_index(gstage, map->addr, current_level)];
 	}
 
-	if (pte_val(*ptep) != pte_val(map->pte)) {
-		bool was_invalid = !pte_val(*ptep);
+	old_pte = ptep_get(ptep);
+	if (pte_val(old_pte) != pte_val(map->pte)) {
+		bool was_invalid = !pte_val(old_pte);
+		bool was_leaf = gstage_pte_leaf(old_pte);
+		bool is_leaf = gstage_pte_leaf(map->pte);
+
 		set_pte(ptep, map->pte);
-		if (gstage_pte_leaf(map->pte) &&
+		if (!was_leaf && is_leaf)
+			gstage_update_leaf_stats(gstage, current_level, 1);
+		else if (was_leaf && !is_leaf)
+			gstage_update_leaf_stats(gstage, current_level, -1);
+		if (is_leaf &&
 		    !(was_invalid && riscv_has_extension_unlikely(RISCV_ISA_EXT_SVVPTC)))
 			gstage_tlb_flush(gstage, current_level, map->addr);
 	}
@@ -384,6 +429,9 @@ bool kvm_riscv_gstage_split_huge(struct kvm_gstage *gstage,
 		set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
 				__pgprot(_PAGE_TABLE)));
 		kvm_account_pgtable_pages(next_ptep, 1);
+		gstage_update_pgtable_stats(gstage, 1);
+		gstage_update_leaf_stats(gstage, current_level, -1);
+		gstage_update_leaf_stats(gstage, current_level - 1, PTRS_PER_PTE);
 
 		if (flush)
 			gstage_tlb_flush(gstage, current_level, addr);
@@ -427,11 +475,15 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
 		for (i = 0; i < PTRS_PER_PTE; i++)
 			flush |= kvm_riscv_gstage_op_pte(gstage, addr + i * next_page_size,
 							 &next_ptep[i], next_ptep_level, op);
-		if (op == GSTAGE_OP_CLEAR)
+		if (op == GSTAGE_OP_CLEAR) {
+			gstage_update_pgtable_stats(gstage, -1);
 			gstage_free_page_table(next_ptep);
+		}
 	} else {
 		if (op == GSTAGE_OP_CLEAR) {
 			set_pte(ptep, __pte(0));
+			if (gstage_pte_leaf(pte))
+				gstage_update_leaf_stats(gstage, ptep_level, -1);
 			flush = true;
 		} else if (op == GSTAGE_OP_WP) {
 			/*
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index e92d564f9..7b2344f59 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -814,6 +814,7 @@ int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
 		return -ENOMEM;
 	kvm->arch.pgd = page_to_virt(pgd_page);
 	kvm_account_pgtable_pages(kvm->arch.pgd, 1 << order);
+	kvm->stat.pgtable_pages += 1 << order;
 	kvm->arch.pgd_phys = page_to_phys(pgd_page);
 	kvm->arch.pgd_levels = kvm_riscv_gstage_max_pgd_levels;
 	kvm->arch.pgd_split_page_cache.gfp_zero = __GFP_ZERO;
@@ -847,6 +848,7 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
 		 */
 		WRITE_ONCE(kvm->arch.pgd, NULL);
 		kvm->arch.pgd_phys = 0;
+		kvm->stat.pgtable_pages -= 1 << get_order(kvm_riscv_gstage_pgd_size);
 	}
 	write_unlock(&kvm->mmu_lock);
 
diff --git a/arch/riscv/kvm/vm.c b/arch/riscv/kvm/vm.c
index e52498354..1678fa391 100644
--- a/arch/riscv/kvm/vm.c
+++ b/arch/riscv/kvm/vm.c
@@ -14,7 +14,15 @@
 #include <asm/kvm_mmu.h>
 
 const struct kvm_stats_desc kvm_vm_stats_desc[] = {
-	KVM_GENERIC_VM_STATS()
+	KVM_GENERIC_VM_STATS(),
+	STATS_DESC_ICOUNTER(VM, pgtable_pages),
+	STATS_DESC_ICOUNTER(VM, pages_4k),
+#ifdef CONFIG_64BIT
+	STATS_DESC_ICOUNTER(VM, pages_2m),
+	STATS_DESC_ICOUNTER(VM, pages_1g),
+#else
+	STATS_DESC_ICOUNTER(VM, pages_4m),
+#endif
 };
 static_assert(ARRAY_SIZE(kvm_vm_stats_desc) ==
 		sizeof(struct kvm_vm_stat) / sizeof(u64));
-- 
2.34.1


