Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274937;
	b=i34DV24Kw7orG3kT85X26Bwr0SgJt2vSO1pzp4W9k942/Xq/Q98HzIdzaqqJEn5WQtuX
	 atdoQoYdZU5WkL8Yd+0JxDzzRi2p09KUtBV6W8yoF2uYryEExueewOnIhXt63mcVQR+sP
	 AbAawUOnxJOWmk97O18iv3hyLGQPrljoYVnW7H+5JPbTul0A3anK1JXHZH5/4v4HfWq+r
	 fR4Bz09VQcHUONiQz1GgP5yKWejsIvxnYJXhQOdp2MVj7tyRto61oKyhHExbtrXAe2jzP
	 cxw7CHyAOXnYlrECWPqWamDbtIAAVhz5q8lprMNJa97dZYDiK5F9RwDGF+MOxusKZVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274937;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=z59wezozM2UT7/nwNIFCsGfBJ3gHV5GLWM3CKeVySv8=;
	b=gYycsbaJ6ki3VaQdQnx4hRTAW9GJq9wmbfxQc297pzMdIwWURUapE9S6o3GGiWsJ2IGQ
	 rT02w324JPQPEUP/0ymdAARxlibLxQHICNVl6q94byX8gv6uCj6/D72A5LNtGGtJXw/NF
	 5zfoyF1vuLda1zm8FoTpfVEcbhCqp+/WU/okZnCxe6q+C1LjCOEpyl7y2vcbpzANbIZ6M
	 OLqv5MEeKCn4hGfdPv1R546PGzFAmQe0o11c5715Bmy6jE/GdoNHowkw3ah28ZEZtqKc5
	 vrZFsHO9OSYqy/N/zvBtQcfAfH1My0msDi4JRHU4FTFU0Cp7kFsDkPomh7MASfSuTKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ogB35Im0;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93B9606A32C;
	Thu,  3 Dec 2026 05:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93B9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ogB35Im0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=z5
	9wezozM2UT7/nwNIFCsGfBJ3gHV5GLWM3CKeVySv8=; b=ogB35Im0xNGxwJ00BA
	Jgs5Hz+rKo6QGFW7B5MFp5SNlGnMRdXoN68kve+wnzagwsrcbh3wyntEweQXBwjB
	lIYjiS8WhZZuxYRIzxpPsBufVsD8axHCrIfNUIMBdSrz303XD4bkDdWBpZbem7SH
	+2Lr10ShWgPhPaAMm3iz+Am5w=
