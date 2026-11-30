Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034483;
	b=bdiMtr7gv/3e5WFdTrH657xWoIxNljFK3w8mANKbfYeNxKCRwDvVJlNWdpzuyFB3wVAH
	 eU9yKCCL3Nlvy1o4ynT/Gsm2X6Hd3Ze9XTmEhqL8UxaNMO8EfV/a5kFiqiqfjfVIOswSV
	 WFrr62HaDGtKGkpgVtwkVu15Av7qfuqEWZ6jEu6adeQUu6pUzq7NP/ADHyp1fzRwU1yM/
	 sObWU4K9ss/0QW4l42uO78TO3sw1v2uz8KOHgblogRdbu2/84VUaZin4xr4CAkR4Ne+aM
	 6g6q/ius2K2Of+c6IU6s4UD2L2w1ZrbG8vSDZGI9NynB65J3r92wlJKOEEl2xlpoeyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034483;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=TcEj3MqMOySj87Xob/4PJUtRcgJgRPcJdPlNYEwTrig=;
	b=faOHQ9qv1SZOvwstgIQIRbzJ7nKPmFWpVUCX/0Q4i9aalzt+k4HevU6wuO+R4qrIs4b3
	 518sIAF8rlFacm0Egb/5F3dH2211Epi0yeeBrNlpN3RwDjNmi6cUV+R/fzaHn0FTLjiQ+
	 8cNVlFbDor71Nu5ZMhLnsTi6rnVnT5jc7bFi5m0jF28cCcWJuLkIU3a0LQ1bYQTAp0f9n
	 tpLQvufIf8M50yK24ilJLa3A7Qa+NdQtYRlu6AXWmop0mJ7B7zIGoudvxL+6iRUvkjuyl
	 drJ9pQs64RoxRyQLVSbeja0Q37nAecTzdLpr2tA3GMWzmBq5zBJ9U6aUDhsJ2ivzkdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k05sNUeh;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C60606A31C;
	Mon, 30 Nov 2026 10:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C60606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k05sNUeh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Tc
	Ej3MqMOySj87Xob/4PJUtRcgJgRPcJdPlNYEwTrig=; b=k05sNUeh9DbSRCe4oF
	5xcGJqc0bdMnE8Ul0+WrOpmpOwfNDjj8Z3Q9vtVFHrlJ23zcH/M2wRqVWTgO47a3
	vP7wRcUEX1tkOyB9KzsgBUBMEfgzX5ScY6VkHxmTGJMA10BaNEIPI/GDQUhhMawG
	D2VE1ldBNhXvFwQCACap9721M=
Received: from ubuntu (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3h05kTw1rq4wzLA--.30825S2;
	Mon, 30 Nov 2026 18:26:52 +0800 (CST)
From: Can Qi <qican5708@163.com>
To: anup@brainfault.org
Cc: atish.patra@linux.dev,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] KVM: riscv: Allow rescheduling during G-stage range unmap
Date: Mon, 30 Nov 2026 18:26:44 +0800
Message-ID: <20261130102644.928941-1-qican5708@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAAhSdy0uDmEQ+id-qb+FL3_45RNxGno0FuuZohKN=CKyxQVtuw@mail.gmail.com>
References: <CAAhSdy0uDmEQ+id-qb+FL3_45RNxGno0FuuZohKN=CKyxQVtuw@mail.gmail.com>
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
X-CM-TRANSID:_____wD3h05kTw1rq4wzLA--.30825S2
X-Coremail-Antispam: 1Uf129KBjvAXoW3Kw4UGF15WFW5Jr4DtF1kXwb_yoW8XF13Ao
	W0yw4rWF48ury0kFy2yw17tFyjqFWvkrW3WF15XFWYgry2q348ZryjkrZ8Ja47Wr1UuFyf
	ZFWSqry7XF1rGasrn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUFdb8UUUUU
X-CM-SenderInfo: ptlft0avxqmqqrwthudrp/xtbC8AwNymsNT2xadAAA3Q

Removing a populated memslot can require walking a large G-stage range
while holding mmu_lock. Allow this path to use the existing write-lock
reschedule helper.

Take the shared root snapshot under mmu_lock for lock-based walkers.
Lockless aging continues to take its snapshot under RCU. Verify the
root before walking again after dropping the lock.

