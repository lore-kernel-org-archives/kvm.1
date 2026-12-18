Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609419;
	b=D5LSWj4ED5H9HfwGeAzfXeGTFjy2lo5mUPhpoLXQBXh019PZ5Mj4ecO8YRO5EgQpQ9u1
	 P8VM9pFrbFCgopP9jBu0CHDU/52RDUz6KdNr9E55r57n20v8Ye5leBRQAx0nD5XDdschl
	 ivak3p9zJh2MUK312mM+kUpt6qqlxIbat1b5+VhMeXaG1YQMT5U5q3iPjY94w4CeGnbA8
	 z4pBt4kbtIoE79iGKh5/5os1MavS130iHBQVLkH95bRfyeugAPMamv/43+har5MsqpdRV
	 czY7J4Qgg4+4FdNU7qnZYOPVo6WwrLDXELUeezknkhf5qziXTsIYxVndCVqqy1O8kkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609419;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=DURD3Fjh7IU+dT5oAvRnFJvTwAGCCxkpvgNyj3/mb+8=;
	b=duzTfeXiN1KwUZKBjnkr5TwMTMUHg4PCry9M0COS2RJnxPQ8z5icyq7OxIBTYJ3Jw29J
	 fEktdkgWiEk0Mugfn1g336jum0UTYisFOpZJMGzFgT6sngQ5j2uchGZaJz9+S02wQmAvR
	 xg1GFIrEMZnrDPmf5c0Iypx9pb+1itTYrnDIK4lsRPduzfA3HAGpgOwLYRJQSCohIS+5Y
	 xLnm9AsxJNakfD8NffhVGrZKPepS6CybP9A4MKmtzFaIPd9QKR4vm8XdtvZJJd0kl1kfM
	 gEfzZVfNgNBvpRRZPesThjeVqt6ARf2JC6rMlHIF480bHRhpUULt1lNZxe7LHL4PIdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HIMOmNM1;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF70A606A32D;
	Fri, 18 Dec 2026 15:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF70A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HIMOmNM1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=DU
	RD3Fjh7IU+dT5oAvRnFJvTwAGCCxkpvgNyj3/mb+8=; b=HIMOmNM1kFCXz0hJL+
	nz5wmQBNaAtqEMpk3fEtAX7JFuBLF124PZnzMlBYaQViWg0rDROuBTu8H6PGdAdC
	KaWWWG6YA7WceZI9TKMf/bxG3bROHFWNA+Qo9vX8Ky5jA+mkzlw7DckIzG+UHfIw
	FUwKun9nHoCZy1pvXTlvX2qag=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHq3VgVyVrShd1Mg--.28873S2;
	Fri, 18 Dec 2026 23:55:13 +0800 (CST)
From: Jinyu Tang <tjytimi@163.com>
To: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Andrew Jones <andrew.jones@oss.qualcomm.com>,
	Yong-Xuan Wang <yongxuan.wang@sifive.com>,
	Nutty Liu <nutty.liu@hotmail.com>,
	Gong Shuai <gong.shuai@sanechips.com.cn>,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jinyu Tang <tjytimi@163.com>
Subject: [PATCH] KVM: riscv: Preserve lower-level G-stage tables on huge-page mappings
Date: Fri, 18 Dec 2026 23:55:07 +0800
Message-ID: <20261218155507.1136314-1-tjytimi@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PygvCgDHq3VgVyVrShd1Mg--.28873S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw4kCrW8Cw1xuF4fJrWxCrg_yoWrZr1xpF
	srGFy5Crs5tFnakr1aq39rurySkws5W34UAry7Ca45ZrsxKFyvvws5WasFyFy5GrykXay2
	vFZIqryDurWrtwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ziYFAPUUUUU=
X-CM-SenderInfo: xwm13xlpl6il2tof0z/xtbC8gESimslV2Gx5gAA3E

RISC-V KVM can overwrite an existing G-stage table entry when installing
a huge leaf mapping. If the target huge range already has lower-level
page tables, kvm_riscv_gstage_set_pte() can replace the non-leaf entry
with a leaf PTE, disconnecting and leaking the lower-level page tables.

For THP-backed memory, transparent_hugepage_adjust() also rewrites the
fault GPA to the PMD base. If a PMD mapping was split for dirty logging
and dirty logging is later disabled, a fault above the PMD base looks up
and updates the wrong 4K entry because aligning the GPA drops the 4K
offset before the G-stage lookup. As a result, the faulting 4K entry can
remain write-protected, causing the vCPU to repeatedly fault on the same
instruction. Aligning the GPA there is unnecessary because
kvm_riscv_gstage_map_page() already aligns out_map->addr to page_size.

