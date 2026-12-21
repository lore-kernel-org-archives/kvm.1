Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838661;
	b=OHR8EIaNCnBVwa2IJmWZv1mlNQT2Euxe/cMvAv7hEwBAZa77ELvPI/dmOD8/GK2te+xq
	 S9hxkdlWpJsi991ZSI0d4Zy07zl5NlSgUKV6UHU6wxWijznL9IIp/3tMx3o1rmVUuEwah
	 EU9nVpRJWUci5U3Gd/1hQznJi1aGKxdHkR3ilC9f7nfuF5uEjWopQSm/cX0cjwqBOcQiJ
	 zShADg7AofAY6UlE0+qtJsAksHNfRJ/4IxL/XnQ65WFWqCHQ28Yyis1qILLlPaR/rR0AM
	 CBASB8N2aMah7Ez+0CpjlthbPEM8oZYdm/dd6tXhz62qpk8lJSdlgYnN03H5VcWvvUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838661;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=90Hxj77ZFKJ1gNZVqcNEEUoDhb5VDZ8S1lkMDGXNIxo=;
	b=2wJ62dWm3u+NfryXLRoet2VO/7g1yabPn9T/Rn2p9mYZo+Gup7lV+SFTBVJt9YaYA1I/
	 a1uENoX+dx3cu7qFyc3e7yAZkXyRliUagvXWFnZ0wUtWJuZkYEDmn5KHFXBw/PwnO/vku
	 OPDTMoG/mW5+FZDaLBiE1F2UsicJBvRkA7qtA9ariUrcba9YvJoz7K5kA9DyCp5+y1WX7
	 Nc+1F0FAXJ92XoXCwZxnSqN//nNC6yrt/OOrCaLIpUHMJ4Yk8XUX17f0zUQjl5B4u58Z/
	 vtzEBrbn4vDCRaHVIupRmGO6LwYTSeNhenHI68YpxDh/l1XzAMQonXYx92HBUB3rxWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lingcage.com;
	spf=pass smtp.mailfrom=lingcage.com;
	arc=none smtp.remote-ip=115.124.28.100