Flush pending invalidations before yielding so that a concurrent
invalidator cannot miss PTEs cleared by the current walker. Return the
length of the remaining range that needs a flush so the memslot and
MMU notifier paths flush only that range under mmu_lock.

Keep the recursive teardown and RCU freeing of page tables. Request
the full VM flush before dropping mmu_lock on root detach so another
invalidator cannot return early after observing a detached root.

Codex assisted with implementation and validation. Sashiko identified
the redundant final range flush during review.

Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Can Qi <qican5708@163.com>
---
Changes in v4

- Rebase onto the RISC-V KVM queue at Anup's request.
- Keep lockless aging under RCU and preserve recursive G-stage
  teardown and deferred page-table freeing. Limit the new
  rescheduling to memslot range unmap. The existing MMU notifier
  reschedule path now flushes pending invalidations before yielding.
- Drop the split page cache change because the queue already frees
  the cache in kvm_arch_destroy_vm().

Changes in v3

- Flush only the unflushed tail in the memslot and MMU notifier paths.

Changes in v2

- Skip a final range flush when there are no pending invalidations.

Testing

- Cross-built RV64 vmlinux, Image and modules.
- QEMU 10.0.0 with two CPUs passed guest_print_test,
  memslot_modification_stress_test and dirty_log_test, also with
  lockdep enabled. An MMU stress run with lockdep and a competing
  CPU-bound task timed out.
- mmu_stress_test -c 2 -m 2 -s 1 passed with lockdep disabled
  and without the competing task.
- The trace showed a final memslot flush of 185558 pages out of
  262144 after yielding.
- The trace showed a final MMU notifier flush of 68495 pages out of
  131072 after yielding.

 arch/riscv/include/asm/kvm_gstage.h | 18 ++++--
 arch/riscv/kvm/gstage.c             | 35 +++++++---
 arch/riscv/kvm/mmu.c                | 99 ++++++++++++++---------------
 3 files changed, 88 insertions(+), 64 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm/kvm_gstage.h
index bff1c3812..07e3a8c86 100644
--- a/arch/riscv/include/asm/kvm_gstage.h
+++ b/arch/riscv/include/asm/kvm_gstage.h
@@ -80,8 +80,9 @@ enum kvm_riscv_gstage_op {
 bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
 			     pte_t *ptep, u32 ptep_level, enum kvm_riscv_gstage_op op);
 
-bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
-				  gpa_t start, gpa_t size, bool may_block);
+/* Return the number of trailing pages to flush, or zero if none remain. */
+u64 kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
+				 gpa_t start, gpa_t size, bool may_block);
 
 bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage);
 
@@ -111,13 +112,22 @@ static inline unsigned long kvm_riscv_gstage_mode(unsigned long pgd_levels)
 	}
 }
 
-static inline void kvm_riscv_gstage_init(struct kvm_gstage *gstage, struct kvm *kvm)
+/* Protect the shared page tables with mmu_lock or RCU for lockless aging. */
+static inline bool kvm_riscv_gstage_init(struct kvm_gstage *gstage, struct kvm *kvm)
 {
+	RCU_LOCKDEP_WARN(!lockdep_is_held(&kvm->mmu_lock) && !rcu_read_lock_held(),
+			 "G-stage walk without mmu_lock or RCU");
+
+	gstage->pgd = READ_ONCE(kvm->arch.pgd);
+	if (!gstage->pgd)
+		return false;
+
 	gstage->kvm = kvm;
 	gstage->flags = 0;
 	gstage->vmid = READ_ONCE(kvm->arch.vmid.vmid);
-	gstage->pgd = READ_ONCE(kvm->arch.pgd);
 	gstage->pgd_levels = kvm->arch.pgd_levels;
+
+	return true;
 }
 
 #endif
diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index 66e25b6b4..d200eacda 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -440,8 +440,8 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
 	return flush;
 }
 
-bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
-				  gpa_t start, gpa_t size, bool may_block)
+u64 kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
+				 gpa_t start, gpa_t size, bool may_block)
 {
 	int ret;
 	pte_t *ptep;
@@ -449,9 +449,19 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
 	bool found_leaf;
 	unsigned long page_size;
 	gpa_t addr = start, end = start + size;
-	bool flush = false;
+	gfn_t last_flush_gfn = start >> PAGE_SHIFT;
+	bool pending_flush = false;
+
+	if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL))
+		lockdep_assert_held_write(&gstage->kvm->mmu_lock);
 
 	while (addr < end) {
+		/* A concurrent teardown may have freed the root while unlocked. */
+		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) &&
+		    (!gstage->kvm->arch.pgd ||
+		     gstage->pgd != gstage->kvm->arch.pgd))
+			break;
+
 		found_leaf = kvm_riscv_gstage_get_leaf(gstage, addr, &ptep, &ptep_level);
 		ret = gstage_level_to_page_size(gstage, ptep_level, &page_size);
 		if (ret)
@@ -460,10 +470,10 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
 		if (!found_leaf) {
 			addr = ALIGN(addr + 1, page_size);
 		} else {
-			if (!(addr & (page_size - 1)) && ((end - addr) >= page_size))
-				flush |= kvm_riscv_gstage_op_pte(gstage, addr, ptep,
+			if (!(addr & (page_size - 1)) && ((end - addr) >= page_size)) {
+				pending_flush |= kvm_riscv_gstage_op_pte(gstage, addr, ptep,
 								 ptep_level, GSTAGE_OP_CLEAR);
-			else {
+			} else {
 				WARN_ONCE(1, "Skip unmap range addr: %#llx, end: %#llx, page_size: %#lx\n",
 						addr, end, page_size);
 			}
@@ -474,12 +484,21 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
 		/*
 		 * If the range is too large, release the kvm->mmu_lock
 		 * to prevent starvation and lockup detector warnings.
+		 * Flush first so another invalidator cannot miss cleared PTEs.
 		 */
-		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < end)
+		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < end &&
+		    (need_resched() || rwlock_needbreak(&gstage->kvm->mmu_lock))) {
+			if (pending_flush) {
+				kvm_flush_remote_tlbs_range(gstage->kvm, last_flush_gfn,
+							    (addr >> PAGE_SHIFT) - last_flush_gfn);
+				pending_flush = false;
+			}
+			last_flush_gfn = addr >> PAGE_SHIFT;
 			cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
+		}
 	}
 