Received: from ubuntu (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3X82i+hBrhcoZMA--.19307S2;
	Thu, 03 Dec 2026 13:14:29 +0800 (CST)
From: Can Qi <qican5708@163.com>
To: anup@brainfault.org
Cc: atish.patra@linux.dev,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Can Qi <qican5708@163.com>
Subject: [PATCH v5] KVM: riscv: Allow rescheduling during G-stage unmap and teardown
Date: Thu,  3 Dec 2026 13:14:06 +0800
Message-ID: <20261203051406.245031-1-qican5708@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAAhSdy1mzSu+zY5ZgQTCopUbFcuXhdZuMqVd1Ao7UkW_Xsv7MA@mail.gmail.com>
References: <CAAhSdy1mzSu+zY5ZgQTCopUbFcuXhdZuMqVd1Ao7UkW_Xsv7MA@mail.gmail.com>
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
X-CM-TRANSID:_____wD3X82i+hBrhcoZMA--.19307S2
X-Coremail-Antispam: 1Uf129KBjvAXoW3Cr18JF4kKw1DJF1fWry3urg_yoW8GryUZo
	W0qr4ruF409340kryjyw1xKFyjqayvkrZrWr15XFZIgFy2q34UZrWUK398Ga47Wr1j9Fyf
	ZFWfXrW7JF18G3Z3n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTRIdgAUUUUU
X-CM-SenderInfo: ptlft0avxqmqqrwthudrp/xtbCzRfKiGsQ+reeXgAA3u

Removing a populated memslot or destroying a VM can walk a large
G-stage range while holding mmu_lock. Limit the time spent holding the
lock continuously and let other tasks run while tearing down a VM.

Process sleepable memslot and MMU notifier unmaps in PMD-sized chunks.
Advance past holes and fully covered block mappings, even when they
extend past a chunk. Finish any pending remote TLB invalidations before
yielding the lock, and read the current root under the lock before
walking the next chunk. Flush the remaining batch before returning.

Detach the root and request the full VM TLB flush under mmu_lock
before starting teardown. The VM is being rolled back during setup,
its owner mm is exiting, or the last KVM reference has been dropped.
No vCPU can still run with the detached root in these cases.

Recursively clear the old tree outside mmu_lock and check for
rescheduling as page tables are removed. Keep RCU-delayed freeing for
the root and its descendants so lockless aging walkers can finish.

Earlier revisions were co-developed with Quan Zhou. Codex assisted
with implementation and QEMU validation. Sashiko identified the
redundant final range flush during review.

Link: https://lore.kernel.org/r/20251113052452.975081-4-rananta@google.com
---

Changes in v5

- Rebase on the RISC-V KVM queue at ffdc855900a8.
- Keep the existing G-stage initializer and lockless aging path.
- Use an outer PMD-sized walk for memslot and notifier unmaps. Batch
  invalidations until a possible lock drop or the end of the walk.
- Detach the G-stage root before the recursive VM teardown and allow
  rescheduling while reclaiming the old page tables.

Testing

- Built RV64 Image and RV32 KVM objects.
- On QEMU 10.0.0 TCG with two CPUs, guest_print_test,
  memslot_modification_stress_test, dirty_log_test, pre_fault_memory_test
  and mmu_stress_test -c 2 -m 2 -s 1 passed on the base and with the patch.
- Trace confirmed that both memslot and notifier unmaps issued pending
  invalidations before dropping mmu_lock. In seven contended 1 GiB
  memslot removals per kernel, median wakeup latency fell from
  18.55 ms to 52 us with removal time around 20 ms on both kernels.
- Abrupt VMM exit with 16 GiB of dense 4 KiB G-stage mappings over
  repeated 1 GiB backing reduced the longest uninterrupted interval
  within the recursive walk from 132.86-134.05 ms to 1.06-1.09 ms in
  two paired TCG runs. Each run reclaimed 8210 descendant tables and
  one PGD.
- In 16 runs racing owner mm exit against close of the final VM fd,
  both teardown entries ran and only one walked and reclaimed the tree.
  Two 128 MiB exit tests also passed with lockdep enabled.

v4: https://lore.kernel.org/r/20261130102644.928941-1-qican5708@163.com

 arch/riscv/include/asm/kvm_gstage.h |   6 +-
 arch/riscv/kvm/gstage.c             |  77 ++++++++++----------
 arch/riscv/kvm/mmu.c                | 106 +++++++++++++++++-----------
 3 files changed, 106 insertions(+), 83 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm/kvm_gstage.h
index bff1c3812..9913f6c5f 100644
--- a/arch/riscv/include/asm/kvm_gstage.h
+++ b/arch/riscv/include/asm/kvm_gstage.h
@@ -80,10 +80,10 @@ enum kvm_riscv_gstage_op {
 bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
 			     pte_t *ptep, u32 ptep_level, enum kvm_riscv_gstage_op op);
 
-bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
-				  gpa_t start, gpa_t size, bool may_block);
+s64 kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
+				 gpa_t addr, gpa_t end, gpa_t chunk_end, bool *flush);
 
-bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage);
+void kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage);
 
 bool kvm_riscv_gstage_wp_range(struct kvm_gstage *gstage, gpa_t start, gpa_t end);
 bool kvm_riscv_gstage_age_range(struct kvm_gstage *gstage, gpa_t start,
diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index 241f4c19c..7c3d4bc86 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -396,8 +396,9 @@ bool kvm_riscv_gstage_split_huge(struct kvm_gstage *gstage,
 	return need_flush;
 }
 
-bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
-			     pte_t *ptep, u32 ptep_level, enum kvm_riscv_gstage_op op)
+static bool gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
+			  pte_t *ptep, u32 ptep_level, enum kvm_riscv_gstage_op op,
+			  bool resched)
 {
 	int i, ret;
 	pte_t pte, *next_ptep;
@@ -425,10 +426,12 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
 		if (op == GSTAGE_OP_CLEAR)
 			set_pte(ptep, __pte(0));
 		for (i = 0; i < PTRS_PER_PTE; i++)
-			flush |= kvm_riscv_gstage_op_pte(gstage, addr + i * next_page_size,
-							 &next_ptep[i], next_ptep_level, op);
+			flush |= gstage_op_pte(gstage, addr + i * next_page_size,
+					       &next_ptep[i], next_ptep_level, op, resched);
 		if (op == GSTAGE_OP_CLEAR)
 			gstage_free_page_table(next_ptep);
+		if (resched)
+			cond_resched();
 	} else {
 		if (op == GSTAGE_OP_CLEAR) {
 			set_pte(ptep, __pte(0));
@@ -445,68 +448,68 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
 	return flush;
 }
 
-bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
-				  gpa_t start, gpa_t size, bool may_block)
+bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
+			     pte_t *ptep, u32 ptep_level, enum kvm_riscv_gstage_op op)
+{
+	return gstage_op_pte(gstage, addr, ptep, ptep_level, op, false);
+}
+
+/*
+ * Walk one chunk of the range ending at @end and report the next GPA.
+ * A hole or a fully covered block mapping can extend past @chunk_end.
+ * The caller must flush any cleared mappings before releasing its lock.
+ */
+s64 kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
+				 gpa_t addr, gpa_t end, gpa_t chunk_end, bool *flush)
 {
 	int ret;
 	pte_t *ptep;
 	u32 ptep_level;
 	bool found_leaf;
 	unsigned long page_size;
-	gpa_t addr = start, end = start + size;
-	bool flush = false;
 
-	while (addr < end) {
+	while (addr < chunk_end) {
 		found_leaf = kvm_riscv_gstage_get_leaf(gstage, addr, &ptep, &ptep_level);
 		ret = gstage_level_to_page_size(gstage, ptep_level, &page_size);
 		if (ret)
-			break;
+			return ret;
 
-		if (!found_leaf) {
-			addr = ALIGN(addr + 1, page_size);
-		} else {
-			if (!(addr & (page_size - 1)) && ((end - addr) >= page_size))
-				flush |= kvm_riscv_gstage_op_pte(gstage, addr, ptep,
+		if (found_leaf) {
+			if (IS_ALIGNED(addr, page_size) && end - addr >= page_size)
+				*flush |= kvm_riscv_gstage_op_pte(gstage, addr, ptep,
 								 ptep_level, GSTAGE_OP_CLEAR);
-			else {
+			else
 				WARN_ONCE(1, "Skip unmap range addr: %#llx, end: %#llx, page_size: %#lx\n",
 						addr, end, page_size);
-			}
-
-			addr += page_size;
 		}
 
-		/*
-		 * If the range is too large, release the kvm->mmu_lock
-		 * to prevent starvation and lockup detector warnings.
-		 */
-		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < end)
-			cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
+		addr = ALIGN(addr + 1, page_size);
 	}
 
-	return flush;
+	return min(addr, end);
 }
 
 /*
- * Clear every G-stage mapping and free all page tables below the PGD.
- * kvm_riscv_gstage_unmap_range() only clears leaf PTEs and leaves the
- * page tables in place, so it cannot be used to tear down a G-stage.
+ * Clear the mappings and reclaim the page tables below a detached PGD.
+ * The caller must exclude hardware walkers and release mmu_lock first.
  */
-bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage)
+void kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage)
 {
 	u32 level = gstage->pgd_levels - 1;
 	pte_t *pgd = (pte_t *)gstage->pgd;
 	unsigned long i, page_size;
-	bool flush = false;
 
-	if (gstage_level_to_page_size(gstage, level, &page_size))
-		return false;
+	might_sleep();
 
-	for (i = 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++)
-		flush |= kvm_riscv_gstage_op_pte(gstage, i * page_size, &pgd[i],
-						 level, GSTAGE_OP_CLEAR);
+	if (gstage_level_to_page_size(gstage, level, &page_size))
+		return;
 
-	return flush;
+	for (i = 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++) {
+		gstage_op_pte(gstage, i * page_size, &pgd[i], level,
+			      GSTAGE_OP_CLEAR, true);
+		if (IS_ALIGNED(i + 1, PTRS_PER_PTE))
+			cond_resched();
+	}
 }
 
 bool kvm_riscv_gstage_wp_range(struct kvm_gstage *gstage, gpa_t start, gpa_t end)
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index e92d564f9..29f5de42f 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -85,20 +85,56 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa, phys_addr_t hpa,
 	return ret;
 }
 
-void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long size)
+/*
+ * Process one PMD-sized span at a time, so base-page mappings cannot
+ * hold mmu_lock for an entire large memslot when rescheduling is needed.
+ * Keep one batch of invalidations for as long as the write lock is held.
+ */
+static void mmu_unmap_range(struct kvm *kvm, gpa_t addr, gpa_t end, bool may_block)
 {
-	struct kvm_gstage gstage;
-	bool flush;
+	gfn_t batch_start = addr >> PAGE_SHIFT;
+	bool flush = false;
 
-	kvm_riscv_gstage_init(&gstage, kvm);
+	lockdep_assert_held_write(&kvm->mmu_lock);
 
-	write_lock(&kvm->mmu_lock);
-	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
-	write_unlock(&kvm->mmu_lock);
+	while (addr < end) {
+		gpa_t chunk_end = may_block ? min(end, ALIGN(addr + 1, PMD_SIZE)) : end;
+		struct kvm_gstage gstage;
+		gfn_t next_gfn;
+		s64 next;
+
+		/* Teardown can detach the root while the lock is dropped. */
+		kvm_riscv_gstage_init(&gstage, kvm);
+		if (!gstage.pgd)
+			break;
+
+		next = kvm_riscv_gstage_unmap_range(&gstage, addr, end, chunk_end, &flush);
+		if (WARN_ON_ONCE(next < 0))
+			break;
+
+		addr = next;
+		if (!may_block || addr == end ||
+		    !(need_resched() || rwlock_needbreak(&kvm->mmu_lock)))
+			continue;
+
+		/* A concurrent invalidator must not miss PTEs we have cleared. */
+		next_gfn = addr >> PAGE_SHIFT;
+		if (flush)
+			kvm_flush_remote_tlbs_range(kvm, batch_start, next_gfn - batch_start);
+		flush = false;
+		batch_start = next_gfn;
+		cond_resched_rwlock_write(&kvm->mmu_lock);
+	}
 
 	if (flush)
-		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
-					    size >> PAGE_SHIFT);
+		kvm_flush_remote_tlbs_range(kvm, batch_start, (end >> PAGE_SHIFT) - batch_start);
+}
+
+void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long size)
+{
+	write_lock(&kvm->mmu_lock);
+	mmu_unmap_range(kvm, gpa, gpa + size, false);
+	write_unlock(&kvm->mmu_lock);
 }
 
 static bool need_topup_split_caches_or_resched(struct kvm *kvm, int count)