Received: from out28-100.mail.aliyun.com (out28-100.mail.aliyun.com [115.124.28.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC40606A6A7
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC40606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lingcage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lingcage.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.118098-0.000790446-0.881111;FP=9914156920443782374|4|2|7|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=ruoqing.he@lingcage.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kSknxMw_1797838651;
Received: from ubuntu..(mailfrom:ruoqing.he@lingcage.com fp:SMTPD_---.kSknxMw_1797838651 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 15:37:31 +0800
From: Ruoqing He <ruoqing.he@lingcage.com>
To: kvm-riscv@lists.infradead.org
Cc: kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	anup@brainfault.org,
	atish.patra@linux.dev,
	palmer@dabbelt.com,
	andrew.jones@linux.dev,
	Ruoqing He <ruoqing.he@lingcage.com>
Subject: [RFC PATCH 04/10] KVM: riscv: Add PVM shadow MMU
Date: Mon, 21 Dec 2026 07:36:39 +0000
Message-ID: <20261221073645.3768556-5-ruoqing.he@lingcage.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
References: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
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

Add host_mmu.c as the first unit of kvm-pvm.ko. It maintains two Sv39
shadow page tables per vCPU for guest supervisor and user modes. Host
pages are pinned and tracked with reverse mappings for mmu_notifier
invalidation and dirty-log write protection. Contiguous 2 MiB host
memory is mapped as 2 MiB shadow leaves. Page reclamation waits for
remote TLB shootdowns to finish.

Also add per-VM PVM state in kvm_arch and two hugepage counters in
kvm_vm_stat.

Signed-off-by: Ruoqing He <ruoqing.he@lingcage.com>
---
 arch/riscv/include/asm/kvm_host.h |   30 +
 arch/riscv/kvm/Kconfig            |    2 +
 arch/riscv/kvm/Makefile           |    4 +
 arch/riscv/kvm/backend.c          |    2 +
 arch/riscv/kvm/pvm/Kconfig        |    9 +
 arch/riscv/kvm/pvm/host_mmu.c     | 1994 +++++++++++++++++++++++++++++
 arch/riscv/kvm/pvm/pvm.h          |  286 +++++
 7 files changed, 2327 insertions(+)
 create mode 100644 arch/riscv/kvm/pvm/Kconfig
 create mode 100644 arch/riscv/kvm/pvm/host_mmu.c
 create mode 100644 arch/riscv/kvm/pvm/pvm.h

diff --git a/arch/riscv/include/asm/kvm_host.h b/arch/riscv/include/asm/kvm_host.h
index bdce08ca4b..b295537381 100644
--- a/arch/riscv/include/asm/kvm_host.h
+++ b/arch/riscv/include/asm/kvm_host.h
@@ -14,6 +14,9 @@
 #include <linux/kvm.h>
 #include <linux/kvm_types.h>
 #include <linux/spinlock.h>
+#include <linux/hashtable.h>
+#include <linux/xarray.h>
+#include <linux/workqueue.h>
 #include <asm/hwcap.h>
 #include <asm/kvm_aia.h>
 #include <asm/ptrace.h>
@@ -58,6 +61,8 @@
 
 struct kvm_vm_stat {
 	struct kvm_vm_stat_generic generic;
+	u64 pvm_shadow_huge_mapped;
+	u64 pvm_shadow_huge_split;
 };
 
 struct kvm_vcpu_stat {
@@ -81,7 +86,32 @@ struct kvm_vcpu_stat {
 struct kvm_arch_memory_slot {
 };
 
+struct pvm_reap_batch;
+
+struct kvm_pvm_arch {
+	raw_spinlock_t wp_lock;
+	DECLARE_HASHTABLE(pt_wp_hash, 10);
+	struct xarray pt_wp_2m;
+	raw_spinlock_t pfn_lock;
+	struct xarray pfn_refs;
+	raw_spinlock_t rmap_lock;
+	DECLARE_HASHTABLE(rmap_hash, 12);
+	DECLARE_HASHTABLE(huge_hash, 10);
+	atomic_t rmap_wp_gen;
+	spinlock_t reap_lock;
+	struct list_head reap_batches;
+	struct list_head overflow_rmap;
+	struct list_head overflow_huge;
+	struct delayed_work reap_work;
+	struct pvm_reap_batch *emerg_batch;
+	bool emerg_in_use;
+	atomic_t shadow_young;
+	spinlock_t mmu_lock;
+	struct list_head shadow_pages;
+};
+
 struct kvm_arch {
+	struct kvm_pvm_arch pvm;
 	/* G-stage vmid */
 	struct kvm_vmid vmid;
 
diff --git a/arch/riscv/kvm/Kconfig b/arch/riscv/kvm/Kconfig
index f100d5a764..08ec7468f3 100644
--- a/arch/riscv/kvm/Kconfig
+++ b/arch/riscv/kvm/Kconfig
@@ -48,4 +48,6 @@ config KVM_RISCV_H
 
 	  If unsure, say Y.
 
+source "arch/riscv/kvm/pvm/Kconfig"
+
 endif # VIRTUALIZATION
diff --git a/arch/riscv/kvm/Makefile b/arch/riscv/kvm/Makefile
index 16bad4de5f..091362b64e 100644
--- a/arch/riscv/kvm/Makefile
+++ b/arch/riscv/kvm/Makefile
@@ -46,3 +46,7 @@ kvm-riscv-h-y += vcpu_timer.o
 kvm-riscv-h-y += vcpu_vector.o
 kvm-riscv-h-y += vm.o
 kvm-riscv-h-y += vmid.o
+
+obj-$(CONFIG_KVM_PVM) += kvm-pvm.o
+
+kvm-pvm-y += pvm/host_mmu.o
diff --git a/arch/riscv/kvm/backend.c b/arch/riscv/kvm/backend.c
index deaf08eff9..e2332cca93 100644
--- a/arch/riscv/kvm/backend.c
+++ b/arch/riscv/kvm/backend.c
@@ -78,6 +78,8 @@ const struct kvm_stats_header kvm_vcpu_stats_header = {
 
 const struct kvm_stats_desc kvm_vm_stats_desc[] = {
 	KVM_GENERIC_VM_STATS(),
+	STATS_DESC_COUNTER(VM, pvm_shadow_huge_mapped),
+	STATS_DESC_COUNTER(VM, pvm_shadow_huge_split),
 };
 static_assert(ARRAY_SIZE(kvm_vm_stats_desc) ==
 		sizeof(struct kvm_vm_stat) / sizeof(u64));
diff --git a/arch/riscv/kvm/pvm/Kconfig b/arch/riscv/kvm/pvm/Kconfig
new file mode 100644
index 0000000000..ab08696db2
--- /dev/null
+++ b/arch/riscv/kvm/pvm/Kconfig
@@ -0,0 +1,9 @@
+config KVM_PVM
+	tristate "Pagetable-based Virtual Machine (PVM) support (EXPERIMENTAL)"
+	depends on 64BIT && RISCV_SBI && MMU && KVM
+	help
+	  Shadow MMU support for hosting paravirtualized PVM guests on RISC-V
+	  without the hardware Hypervisor (H) extension, using dual Sv39 shadow
+	  page tables, reverse mappings, and 2 MiB shadow leaves.
+
+	  If unsure, say N.
diff --git a/arch/riscv/kvm/pvm/host_mmu.c b/arch/riscv/kvm/pvm/host_mmu.c
new file mode 100644
index 0000000000..a4429864fb
--- /dev/null
+++ b/arch/riscv/kvm/pvm/host_mmu.c
@@ -0,0 +1,1994 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * RISC-V PVM Shadow MMU for the kvm-pvm.ko backend.
+ * Dual Sv39 shadow page tables per vCPU:
+ *  - Slots 0..255:   Guest user mappings (user_root: PTE_U=1; sup_root: PTE_U=1, X=0)
+ *  - Slots 256..267: Guest supervisor mappings (sup_root: PTE_U=1; user_root: empty)
+ *  - Slots 268..274: Reserved gap
+ *  - Slots 275..511: Host Linux kernel PGD entries copied from active_mm->pgd (PTE_U=0)
+ * Guest GPAs are translated to host pages via KVM memslots and GUP.
+ * GPAs not backed by RAM memslots (MMIO) are left unmapped so accesses fault
+ * and exit to userspace via KVM_EXIT_MMIO.
+ */
+#include <linux/kvm_host.h>
+#include <linux/mm.h>
+#include <linux/sched/mm.h>
+#include <linux/highmem.h>
+#include <asm/pgtable.h>
+#include "pvm.h"
+
+static void pvm_zap_all_vcpus(struct kvm *kvm);
+
+static unsigned long pvm_alloc_table(unsigned long *hva_out)
+{
+	struct page *page = alloc_page(GFP_ATOMIC | __GFP_ZERO);
+
+	if (!page)
+		return 0;
+	*hva_out = (unsigned long)page_address(page);
+	return page_to_phys(page);
+}
+
+static void pvm_free_table(unsigned long hva)
+{
+	free_page(hva);
+}
+
+static inline gfn_t *pvm_l0_gfns(unsigned long *l0_pt)
+{
+	return (gfn_t *)((char *)l0_pt + PAGE_SIZE);
+}
+
+/*
+ * L1 (PMD) shadow tables use the same order-1 layout: the second 4K records
+ * the 2M-aligned base GFN for each installed 2 MiB leaf (0xff = none).
+ */
+static inline gfn_t *pvm_l1_gfns(unsigned long *l1_pt)
+{
+	return (gfn_t *)((char *)l1_pt + PAGE_SIZE);
+}
+
+static unsigned long pvm_alloc_l1(unsigned long *hva_out)
+{
+	struct page *page = alloc_pages(GFP_ATOMIC | __GFP_ZERO | __GFP_COMP, 1);
+
+	if (!page)
+		return 0;
+	*hva_out = (unsigned long)page_address(page);
+	memset(pvm_l1_gfns((unsigned long *)*hva_out), 0xff, PAGE_SIZE);
+	return page_to_phys(page);
+}
+
+static unsigned long pvm_alloc_l0(unsigned long *hva_out)
+{
+	struct page *page = alloc_pages(GFP_ATOMIC | __GFP_ZERO | __GFP_COMP, 1);
+
+	if (!page)
+		return 0;
+	*hva_out = (unsigned long)page_address(page);
+	memset(pvm_l0_gfns((unsigned long *)*hva_out), 0xff, PAGE_SIZE);
+	return page_to_phys(page);
+}
+
+static inline unsigned long pvm_pa_to_hva(unsigned long pa)
+{
+	return (unsigned long)__va(pa);
+}
+
+/*
+ * Hold a host page reference for every installed 4K shadow leaf so the host
+ * cannot swap out, reclaim, KSM-merge, or migrate a page still mapped into a
+ * running guest U-mode shadow page table.
+ */
+static int pvm_pfn_ref_get(struct kvm *kvm, kvm_pfn_t pfn)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	unsigned long irqflags;
+	void *entry;
+	int ret = 0;
+
+	raw_spin_lock_irqsave(&kpvm->pfn_lock, irqflags);
+	entry = xa_load(&kpvm->pfn_refs, pfn);
+	if (entry) {
+		void *old = xa_store(&kpvm->pfn_refs, pfn,
+				     xa_mk_value(xa_to_value(entry) + 1), GFP_ATOMIC);
+		/* xa_store returns the previous entry on success; check xa_is_err */
+		if (xa_is_err(old))
+			ret = xa_err(old);
+	} else {
+		void *old = xa_store(&kpvm->pfn_refs, pfn, xa_mk_value(1), GFP_ATOMIC);
+
+		if (xa_is_err(old))
+			ret = xa_err(old);
+		else
+			get_page(pfn_to_page(pfn));
+	}
+	raw_spin_unlock_irqrestore(&kpvm->pfn_lock, irqflags);
+	return ret;
+}
+
+static void pvm_pfn_ref_put(struct kvm *kvm, kvm_pfn_t pfn)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	unsigned long irqflags;
+	void *entry;
+	bool last = false;
+
+	raw_spin_lock_irqsave(&kpvm->pfn_lock, irqflags);
+	entry = xa_load(&kpvm->pfn_refs, pfn);
+	if (entry) {
+		unsigned long cnt = xa_to_value(entry);
+
+		if (cnt <= 1) {
+			xa_erase(&kpvm->pfn_refs, pfn);
+			last = true;
+		} else {
+			void *old = xa_store(&kpvm->pfn_refs, pfn,
+					     xa_mk_value(cnt - 1), GFP_ATOMIC);
+
+			/*
+			 * If atomic node allocation failed on decrement, keep the
+			 * count unchanged and keep the live reference.
+			 */
+			if (xa_is_err(old))
+				last = false;
+		}
+	}
+	raw_spin_unlock_irqrestore(&kpvm->pfn_lock, irqflags);
+	if (last)
+		put_page(pfn_to_page(pfn));
+}
+
+static int pvm_pfn_ref_get_range(struct kvm *kvm, kvm_pfn_t pfn, unsigned int nr)
+{
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < nr; i++) {
+		ret = pvm_pfn_ref_get(kvm, pfn + i);
+		if (ret) {
+			while (i > 0)
+				pvm_pfn_ref_put(kvm, pfn + --i);
+			return ret;
+		}
+	}
+	return 0;
+}
+
+static void pvm_pfn_ref_put_range(struct kvm *kvm, kvm_pfn_t pfn, unsigned int nr)
+{
+	unsigned int i;
+
+	for (i = 0; i < nr; i++)
+		pvm_pfn_ref_put(kvm, pfn + i);
+}
+
+static void pvm_rmap_remove(struct kvm *kvm, unsigned long *ptep, gfn_t gfn)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	struct pvm_rmap_entry *e;
+	struct hlist_node *tmp;
+
+	if (gfn == PVM_INVALID_GFN)
+		return;
+	raw_spin_lock(&kpvm->rmap_lock);
+	hash_for_each_possible_safe(kpvm->rmap_hash, e, tmp, node, gfn) {
+		if (e->ptep == ptep && e->gfn == gfn) {
+			hash_del(&e->node);
+			kfree(e);
+			break;
+		}
+	}
+	raw_spin_unlock(&kpvm->rmap_lock);
+}
+
+/*
+ * Zap one L0 slot: unlink from rmap, clear PTE, and drop the host page pin.
+ * Every pinned L0 slot has a valid gfns[idx], used to pair pin/unpin exactly.
+ */
+static void pvm_zap_l0_slot(struct kvm *kvm, unsigned long *pt, int idx)
+{
+	gfn_t *gfns = pvm_l0_gfns(pt);
+	unsigned long old = pt[idx];
+	gfn_t gfn = gfns[idx];
+
+	pt[idx] = 0;
+	if (gfn != PVM_INVALID_GFN) {
+		gfns[idx] = PVM_INVALID_GFN;
+		pvm_rmap_remove(kvm, &pt[idx], gfn);
+	}
+	if ((old & PVM_PTE_V) && (old & PVM_PTE_LEAF))
+		pvm_pfn_ref_put(kvm, old >> 10);
+}
+
+/*
+ * Zap one L1 (PMD) slot: if it holds a 2 MiB shadow leaf, unlink its huge
+ * rmap entry and drop all 512 host page pins. Caller holds v->mmu_lock.
+ */
+static void pvm_zap_l1_slot(struct kvm *kvm, unsigned long *pt, int idx)
+{
+	gfn_t *gfns = pvm_l1_gfns(pt);
+	unsigned long old = pt[idx];
+	gfn_t base_gfn = gfns[idx];
+
+	pt[idx] = 0;
+	if ((old & PVM_PTE_V) && (old & PVM_PTE_LEAF)) {
+		if (base_gfn != PVM_INVALID_GFN) {
+			struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+			struct pvm_huge_entry *e;
+			struct hlist_node *tmp;
+
+			gfns[idx] = PVM_INVALID_GFN;
+			raw_spin_lock(&kpvm->rmap_lock);
+			hash_for_each_possible_safe(kpvm->huge_hash, e, tmp, node, base_gfn) {
+				if (e->l1_ptep == &pt[idx] && e->base_gfn == base_gfn) {
+					hash_del(&e->node);
+					kfree(e);
+					break;
+				}
+			}
+			raw_spin_unlock(&kpvm->rmap_lock);
+		}
+		pvm_pfn_ref_put_range(kvm, old >> 10, 512);
+		kvm->stat.pvm_shadow_huge_split++;
+	}
+}
+
+static void pvm_free_subtree(struct vcpu_pvm *v, unsigned long table_hva, int level)
+{
+	unsigned long *pt = (unsigned long *)table_hva;
+	/* Root PGD slots >= PVM_HOST_SLOT_START alias host kernel page tables */
+	int limit = (level == 2) ? PVM_HOST_SLOT_START : 512;
+	int i;
+
+	if (level == 2) {
+		for (i = 0; i < limit; i++) {
+			unsigned long pte = pt[i];
+
+			if ((pte & PVM_PTE_V) && !(pte & PVM_PTE_LEAF))
+				pvm_free_subtree(v, pvm_pa_to_hva((pte >> 10) << 12), 1);
+		}
+		pvm_free_table(table_hva);
+	} else if (level == 1) {
+		for (i = 0; i < 512; i++) {
+			unsigned long pte = pt[i];
+
+			if ((pte & PVM_PTE_V) && !(pte & PVM_PTE_LEAF)) {
+				pvm_free_subtree(v, pvm_pa_to_hva((pte >> 10) << 12), 0);
+			} else if (pte & PVM_PTE_V) {
+				unsigned long fl;
+
+				raw_spin_lock_irqsave(&v->mmu_lock, fl);
+				pvm_zap_l1_slot(v->vcpu.kvm, pt, i);
+				raw_spin_unlock_irqrestore(&v->mmu_lock, fl);
+			}
+		}
+		free_pages(table_hva, 1);
+	} else {
+		unsigned long fl;
+
+		raw_spin_lock_irqsave(&v->mmu_lock, fl);
+		for (i = 0; i < 512; i++)
+			pvm_zap_l0_slot(v->vcpu.kvm, pt, i);
+		raw_spin_unlock_irqrestore(&v->mmu_lock, fl);
+		free_pages(table_hva, 1);
+	}
+}
+
+bool pvm_gfn_is_readonly(struct vcpu_pvm *v, gfn_t gfn)
+{
+	struct kvm_memory_slot *slot = gfn_to_memslot(v->vcpu.kvm, gfn);
+
+	return slot && (slot->flags & KVM_MEM_READONLY);
+}
+
+/*
+ * Pin a host page for shadow prefill without setting need_gup on failure.
+ * Returns 0 on success, -EAGAIN if the host PTE lacks the requested access
+ * (e.g. read-only COW/KSM page when write=true), or -ENOENT for MMIO.
+ */
+static int pvm_gfn_to_pfn_quiet(struct kvm *kvm, gfn_t gfn, bool write, kvm_pfn_t *pfn_out)
+{
+	unsigned long hva = gfn_to_hva(kvm, gfn);
+	struct page *page;
+
+	if (kvm_is_error_hva(hva))
+		return -ENOENT;
+	if (get_user_pages_fast_only(hva, 1, write ? FOLL_WRITE : 0, &page) != 1)
+		return -EAGAIN;
+	*pfn_out = page_to_pfn(page);
+	put_page(page);
+	return 0;
+}
+
+int pvm_gfn_to_pfn_atomic(struct vcpu_pvm *v, gfn_t gfn, bool write, kvm_pfn_t *pfn_out)
+{
+	unsigned long hva = gfn_to_hva(v->vcpu.kvm, gfn);
+	struct page *page;
+	int np;
+
+	if (write && pvm_gfn_is_readonly(v, gfn))
+		return -EFAULT;
+
+	if (kvm_is_error_hva(hva))
+		return -ENOENT; /* MMIO */
+	np = get_user_pages_fast_only(hva, 1, write ? FOLL_WRITE : 0, &page);
+	if (np != 1) {
+		v->fault_gfn = gfn;
+		v->fault_write = write && !pvm_gfn_is_readonly(v, gfn);
+		v->need_gup = true;
+		v->exit_to_host = true;
+		return -EAGAIN;
+	}
+	if (write) {
+		set_page_dirty(page);
+		mark_page_dirty(v->vcpu.kvm, gfn);
+	}
+	*pfn_out = page_to_pfn(page);
+	put_page(page);
+	/*
+	 * Never map the host's shared zero page writable into a guest shadow:
+	 * guest writes would corrupt the shared zero page without host COW.
+	 * Route to process-context batch FOLL_WRITE GUP to allocate real pages.
+	 */
+	if (is_zero_pfn(*pfn_out)) {
+		v->fault_gfn = gfn;
+		v->fault_write = write && !pvm_gfn_is_readonly(v, gfn);
+		v->need_gup = true;
+		v->exit_to_host = true;
+		return -EAGAIN;
+	}
+	return 0;
+}
+
+int pvm_gpa_to_hva(struct vcpu_pvm *v, unsigned long gpa, unsigned long *hva, bool write)
+{
+	kvm_pfn_t pfn;
+	int r = pvm_gfn_to_pfn_atomic(v, gpa >> PAGE_SHIFT, write, &pfn);
+
+	if (r)
+		return r;
+	*hva = (unsigned long)page_address(pfn_to_page(pfn)) + (gpa & (PAGE_SIZE - 1));
+	return 0;
+}
+
+/*
+ * Acquire kvm->mmu_lock without ever spinning with IRQs disabled:
+ * generic KVM calls kvm_flush_remote_tlbs() (smp_call_function_many with
+ * KVM_REQUEST_WAIT) while holding kvm->mmu_lock, so spinning on it in IRQ-off
+ * trap context would prevent this CPU from acknowledging the kick IPI.
+ * In IRQ-off context use spin_trylock and return -EBUSY on contention
+ * so the caller defers installation to process context (IRQs enabled).
+ */
+#ifdef KVM_HAVE_MMU_RWLOCK
+#define pvm_mmu_write_lock(kvm)		write_lock(&(kvm)->mmu_lock)
+#define pvm_mmu_write_unlock(kvm)	write_unlock(&(kvm)->mmu_lock)
+#define pvm_mmu_write_trylock(kvm)	write_trylock(&(kvm)->mmu_lock)
+#else
+#define pvm_mmu_write_lock(kvm)		spin_lock(&(kvm)->mmu_lock)
+#define pvm_mmu_write_unlock(kvm)	spin_unlock(&(kvm)->mmu_lock)
+#define pvm_mmu_write_trylock(kvm)	spin_trylock(&(kvm)->mmu_lock)
+#endif
+
+static int pvm_kvm_mmu_lock_acquire(struct kvm *kvm)
+{
+	if (irqs_disabled())
+		return pvm_mmu_write_trylock(kvm) ? 0 : -EBUSY;
+	pvm_mmu_write_lock(kvm);
+	return 0;
+}
+
+/*
+ * Map a 4K leaf into an Sv39 shadow root (HPA root_pa), serialized by v->mmu_lock.
+ * If gfn != PVM_INVALID_GFN, verify against KVM's mmu_invalidate_seq inside the lock
+ * so a concurrent mmu_notifier invalidation can never race with PTE installation.
+ */
+static int pvm_map_leaf_seq_locked(struct vcpu_pvm *v, unsigned long root_pa,
+				   unsigned long va, unsigned long hpa,
+				   unsigned long flags, int level,
+				   unsigned long mmu_seq, gfn_t gfn)
+{
+	unsigned long *pt = (unsigned long *)pvm_pa_to_hva(root_pa);
+	unsigned long irqflags;
+	int l, ret = 0;
+
+	raw_spin_lock_irqsave(&v->mmu_lock, irqflags);
+	if (gfn != PVM_INVALID_GFN) {
+		if (mmu_invalidate_retry_gfn_unsafe(v->vcpu.kvm, mmu_seq, gfn)) {
+			ret = -EAGAIN;
+			goto out;
+		}
+		/*
+		 * Serialize against KVM_GET/CLEAR_DIRTY_LOG clearing dirty_bitmap
+		 * and calling pvm_shadow_wp_range() under mmu_lock.
+		 */
+		if (pvm_gfn_needs_dirty_wp(v, gfn))
+			flags &= ~PVM_PTE_W;
+	}
+	for (l = 2; l > 0; l--) {
+		unsigned long idx = (va >> (12 + 9 * l)) & 0x1ff;
+
+		if (!(pt[idx] & PVM_PTE_V)) {
+			unsigned long hva;
+			unsigned long pa = (l == 1) ? pvm_alloc_l0(&hva) : pvm_alloc_l1(&hva);
+
+			if (!pa) {
+				ret = -ENOMEM;
+				goto out;
+			}
+			pt[idx] = ((pa >> 12) << 10) | PVM_PTE_V;
+		} else if (pt[idx] & PVM_PTE_LEAF) {
+			if (l == 2) {
+				pt[idx] = 0;
+				ret = -EAGAIN;
+				goto out;
+			}
+			/*
+			 * If an existing RO 2M leaf already covers a non-write 4K
+			 * request for the same host frame, nothing to do; otherwise
+			 * split (zap) the 2M leaf and let the caller retry as 4K.
+			 */
+			if (!(flags & PVM_PTE_W) && gfn != PVM_INVALID_GFN &&
+			    (pt[idx] >> 10) == ((hpa >> PAGE_SHIFT) & ~511UL) &&
+			    (pt[idx] & flags & (PVM_PTE_R | PVM_PTE_X)) ==
+			    (flags & (PVM_PTE_R | PVM_PTE_X))) {
+				ret = 0;
+				goto out;
+			}
+			pvm_zap_l1_slot(v->vcpu.kvm, pt, idx);
+			ret = -EAGAIN;
+			goto out;
+		}
+		pt = (unsigned long *)pvm_pa_to_hva((pt[idx] >> 10) << 12);
+	}
+	{
+		unsigned long idx = (va >> 12) & 0x1ff;
+
+		kvm_pfn_t new_pfn = hpa >> PAGE_SHIFT;
+		gfn_t *gfns = pvm_l0_gfns(pt);
+		struct pvm_rmap_entry *e = NULL;
+
+		if (gfn != PVM_INVALID_GFN) {
+			e = kmalloc(sizeof(*e), GFP_ATOMIC);
+			if (!e) {
+				ret = -ENOMEM;
+				goto out;
+			}
+			e->gfn = gfn;
+			e->pfn = new_pfn;
+			e->ptep = &pt[idx];
+			e->l0_page = virt_to_page(pt);
+			e->vcpu = v;
+			e->wp_gen = 0;
+		}
+		ret = pvm_pfn_ref_get(v->vcpu.kvm, new_pfn);
+		if (ret) {
+			kfree(e);
+			goto out;
+		}
+		/* Drop any previous mapping/pin/rmap entry in this slot */
+		pvm_zap_l0_slot(v->vcpu.kvm, pt, idx);
+		if (e) {
+			struct kvm_pvm_arch *kpvm = to_kvm_pvm(v->vcpu.kvm);
+
+			raw_spin_lock(&kpvm->rmap_lock);
+			hash_add(kpvm->rmap_hash, &e->node, gfn);
+			raw_spin_unlock(&kpvm->rmap_lock);
+			gfns[idx] = gfn;
+		}
+		pt[idx] = (new_pfn << 10) | (flags & ~PVM_PTE_G) |
+			  PVM_PTE_V | PVM_PTE_A | PVM_PTE_D;
+	}
+out:
+	raw_spin_unlock_irqrestore(&v->mmu_lock, irqflags);
+	return ret;
+}
+
+int pvm_map_leaf_seq(struct vcpu_pvm *v, unsigned long root_pa, unsigned long va,
+		     unsigned long hpa, unsigned long flags, int level,
+		     unsigned long mmu_seq, gfn_t gfn)
+{
+	int ret;
+
+	if (WARN_ON_ONCE(level != 0))
+		return -EOPNOTSUPP;
+
+	/*
+	 * Lock order: kvm->mmu_lock -> v->mmu_lock -> rmap_lock / pfn_lock.
+	 * Holding kvm->mmu_lock across mmu_invalidate_seq + dirty_bitmap checks
+	 * and rmap insertion closes the TOCTOU against concurrent mmu_notifier
+	 * invalidations and KVM_GET/CLEAR_DIRTY_LOG write-protection.
+	 */
+	if (gfn != PVM_INVALID_GFN) {
+		ret = pvm_kvm_mmu_lock_acquire(v->vcpu.kvm);
+		if (ret)
+			return ret;
+	}
+	ret = pvm_map_leaf_seq_locked(v, root_pa, va, hpa, flags, level, mmu_seq, gfn);
+	if (gfn != PVM_INVALID_GFN)
+		pvm_mmu_write_unlock(v->vcpu.kvm);
+	return ret;
+}
+
+void pvm_sync_host_slots(struct vcpu_pvm *v)
+{
+	struct mm_struct *mm = current->active_mm;
+	unsigned long *host_pgd;
+	unsigned long *sup = (unsigned long *)pvm_pa_to_hva(v->sup_root_pa);
+	unsigned long *usr = (unsigned long *)pvm_pa_to_hva(v->user_root_pa);
+	int i;
+
+	if (!mm || !mm->pgd)
+		return;
+	host_pgd = (unsigned long *)mm->pgd;
+
+	for (i = PVM_GUEST_SUP_SLOT_END; i < PVM_HOST_SLOT_START; i++) {
+		sup[i] = 0;
+		usr[i] = 0;
+	}
+	for (i = PVM_HOST_SLOT_START; i < PVM_HOST_SLOT_END; i++) {
+		sup[i] = host_pgd[i];
+		usr[i] = host_pgd[i];
+	}
+}
+
+int pvm_mmu_init_vcpu(struct vcpu_pvm *v)
+{
+	unsigned long sup_hva, usr_hva;
+
+	v->sup_root_pa = pvm_alloc_table(&sup_hva);
+	v->user_root_pa = pvm_alloc_table(&usr_hva);
+	if (!v->sup_root_pa || !v->user_root_pa) {
+		if (v->sup_root_pa)
+			pvm_free_table(sup_hva);
+		if (v->user_root_pa)
+			pvm_free_table(usr_hva);
+		v->sup_root_pa = v->user_root_pa = 0;
+		return -ENOMEM;
+	}
+	v->kernel_dirty = true;
+	v->user_dirty = true;
+	return 0;
+}
+
+void pvm_mmu_destroy_vcpu(struct vcpu_pvm *v)
+{
+	if (v->sup_root_pa) {
+		unsigned long hva = pvm_pa_to_hva(v->sup_root_pa);
+
+		pvm_shadow_clear_guest_range(v, v->sup_root_pa, PVM_HOST_SLOT_START);
+		pvm_free_table(hva);
+		v->sup_root_pa = 0;
+	}
+	if (v->user_root_pa) {
+		unsigned long hva = pvm_pa_to_hva(v->user_root_pa);
+
+		pvm_shadow_clear_guest_range(v, v->user_root_pa, PVM_HOST_SLOT_START);
+		pvm_free_table(hva);
+		v->user_root_pa = 0;
+	}
+}
+
+void pvm_flush_shadow(struct kvm *kvm)
+{
+	/*
+	 * Defined below: detaches subtrees under each v->mmu_lock and defers
+	 * freeing pages / dropping pins until all vCPUs ack the shootdown.
+	 */
+	pvm_zap_all_vcpus(kvm);
+}
+
+bool pvm_guest_va_ok(unsigned long va, bool is_user)
+{
+	unsigned long slot = (va >> 30) & 0x1ff;
+
+	if (is_user || va < (1UL << 38))
+		return va < (1UL << 38);
+	if ((va >> 39) != 0x1ffffffUL)
+		return false;
+	return slot >= PVM_GUEST_SUP_SLOT_START && slot < PVM_GUEST_SUP_SLOT_END;
+}
+
+/* Returns translated GPA, or PVM_INVALID_GPA on failure (GPA 0 is valid). */
+unsigned long pvm_guest_walk(struct vcpu_pvm *v, unsigned long va,
+			     unsigned long *out_pte, int *out_level)
+{
+	unsigned long groot_pa, pa = 0;
+	struct page *pg = NULL;
+	int l;
+
+	if ((v->v_satp >> 60) == 0) {
+		/* Bare mode is guest supervisor bootstrap: identity map as supervisor */
+		if (out_pte)
+			*out_pte = PVM_PTE_V | PVM_PTE_R | PVM_PTE_W | PVM_PTE_X;
+		if (out_level)
+			*out_level = 0;
+		return va & ((1UL << 39) - 1);
+	}
+	if ((v->v_satp >> 60) != 8)
+		return PVM_INVALID_GPA;
+	groot_pa = (v->v_satp & ((1UL << 44) - 1)) << 12;
+	pa = groot_pa;
+
+	for (l = 2; l >= 0; l--) {
+		unsigned int idx = (va >> (12 + 9 * l)) & 0x1ff;
+		unsigned long hva = gfn_to_hva(v->vcpu.kvm, pa >> PAGE_SHIFT);
+		unsigned long pte;
+
+		if (pg)
+			put_page(pg);
+		pg = NULL;
+		if (kvm_is_error_hva(hva) ||
+		    get_user_pages_fast_only(hva, 1, 0, &pg) != 1) {
+			v->fault_gfn = pa >> PAGE_SHIFT;
+			v->fault_write = false;
+			v->need_gup = true;
+			v->exit_to_host = true;
+			return PVM_INVALID_GPA;
+		}
+		pte = READ_ONCE(((unsigned long *)page_address(pg))[idx]);
+		if (!(pte & PVM_PTE_V) ||
+		    (pte & (PVM_PTE_R | PVM_PTE_W)) == PVM_PTE_W) {
+			put_page(pg);
+			return PVM_INVALID_GPA;
+		}
+		if (pte & PVM_PTE_LEAF) {
+			unsigned long mask = (1UL << (12 + 9 * l)) - 1;
+			unsigned long pa_leaf = (pte >> 10) << 12;
+
+			put_page(pg);
+			if (pa_leaf & mask)
+				return PVM_INVALID_GPA;
+			/* Hardware A/D update (ADUE=0 in senvcfg): set A, and D for stores. */
+			if (!(v->v_senvcfg & (1UL << 63))) {
+				unsigned long ad = PVM_PTE_A |
+					((v->fault_write && (pte & PVM_PTE_W)) ? PVM_PTE_D : 0);
+				unsigned long *ptep = (unsigned long *)page_address(pg) + idx;
+
+				if ((*ptep & ad) != ad) {
+					*ptep |= ad;
+					set_page_dirty(pg);
+					mark_page_dirty(v->vcpu.kvm, pa >> PAGE_SHIFT);
+				}
+			}
+			if (out_pte)
+				*out_pte = pte;
+			if (out_level)
+				*out_level = l;
+			return (pa_leaf & ~mask) | (va & mask);
+		}
+		pa = (pte >> 10) << 12;
+		pvm_pt_wp_mark(v->vcpu.kvm, pa >> PAGE_SHIFT);
+	}
+	if (pg)
+		put_page(pg);
+	return PVM_INVALID_GPA;
+}
+
+bool pvm_huge_range_needs_wp(struct vcpu_pvm *v, gfn_t gfn0)
+{
+	struct kvm *kvm = v->vcpu.kvm;
+	struct kvm_memory_slot *slot = gfn_to_memslot(kvm, gfn0);
+
+	if (!slot || gfn0 < slot->base_gfn ||
+	    gfn0 + 512 > slot->base_gfn + slot->npages)
+		return true;
+	if (slot->flags & KVM_MEM_READONLY)
+		return true;
+	if ((slot->flags & KVM_MEM_LOG_DIRTY_PAGES) && slot->dirty_bitmap) {
+		unsigned long start = gfn0 - slot->base_gfn;
+
+		if (find_next_zero_bit(slot->dirty_bitmap, start + 512, start) < start + 512)
+			return true;
+	}
+	/* O(1) check whether any guest page-table page resides in this 2M block */
+	rcu_read_lock();
+	if (xa_load(&to_kvm_pvm(kvm)->pt_wp_2m, gfn0 >> 9)) {
+		rcu_read_unlock();
+		return true;
+	}
+	rcu_read_unlock();
+	return false;
+}
+
+/*
+ * Try to install a 2 MiB shadow PMD leaf for 2M-aligned (va, gpa).
+ * Returns 0 if mapped (or already present), 1 if an L0 table already exists
+ * at this slot (caller should map 4K), < 0 if host pages are not 2M-contiguous
+ * or on allocation failure (caller falls back to 4K).
+ */
+static int pvm_try_map_huge_seq(struct vcpu_pvm *v, unsigned long root_pa,
+				unsigned long va, unsigned long gpa,
+				unsigned long flags, bool is_user_page,
+				unsigned long mmu_seq)
+{
+	struct kvm *kvm = v->vcpu.kvm;
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	struct pvm_huge_entry *he = NULL;
+	unsigned long *pt, *l1_pt = NULL, irqflags;
+	gfn_t gfn0 = gpa >> PAGE_SHIFT;
+
+	kvm_pfn_t pfn0;
+	struct page **pages = v->huge_gup_pages;
+	unsigned long hva0, l1_hva = 0, l1_pa = 0;
+	bool writable = !!(flags & PVM_PTE_W);
+	unsigned int idx2, idx1, i;
+	int ret = -EINVAL, pinned = 0;
+
+	if (((va | gpa) & (PMD_SIZE - 1)) || !pvm_guest_va_ok(va, is_user_page))
+		return -EINVAL;
+	if (!(flags & (PVM_PTE_R | PVM_PTE_W | PVM_PTE_X)) ||
+	    (flags & (PVM_PTE_R | PVM_PTE_W)) == PVM_PTE_W)
+		return -EINVAL;
+	{
+		struct kvm_memory_slot *slot = gfn_to_memslot(kvm, gfn0);
+
+		if (!slot || gfn0 < slot->base_gfn ||
+		    gfn0 + 512 > slot->base_gfn + slot->npages)
+			return -EINVAL;
+		if ((slot->flags & KVM_MEM_READONLY) && writable)
+			return -EAGAIN;
+	}
+
+	if (writable && pvm_huge_range_needs_wp(v, gfn0))
+		flags &= ~PVM_PTE_W;
+	if (!(flags & (PVM_PTE_R | PVM_PTE_X)))
+		return -EAGAIN;
+
+	/*
+	 * Pin all 512 host pages and verify that each HVA in the 2M window
+	 * maps pfn0 + i, including after a PMD split of the backing folio.
+	 * Hold the GUP pins until pfn_refs takes its own references under
+	 * kvm->mmu_lock after checking mmu_invalidate_seq.
+	 */
+	/* 512-page GUP may fall back to the slow path: process context only. */
+	if (!pages || irqs_disabled() || in_atomic())
+		return -EAGAIN;
+	hva0 = gfn_to_hva(kvm, gfn0);
+	if (kvm_is_error_hva(hva0))
+		return -ENOENT;
+	pinned = get_user_pages_fast(hva0, 512, (flags & PVM_PTE_W) ? FOLL_WRITE : 0, pages);
+	if (pinned != 512) {
+		for (i = 0; i < pinned; i++)
+			put_page(pages[i]);
+		return -EAGAIN;
+	}
+	pfn0 = page_to_pfn(pages[0]);
+	if (is_zero_pfn(pfn0) || (pfn0 & 511)) {
+		ret = -EAGAIN;
+		goto out_release_gup;
+	}
+	for (i = 1; i < 512; i++) {
+		if (page_to_pfn(pages[i]) != pfn0 + i) {
+			ret = -EAGAIN;
+			goto out_release_gup;
+		}
+	}
+
+	he = kmalloc(sizeof(*he), GFP_ATOMIC);
+	if (!he) {
+		ret = -ENOMEM;
+		goto out_release_gup;
+	}
+	ret = pvm_kvm_mmu_lock_acquire(kvm);
+	if (ret) {
+		kfree(he);
+		goto out_release_gup;
+	}
+	raw_spin_lock_irqsave(&v->mmu_lock, irqflags);
+	if (mmu_invalidate_retry_gfn(kvm, mmu_seq, gfn0) ||
+	    (READ_ONCE(kvm->mmu_invalidate_in_progress) &&
+	     gfn0 < READ_ONCE(kvm->mmu_invalidate_range_end) &&
+	     gfn0 + 512 > READ_ONCE(kvm->mmu_invalidate_range_start))) {
+		ret = -EAGAIN;
+		goto out_put_gup;
+	}
+	/* Take pfn_refs references before dropping the GUP pins. */
+	if (pvm_pfn_ref_get_range(kvm, pfn0, 512)) {
+		ret = -ENOMEM;
+		goto out_put_gup;
+	}
+	if ((flags & PVM_PTE_W) && pvm_huge_range_needs_wp(v, gfn0)) {
+		flags &= ~PVM_PTE_W;
+		if (!(flags & (PVM_PTE_R | PVM_PTE_X))) {
+			ret = -EAGAIN;
+			goto out_unpin;
+		}
+	}
+
+	pt = (unsigned long *)pvm_pa_to_hva(root_pa);
+	idx2 = (va >> 30) & 0x1ff;
+	idx1 = (va >> 21) & 0x1ff;
+
+	if (!(pt[idx2] & PVM_PTE_V)) {
+		l1_pa = pvm_alloc_l1(&l1_hva);
+		if (!l1_pa) {
+			ret = -ENOMEM;
+			goto out_unpin;
+		}
+		l1_pt = (unsigned long *)l1_hva;
+	} else if (pt[idx2] & PVM_PTE_LEAF) {
+		ret = -EAGAIN;
+		goto out_unpin;
+	} else {
+		l1_pt = (unsigned long *)pvm_pa_to_hva((pt[idx2] >> 10) << 12);
+	}
+
+	if (l1_pt[idx1] & PVM_PTE_V) {
+		if (!(l1_pt[idx1] & PVM_PTE_LEAF)) {
+			/* Already split into an L0 table: leave it for the 4K path */
+			if (l1_pa)
+				free_pages(l1_hva, 1);
+			ret = 1;
+			goto out_unpin;
+		}
+		if ((l1_pt[idx1] >> 10) == pfn0 &&
+		    (l1_pt[idx1] & flags & (PVM_PTE_R | PVM_PTE_W | PVM_PTE_X)) ==
+		    (flags & (PVM_PTE_R | PVM_PTE_W | PVM_PTE_X))) {
+			if (l1_pa)
+				free_pages(l1_hva, 1);
+			ret = 0;
+			goto out_unpin;
+		}
+		pvm_zap_l1_slot(kvm, l1_pt, idx1);
+	}
+
+	he->base_gfn = gfn0;
+	he->base_pfn = pfn0;
+	he->l1_ptep = &l1_pt[idx1];
+	he->l1_page = virt_to_page(l1_pt);
+	he->vcpu = v;
+	he->wp_gen = 0;
+
+	if (l1_pa)
+		pt[idx2] = ((l1_pa >> 12) << 10) | PVM_PTE_V;
+	raw_spin_lock(&kpvm->rmap_lock);
+	hash_add(kpvm->huge_hash, &he->node, gfn0);
+	raw_spin_unlock(&kpvm->rmap_lock);
+	pvm_l1_gfns(l1_pt)[idx1] = gfn0;
+	l1_pt[idx1] = (pfn0 << 10) | (flags & ~PVM_PTE_G) |
+		      PVM_PTE_V | PVM_PTE_A | PVM_PTE_D;
+	kvm->stat.pvm_shadow_huge_mapped++;
+	if (flags & PVM_PTE_W) {
+		set_page_dirty(pages[0]);
+		mark_page_dirty(kvm, gfn0);
+	}
+	for (i = 0; i < 512; i++)
+		put_page(pages[i]);
+	raw_spin_unlock_irqrestore(&v->mmu_lock, irqflags);
+	pvm_mmu_write_unlock(kvm);
+	return 0;
+
+out_unpin:
+	pvm_pfn_ref_put_range(kvm, pfn0, 512);
+out_put_gup:
+	raw_spin_unlock_irqrestore(&v->mmu_lock, irqflags);
+	pvm_mmu_write_unlock(kvm);
+	kfree(he);
+out_release_gup:
+	for (i = 0; i < 512; i++)
+		put_page(pages[i]);
+	return ret;
+}
+
+int pvm_try_map_huge_roots(struct vcpu_pvm *v, unsigned long va, unsigned long gpa,
+			   unsigned long pte_flags, bool is_user_page,
+			   unsigned long mmu_seq)
+{
+	unsigned long va2m = va & ~(PMD_SIZE - 1);
+	unsigned long gpa2m = gpa & ~(PMD_SIZE - 1);
+	unsigned long fl = pte_flags & (PVM_PTE_R | PVM_PTE_W | PVM_PTE_X | PVM_PTE_U);
+	int rc1 = -EINVAL, rc2 = 0;
+	unsigned long mmu_s = READ_ONCE(v->vcpu.kvm->mmu_invalidate_seq);
+
+	(void)mmu_seq;
+	if (v->mode == PVM_MODE_USER) {
+		if (!is_user_page)
+			return -EINVAL;
+		rc1 = pvm_try_map_huge_seq(v, v->user_root_pa, va2m, gpa2m, fl, true, mmu_s);
+		if (rc1 == -EBUSY)
+			return -EBUSY;
+		rc2 = pvm_try_map_huge_seq(v, v->sup_root_pa, va2m, gpa2m,
+					   (fl & ~PVM_PTE_X) | PVM_PTE_U, true, mmu_s);
+		if (rc2 == -EBUSY)
+			return -EBUSY;
+	} else if (!is_user_page) {
+		rc1 = pvm_try_map_huge_seq(v, v->sup_root_pa, va2m, gpa2m,
+					   fl | PVM_PTE_U, false, mmu_s);
+	} else if (va < (1UL << 38)) {
+		rc1 = pvm_try_map_huge_seq(v, v->sup_root_pa, va2m, gpa2m,
+					   (fl & ~PVM_PTE_X) | PVM_PTE_U, true, mmu_s);
+	}
+	/* rc == 1 means that root already has an L0 table; let the 4K path fill it. */
+	if ((rc1 == 0 || rc1 == 1) && (rc2 == 0 || rc2 == 1))
+		return (rc1 == 1 || rc2 == 1) ? 1 : 0;
+	return -EAGAIN;
+}
+
+static void pvm_mirror_range(struct vcpu_pvm *v, unsigned long dst_root,
+			     bool only_user, bool strip_x, bool lower_half)
+{
+	unsigned long groot_pa, gpgd_hva;
+	int i, j, k, start, end;
+
+	if ((v->v_satp >> 60) != 8)
+		return;
+	groot_pa = (v->v_satp & ((1UL << 44) - 1)) << 12;
+	pvm_pt_wp_mark(v->vcpu.kvm, groot_pa >> PAGE_SHIFT);
+	if (pvm_gpa_to_hva(v, groot_pa, &gpgd_hva, false))
+		return;
+
+	start = lower_half ? 0 : PVM_GUEST_SUP_SLOT_START;
+	end = lower_half ? 256 : PVM_GUEST_SUP_SLOT_END;
+
+	for (i = start; i < end; i++) {
+		unsigned long p2 = READ_ONCE(((unsigned long *)gpgd_hva)[i]);
+		unsigned long va2, l1_hva;
+
+		if (!(p2 & PVM_PTE_V))
+			continue;
+		va2 = ((unsigned long)i << 30) | (lower_half ? 0 : 0xffffff8000000000UL);
+		if (p2 & PVM_PTE_LEAF)
+			continue; /* demand-filled as 4K shadow pages on fault */
+		pvm_pt_wp_mark(v->vcpu.kvm, (p2 >> 10));
+		if (pvm_gpa_to_hva(v, (p2 >> 10) << 12, &l1_hva, false))
+			continue;
+		if (!in_atomic())
+			cond_resched();
+
+		for (j = 0; j < 512; j++) {
+			unsigned long p1 = READ_ONCE(((unsigned long *)l1_hva)[j]);
+
+			if (!in_atomic() && (j & 63) == 0)
+				cond_resched();
+			unsigned long va1 = va2 | ((unsigned long)j << 21), l0_hva;
+
+			if (!(p1 & PVM_PTE_V))
+				continue;
+			if (p1 & PVM_PTE_LEAF)
+				continue; /* demand-mapped (2M if host-backed, else 4K) on fault */
+			pvm_pt_wp_mark(v->vcpu.kvm, (p1 >> 10));
+			if (pvm_gpa_to_hva(v, (p1 >> 10) << 12, &l0_hva, false))
+				continue;
+
+			for (k = 0; k < 512; k++) {
+				if ((k & 63) == 0)
+					pvm_mmu_write_lock(v->vcpu.kvm);
+				unsigned long p0 = ((unsigned long *)l0_hva)[k];
+				bool u;
+				unsigned long va0, gpa, fl;
+
+				kvm_pfn_t pfn;
+
+				if (!(p0 & PVM_PTE_V) || !(p0 & PVM_PTE_LEAF) ||
+				    (p0 & (PVM_PTE_R | PVM_PTE_W)) == PVM_PTE_W)
+					goto next_k;
+				u = !!(p0 & PVM_PTE_U);
+				if (only_user && !u)
+					goto next_k;
+				va0 = va1 | ((unsigned long)k << 12);
+				if (!pvm_guest_va_ok(va0, u))
+					goto next_k;
+				gpa = (p0 >> 10) << 12;
+
+				unsigned long mmu_seq = READ_ONCE(v->vcpu.kvm->mmu_invalidate_seq);
+
+				fl = (p0 & 0x3ff) | PVM_PTE_U;
+				if (pvm_gfn_is_readonly(v, gpa >> PAGE_SHIFT) ||
+				    pvm_pt_wp_check(v->vcpu.kvm, gpa >> PAGE_SHIFT) ||
+				    pvm_gfn_needs_dirty_wp(v, gpa >> PAGE_SHIFT))
+					fl &= ~PVM_PTE_W;
+				if (strip_x && u)
+					fl &= ~PVM_PTE_X;
+				/*
+				 * Only map writable if FOLL_WRITE succeeds so host
+				 * COW/KSM pages are never written through the shadow
+				 * without breaking sharing first.
+				 */
+				if ((fl & PVM_PTE_W) &&
+				    !pvm_gfn_to_pfn_quiet(v->vcpu.kvm, gpa >> PAGE_SHIFT, true, &pfn)) {
+					set_page_dirty(pfn_to_page(pfn));
+					mark_page_dirty(v->vcpu.kvm, gpa >> PAGE_SHIFT);
+				} else {
+					if ((fl & PVM_PTE_W) && !pvm_gfn_is_readonly(v, gpa >> PAGE_SHIFT) &&
+					    !pvm_gfn_needs_dirty_wp(v, gpa >> PAGE_SHIFT))
+						mark_page_dirty(v->vcpu.kvm, gpa >> PAGE_SHIFT);
+					fl &= ~PVM_PTE_W;
+					if (pvm_gfn_to_pfn_quiet(v->vcpu.kvm, gpa >> PAGE_SHIFT, false, &pfn))
+						goto next_k; /* MMIO or fault-in: leave unmapped */
+				}
+				pvm_map_leaf_seq_locked(v, dst_root, va0, pfn << PAGE_SHIFT,
+						fl, 0, mmu_seq, gpa >> PAGE_SHIFT);
+next_k:
+				if ((k & 63) == 63 || k == 511)
+					pvm_mmu_write_unlock(v->vcpu.kvm);
+			}
+		}
+	}
+}
+
+void pvm_sync_kernel_shadow(struct vcpu_pvm *v)
+{
+	int flush_seq = atomic_read(&v->tlb_flush_seq);
+
+	if ((v->v_satp >> 60) == 0) {
+		unsigned long gpa;
+
+		if (!v->bare_dropped) {
+			unsigned long *sup = (unsigned long *)pvm_pa_to_hva(v->sup_root_pa);
+
+			for (gpa = 0x80000000UL; gpa < 0x84000000UL; gpa += PMD_SIZE) {
+				unsigned long mmu_seq = READ_ONCE(v->vcpu.kvm->mmu_invalidate_seq);
+				unsigned long fl = PVM_PTE_R | PVM_PTE_W | PVM_PTE_X | PVM_PTE_U;
+
+				pvm_try_map_huge_seq(v, v->sup_root_pa, gpa, gpa, fl, false, mmu_seq);
+			}
+			for (gpa = 0x80000000UL; gpa < 0x84000000UL; gpa += PAGE_SIZE) {
+				kvm_pfn_t pfn;
+				unsigned long mmu_seq = READ_ONCE(v->vcpu.kvm->mmu_invalidate_seq);
+				unsigned long pte2 = sup[(gpa >> 30) & 0x1ff];
+				unsigned long *l1p;
+
+				if ((pte2 & PVM_PTE_V) && (pte2 & PVM_PTE_LEAF))
+					break;
+				if (pte2 & PVM_PTE_V) {
+					l1p = (unsigned long *)pvm_pa_to_hva((pte2 >> 10) << 12);
+					if (l1p[(gpa >> 21) & 0x1ff] & PVM_PTE_V)
+						continue;
+				}
+				{
+					unsigned long fl = PVM_PTE_R | PVM_PTE_W |
+						   PVM_PTE_X | PVM_PTE_U;
+
+					if (pvm_gfn_is_readonly(v, gpa >> PAGE_SHIFT) ||
+					    pvm_pt_wp_check(v->vcpu.kvm, gpa >> PAGE_SHIFT) ||
+					    pvm_gfn_needs_dirty_wp(v, gpa >> PAGE_SHIFT))
+						fl &= ~PVM_PTE_W;
+					if ((fl & PVM_PTE_W) &&
+					    pvm_gfn_to_pfn_quiet(v->vcpu.kvm, gpa >> PAGE_SHIFT, true, &pfn))
+						fl &= ~PVM_PTE_W;
+					if (!pvm_gfn_to_pfn_quiet(v->vcpu.kvm, gpa >> PAGE_SHIFT,
+								  fl & PVM_PTE_W, &pfn))
+						pvm_map_leaf_seq(v, v->sup_root_pa, gpa,
+								 pfn << PAGE_SHIFT, fl, 0,
+								 mmu_seq, gpa >> PAGE_SHIFT);
+				}
+			}
+		}
+	} else {
+		/*
+		 * Tear down all guest shadow subtrees (slots 0..267) so stale 4K
+		 * mappings from split hugepages, text_poke, or previous mm cannot
+		 * survive a TLB flush or page-table switch. Host slots >= 275
+		 * are never touched.
+		 */
+		pvm_shadow_clear_guest_range(v, v->sup_root_pa, PVM_GUEST_SUP_SLOT_END);
+		v->bare_dropped = true;
+		if (v->v_sstatus & SR_SUM)
+			if (v->v_sstatus & SR_SUM)
+			pvm_mirror_range(v, v->sup_root_pa, false, true, true);
+		pvm_mirror_range(v, v->sup_root_pa, false, true, false);
+	}
+	v->sup_synced_satp = v->v_satp;
+	/*
+	 * Only mark clean if no concurrent dirty-log/mmu_notifier/memslot zap
+	 * happened during the rebuild; otherwise pvm_vcpu_run will retry.
+	 */
+	if (atomic_read(&v->tlb_flush_seq) == flush_seq && !READ_ONCE(v->tlb_flush_req))
+		v->kernel_dirty = false;
+	v->hctx.loaded_satp = 0;
+}
+
+void pvm_sync_user_shadow(struct vcpu_pvm *v)
+{
+	int flush_seq = atomic_read(&v->tlb_flush_seq);
+
+	pvm_shadow_clear_guest_range(v, v->user_root_pa, 256);
+	pvm_mirror_range(v, v->user_root_pa, true, false, true);
+	if (atomic_read(&v->tlb_flush_seq) == flush_seq && !READ_ONCE(v->tlb_flush_req))
+		v->user_dirty = false;
+	v->hctx.loaded_satp = 0;
+}
+
+unsigned long pvm_active_satp(struct vcpu_pvm *v)
+{
+	unsigned long root = (v->mode == PVM_MODE_USER) ? v->user_root_pa : v->sup_root_pa;
+
+	return SATP_SV39 | (root >> PAGE_SHIFT);
+}
+
+/*
+ * Detach each PGD slot under mmu_lock, then free the detached subtree outside
+ * the lock so concurrent WP walks or PTE insertions never touch freed pages.
+ */
+void pvm_shadow_clear_guest_range(struct vcpu_pvm *v, unsigned long root_pa, int end_slot)
+{
+	unsigned long *pt = (unsigned long *)pvm_pa_to_hva(root_pa);
+	unsigned long irqflags;
+	int i;
+
+	for (i = 0; i < end_slot; i++) {
+		unsigned long pte;
+
+		raw_spin_lock_irqsave(&v->mmu_lock, irqflags);
+		pte = pt[i];
+		pt[i] = 0;
+		raw_spin_unlock_irqrestore(&v->mmu_lock, irqflags);
+
+		if ((pte & PVM_PTE_V) && !(pte & PVM_PTE_LEAF))
+			pvm_free_subtree(v, pvm_pa_to_hva((pte >> 10) << 12), 1);
+	}
+}
+
+bool pvm_gfn_needs_dirty_wp(struct vcpu_pvm *v, gfn_t gfn)
+{
+	struct kvm_memory_slot *slot = gfn_to_memslot(v->vcpu.kvm, gfn);
+
+	if (!slot || !(slot->flags & KVM_MEM_LOG_DIRTY_PAGES) || !slot->dirty_bitmap)
+		return false;
+	return !test_bit(gfn - slot->base_gfn, slot->dirty_bitmap);
+}
+
+void pvm_pt_wp_mark(struct kvm *kvm, gfn_t gfn)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	struct pvm_pt_wp_entry *e;
+	unsigned long flags;
+
+	if (pvm_pt_wp_check(kvm, gfn))
+		return;
+	e = kmalloc(sizeof(*e), GFP_ATOMIC);
+	if (!e)
+		return;
+	e->gfn = gfn;
+	raw_spin_lock_irqsave(&kpvm->wp_lock, flags);
+	if (pvm_pt_wp_check(kvm, gfn)) {
+		raw_spin_unlock_irqrestore(&kpvm->wp_lock, flags);
+		kfree(e);
+		return;
+	}
+	hash_add_rcu(kpvm->pt_wp_hash, &e->node, gfn);
+	{
+		unsigned long blk = gfn >> 9;
+		void *old = xa_load(&kpvm->pt_wp_2m, blk);
+		unsigned long cnt = old ? xa_to_value(old) : 0;
+
+		xa_store(&kpvm->pt_wp_2m, blk, xa_mk_value(cnt + 1), GFP_ATOMIC);
+	}
+	raw_spin_unlock_irqrestore(&kpvm->wp_lock, flags);
+}
+
+bool pvm_pt_wp_check(struct kvm *kvm, gfn_t gfn)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	struct pvm_pt_wp_entry *e;
+	bool found = false;
+
+	rcu_read_lock();
+	hash_for_each_possible_rcu(kpvm->pt_wp_hash, e, node, gfn) {
+		if (READ_ONCE(e->gfn) == gfn) {
+			found = true;
+			break;
+		}
+	}
+	rcu_read_unlock();
+	return found;
+}
+
+void pvm_pt_wp_unmark(struct kvm *kvm, gfn_t gfn)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	struct pvm_pt_wp_entry *e;
+	struct hlist_node *tmp;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&kpvm->wp_lock, flags);
+	hash_for_each_possible_safe(kpvm->pt_wp_hash, e, tmp, node, gfn) {
+		if (e->gfn == gfn) {
+			unsigned long blk = gfn >> 9;
+			void *old;
+
+			hash_del_rcu(&e->node);
+			kfree_rcu(e, rcu);
+			old = xa_load(&kpvm->pt_wp_2m, blk);
+			if (old && xa_to_value(old) > 1)
+				xa_store(&kpvm->pt_wp_2m, blk,
+					 xa_mk_value(xa_to_value(old) - 1), GFP_ATOMIC);
+			else
+				xa_erase(&kpvm->pt_wp_2m, blk);
+			break;
+		}
+	}
+	raw_spin_unlock_irqrestore(&kpvm->wp_lock, flags);
+}
+
+void pvm_pt_wp_free_all(struct kvm *kvm)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	struct pvm_pt_wp_entry *e;
+	struct hlist_node *tmp;
+	int bkt;
+
+	hash_for_each_safe(kpvm->pt_wp_hash, bkt, tmp, e, node) {
+		hash_del(&e->node);
+		kfree_rcu(e, rcu);
+	}
+	/*
+	 * Drain any residual pin counts (e.g. if an atomic xa_store decrement
+	 * failed under memory pressure) before destroying the xarray.
+	 */
+	{
+		unsigned long index;
+		void *entry;
+
+		xa_for_each(&kpvm->pfn_refs, index, entry)
+			put_page(pfn_to_page(index));
+	}
+	xa_destroy(&kpvm->pt_wp_2m);
+	xa_destroy(&kpvm->pfn_refs);
+	WARN_ON_ONCE(!hash_empty(kpvm->rmap_hash));
+	WARN_ON_ONCE(!hash_empty(kpvm->huge_hash));
+	synchronize_rcu();
+}
+
+/* ---------------- Deferred shadow / host-pin reaper ---------------- */
+static struct pvm_reap_batch *pvm_reap_alloc_struct(gfp_t gfp)
+{
+	struct pvm_reap_batch *b;
+	int i;
+
+	b = kzalloc(sizeof(*b) + KVM_MAX_VCPUS * sizeof(int), gfp);
+	if (!b)
+		return NULL;
+	INIT_LIST_HEAD(&b->list);
+	INIT_LIST_HEAD(&b->dead_rmap);
+	INIT_LIST_HEAD(&b->dead_huge);
+	INIT_LIST_HEAD(&b->dead_pts);
+	for (i = 0; i < KVM_MAX_VCPUS; i++)
+		b->seqs[i] = -1;
+	return b;
+}
+
+static struct pvm_reap_batch *pvm_reap_batch_get(struct kvm *kvm)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	struct pvm_reap_batch *b = pvm_reap_alloc_struct(GFP_ATOMIC);
+	unsigned long flags;
+
+	if (b)
+		return b;
+	/* Pre-allocated emergency batch: waits for global quiescence. */
+	spin_lock_irqsave(&kpvm->reap_lock, flags);
+	b = kpvm->emerg_batch;
+	if (b && !kpvm->emerg_in_use) {
+		int i;
+
+		kpvm->emerg_in_use = true;
+		INIT_LIST_HEAD(&b->list);
+		b->global = true;
+		for (i = 0; i < KVM_MAX_VCPUS; i++)
+			b->seqs[i] = -1;
+	} else {
+		b = NULL;
+	}
+	spin_unlock_irqrestore(&kpvm->reap_lock, flags);
+	return b;
+}
+
+/*
+ * Request remote TLB invalidation on all vCPUs and snapshot their seqs.
+ * full=true marks shadows dirty (full rebuild); full=false only requires an
+ * sfence.vma on next entry because individual PTEs were already zapped/WP'd.
+ */
+static void pvm_reap_request_flush(struct kvm *kvm, struct pvm_reap_batch *b, bool full)
+{
+	struct kvm_vcpu *vcpu;
+	unsigned long i;
+
+	kvm_for_each_vcpu(i, vcpu, kvm) {
+		struct vcpu_pvm *v = to_pvm(vcpu);
+		int seq;
+
+		if (full) {
+			v->kernel_dirty = true;
+			v->user_dirty = true;
+			WRITE_ONCE(v->tlb_flush_req, true);
+		} else {
+			WRITE_ONCE(v->mmu_sync_req, true);
+		}
+		smp_wmb(); /* Publish request before seq so ack implies service. */
+		seq = atomic_inc_return(&v->tlb_flush_seq);
+		if (b && !b->global && i < KVM_MAX_VCPUS)
+			b->seqs[i] = READ_ONCE(vcpu->arch.ran_atleast_once) ? seq : -1;
+		if (READ_ONCE(vcpu->arch.ran_atleast_once))
+			kvm_vcpu_kick(vcpu);
+	}
+	smp_mb(); /* Order request publication before observing state. */
+}
+
+static bool pvm_reap_batch_ready(struct kvm *kvm, struct pvm_reap_batch *b)
+{
+	struct kvm_vcpu *vcpu;
+	unsigned long i;
+
+	kvm_for_each_vcpu(i, vcpu, kvm) {
+		struct vcpu_pvm *v = to_pvm(vcpu);
+
+		if (!b->global && (i >= KVM_MAX_VCPUS || b->seqs[i] < 0))
+			continue;
+		/*
+		 * A vCPU outside KVM_RUN has already executed sfence.vma on exit
+		 * to the host satp and must service mmu_sync_req/tlb_flush_req
+		 * before entering U-mode again.
+		 */
+		if (!READ_ONCE(vcpu->arch.ran_atleast_once) ||
+		    !READ_ONCE(vcpu->wants_to_run))
+			continue;
+		if (!b->global &&
+		    (int)(atomic_read(&v->tlb_flush_ack) - b->seqs[i]) >= 0)
+			continue;
+		if (b->global &&
+		    atomic_read(&v->tlb_flush_ack) == atomic_read(&v->tlb_flush_seq))
+			continue;
+		return false;
+	}
+	return true;
+}
+
+static void pvm_reap_free_batch(struct kvm *kvm, struct pvm_reap_batch *b)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	struct pvm_rmap_entry *e, *et;
+	struct pvm_huge_entry *he, *het;
+	struct page *pg, *pt;
+
+	list_for_each_entry_safe(e, et, &b->dead_rmap, dead_node) {
+		list_del(&e->dead_node);
+		pvm_pfn_ref_put(kvm, e->pfn);
+		kfree(e);
+	}
+	list_for_each_entry_safe(he, het, &b->dead_huge, dead_node) {
+		list_del(&he->dead_node);
+		pvm_pfn_ref_put_range(kvm, he->base_pfn, 512);
+		kfree(he);
+	}
+	list_for_each_entry_safe(pg, pt, &b->dead_pts, lru) {
+		unsigned int order = pg->private;
+
+		pg->private = 0;
+		list_del(&pg->lru);
+		free_pages((unsigned long)page_address(pg), order);
+	}
+	if (b == kpvm->emerg_batch) {
+		unsigned long flags;
+
+		/* Drain overflow entries after global quiescence. */
+		raw_spin_lock_irqsave(&kpvm->rmap_lock, flags);
+		list_for_each_entry_safe(e, et, &kpvm->overflow_rmap, dead_node) {
+			list_del(&e->dead_node);
+			pvm_pfn_ref_put(kvm, e->pfn);
+			kfree(e);
+		}
+		list_for_each_entry_safe(he, het, &kpvm->overflow_huge, dead_node) {
+			list_del(&he->dead_node);
+			pvm_pfn_ref_put_range(kvm, he->base_pfn, 512);
+			kfree(he);
+		}
+		raw_spin_unlock_irqrestore(&kpvm->rmap_lock, flags);
+		spin_lock_irqsave(&kpvm->reap_lock, flags);
+		INIT_LIST_HEAD(&b->list);
+		b->global = false;
+		kpvm->emerg_in_use = false;
+		spin_unlock_irqrestore(&kpvm->reap_lock, flags);
+	} else {
+		kfree(b);
+	}
+}
+
+static void pvm_reap_queue(struct kvm *kvm, struct pvm_reap_batch *b)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	unsigned long flags;
+
+	if (!b) {
+		schedule_delayed_work(&kpvm->reap_work, msecs_to_jiffies(5));
+		return;
+	}
+	raw_spin_lock_irq(&kpvm->rmap_lock);
+	list_splice_tail_init(&kpvm->overflow_rmap, &b->dead_rmap);
+	list_splice_tail_init(&kpvm->overflow_huge, &b->dead_huge);
+	raw_spin_unlock_irq(&kpvm->rmap_lock);
+	if (list_empty(&b->dead_rmap) && list_empty(&b->dead_huge) &&
+	    list_empty(&b->dead_pts)) {
+		if (b == kpvm->emerg_batch) {
+			spin_lock_irqsave(&kpvm->reap_lock, flags);
+			b->global = false;
+			kpvm->emerg_in_use = false;
+			spin_unlock_irqrestore(&kpvm->reap_lock, flags);
+		} else {
+			kfree(b);
+		}
+		return;
+	}
+	spin_lock_irqsave(&kpvm->reap_lock, flags);
+	list_add_tail(&b->list, &kpvm->reap_batches);
+	spin_unlock_irqrestore(&kpvm->reap_lock, flags);
+	schedule_delayed_work(&kpvm->reap_work, msecs_to_jiffies(5));
+}
+
+void pvm_reap_try(struct kvm *kvm)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	struct pvm_reap_batch *b, *tmp;
+
+	LIST_HEAD(ready);
+	unsigned long flags;
+
+	spin_lock_irqsave(&kpvm->reap_lock, flags);
+	list_for_each_entry_safe(b, tmp, &kpvm->reap_batches, list) {
+		if (pvm_reap_batch_ready(kvm, b))
+			list_move_tail(&b->list, &ready);
+	}
+	spin_unlock_irqrestore(&kpvm->reap_lock, flags);
+
+	list_for_each_entry_safe(b, tmp, &ready, list) {
+		list_del(&b->list);
+		pvm_reap_free_batch(kvm, b);
+	}
+}
+
+static void pvm_reap_work_fn(struct work_struct *work)
+{
+	struct kvm_pvm_arch *kpvm = container_of(to_delayed_work(work),
+						 struct kvm_pvm_arch, reap_work);
+	struct kvm *kvm = container_of(kpvm, struct kvm, arch.pvm);
+	unsigned long flags;
+	bool pending;
+
+	pvm_reap_try(kvm);
+	spin_lock_irqsave(&kpvm->reap_lock, flags);
+	pending = !list_empty(&kpvm->reap_batches);
+	spin_unlock_irqrestore(&kpvm->reap_lock, flags);
+	if (pending)
+		schedule_delayed_work(&kpvm->reap_work, msecs_to_jiffies(5));
+}
+
+void pvm_reap_init(struct kvm *kvm)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+
+	spin_lock_init(&kpvm->reap_lock);
+	INIT_LIST_HEAD(&kpvm->reap_batches);
+	INIT_LIST_HEAD(&kpvm->overflow_rmap);
+	INIT_LIST_HEAD(&kpvm->overflow_huge);
+	INIT_DELAYED_WORK(&kpvm->reap_work, pvm_reap_work_fn);
+	kpvm->emerg_batch = pvm_reap_alloc_struct(GFP_KERNEL);
+}
+
+void pvm_reap_destroy(struct kvm *kvm)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	struct pvm_reap_batch *b, *tmp;
+
+	/* All vCPUs have already been destroyed: no U-mode TLB entries remain. */
+	list_for_each_entry_safe(b, tmp, &kpvm->reap_batches, list) {
+		list_del(&b->list);
+		pvm_reap_free_batch(kvm, b);
+	}
+	/* Drain any residual overflow entries (all vCPUs are already gone). */
+	{
+		struct pvm_rmap_entry *e, *et;
+		struct pvm_huge_entry *he, *het;
+
+		list_for_each_entry_safe(e, et, &kpvm->overflow_rmap, dead_node) {
+			list_del(&e->dead_node);
+			pvm_pfn_ref_put(kvm, e->pfn);
+			kfree(e);
+		}
+		list_for_each_entry_safe(he, het, &kpvm->overflow_huge, dead_node) {
+			list_del(&he->dead_node);
+			pvm_pfn_ref_put_range(kvm, he->base_pfn, 512);
+			kfree(he);
+		}
+	}
+	kfree(kpvm->emerg_batch);
+	kpvm->emerg_batch = NULL;
+}
+
+/*
+ * Walk a detached shadow subtree WITHOUT freeing pages or dropping host pins:
+ * move rmap/huge entries and table pages onto batch for post-shootdown reap.
+ */
+/* Caller holds v->mmu_lock. */
+static void pvm_detach_subtree(struct kvm *kvm, struct pvm_reap_batch *b,
+			       unsigned long table_hva, int level)
+{
+	unsigned long *pt = (unsigned long *)table_hva;
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	struct page *pg = virt_to_page(pt);
+	int i;
+
+	if (level == 1) {
+		gfn_t *gfns = pvm_l1_gfns(pt);
+
+		for (i = 0; i < 512; i++) {
+			unsigned long pte = pt[i];
+
+			if (!(pte & PVM_PTE_V))
+				continue;
+			if (!(pte & PVM_PTE_LEAF)) {
+				pt[i] = 0;
+				pvm_detach_subtree(kvm, b, pvm_pa_to_hva((pte >> 10) << 12), 0);
+			} else {
+				gfn_t base_gfn = gfns[i];
+				bool moved = false;
+
+				pt[i] = 0;
+				if (base_gfn != PVM_INVALID_GFN) {
+					struct pvm_huge_entry *e;
+					struct hlist_node *tmp;
+
+					gfns[i] = PVM_INVALID_GFN;
+					raw_spin_lock(&kpvm->rmap_lock);
+					hash_for_each_possible_safe(kpvm->huge_hash, e, tmp,
+								    node, base_gfn) {
+						if (e->l1_ptep == &pt[i] &&
+						    e->base_gfn == base_gfn) {
+							hash_del(&e->node);
+							list_add_tail(&e->dead_node, &b->dead_huge);
+							moved = true;
+							break;
+						}
+					}
+					raw_spin_unlock(&kpvm->rmap_lock);
+				}
+				if (!moved)
+					pvm_pfn_ref_put_range(kvm, pte >> 10, 512);
+			}
+		}
+	} else {
+		gfn_t *gfns = pvm_l0_gfns(pt);
+
+		raw_spin_lock(&kpvm->rmap_lock);
+		for (i = 0; i < 512; i++) {
+			unsigned long pte = pt[i];
+			gfn_t gfn = gfns[i];
+			bool moved = false;
+
+			pt[i] = 0;
+			if (gfn != PVM_INVALID_GFN) {
+				struct pvm_rmap_entry *e;
+				struct hlist_node *tmp;
+
+				gfns[i] = PVM_INVALID_GFN;
+				hash_for_each_possible_safe(kpvm->rmap_hash, e, tmp, node, gfn) {
+					if (e->ptep == &pt[i] && e->gfn == gfn) {
+						hash_del(&e->node);
+						if ((pte & PVM_PTE_V) && (pte & PVM_PTE_LEAF)) {
+							e->pfn = pte >> 10;
+							list_add_tail(&e->dead_node, &b->dead_rmap);
+						} else {
+							kfree(e);
+						}
+						moved = true;
+						break;
+					}
+				}
+			}
+			if (!moved && (pte & PVM_PTE_V) && (pte & PVM_PTE_LEAF))
+				pvm_pfn_ref_put(kvm, pte >> 10);
+		}
+		raw_spin_unlock(&kpvm->rmap_lock);
+	}
+	/*
+	 * Store allocation order in page->private (without setting PG_private)
+	 * so the reaper can free order-0 L2 or order-1 L1/L0 tables correctly.
+	 */
+	pg->private = 1;
+	list_add_tail(&pg->lru, &b->dead_pts);
+}
+
+static void pvm_detach_guest_range(struct vcpu_pvm *v, struct pvm_reap_batch *b,
+				   unsigned long root_pa, int end_slot)
+{
+	unsigned long *pt = (unsigned long *)pvm_pa_to_hva(root_pa);
+	unsigned long irqflags;
+	int i;
+
+	/* Hold v->mmu_lock across the subtree walk to serialize with rmap walkers. */
+	raw_spin_lock_irqsave(&v->mmu_lock, irqflags);
+	for (i = 0; i < end_slot; i++) {
+		unsigned long pte = pt[i];
+
+		pt[i] = 0;
+		if ((pte & PVM_PTE_V) && !(pte & PVM_PTE_LEAF))
+			pvm_detach_subtree(v->vcpu.kvm, b, pvm_pa_to_hva((pte >> 10) << 12), 1);
+	}
+	raw_spin_unlock_irqrestore(&v->mmu_lock, irqflags);
+}
+
+static void pvm_zap_all_vcpus(struct kvm *kvm)
+{
+	struct pvm_reap_batch *b = pvm_reap_batch_get(kvm);
+	struct kvm_vcpu *vcpu;
+	unsigned long idx;
+
+	kvm_for_each_vcpu(idx, vcpu, kvm) {
+		struct vcpu_pvm *v = to_pvm(vcpu);
+
+		if (b) {
+			if (v->sup_root_pa)
+				pvm_detach_guest_range(v, b, v->sup_root_pa,
+						       PVM_GUEST_SUP_SLOT_END);
+			if (v->user_root_pa)
+				pvm_detach_guest_range(v, b, v->user_root_pa, 256);
+		}
+		v->hctx.loaded_satp = 0;
+	}
+	pvm_reap_request_flush(kvm, b, true);
+	pvm_reap_queue(kvm, b);
+}
+
+/*
+ * Unlink one 4K rmap entry at ptep and defer its host-pin drop to batch.
+ * Caller holds v->mmu_lock.
+ */
+static void pvm_rmap_defer_zap(struct kvm *kvm, struct pvm_reap_batch *b,
+			       unsigned long *pt, int idx)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	gfn_t *gfns = pvm_l0_gfns(pt);
+	unsigned long old = pt[idx];
+	gfn_t gfn = gfns[idx];
+	bool moved = false;
+
+	pt[idx] = 0;
+	if (gfn != PVM_INVALID_GFN) {
+		struct pvm_rmap_entry *e;
+		struct hlist_node *tmp;
+
+		gfns[idx] = PVM_INVALID_GFN;
+		raw_spin_lock(&kpvm->rmap_lock);
+		hash_for_each_possible_safe(kpvm->rmap_hash, e, tmp, node, gfn) {
+			if (e->ptep == &pt[idx] && e->gfn == gfn) {
+				hash_del(&e->node);
+				if (old & PVM_PTE_V) {
+					e->pfn = old >> 10;
+					if (b)
+						list_add_tail(&e->dead_node, &b->dead_rmap);
+					else
+						list_add_tail(&e->dead_node, &kpvm->overflow_rmap);
+				} else {
+					kfree(e);
+				}
+				moved = true;
+				break;
+			}
+		}
+		raw_spin_unlock(&kpvm->rmap_lock);
+	}
+	if (!moved && (old & PVM_PTE_V) && (old & PVM_PTE_LEAF))
+		pvm_pfn_ref_put(kvm, old >> 10);
+}
+
+static void pvm_huge_defer_zap(struct kvm *kvm, struct pvm_reap_batch *b,
+			       unsigned long *pt, int idx)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	gfn_t *gfns = pvm_l1_gfns(pt);
+	unsigned long old = pt[idx];
+	gfn_t base_gfn = gfns[idx];
+
+	pt[idx] = 0;
+	if ((old & PVM_PTE_V) && (old & PVM_PTE_LEAF)) {
+		if (base_gfn != PVM_INVALID_GFN) {
+			struct pvm_huge_entry *e;
+			struct hlist_node *tmp;
+			bool moved = false;
+
+			gfns[idx] = PVM_INVALID_GFN;
+			raw_spin_lock(&kpvm->rmap_lock);
+			hash_for_each_possible_safe(kpvm->huge_hash, e, tmp, node, base_gfn) {
+				if (e->l1_ptep == &pt[idx] && e->base_gfn == base_gfn) {
+					hash_del(&e->node);
+					if (b)
+						list_add_tail(&e->dead_node, &b->dead_huge);
+					else
+						list_add_tail(&e->dead_node, &kpvm->overflow_huge);
+					moved = true;
+					break;
+				}
+			}
+			raw_spin_unlock(&kpvm->rmap_lock);
+			if (!moved)
+				pvm_pfn_ref_put_range(kvm, old >> 10, 512);
+		} else {
+			pvm_pfn_ref_put_range(kvm, old >> 10, 512);
+		}
+		kvm->stat.pvm_shadow_huge_split++;
+	}
+}
+
+/*
+ * Selectively zap (unmap=true, deferring host page unpin until shootdown) or
+ * write-protect (unmap=false, for dirty-log re-protection) shadow PTEs of @gfn.
+ * Lock order: kvm->mmu_lock (held by caller) -> v->mmu_lock -> rmap_lock.
+ * For unmap=false, a per-call generation cursor (wp_gen) skips entries
+ * already processed so buckets with >64 aliases never loop forever.
+ */
+static void pvm_rmap_walk_gfn(struct kvm *kvm, struct pvm_reap_batch *b,
+			      gfn_t gfn, bool unmap)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	u32 gen = 0;
+
+	if (!unmap) {
+		gen = (u32)atomic_inc_return(&kpvm->rmap_wp_gen);
+		if (!gen)
+			gen = (u32)atomic_inc_return(&kpvm->rmap_wp_gen);
+	}
+
+	for (;;) {
+		struct {
+			struct vcpu_pvm *v;
+			unsigned long *ptep;
+			struct page *l0_page;
+			gfn_t gfn;
+		} batch[32];
+		struct pvm_rmap_entry *e;
+		unsigned long flags;
+		int n = 0, i;
+		bool more = false;
+
+		raw_spin_lock_irqsave(&kpvm->rmap_lock, flags);
+		hash_for_each_possible(kpvm->rmap_hash, e, node, gfn) {
+			if (e->gfn != gfn || (!unmap && e->wp_gen == gen))
+				continue;
+			if (n == ARRAY_SIZE(batch)) {
+				more = true;
+				break;
+			}
+			if (!unmap)
+				e->wp_gen = gen;
+			get_page(e->l0_page);
+			batch[n].v = e->vcpu;
+			batch[n].ptep = e->ptep;
+			batch[n].l0_page = e->l0_page;
+			batch[n].gfn = gfn;
+			n++;
+		}
+		raw_spin_unlock_irqrestore(&kpvm->rmap_lock, flags);
+
+		if (!n)
+			break;
+		for (i = 0; i < n; i++) {
+			struct vcpu_pvm *v = batch[i].v;
+			unsigned long *pt = (unsigned long *)page_address(batch[i].l0_page);
+			unsigned long *ptep = batch[i].ptep;
+			int idx = ptep - pt;
+
+			raw_spin_lock_irqsave(&v->mmu_lock, flags);
+			if (unmap) {
+				if (pvm_l0_gfns(pt)[idx] == batch[i].gfn) {
+					pvm_rmap_defer_zap(kvm, b, pt, idx);
+					v->hctx.loaded_satp = 0;
+					WRITE_ONCE(v->mmu_sync_req, true);
+				}
+			} else {
+				unsigned long pte = *ptep;
+
+				if (pvm_l0_gfns(pt)[idx] == batch[i].gfn &&
+				    (pte & (PVM_PTE_V | PVM_PTE_W)) == (PVM_PTE_V | PVM_PTE_W)) {
+					*ptep = pte & ~PVM_PTE_W;
+					v->hctx.loaded_satp = 0;
+					WRITE_ONCE(v->mmu_sync_req, true);
+				}
+			}
+			raw_spin_unlock_irqrestore(&v->mmu_lock, flags);
+			put_page(batch[i].l0_page);
+		}
+		if (!more)
+			break;
+	}
+
+	/* Check 2 MiB shadow leaves covering this GFN */
+	{
+		gfn_t base_gfn = gfn & ~511UL;
+
+		for (;;) {
+			struct {
+				struct vcpu_pvm *v;
+				unsigned long *ptep;
+				struct page *l1_page;
+
+				kvm_pfn_t base_pfn;
+			} hbatch[8];
+			struct pvm_huge_entry *he;
+			unsigned long flags;
+			int n = 0, i;
+			bool more = false;
+
+			raw_spin_lock_irqsave(&kpvm->rmap_lock, flags);
+			hash_for_each_possible(kpvm->huge_hash, he, node, base_gfn) {
+				if (he->base_gfn != base_gfn || (!unmap && he->wp_gen == gen))
+					continue;
+				if (n == ARRAY_SIZE(hbatch)) {
+					more = true;
+					break;
+				}
+				if (!unmap)
+					he->wp_gen = gen;
+				get_page(he->l1_page);
+				hbatch[n].v = he->vcpu;
+				hbatch[n].ptep = he->l1_ptep;
+				hbatch[n].l1_page = he->l1_page;
+				hbatch[n].base_pfn = he->base_pfn;
+				n++;
+			}
+			raw_spin_unlock_irqrestore(&kpvm->rmap_lock, flags);
+
+			if (!n)
+				break;
+			for (i = 0; i < n; i++) {
+				struct vcpu_pvm *v = hbatch[i].v;
+				unsigned long *pt =
+					(unsigned long *)page_address(hbatch[i].l1_page);
+				unsigned long *ptep = hbatch[i].ptep;
+				int idx = ptep - pt;
+
+				raw_spin_lock_irqsave(&v->mmu_lock, flags);
+				if ((*ptep & (PVM_PTE_V | PVM_PTE_LEAF)) ==
+				    (PVM_PTE_V | PVM_PTE_LEAF) &&
+				    (*ptep >> 10) == hbatch[i].base_pfn) {
+					if (unmap)
+						pvm_huge_defer_zap(kvm, b, pt, idx);
+					else
+						*ptep &= ~PVM_PTE_W;
+					v->hctx.loaded_satp = 0;
+					WRITE_ONCE(v->mmu_sync_req, true);
+				}
+				raw_spin_unlock_irqrestore(&v->mmu_lock, flags);
+				put_page(hbatch[i].l1_page);
+			}
+			if (!more)
+				break;
+		}
+	}
+}
+
+/*
+ * Called under kvm->mmu_lock (atomic context) after KVM_GET/CLEAR_DIRTY_LOG
+ * cleared bitmap bits: write-protect only the shadow PTEs of those GFNs.
+ */
+void pvm_shadow_wp_range(struct kvm *kvm, struct kvm_memory_slot *slot,
+			 unsigned long gfn_offset, unsigned long mask)
+{
+	gfn_t base = slot->base_gfn + gfn_offset;
+	unsigned long bit;
+
+	if (!mask)
+		return;
+	for_each_set_bit(bit, &mask, BITS_PER_LONG)
+		pvm_rmap_walk_gfn(kvm, NULL, base + bit, false);
+	pvm_request_tlb_sync(kvm);
+}
+
+/*
+ * Called from generic KVM mmu_notifier (invalidate_range_start / clear_flush_young)
+ * under kvm->mmu_lock (atomic context). Shadow PTEs are cleared immediately,
+ * while host-page pins and shadow table pages are released only after all
+ * running vCPUs have acked the TLB shootdown (or left KVM_RUN).
+ */
+bool pvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
+{
+	struct pvm_reap_batch *b;
+	gfn_t gfn;
+
+	if (range->end - range->start > 4096) {
+		pvm_zap_all_vcpus(kvm);
+		return true;
+	}
+	b = pvm_reap_batch_get(kvm);
+	for (gfn = range->start; gfn < range->end; gfn++)
+		pvm_rmap_walk_gfn(kvm, b, gfn, true);
+	pvm_request_tlb_sync(kvm);
+	pvm_reap_queue(kvm, b);
+	return true;
+}
+
+bool pvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+	bool was_young = atomic_xchg(&kpvm->shadow_young, 0) != 0;
+
+	if (was_young)
+		pvm_unmap_gfn_range(kvm, range);
+	return was_young;
+}
+
+void pvm_service_tlb_flush(struct vcpu_pvm *v)
+{
+	int seq = atomic_read(&v->tlb_flush_seq);
+	bool full, sync, fenci;
+
+	smp_rmb(); /* Pair with request-then-seq publication. */
+	full = READ_ONCE(v->tlb_flush_req);
+	sync = READ_ONCE(v->mmu_sync_req);
+	fenci = READ_ONCE(v->fence_i_req);
+	if (!full && !sync && !fenci &&
+	    (int)(seq - atomic_read(&v->tlb_flush_ack)) <= 0)
+		return;
+
+	for (;;) {
+		/* Atomically consume the exact flags serviced in this pass. */
+		full = xchg(&v->tlb_flush_req, false);
+		sync = xchg(&v->mmu_sync_req, false);
+		fenci = xchg(&v->fence_i_req, false);
+		if (fenci)
+			__asm__ __volatile__("fence.i" : : : "memory");
+		/*
+		 * Do not take kvm->mmu_lock here; callers may hold it while
+		 * waiting for this ack. pvm_vcpu_run() rebuilds dirty roots
+		 * before re-entering U-mode, and loaded_satp = 0 forces a
+		 * satp reload and sfence.vma.
+		 */
+		if (full) {
+			v->kernel_dirty = true;
+			v->user_dirty = true;
+		}
+		if (full || sync || fenci)
+			v->hctx.loaded_satp = 0;
+		smp_mb(); /* Order zap/TLB flush completion before acknowledging seq. */
+		atomic_set(&v->tlb_flush_ack, seq);
+		smp_mb();
+		seq = atomic_read(&v->tlb_flush_seq);
+		smp_rmb();
+		full = READ_ONCE(v->tlb_flush_req);
+		sync = READ_ONCE(v->mmu_sync_req);
+		fenci = READ_ONCE(v->fence_i_req);
+		if (!full && !sync && !fenci) {
+			atomic_set(&v->tlb_flush_ack, seq);
+			break;
+		}
+	}
+	pvm_reap_try(v->vcpu.kvm);
+}
+
+void pvm_request_tlb_sync(struct kvm *kvm)
+{
+	struct kvm_vcpu *vcpu;
+	unsigned long i;
+
+	pvm_reap_request_flush(kvm, NULL, false);
+	/*
+	 * Wait for vCPUs with live guest TLB entries to acknowledge the
+	 * shootdown. Targets service mmu_sync_req without taking
+	 * kvm->mmu_lock.
+	 */
+	kvm_for_each_vcpu(i, vcpu, kvm) {
+		struct vcpu_pvm *tv = to_pvm(vcpu);
+		int seq = atomic_read(&tv->tlb_flush_seq);
+
+		/* Service the current vCPU's pending requests directly. */
+		if (vcpu == kvm_get_running_vcpu()) {
+			pvm_service_tlb_flush(tv);
+			continue;
+		}
+		if (irqs_disabled())
+			continue;
+		while ((int)(atomic_read(&tv->tlb_flush_ack) - seq) < 0) {
+			/*
+			 * Only OUTSIDE_GUEST_MODE guarantees the vCPU has left
+			 * U-mode and will check mmu_sync_req before re-entry.
+			 * EXITING_GUEST_MODE is set by kvm_vcpu_kick() before
+			 * the target has serviced the request.
+			 */
+			if (smp_load_acquire(&vcpu->mode) == OUTSIDE_GUEST_MODE ||
+			    !READ_ONCE(vcpu->wants_to_run))
+				break;
+			cpu_relax();
+		}
+	}
+}
+
+MODULE_LICENSE("GPL");
diff --git a/arch/riscv/kvm/pvm/pvm.h b/arch/riscv/kvm/pvm/pvm.h
new file mode 100644
index 0000000000..6356ea1d89
--- /dev/null
+++ b/arch/riscv/kvm/pvm/pvm.h
@@ -0,0 +1,286 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef __KVM_RISCV_PVM_BACKEND_H
+#define __KVM_RISCV_PVM_BACKEND_H
+
+#include <linux/kvm_host.h>
+#include <linux/hashtable.h>
+#include <kvm/iodev.h>
+#include <linux/kvm_types.h>
+#include <linux/mm.h>
+#include <linux/spinlock.h>
+#include <linux/list.h>
+#include <linux/hrtimer.h>
+#include <linux/kvm_irqfd.h>
+#include <asm/kvm_vcpu_fp.h>
+#include <asm/csr.h>
+#include <asm/ptrace.h>
+
+#define PVM_MODE_SUPERVISOR	0
+#define PVM_MODE_USER		1
+
+/* Guest VA windows (Sv39 PGD slots): user 0..255, guest kernel 256..267, host 275..511 */
+#define PVM_GUEST_SUP_SLOT_START	256
+#define PVM_GUEST_SUP_SLOT_END		268
+#define PVM_HOST_SLOT_START		275
+#define PVM_HOST_SLOT_END		512
+
+#define SATP_SV39	(8UL << 60)
+#define PVM_PTE_V	(1UL << 0)
+#define PVM_PTE_R	(1UL << 1)
+#define PVM_PTE_W	(1UL << 2)
+#define PVM_PTE_X	(1UL << 3)
+#define PVM_PTE_U	(1UL << 4)
+#define PVM_PTE_G	(1UL << 5)
+#define PVM_PTE_A	(1UL << 6)
+#define PVM_PTE_D	(1UL << 7)
+#define PVM_PTE_LEAF	(PVM_PTE_R | PVM_PTE_W | PVM_PTE_X)
+
+/* Trap frame layout matching switcher.S (288 bytes) */
+struct pvm_trap_frame {
+	unsigned long ra, gp, tp, t0, t1, t2, s0, s1;
+	unsigned long a0, a1, a2, a3, a4, a5, a6, a7;
+	unsigned long s2, s3, s4, s5, s6, s7, s8, s9, s10, s11;
+	unsigned long t3, t4, t5, t6;
+	unsigned long sp, sepc, sstatus, scause, stval;
+};
+
+/* Host S-mode context saved while guest runs in U-mode */
+struct pvm_hart_ctx {
+	unsigned long stack_top;
+	unsigned long host_gp;
+	unsigned long host_tp;
+	unsigned long host_stvec;
+	unsigned long loaded_satp;
+	unsigned long host_sie;
+	unsigned long host_sscratch;
+	unsigned long host_sstatus;
+	unsigned long host_satp;
+	/* Saved host C return context (setjmp-style) */
+	unsigned long host_sp;
+	unsigned long host_ra;
+	unsigned long host_s[12];
+};
+
+
+#define PVM_PT_WP_BITS	10
+/* Reverse map (rmap): GFN -> installed shadow L0 PTE slot(s).
+ * Each shadow L0 page is an order-1 allocation: the first 4K holds the 512
+ * hardware PTEs, and the second 4K holds the 512 corresponding GFNs.
+ */
+struct pvm_rmap_entry {
+	gfn_t gfn;
+	kvm_pfn_t pfn;
+	unsigned long *ptep;
+	struct page *l0_page;
+	struct vcpu_pvm *vcpu;
+	u32 wp_gen;
+	struct hlist_node node;
+	struct list_head dead_node;
+};
+
+/* Reverse map for an installed 2 MiB shadow PMD (L1) leaf */
+struct pvm_huge_entry {
+	gfn_t base_gfn;
+	kvm_pfn_t base_pfn;
+	unsigned long *l1_ptep;
+	struct page *l1_page;
+	struct vcpu_pvm *vcpu;
+	u32 wp_gen;
+	struct hlist_node node;
+	struct list_head dead_node;
+};
+
+/* Deferred reclamation batch: shadow pages and host-page pins are only
+ * released after every running vCPU has acked the shootdown (sfence.vma)
+ * or left KVM_RUN, since switcher.S flushes U-mode TLB entries on exit.
+ */
+struct pvm_reap_batch {
+	struct list_head list;
+	struct list_head dead_rmap;
+	struct list_head dead_huge;
+	struct list_head dead_pts;
+	bool global;
+	int seqs[];
+};
+#define PVM_INVALID_GPA	(~0UL)
+#define PVM_INVALID_GFN	((gfn_t)-1)
+struct pvm_pt_wp_entry {
+	gfn_t gfn;
+	struct hlist_node node;
+	struct rcu_head rcu;
+};
+
+struct vcpu_pvm {
+	struct kvm_vcpu vcpu;
+
+	int mode;
+	int mp_state;
+	bool hsm_starting;
+
+	/* Virtual S-CSRs */
+	unsigned long v_sstatus, v_sie, v_sip, v_stvec, v_sscratch;
+	unsigned long v_sepc, v_scause, v_stval, v_satp, v_scounteren, v_senvcfg;
+	unsigned long v_stimecmp;
+	u64 isa;
+	u64 timebase_freq;
+
+	/* Saved guest GPRs (pt_regs order: pc, ra, sp, gp, tp, t0..t6) */
+	struct user_regs_struct regs;
+#ifdef CONFIG_FPU
+	struct __riscv_d_ext_state fpu;
+	struct __riscv_d_ext_state host_fpu;
+#endif
+
+	/* Per-vCPU local INTC sources (level-sensitive for STIP/SEIP, RW for SSIP) */
+	raw_spinlock_t sip_lock;
+	unsigned long sw_ssip;
+	bool timer_pending;
+	bool ssaia;
+	unsigned long hart_id;
+	bool tlb_flush_req;
+	bool mmu_sync_req;
+	bool fence_i_req;
+	/* Deferred shadow PTE installation: kvm->mmu_lock must never be
+	 * acquired with IRQs disabled (trap context), because generic KVM
+	 * calls kvm_flush_remote_tlbs() (smp_call_function_many(wait=true))
+	 * while holding kvm->mmu_lock.
+	 */
+	bool pending_map;
+	bool pm_is_user_page;
+	unsigned long pm_scause;
+	unsigned long pm_va;
+	unsigned long pm_gpa;
+	unsigned long pm_hpa;
+	unsigned long pm_pte;
+	unsigned long pm_mmu_seq;
+	int pm_level;
+	DECLARE_BITMAP(isa_ext, KVM_RISCV_ISA_EXT_MAX);
+
+	unsigned long fault_va;
+	unsigned long fault_pte;
+	unsigned long *fault_pte_hva;
+	bool need_sfence;
+	unsigned long need_sfence_addr;
+
+	/* Shadow MMU state (PAs of root pages) */
+	raw_spinlock_t mmu_lock;
+	atomic_t tlb_flush_seq;
+	atomic_t tlb_flush_ack;
+	bool rfence_pending;
+	bool hsm_stop_req;
+	DECLARE_BITMAP(rfence_wait_map, KVM_MAX_VCPUS);
+	int rfence_wait_seq[KVM_MAX_VCPUS];
+	struct page **huge_gup_pages;
+	unsigned int trap_budget;
+	unsigned long sup_root_pa;
+	unsigned long user_root_pa;
+	unsigned long sup_synced_satp;
+	bool user_dirty;
+	bool kernel_dirty;
+	bool bare_dropped;
+	bool exit_to_host;
+	bool need_gup;
+	bool guest_idle;
+	gfn_t fault_gfn;
+	bool fault_write;
+	unsigned long fault_mmu_seq;
+
+	/* Switcher */
+	struct pvm_trap_frame tf;
+	struct pvm_hart_ctx hctx;
+	struct pvm_trap_frame *tf_ptr;
+	struct pvm_hart_ctx *hctx_ptr;
+	void *switcher_stack;
+
+	/* MMIO read completion state */
+	bool mmio_pending;
+	int mmio_rd;
+	int mmio_len;
+	bool mmio_sign_ext;
+	unsigned long mmio_pc_next;
+
+	unsigned long traps;
+	struct hrtimer timer;
+	u64 timer_freq;
+	bool timer_armed;
+};
+
+static inline struct kvm_pvm_arch *to_kvm_pvm(struct kvm *kvm)
+{
+	return &kvm->arch.pvm;
+}
+
+static inline struct vcpu_pvm *to_pvm(struct kvm_vcpu *vcpu)
+{
+	return container_of(vcpu, struct vcpu_pvm, vcpu);
+}
+
+/* host_mmu.c */
+int pvm_mmu_init_vcpu(struct vcpu_pvm *v);
+int pvm_map_leaf_seq(struct vcpu_pvm *v, unsigned long root_pa, unsigned long va,
+		     unsigned long hpa, unsigned long flags, int level,
+		     unsigned long mmu_seq, gfn_t gfn);
+bool pvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range);
+bool pvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range);
+bool pvm_guest_va_ok(unsigned long va, bool is_user);
+void pvm_mmu_destroy_vcpu(struct vcpu_pvm *v);
+void pvm_flush_shadow(struct kvm *kvm);
+void pvm_request_tlb_sync(struct kvm *kvm);
+void pvm_service_tlb_flush(struct vcpu_pvm *v);
+void pvm_sync_host_slots(struct vcpu_pvm *v);
+void pvm_sync_kernel_shadow(struct vcpu_pvm *v);
+void pvm_sync_user_shadow(struct vcpu_pvm *v);
+unsigned long pvm_guest_walk(struct vcpu_pvm *v, unsigned long va,
+			     unsigned long *out_pte, int *out_level);
+int pvm_gpa_to_hva(struct vcpu_pvm *v, unsigned long gpa, unsigned long *hva, bool write);
+int pvm_gfn_to_pfn_atomic(struct vcpu_pvm *v, gfn_t gfn, bool write, kvm_pfn_t *pfn_out);
+bool pvm_gfn_is_readonly(struct vcpu_pvm *v, gfn_t gfn);
+bool pvm_gfn_needs_dirty_wp(struct vcpu_pvm *v, gfn_t gfn);
+void pvm_pt_wp_mark(struct kvm *kvm, gfn_t gfn);
+bool pvm_pt_wp_check(struct kvm *kvm, gfn_t gfn);
+void pvm_pt_wp_unmark(struct kvm *kvm, gfn_t gfn);
+void pvm_pt_wp_free_all(struct kvm *kvm);
+void pvm_shadow_wp_range(struct kvm *kvm, struct kvm_memory_slot *slot,
+			 unsigned long gfn_offset, unsigned long mask);
+unsigned long pvm_active_satp(struct vcpu_pvm *v);
+
+/* switcher.S */
+void pvm_switcher_enter(struct vcpu_pvm *v, unsigned long satp);
+
+
+/* Virtual interrupt, timer, and AIA state */
+
+/* Whitelist of ISA extensions actually virtualized by PVM */
+static const unsigned short pvm_isa_ext_whitelist[] = {
+	KVM_RISCV_ISA_EXT_A,
+	KVM_RISCV_ISA_EXT_C,
+	KVM_RISCV_ISA_EXT_D,
+	KVM_RISCV_ISA_EXT_F,
+	KVM_RISCV_ISA_EXT_I,
+	KVM_RISCV_ISA_EXT_M,
+	KVM_RISCV_ISA_EXT_SSTC,
+	KVM_RISCV_ISA_EXT_SSAIA,
+	KVM_RISCV_ISA_EXT_ZIHINTPAUSE,
+	KVM_RISCV_ISA_EXT_ZICNTR,
+	KVM_RISCV_ISA_EXT_ZICSR,
+	KVM_RISCV_ISA_EXT_ZIFENCEI,
+	KVM_RISCV_ISA_EXT_ZCA,
+	KVM_RISCV_ISA_EXT_ZCD,
+};
+
+bool kvm_pvm_aia_initialized(struct kvm *kvm);
+
+
+void pvm_tf_to_regs(struct vcpu_pvm *v);
+
+int pvm_try_map_huge_roots(struct vcpu_pvm *v, unsigned long va, unsigned long gpa,
+			   unsigned long pte_flags, bool is_user_page,
+			   unsigned long mmu_seq);
+bool pvm_huge_range_needs_wp(struct vcpu_pvm *v, gfn_t gfn0);
+void pvm_reap_init(struct kvm *kvm);
+void pvm_reap_destroy(struct kvm *kvm);
+void pvm_reap_try(struct kvm *kvm);
+
+void pvm_shadow_clear_guest_range(struct vcpu_pvm *v, unsigned long root_pa, int end_slot);
+
+#endif /* __KVM_RISCV_PVM_BACKEND_H */
-- 
2.43.0