-	return flush;
+	return pending_flush ? (end >> PAGE_SHIFT) - last_flush_gfn : 0;
 }
 
 /*
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index dee36dc77..31eb667ea 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -26,12 +26,11 @@ static void mmu_wp_memory_region(struct kvm *kvm, int slot)
 	phys_addr_t start = memslot->base_gfn << PAGE_SHIFT;
 	phys_addr_t end = (memslot->base_gfn + memslot->npages) << PAGE_SHIFT;
 	struct kvm_gstage gstage;
-	bool flush;
-
-	kvm_riscv_gstage_init(&gstage, kvm);
+	bool flush = false;
 
 	write_lock(&kvm->mmu_lock);
-	flush = kvm_riscv_gstage_wp_range(&gstage, start, end);
+	if (kvm_riscv_gstage_init(&gstage, kvm))
+		flush = kvm_riscv_gstage_wp_range(&gstage, start, end);
 	write_unlock(&kvm->mmu_lock);
 	if (flush)
 		kvm_flush_remote_tlbs_memslot(kvm, memslot);
@@ -44,7 +43,7 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa, phys_addr_t hpa,
 	pgprot_t prot;
 	unsigned long pfn;
 	phys_addr_t addr, end;
-	unsigned long pgd_levels = kvm->arch.pgd_levels;
+	unsigned long pgd_levels = kvm_riscv_gstage_max_pgd_levels;
 	struct kvm_mmu_memory_cache pcache = {
 		.gfp_custom = (in_atomic) ? GFP_ATOMIC | __GFP_ACCOUNT : 0,
 		.gfp_zero = __GFP_ZERO,
@@ -52,8 +51,6 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa, phys_addr_t hpa,
 	struct kvm_gstage_mapping map;
 	struct kvm_gstage gstage;
 
-	kvm_riscv_gstage_init(&gstage, kvm);
-
 	end = (gpa + size + PAGE_SIZE - 1) & PAGE_MASK;
 	pfn = __phys_to_pfn(hpa);
 	prot = pgprot_noncached(PAGE_WRITE);
@@ -72,7 +69,10 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa, phys_addr_t hpa,
 			goto out;
 
 		write_lock(&kvm->mmu_lock);
-		ret = kvm_riscv_gstage_set_pte(&gstage, &pcache, &map);
+		if (kvm_riscv_gstage_init(&gstage, kvm))
+			ret = kvm_riscv_gstage_set_pte(&gstage, &pcache, &map);
+		else
+			ret = -EFAULT;
 		write_unlock(&kvm->mmu_lock);
 		if (ret)
 			goto out;
@@ -88,12 +88,11 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa, phys_addr_t hpa,
 void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long size)
 {
 	struct kvm_gstage gstage;
-	bool flush;
-
-	kvm_riscv_gstage_init(&gstage, kvm);
+	bool flush = false;
 
 	write_lock(&kvm->mmu_lock);
-	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
+	if (kvm_riscv_gstage_init(&gstage, kvm))
+		flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
 	write_unlock(&kvm->mmu_lock);
 
 	if (flush)
@@ -146,7 +145,7 @@ static bool mmu_split_huge_pages(struct kvm_gstage *gstage,
 			write_lock(&kvm->mmu_lock);
 		}
 
-		if (!kvm->arch.pgd)
+		if (!kvm->arch.pgd || gstage->pgd != kvm->arch.pgd)
 			return flush;
 
 		flush |= kvm_riscv_gstage_split_huge(gstage, pcache, addr, 0, false);
@@ -167,7 +166,8 @@ void kvm_arch_mmu_enable_log_dirty_pt_masked(struct kvm *kvm,
 	phys_addr_t end = (base_gfn + __fls(mask) + 1) << PAGE_SHIFT;
 	struct kvm_gstage gstage;
 
-	kvm_riscv_gstage_init(&gstage, kvm);
+	if (!kvm_riscv_gstage_init(&gstage, kvm))
+		return;
 
 	kvm_riscv_gstage_wp_pt_masked(&gstage, base_gfn, mask);
 
@@ -205,16 +205,15 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
 	gpa_t gpa = slot->base_gfn << PAGE_SHIFT;
 	phys_addr_t size = slot->npages << PAGE_SHIFT;
 	struct kvm_gstage gstage;
-	bool flush;
-
-	kvm_riscv_gstage_init(&gstage, kvm);
+	u64 nr_pages = 0;
 
 	write_lock(&kvm->mmu_lock);
-	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
+	if (kvm_riscv_gstage_init(&gstage, kvm))
+		nr_pages = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, true);
+	if (nr_pages)
+		kvm_flush_remote_tlbs_range(kvm, slot->base_gfn + slot->npages - nr_pages,
+					    nr_pages);
 	write_unlock(&kvm->mmu_lock);
-	if (flush)
-		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
-					    size >> PAGE_SHIFT);
 }
 
 static void mmu_split_memory_region(struct kvm *kvm, int slot)
@@ -224,12 +223,11 @@ static void mmu_split_memory_region(struct kvm *kvm, int slot)
 	phys_addr_t start = memslot->base_gfn << PAGE_SHIFT;
 	phys_addr_t end = (memslot->base_gfn + memslot->npages) << PAGE_SHIFT;
 	struct kvm_gstage gstage;
-	bool flush;
-
-	kvm_riscv_gstage_init(&gstage, kvm);
+	bool flush = false;
 
 	write_lock(&kvm->mmu_lock);
-	flush = mmu_split_huge_pages(&gstage, start, end);
+	if (kvm_riscv_gstage_init(&gstage, kvm))
+		flush = mmu_split_huge_pages(&gstage, start, end);
 	write_unlock(&kvm->mmu_lock);
 
 	if (flush)
@@ -332,20 +330,17 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
 bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 {
 	struct kvm_gstage gstage;
-	bool flush;
-
-	if (!kvm->arch.pgd)
-		return false;
+	u64 nr_pages;
 
 	lockdep_assert_held_write(&kvm->mmu_lock);
 
-	kvm_riscv_gstage_init(&gstage, kvm);
-	flush = kvm_riscv_gstage_unmap_range(&gstage, range->start << PAGE_SHIFT,
-					     (range->end - range->start) << PAGE_SHIFT,
-					     range->may_block);
-	if (flush)
-		kvm_flush_remote_tlbs_range(kvm, range->start,
-					    range->end - range->start);
+	if (!kvm_riscv_gstage_init(&gstage, kvm))
+		return false;
+	nr_pages = kvm_riscv_gstage_unmap_range(&gstage, range->start << PAGE_SHIFT,
+						(range->end - range->start) << PAGE_SHIFT,
+						range->may_block);
+	if (nr_pages)
+		kvm_flush_remote_tlbs_range(kvm, range->end - nr_pages, nr_pages);
 	return false;
 }
 
@@ -357,8 +352,7 @@ static bool kvm_riscv_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range,
 	guard(rcu)();
 	lockdep_assert_not_held(&kvm->mmu_lock);
 
-	kvm_riscv_gstage_init(&gstage, kvm);
-	if (!gstage.pgd)
+	if (!kvm_riscv_gstage_init(&gstage, kvm))
 		return false;
 
 	return kvm_riscv_gstage_age_range(&gstage, range->start << PAGE_SHIFT,
@@ -549,12 +543,12 @@ static bool kvm_riscv_mmu_dirty_log_write_fault_fast(struct kvm *kvm,
 	bool dirty_marked = false;
 	bool ret;
 
-	kvm_riscv_gstage_init(&gstage, kvm);
 	mmu_seq = kvm->mmu_invalidate_seq;
 
 	read_lock(&kvm->mmu_lock);
 
-	if (mmu_invalidate_retry_gfn(kvm, mmu_seq, gfn)) {
+	if (!kvm_riscv_gstage_init(&gstage, kvm) ||
+	    mmu_invalidate_retry_gfn(kvm, mmu_seq, gfn)) {
 		ret = false;
 		goto out_unlock;
 	}
@@ -634,8 +628,6 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct kvm_memory_slot *memslot,
 	struct kvm_gstage gstage;
 	struct page *page;
 
-	kvm_riscv_gstage_init(&gstage, kvm);
-
 	/* Setup initial state of output mapping */
 	memset(out_map, 0, sizeof(*out_map));
 