@@ -203,18 +239,11 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
 				   struct kvm_memory_slot *slot)
 {
 	gpa_t gpa = slot->base_gfn << PAGE_SHIFT;
-	phys_addr_t size = slot->npages << PAGE_SHIFT;
-	struct kvm_gstage gstage;
-	bool flush;
-
-	kvm_riscv_gstage_init(&gstage, kvm);
+	gpa_t end = (slot->base_gfn + slot->npages) << PAGE_SHIFT;
 
 	write_lock(&kvm->mmu_lock);
-	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
+	mmu_unmap_range(kvm, gpa, end, true);
 	write_unlock(&kvm->mmu_lock);
-	if (flush)
-		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
-					    size >> PAGE_SHIFT);
 }
 
 static void mmu_split_memory_region(struct kvm *kvm, int slot)
@@ -331,21 +360,8 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
 
 bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 {
-	struct kvm_gstage gstage;
-	bool flush;
-
-	if (!kvm->arch.pgd)
-		return false;
-
-	lockdep_assert_held_write(&kvm->mmu_lock);
-
-	kvm_riscv_gstage_init(&gstage, kvm);
-	flush = kvm_riscv_gstage_unmap_range(&gstage, range->start << PAGE_SHIFT,
-					     (range->end - range->start) << PAGE_SHIFT,
-					     range->may_block);
-	if (flush)
-		kvm_flush_remote_tlbs_range(kvm, range->start,
-					    range->end - range->start);
+	mmu_unmap_range(kvm, range->start << PAGE_SHIFT, range->end << PAGE_SHIFT,
+			range->may_block);
 	return false;
 }
 
@@ -830,31 +846,35 @@ static void kvm_riscv_mmu_free_pgd_rcu(struct rcu_head *head)
 	__free_pages(page, order);
 }
 
+/*
+ * This runs on VM creation rollback, after the last KVM reference is
+ * dropped, or on teardown of the owner mm. No vCPU can still run with
+ * the old G-stage root.
+ */
 void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
 {
 	struct kvm_gstage gstage;
-	void *pgd = NULL;
-	bool flush = false;
 
 	write_lock(&kvm->mmu_lock);
-	if (kvm->arch.pgd) {
-		kvm_riscv_gstage_init(&gstage, kvm);
-		flush = kvm_riscv_gstage_unmap_all(&gstage);
-		pgd = READ_ONCE(kvm->arch.pgd);
+	kvm_riscv_gstage_init(&gstage, kvm);
+	if (gstage.pgd) {
 		/*
 		 * Keep pgd_levels unchanged for lockless walkers that already
 		 * observed the old root.
 		 */
 		WRITE_ONCE(kvm->arch.pgd, NULL);
 		kvm->arch.pgd_phys = 0;
+
+		/* Flush before another invalidator can observe the detached root. */
+		kvm_flush_remote_tlbs(kvm);
 	}
 	write_unlock(&kvm->mmu_lock);
 
-	if (flush)
-		kvm_flush_remote_tlbs(kvm);
+	if (!gstage.pgd)
+		return;
 
-	if (pgd)
-		call_rcu(&virt_to_page(pgd)->rcu_head, kvm_riscv_mmu_free_pgd_rcu);
+	kvm_riscv_gstage_unmap_all(&gstage);
+	call_rcu(&virt_to_page(gstage.pgd)->rcu_head, kvm_riscv_mmu_free_pgd_rcu);
 }
 
 void kvm_riscv_mmu_update_hgatp(struct kvm_vcpu *vcpu)

base-commit: ffdc855900a894034a63a46d699e0326dea3c991
-- 
2.56.1

