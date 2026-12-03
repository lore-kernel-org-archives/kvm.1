Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288055;
	b=5t7QAQhJh3BfdWhGRWhdxabX8O6yrSHybJXYwePgyOzLWC/ezbU48IDuTeYo/VuU277U
	 Ht1wDechD7dtDYJxRiUpFzZ4PjgScFC8dtREC3rEJcegHa8gKzpg6mYQtb3Y8NtIPqSrl
	 gnKO8v7M2zQiDcGfoaTH9+jF/0Q0FjoUaPY6lhxAmNbbIk1n1leY3bAaMXSu5oQvyYDKo
	 vEHT+CPR6OX99kBCBSOnDMw5kh9Z6N/k/n4WjkE+G/6u1PRe6R8JdhPLxJHsaqoZQwtM4
	 ucSMGErStMbzLSf1Tfa74PfycO5ViSn8n8B+nNNlLdknIyGTEowBp1u8/RnyzUzkgsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288055;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HmqO8O4hcPnQMmaMvhk0fzSOmAaKbfRQaRB6gOSg3iM=;
	b=jExAkSRu72i57o/QZignRGdou5OInukKLrt6wuWE6In+LQUSuz5fHAHONmxjB6m6OUET
	 QAPAwCAHKTIvlYk1Mp5p+F5iEbvG01tNZwuFeg6O/Db1COy8Nyzxm8voT58CqRvGWarYS
	 blFScB80rDP6WmUs3d+5v6UOkPVEgIfp6PkLeCYgDy149Kb3DU0OyB55xeKxQLzuFScS8
	 1ZMpJ7/MjFTsV2y3qcaFIUBvmHFsR8OB6PKZWz/2j7F+GU0ZcuGM2cVk9vyZad0qnRfFZ
	 OKDaJyJJEZxA7NYIL1+vytJyPaWm4XpL0cklVRp3l8/pR4PIyF10AdKoPDU432s7O/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FgsAX6m+;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF05B606A322;
	Thu,  3 Dec 2026 08:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF05B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FgsAX6m+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Hm
	qO8O4hcPnQMmaMvhk0fzSOmAaKbfRQaRB6gOSg3iM=; b=FgsAX6m+MwV8vb1zsc
	wjHh2ME9bdNnAppioWN/isgPizsDjA6uT8AqqVVdHosUo/SU6B1w4wputdhMfo5I
	kbe3CcbFAUFfGDFvn0/G/r7q1F2p9/wlDJ5wW1pnQDy/nlQPgPpBOzEQpk3Wa8Au
	krYPTk3Ljn6tFQLM8LDmb4VDc=
Received: from ubuntu (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3HzzyLRFrX1gNMQ--.44030S2;
	Thu, 03 Dec 2026 16:53:13 +0800 (CST)
From: Can Qi <qican5708@163.com>
To: kvm-riscv@lists.infradead.org
Cc: Can Qi <qican5708@163.com>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7] KVM: riscv: Allow rescheduling during G-stage unmap and teardown
Date: Thu,  3 Dec 2026 16:53:03 +0800
Message-ID: <20261203085304.30912-1-qican5708@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:_____wD3HzzyLRFrX1gNMQ--.44030S2
X-Coremail-Antispam: 1Uf129KBjvAXoWfJF1DGw4rJFW5XFWUtF4rGrg_yoW8JFy7to
	W0qr4ruF409ry0kryUAw1xtFyjqFWvkrZ7Wr15XFWagFy2q34Uu3yUK398Ka47Wr1UuFyf
	ZFWSqrW7GFy8G3Wxn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTRIksDUUUUU
X-CM-SenderInfo: ptlft0avxqmqqrwthudrp/xtbC7xmoZmsRLfm7qAAA3F

Removing a populated memslot or destroying a VM can walk a large
G-stage range while holding mmu_lock. Limit the time spent holding the
lock continuously and let other tasks run while tearing down a VM.

Process sleepable memslot and MMU notifier unmaps in PMD-sized chunks.
Advance past holes and fully covered block mappings, even when they
extend past a chunk. Finish any pending remote TLB invalidations before
yielding the lock, and read the current root under the lock before
walking the next chunk. Use a full VMID flush before dropping the lock
so repeated requests can coalesce in each vCPU's request bit and avoid
queueing per-page invalidations for PMD-sized batches. Flush the
remaining range before returning.

Detach the root and request the full VM TLB flush under mmu_lock
before starting teardown. The VM is being rolled back during setup,
its owner mm is exiting, or the last KVM reference has been dropped.
No vCPU can still run with the detached root in these cases.

Recursively clear the old tree outside mmu_lock and check for
rescheduling as page tables are removed. Keep RCU-delayed freeing for
the root and its descendants so lockless aging walkers can finish.

Codex assisted with implementation and earlier QEMU validation.
Sashiko identified redundant final range flushes and the cost of
queueing range fences at reschedule points.

Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Can Qi <qican5708@163.com>
---

Changes in v7

- Use a full VMID flush before yielding to avoid queueing range
  fences for PMD-sized batches. Keep the final range flush.

Changes in v6

- Add the co-developer credit and sign-off trailers.

Changes in v5

- Rebase on the RISC-V KVM queue at ffdc855900a8.
- Keep the existing G-stage initializer and lockless aging path.
- Use an outer PMD-sized walk for memslot and notifier unmaps. Batch
  invalidations until a possible lock drop or the end of the walk.
- Detach the G-stage root before the recursive VM teardown and allow
  rescheduling while reclaiming the old page tables.

v4: https://lore.kernel.org/r/20261130102644.928941-1-qican5708@163.com

 arch/riscv/include/asm/kvm_gstage.h |   6 +-
 arch/riscv/kvm/gstage.c             |  77 ++++++++++----------
 arch/riscv/kvm/mmu.c                | 108 +++++++++++++++++-----------
 3 files changed, 108 insertions(+), 83 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm/kvm_gstage.h
index bff1c38..9913f6c 100644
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
index 241f4c1..7c3d4bc 100644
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
index e92d564..7f664d0 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -85,20 +85,58 @@ out:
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
+		/*
+		 * Flush before dropping the lock so a concurrent invalidator
+		 * cannot miss cleared PTEs. Use a full VMID flush to avoid
+		 * queuing a range fence at each yield.
+		 */
+		if (flush)
+			kvm_flush_remote_tlbs(kvm);
+		flush = false;
+		batch_start = addr >> PAGE_SHIFT;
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
@@ -203,18 +241,11 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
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
@@ -331,21 +362,8 @@ out:
 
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
 
@@ -830,31 +848,35 @@ static void kvm_riscv_mmu_free_pgd_rcu(struct rcu_head *head)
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