@@ -643,8 +635,8 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct kvm_memory_slot *memslot,
 	    kvm_riscv_mmu_dirty_log_write_fault_fast(kvm, memslot, gpa, out_map))
 		return 0;
 
-	/* We need minimum second+third level pages */
-	ret = kvm_mmu_topup_memory_cache(pcache, kvm->arch.pgd_levels);
+	/* Size the cache before acquiring the shared root under mmu_lock. */
+	ret = kvm_mmu_topup_memory_cache(pcache, kvm_riscv_gstage_max_pgd_levels);
 	if (ret) {
 		kvm_err("Failed to topup G-stage cache\n");
 		return ret;
@@ -718,6 +710,11 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct kvm_memory_slot *memslot,
 
 	write_lock(&kvm->mmu_lock);
 
+	if (!kvm_riscv_gstage_init(&gstage, kvm)) {
+		ret = -EFAULT;
+		goto out_unlock;
+	}
+
 	if (mmu_invalidate_retry(kvm, mmu_seq)) {
 		unused = true;
 		goto out_unlock;
@@ -831,24 +828,22 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
 {
 	struct kvm_gstage gstage;
 	void *pgd = NULL;
-	bool flush = false;
 
 	write_lock(&kvm->mmu_lock);
-	if (kvm->arch.pgd) {
-		kvm_riscv_gstage_init(&gstage, kvm);
-		flush = kvm_riscv_gstage_unmap_all(&gstage);
-		pgd = READ_ONCE(kvm->arch.pgd);
+	if (kvm_riscv_gstage_init(&gstage, kvm)) {
+		kvm_riscv_gstage_unmap_all(&gstage);
+		pgd = gstage.pgd;
 		/*
 		 * Keep pgd_levels unchanged for lockless walkers that already
 		 * observed the old root.
 		 */
 		WRITE_ONCE(kvm->arch.pgd, NULL);
 		kvm->arch.pgd_phys = 0;
-	}
-	write_unlock(&kvm->mmu_lock);
 
-	if (flush)
+		/* Synchronize before another invalidator can see the detached root. */
 		kvm_flush_remote_tlbs(kvm);
+	}
+	write_unlock(&kvm->mmu_lock);
 
 	if (pgd)
 		call_rcu(&virt_to_page(pgd)->rcu_head, kvm_riscv_mmu_free_pgd_rcu);

base-commit: bd68956997dddcc3b1a7dd2fadadf584529027a1
-- 
2.56.1