Keep the original fault GPA in transparent_hugepage_adjust() and bound
kvm_riscv_gstage_map_page() to the level reached by
kvm_riscv_gstage_get_leaf(), advancing hpa to the sub-page offset. For a
1G range this tries 2M at an empty PMD entry before falling back to 4K
where a PTE table is already present.

Suggested-by: Sashiko <sashiko-bot@kernel.org>
Fixes: 9d05c1fee837 ("RISC-V: KVM: Implement stage2 page table programming")
Fixes: 6ad36f39a769 ("RISC-V: KVM: Split huge pages during fault handling for dirty logging")
Cc: stable@vger.kernel.org
Signed-off-by: Jinyu Tang <tjytimi@163.com>
---
This combines and reworks the remaining two G-stage huge-page fixes
(patches 1/5 and 2/5) from the earlier KVM_PRE_FAULT_MEMORY series [1],
whose patches 3/5 through 5/5 have already been merged:
  - Combine both fixes into one commit and bound the mapping level to
    ptep_level in kvm_riscv_gstage_map_page(), trying 2M before 4K for
    1G ranges instead of falling straight back to 4K on -EEXIST (Anup).

[1] https://lore.kernel.org/r/20260815102833.864330-1-jinyu.tang@linux.dev

 arch/riscv/kvm/gstage.c | 16 ++++++++++++++++
 arch/riscv/kvm/mmu.c    |  5 ++---
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index 8aba426a3290..728044177252 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -233,6 +233,7 @@ int kvm_riscv_gstage_map_page(struct kvm_gstage *gstage,
 			      struct kvm_gstage_mapping *out_map)
 {
 	bool found_leaf;
+	unsigned long leaf_size;
 	u32 ptep_level;
 	pgprot_t prot;
 	pte_t *ptep;
@@ -309,6 +310,21 @@ int kvm_riscv_gstage_map_page(struct kvm_gstage *gstage,
 		}
 	}
 
+	/*
+	 * If lower-level page tables already exist, map at ptep_level to avoid
+	 * overwriting them in kvm_riscv_gstage_set_pte(). For example, for a
+	 * 1G range, map 2M at an empty PMD entry or 4K at an empty PTE entry.
+	 */
+	if (unlikely(ptep_level < out_map->level)) {
+		ret = gstage_level_to_page_size(gstage, ptep_level, &leaf_size);
+		if (ret)
+			return ret;
+
+		out_map->level = ptep_level;
+		out_map->addr = ALIGN_DOWN(gpa, leaf_size);
+		hpa += out_map->addr - ALIGN_DOWN(gpa, page_size);
+	}
+
 	out_map->pte = pfn_pte(PFN_DOWN(hpa), prot);
 	out_map->pte = pte_mkdirty(out_map->pte);
 
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index c2a151974166..10b4229e6e06 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -485,7 +485,7 @@ static int get_hva_mapping_size(struct kvm *kvm,
 static unsigned long transparent_hugepage_adjust(struct kvm *kvm,
 						 struct kvm_memory_slot *memslot,
 						 unsigned long hva,
-						 kvm_pfn_t *hfnp, gpa_t *gpa)
+						 kvm_pfn_t *hfnp)
 {
 	kvm_pfn_t hfn = *hfnp;
 
@@ -501,7 +501,6 @@ static unsigned long transparent_hugepage_adjust(struct kvm *kvm,
 		if (sz < PMD_SIZE)
 			return sz;
 
-		*gpa &= PMD_MASK;
 		hfn &= ~(PTRS_PER_PMD - 1);
 		*hfnp = hfn;
 
@@ -727,7 +726,7 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct kvm_memory_slot *memslot,
 	 * so do not promote them through the THP helper.
 	 */
 	if (!logging && !is_hugetlb && vma_pagesize == PAGE_SIZE)
-		vma_pagesize = transparent_hugepage_adjust(kvm, memslot, hva, &hfn, &gpa);
+		vma_pagesize = transparent_hugepage_adjust(kvm, memslot, hva, &hfn);
 
 	if (writable) {
 		mark_page_dirty_in_slot(kvm, memslot, gfn);

base-commit: 8511a85fc7949d54d01f724982d7ff669499607b
-- 
2.43.0

