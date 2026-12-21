Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838657;
	b=pKHrvi8pZMOEAW2a7JBtgCGGAK1V1bdh9edSudnZTSsNaacoXtRvanW3Rc2GeGXUriDi
	 dvLk9Cp5wQR/F/y3AjkMVDDsPxETSglImDS6YbDhCtjoZSpe3uKOQNPnp8BipfUjTGRbl
	 3V4ORbwsjG0+b2ZwG++y9orOU3uTptl3JwncW5nwFlhi5SJ3v+jtW4+3ddnITvoxCNeZ4
	 rWwXlc0qHhUm0OX1ffzNDMlIiju93BAneXQpwzq6wffbNttA2t42VIT7oYnHrKRYPHY3q
	 i8wMRNPyOfRJwn6RCI1IH9brQdlV6nJfNO7tZqvS6aiMvfV5eS5YxYK/LA44kHDi46w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838657;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FySOcZw6BGLS3KMDmXiHchECDolBOBTZZJ2WEpBx/os=;
	b=eAx91jf9rYllEU6w6p5GQXaYrObNQzc9Mk0aF1IFvJC0lqNOu6t5T13MK7jWca+l8eBH
	 f19vRHk93dJmn08qQlzl3Q7WeCRposceoMD1pSdIRYS3LtoZxEOgEvod3P3uV/B3BfU0o
	 M6v/r9h7quvEk7N6lHAXD4MXThOA29ViuLjoNhzOSOnUSqr0pMm8yxXSumSEeFPdJ+Oc9
	 ih1JQ7t9U8TOcKS0PUjL/P9msiVdPWVNFo3y6PUXwRN2uMNqDv/Vz3q/mXvvb24LoYYnw
	 1Tnc9Xsf3EjroZ93inuGm9imUeM/MxhCQ0pt2xzIRHfyFEoIJgo8z7svAg2gFAjI0cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lingcage.com;
	spf=pass smtp.mailfrom=lingcage.com;
	arc=none smtp.remote-ip=115.124.28.98
Received: from out28-98.mail.aliyun.com (out28-98.mail.aliyun.com [115.124.28.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4828606A333
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4828606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lingcage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lingcage.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.322342-0.019851-0.657807;FP=11373581307385414910|4|2|7|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=ruoqing.he@lingcage.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kSknxP1_1797838653;
Received: from ubuntu..(mailfrom:ruoqing.he@lingcage.com fp:SMTPD_---.kSknxP1_1797838653 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 15:37:33 +0800
From: Ruoqing He <ruoqing.he@lingcage.com>
To: kvm-riscv@lists.infradead.org
Cc: kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	anup@brainfault.org,
	atish.patra@linux.dev,
	palmer@dabbelt.com,
	andrew.jones@linux.dev,
	Ruoqing He <ruoqing.he@lingcage.com>
Subject: [RFC PATCH 07/10] KVM: riscv: Add PVCS fast path to PVM backend
Date: Mon, 21 Dec 2026 07:36:42 +0000
Message-ID: <20261221073645.3768556-8-ruoqing.he@lingcage.com>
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

Handle PVCS hypercalls and deliver guest events from the S-mode switcher
directly to the guest's user or supervisor PVCS event entry, without
returning to host process context. Guest supervisor reads and writes
PVCS IF/IP interrupt flags in shared memory without hypercalls. Full TLB
flushes and satp switches rebuild shadow tables in host process context
inside KVM_RUN.

Signed-off-by: Ruoqing He <ruoqing.he@lingcage.com>
---
 arch/riscv/kvm/Makefile   |   1 +
 arch/riscv/kvm/pvm/pvcs.c | 603 ++++++++++++++++++++++++++++++++++++++
 arch/riscv/kvm/pvm/pvm.c  |  82 ++++++
 arch/riscv/kvm/pvm/pvm.h  |  16 +
 4 files changed, 702 insertions(+)
 create mode 100644 arch/riscv/kvm/pvm/pvcs.c

diff --git a/arch/riscv/kvm/Makefile b/arch/riscv/kvm/Makefile
index 28d87da85b..2920994634 100644
--- a/arch/riscv/kvm/Makefile
+++ b/arch/riscv/kvm/Makefile
@@ -52,6 +52,7 @@ obj-$(CONFIG_KVM_PVM) += kvm-pvm.o
 kvm-pvm-y += pvm/ops.o
 kvm-pvm-y += pvm/pvm.o
 kvm-pvm-y += pvm/aia_pvm.o
+kvm-pvm-y += pvm/pvcs.o
 kvm-pvm-y += pvm/host_mmu.o
 kvm-pvm-y += pvm/switcher.o
 
diff --git a/arch/riscv/kvm/pvm/pvcs.c b/arch/riscv/kvm/pvm/pvcs.c
new file mode 100644
index 0000000000..a1edfc7b22
--- /dev/null
+++ b/arch/riscv/kvm/pvm/pvcs.c
@@ -0,0 +1,603 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KVM: RISC-V/PVM: PVCS (PVM VCPU Struct) fast event path & hypercalls.
+ *  - Guest supervisor manipulates PVCS.event_flags IF/IP directly (zero traps).
+ *  - User-origin events save user return state in PVCS, push a standard Linux
+ *    pt_regs frame onto the guest kernel stack (pvcs->kernel_sp), and vector
+ *    to event_entry (or syscall_entry for ecall).
+ *  - Supervisor-origin events push pt_regs onto the interrupted supervisor
+ *    stack and vector to event_entry + 512, leaving PVCS user-return state
+ *    untouched (nestable, IF restored from pt_regs->status.SPIE on SRET).
+ *  - satp / sfence.vma / IRQ window / eretu / sret use PVM_HC_*.
+ */
+#include <linux/kvm_host.h>
+#include <asm/ptrace.h>
+#include <asm/pvm_para.h>
+
+#define PVM_PT_FRAME_SIZE ALIGN(sizeof(struct pt_regs), 16)
+#include "pvm.h"
+
+
+
+static bool pvm_pvcs_kernel_va_ok(unsigned long va)
+{
+	unsigned long slot = (va >> 30) & 0x1ff;
+
+	if ((va >> 39) != 0x1ffffffUL)
+		return false;
+	return slot >= PVM_GUEST_SUP_SLOT_START && slot < PVM_GUEST_SUP_SLOT_END;
+}
+
+/* PVCS backing page is pinned at PVM_HC_SET_PVCS until vCPU teardown */
+static struct pvm_riscv_vcpu_struct *pvm_pvcs_ptr(struct vcpu_pvm *v)
+{
+	struct page *pg = READ_ONCE(v->pvcs_page);
+
+	if (!pg)
+		return NULL;
+	return (struct pvm_riscv_vcpu_struct *)page_address(pg);
+}
+
+void pvm_pvcs_sync_if(struct vcpu_pvm *v)
+{
+	struct pvm_riscv_vcpu_struct *p = pvm_pvcs_ptr(v);
+	unsigned long flags;
+
+	if (!p)
+		return;
+	flags = READ_ONCE(p->event_flags);
+	if (flags & PVM_EVENT_FLAGS_IF)
+		v->v_sstatus |= SR_SIE;
+	else
+		v->v_sstatus &= ~SR_SIE;
+}
+
+void pvm_pvcs_update_ip(struct vcpu_pvm *v, bool pending_enabled)
+{
+	struct pvm_riscv_vcpu_struct *p;
+	unsigned long sl_flags;
+	bool was_pending;
+
+	/* Never called with sip_lock held (pvcs_page is swapped under sip_lock). */
+	raw_spin_lock_irqsave(&v->sip_lock, sl_flags);
+	p = pvm_pvcs_ptr(v);
+	if (!p) {
+		raw_spin_unlock_irqrestore(&v->sip_lock, sl_flags);
+		return;
+	}
+	was_pending = !!(READ_ONCE(p->event_flags) & PVM_EVENT_FLAGS_IP);
+	if (pending_enabled)
+		set_bit(PVM_EVENT_FLAGS_IP_BIT, (unsigned long *)&p->event_flags);
+	else
+		clear_bit(PVM_EVENT_FLAGS_IP_BIT, (unsigned long *)&p->event_flags);
+	raw_spin_unlock_irqrestore(&v->sip_lock, sl_flags);
+	if (was_pending != pending_enabled)
+		pvm_pvcs_mark_dirty(v);
+}
+
+/* Validate and pin all pages spanned by a pt_regs frame BEFORE copying any bytes */
+static int pvm_pvcs_copy_frame(struct vcpu_pvm *v, unsigned long va, void *buf,
+			       size_t len, bool to_guest)
+{
+	struct page *pages[2] = { NULL, NULL };
+	unsigned long hva[2], pte_arr[2], mmu_seq_arr[2];
+	gfn_t gfn_arr[2];
+	size_t chunk[2], off = 0;
+	int np = 0, i, rc = 0;
+
+	while (off < len && np < 2) {
+		unsigned long cur = va + off, pte = 0, gpa, uhva;
+		int level = 0;
+
+		if (!pvm_pvcs_kernel_va_ok(cur)) {
+			rc = -EFAULT;
+			goto out;
+		}
+		gpa = pvm_guest_walk(v, cur, &pte, &level);
+		if (gpa == PVM_INVALID_GPA) {
+			if (v->need_gup) {
+				rc = -EAGAIN;
+				goto out;
+			}
+			rc = -EFAULT;
+			goto out;
+		}
+		if (to_guest ? !(pte & PVM_PTE_W) : !(pte & PVM_PTE_R)) {
+			rc = -EFAULT;
+			goto out;
+		}
+		uhva = gfn_to_hva(v->vcpu.kvm, gpa >> PAGE_SHIFT);
+		if (kvm_is_error_hva(uhva) ||
+		    (to_guest && pvm_gfn_is_readonly(v, gpa >> PAGE_SHIFT))) {
+			rc = -EFAULT;
+			goto out;
+		}
+		mmu_seq_arr[np] = READ_ONCE(v->vcpu.kvm->mmu_invalidate_seq);
+		if (get_user_pages_fast_only(uhva, 1, to_guest ? FOLL_WRITE : 0, &pages[np]) != 1) {
+			v->fault_gfn = gpa >> PAGE_SHIFT;
+			v->need_gup = true;
+			rc = -EAGAIN;
+			goto out;
+		}
+		hva[np] = (unsigned long)page_address(pages[np]) + (gpa & (PAGE_SIZE - 1));
+		pte_arr[np] = pte;
+		gfn_arr[np] = gpa >> PAGE_SHIFT;
+		chunk[np] = min_t(size_t, len - off, PAGE_SIZE - (cur & (PAGE_SIZE - 1)));
+		off += chunk[np];
+		np++;
+	}
+	if (off < len) {
+		rc = -EFAULT;
+		goto out;
+	}
+
+	/* Ensure supervisor stack pages are mapped in sup_root before copying. */
+	if (to_guest) {
+		off = 0;
+		for (i = 0; i < np; i++) {
+			if (!(pte_arr[i] & PVM_PTE_U)) {
+				unsigned long fl = (pte_arr[i] & 0x3ff) | PVM_PTE_U;
+
+				if (pvm_pt_wp_check(v->vcpu.kvm, gfn_arr[i]) ||
+				    pvm_gfn_needs_dirty_wp(v, gfn_arr[i]))
+					fl &= ~PVM_PTE_W;
+				rc = pvm_map_leaf_seq(v, v->sup_root_pa, va + off,
+						      page_to_phys(pages[i]), fl, 0,
+						      mmu_seq_arr[i], gfn_arr[i]);
+				if (rc) {
+					rc = -EAGAIN;
+					goto out;
+				}
+			}
+			off += chunk[i];
+		}
+	}
+	off = 0;
+	for (i = 0; i < np; i++) {
+		if (to_guest) {
+			if (mmu_invalidate_retry_gfn_unsafe(v->vcpu.kvm,
+							    mmu_seq_arr[i], gfn_arr[i])) {
+				rc = -EAGAIN;
+				goto out;
+			}
+			memcpy((void *)hva[i], (char *)buf + off, chunk[i]);
+			mark_page_dirty(v->vcpu.kvm, gfn_arr[i]);
+		} else {
+			memcpy((char *)buf + off, (void *)hva[i], chunk[i]);
+		}
+		off += chunk[i];
+	}
+out:
+	for (i = 0; i < np; i++) {
+		if (to_guest && pages[i])
+			set_page_dirty(pages[i]);
+		if (pages[i])
+			put_page(pages[i]);
+	}
+	if (rc == -EAGAIN) {
+		v->fault_pte = 0;
+		v->exit_to_host = true;
+		v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+	}
+	return rc;
+}
+
+static void pvm_tf_to_pt_regs(struct pvm_trap_frame *tf, struct pt_regs *r,
+			      unsigned long status, unsigned long cause,
+			      unsigned long tval)
+{
+	r->epc = tf->sepc; r->ra = tf->ra; r->sp = tf->sp; r->gp = tf->gp; r->tp = tf->tp;
+	r->t0 = tf->t0; r->t1 = tf->t1; r->t2 = tf->t2;
+	r->s0 = tf->s0; r->s1 = tf->s1;
+	r->a0 = tf->a0; r->a1 = tf->a1; r->a2 = tf->a2; r->a3 = tf->a3;
+	r->a4 = tf->a4; r->a5 = tf->a5; r->a6 = tf->a6; r->a7 = tf->a7;
+	r->s2 = tf->s2; r->s3 = tf->s3; r->s4 = tf->s4; r->s5 = tf->s5;
+	r->s6 = tf->s6; r->s7 = tf->s7; r->s8 = tf->s8; r->s9 = tf->s9;
+	r->s10 = tf->s10; r->s11 = tf->s11;
+	r->t3 = tf->t3; r->t4 = tf->t4; r->t5 = tf->t5; r->t6 = tf->t6;
+	r->status = status; r->badaddr = tval; r->cause = cause; r->orig_a0 = tf->a0;
+}
+
+static void pvm_pt_regs_to_tf(struct pt_regs *r, struct pvm_trap_frame *tf)
+{
+	tf->sepc = r->epc; tf->ra = r->ra; tf->gp = r->gp; tf->tp = r->tp;
+	tf->t0 = r->t0; tf->t1 = r->t1; tf->t2 = r->t2;
+	tf->s0 = r->s0; tf->s1 = r->s1;
+	tf->a0 = r->a0; tf->a1 = r->a1; tf->a2 = r->a2; tf->a3 = r->a3;
+	tf->a4 = r->a4; tf->a5 = r->a5; tf->a6 = r->a6; tf->a7 = r->a7;
+	tf->s2 = r->s2; tf->s3 = r->s3; tf->s4 = r->s4; tf->s5 = r->s5;
+	tf->s6 = r->s6; tf->s7 = r->s7; tf->s8 = r->s8; tf->s9 = r->s9;
+	tf->s10 = r->s10; tf->s11 = r->s11;
+	tf->t3 = r->t3; tf->t4 = r->t4; tf->t5 = r->t5; tf->t6 = r->t6;
+}
+
+/*
+ * Deliver a virtual event via PVCS. Returns 0 on success, negative on failure
+ * (caller falls back to stvec injection if PVCS stack is temporarily unmapped).
+ */
+int pvm_pvcs_deliver_event(struct vcpu_pvm *v, unsigned long cause, unsigned long tval)
+{
+	struct pvm_riscv_vcpu_struct *p = pvm_pvcs_ptr(v);
+	struct pvm_trap_frame *tf = &v->tf;
+	unsigned long frame_va, fs = v->v_sstatus & SR_FS;
+	bool from_user = (v->mode == PVM_MODE_USER);
+	bool if_set;
+
+	if (!p || !v->event_entry)
+		return -EINVAL;
+	if (from_user && (v->kernel_dirty || v->sup_synced_satp != v->v_satp)) {
+		/* Sync supervisor shadow in process context (IRQs enabled), then retry */
+		v->kernel_dirty = true;
+		v->exit_to_host = true;
+		v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+		return -EAGAIN;
+	}
+
+	pvm_pvcs_sync_if(v);
+	if_set = !!(p->event_flags & PVM_EVENT_FLAGS_IF);
+
+	frame_va = ((from_user ? p->kernel_sp : tf->sp) - PVM_PT_FRAME_SIZE) & ~15UL;
+
+	/* Build standard Linux pt_regs on the guest kernel stack in one page walk */
+	{
+		struct pt_regs regs;
+
+		unsigned long status = (v->v_sstatus & ~(SR_SPP | SR_SIE | SR_SPIE | SR_FS)) |
+				       fs | (from_user ? 0 : SR_SPP) | (if_set ? SR_SPIE : 0);
+		int rc;
+
+		pvm_tf_to_pt_regs(tf, &regs, status, cause, tval);
+		rc = pvm_pvcs_copy_frame(v, frame_va, &regs, sizeof(regs), true);
+		if (rc)
+			return rc;
+	}
+
+	WRITE_ONCE(p->scause, cause);
+	WRITE_ONCE(p->stval, tval);
+	WRITE_ONCE(p->event_vector, PVM_PVCS_EVENT_VECTOR_STD | (cause & 0xff));
+	/* Mask virtual IF on supervisor entry and update v_sstatus SPP/SPIE/SIE. */
+	clear_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
+	v->v_sstatus = (v->v_sstatus & ~(SR_SPP | SR_SIE | SR_SPIE)) |
+		       (from_user ? 0 : SR_SPP) | (if_set ? SR_SPIE : 0);
+	if (!from_user)
+		v->v_sscratch = 0;
+
+	if (from_user) {
+		/* Save user return state in PVCS */
+		p->sepc = tf->sepc;
+		p->sstatus = (v->v_sstatus & SR_UXL) | fs | (if_set ? SR_SPIE : 0);
+		p->sp = tf->sp; p->tp = tf->tp;
+		p->ra = tf->ra; p->gp = tf->gp;
+		p->t0 = tf->t0; p->t1 = tf->t1; p->t2 = tf->t2;
+		p->t3 = tf->t3; p->t4 = tf->t4; p->t5 = tf->t5; p->t6 = tf->t6;
+		p->a0 = tf->a0; p->a1 = tf->a1; p->a2 = tf->a2; p->a3 = tf->a3;
+		p->a4 = tf->a4; p->a5 = tf->a5; p->a6 = tf->a6; p->a7 = tf->a7;
+		p->s0 = tf->s0; p->s1 = tf->s1; p->s2 = tf->s2; p->s3 = tf->s3;
+		p->s4 = tf->s4; p->s5 = tf->s5; p->s6 = tf->s6; p->s7 = tf->s7;
+		p->s8 = tf->s8; p->s9 = tf->s9; p->s10 = tf->s10; p->s11 = tf->s11;
+		WRITE_ONCE(p->event_origin, PVM_EVENT_ORIGIN_USER);
+
+		v->mode = PVM_MODE_SUPERVISOR;
+		tf->tp = p->kernel_tp;
+		tf->sepc = (cause == 8 && v->syscall_entry) ?
+			   v->syscall_entry : v->event_entry;
+	} else {
+		WRITE_ONCE(p->event_origin, PVM_EVENT_ORIGIN_SUPERVISOR);
+		tf->sepc = v->event_entry + PVM_EVENT_ENTRY_SUP_OFFSET;
+	}
+
+	tf->sp = frame_va;
+	tf->sstatus = (tf->sstatus & ~(SR_SPP | SR_SIE)) | SR_SPIE;
+	v->hctx.loaded_satp = 0;
+	pvm_pvcs_mark_dirty(v);
+	return 0;
+}
+
+/*
+ * Returns 1 if hypercall handled and vCPU may resume directly,
+ *         2 if hypercall requested exit to host,
+ *         0 if not a PVM hypercall.
+ */
+int pvm_pvcs_hypercall(struct vcpu_pvm *v)
+{
+	struct pvm_trap_frame *tf = &v->tf;
+	unsigned long nr = tf->a7;
+	struct pvm_riscv_vcpu_struct *p;
+	long ret = 0;
+
+	if (nr < PVM_HC_SPECIAL_BASE || nr >= PVM_HC_SPECIAL_MAX)
+		return 0;
+
+	p = pvm_pvcs_ptr(v);
+
+	switch (nr) {
+	case PVM_HC_FEATURES:
+		tf->a0 = PVM_RISCV_MAGIC;
+		tf->a1 = PVM_RISCV_ABI_VERSION;
+		tf->sepc += 4;
+		return 1;
+	case PVM_HC_SET_PVCS: {
+		unsigned long va = tf->a0, gpa, pte = 0, uhva;
+		struct page *page = NULL;
+		int level = 0;
+
+		if ((va & (PAGE_SIZE - 1)) || !pvm_pvcs_kernel_va_ok(va)) {
+			ret = -EINVAL;
+			break;
+		}
+		gpa = pvm_guest_walk(v, va, &pte, &level);
+		if (gpa == PVM_INVALID_GPA) {
+			if (v->need_gup)
+				return 2; /* fault in PGD and retry hypercall */
+			ret = -EINVAL;
+			break;
+		}
+		if ((pte & (PVM_PTE_V | PVM_PTE_R | PVM_PTE_W)) !=
+		    (PVM_PTE_V | PVM_PTE_R | PVM_PTE_W) || (pte & PVM_PTE_U)) {
+			ret = -EINVAL;
+			break;
+		}
+		uhva = gfn_to_hva(v->vcpu.kvm, gpa >> PAGE_SHIFT);
+		if (kvm_is_error_hva(uhva) || pvm_gfn_is_readonly(v, gpa >> PAGE_SHIFT)) {
+			ret = -EINVAL;
+			break;
+		}
+		if (get_user_pages_fast_only(uhva, 1, FOLL_WRITE, &page) != 1) {
+			v->fault_gfn = gpa >> PAGE_SHIFT;
+			v->need_gup = true;
+			v->exit_to_host = true;
+			v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+			return 2; /* retry hypercall after GUP */
+		}
+		{
+			struct page *old_page;
+			unsigned long sl_flags;
+
+			/* Serialize with async pvm_pvcs_update_ip() readers under sip_lock. */
+			raw_spin_lock_irqsave(&v->sip_lock, sl_flags);
+			old_page = v->pvcs_page;
+			v->pvcs_va = va;
+			v->pvcs_gpa = gpa & ~(PAGE_SIZE - 1);
+			v->pvcs_page = page;
+			v->pvcs_registered = true;
+			p = (struct pvm_riscv_vcpu_struct *)page_address(page);
+			WRITE_ONCE(p->event_flags, (v->v_sstatus & SR_SIE) ? PVM_EVENT_FLAGS_IF : 0);
+			raw_spin_unlock_irqrestore(&v->sip_lock, sl_flags);
+			if (old_page)
+				put_page(old_page);
+		}
+		pvm_pvcs_mark_dirty(v);
+		break;
+	}
+	case PVM_HC_SET_EVENT_ENTRY:
+		if (!pvm_pvcs_kernel_va_ok(tf->a0) ||
+		    !pvm_pvcs_kernel_va_ok(tf->a0 + PVM_EVENT_ENTRY_SUP_OFFSET)) {
+			ret = -EINVAL;
+			break;
+		}
+		v->event_entry = tf->a0;
+		if (v->pvcs_page)
+			v->pvcs_enabled = true;
+		break;
+	case PVM_HC_SET_SYSCALL_ENTRY:
+		if (!pvm_pvcs_kernel_va_ok(tf->a0)) {
+			ret = -EINVAL;
+			break;
+		}
+		v->syscall_entry = tf->a0;
+		break;
+	case PVM_HC_LOAD_PGTBL: {
+		unsigned long new_satp = tf->a1, old_satp = v->v_satp, pte = 0, gpa;
+		unsigned long mode = new_satp >> 60;
+
+		if (tf->a0 & ~PVM_LOAD_PGTBL_FLAGS_TLB) {
+			ret = -EINVAL;
+			break;
+		}
+		int level = 0;
+
+		if (mode != 0 && mode != 8) {
+			ret = -EINVAL;
+			break;
+		}
+		new_satp &= (SATP_SV39 | ((1UL << 44) - 1));
+		if (mode == 8 && v->pvcs_va) {
+			/* Validate against candidate PGD before committing */
+			v->v_satp = new_satp;
+			gpa = pvm_guest_walk(v, v->pvcs_va, &pte, &level);
+			if (gpa == PVM_INVALID_GPA ||
+			    (gpa & ~(PAGE_SIZE - 1)) != v->pvcs_gpa || !(pte & PVM_PTE_W)) {
+				bool gup = v->need_gup;
+
+				v->v_satp = old_satp;
+				if (gup) {
+					/* Keep a0/a1 intact: sepc is not advanced, so the guest retries. */
+					v->exit_to_host = true;
+					v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+					return 2;
+				}
+				ret = -EINVAL;
+				break;
+			}
+		}
+		v->v_satp = new_satp;
+		v->fault_va = 0;
+		v->fault_pte = 0;
+		v->kernel_dirty = true;
+		v->user_dirty = true;
+		v->hctx.loaded_satp = 0;
+		/*
+		 * Rebuild shadow in process context with IRQs enabled, then resume
+		 * after the ecall (must advance sepc to avoid re-issuing the HC).
+		 */
+		tf->sepc += 4;
+		v->exit_to_host = true;
+		v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+		tf->a0 = 0;
+		tf->a1 = 0;
+		return 2;
+	}
+	case PVM_HC_TLB_FLUSH:
+		/*
+		 * Rebuild/drop shadow mappings in process context with IRQs enabled
+		 * so page-table subtrees are not torn down with IRQs off.
+		 */
+		v->kernel_dirty = true;
+		v->user_dirty = true;
+		v->hctx.loaded_satp = 0;
+		tf->a0 = 0;
+		tf->a1 = 0;
+		tf->sepc += 4;
+		v->exit_to_host = true;
+		v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+		return 2;
+	case PVM_HC_TLB_INVLPG:
+		pvm_shadow_invlpg_root(v, v->sup_root_pa, tf->a0);
+		pvm_shadow_invlpg_root(v, v->user_root_pa, tf->a0);
+		v->hctx.loaded_satp = 0;
+		break;
+	case PVM_HC_IRQ_WIN:
+		if (p) {
+			clear_bit(PVM_EVENT_FLAGS_IP_BIT, (unsigned long *)&p->event_flags);
+			pvm_pvcs_mark_dirty(v);
+			pvm_vcpu_refresh_sip(v);
+			if ((p->event_flags & PVM_EVENT_FLAGS_IF) && (v->v_sip & v->v_sie)) {
+				unsigned long pend = v->v_sip & v->v_sie;
+				int bit = (pend & (1UL << 9)) ? 9 : ((pend & (1UL << 1)) ? 1 : 5);
+
+				tf->sepc += 4;
+				if (!pvm_pvcs_deliver_event(v, (1UL << 63) | bit, 0)) {
+					tf->a0 = 0;
+					tf->a1 = 0;
+					return v->exit_to_host ? 2 : 1;
+				}
+				tf->sepc -= 4;
+			}
+		}
+		break;
+	case PVM_HC_ERETU:
+		if (!p) {
+			ret = -EINVAL;
+			break;
+		}
+		tf->sepc = p->sepc;
+		tf->sp = p->sp; tf->tp = p->tp;
+		tf->ra = p->ra; tf->gp = p->gp;
+		tf->t0 = p->t0; tf->t1 = p->t1; tf->t2 = p->t2;
+		tf->t3 = p->t3; tf->t4 = p->t4; tf->t5 = p->t5; tf->t6 = p->t6;
+		tf->a0 = p->a0; tf->a1 = p->a1; tf->a2 = p->a2; tf->a3 = p->a3;
+		tf->a4 = p->a4; tf->a5 = p->a5; tf->a6 = p->a6; tf->a7 = p->a7;
+		tf->s0 = p->s0; tf->s1 = p->s1; tf->s2 = p->s2; tf->s3 = p->s3;
+		tf->s4 = p->s4; tf->s5 = p->s5; tf->s6 = p->s6; tf->s7 = p->s7;
+		tf->s8 = p->s8; tf->s9 = p->s9; tf->s10 = p->s10; tf->s11 = p->s11;
+		/* sret to U-mode: SPP=0, SIE=SPIE, SPIE=1. */
+		v->v_sstatus = (v->v_sstatus & ~(SR_FS | SR_UXL | SR_SPP | SR_SIE | SR_SPIE)) |
+			       (p->sstatus & (SR_FS | SR_UXL)) | SR_SIE | SR_SPIE;
+		v->v_sscratch = p->kernel_tp;
+		v->mode = PVM_MODE_USER;
+		set_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
+		pvm_pvcs_mark_dirty(v);
+		pvm_vcpu_refresh_sip(v);
+		if (v->v_sip & v->v_sie) {
+			unsigned long pend = v->v_sip & v->v_sie;
+			int bit = (pend & (1UL << 9)) ? 9 : ((pend & (1UL << 1)) ? 1 : 5);
+
+			pvm_pvcs_deliver_event(v, (1UL << 63) | bit, 0);
+		}
+		if (v->user_dirty || v->exit_to_host) {
+			v->exit_to_host = true;
+			v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+			return 2;
+		}
+		return 1;
+	case PVM_HC_SRET: {
+		unsigned long frame_va = tf->a0, status;
+		struct pt_regs regs;
+		int rc;
+
+		if (!p) {
+			ret = -EINVAL;
+			break;
+		}
+		rc = pvm_pvcs_copy_frame(v, frame_va, &regs, sizeof(regs), false);
+		if (rc) {
+			if (rc == -EAGAIN)
+				return 2;
+			ret = -EFAULT;
+			break;
+		}
+		pvm_pt_regs_to_tf(&regs, tf);
+		/*
+		 * frame_va was aligned down to 16 bytes for the kernel C ABI;
+		 * recover the exact interrupted sp from pt_regs. Kernel threads
+		 * enter ret_from_exception via ret_from_fork with regs.sp == 0.
+		 */
+		tf->sp = regs.sp ? regs.sp : (frame_va + PVM_PT_FRAME_SIZE);
+		status = regs.status;
+		if (status & SR_SPP) {
+			v->v_sstatus = (status & ~(SR_SIE | SR_SPIE)) |
+				       ((status & SR_SPIE) ? SR_SIE : 0) | SR_SPIE;
+			v->v_sscratch = 0;
+		} else {
+			v->v_sstatus = (status & ~(SR_SPP | SR_SIE | SR_SPIE)) | SR_SPIE;
+		}
+		status = v->v_sstatus;
+		if (status & SR_SIE)
+			set_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
+		else
+			clear_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
+		pvm_pvcs_mark_dirty(v);
+		v->mode = PVM_MODE_SUPERVISOR;
+		pvm_vcpu_refresh_sip(v);
+		if ((status & SR_SPIE) && (v->v_sip & v->v_sie)) {
+			unsigned long pend = v->v_sip & v->v_sie;
+			int bit = (pend & (1UL << 9)) ? 9 : ((pend & (1UL << 1)) ? 1 : 5);
+
+			pvm_pvcs_deliver_event(v, (1UL << 63) | bit, 0);
+		}
+		return 1;
+	}
+	default:
+		ret = -ENOSYS;
+		break;
+	}
+
+	tf->a0 = (unsigned long)ret;
+	tf->a1 = 0;
+	tf->sepc += 4;
+	return v->exit_to_host ? 2 : 1;
+}
+
+void pvm_pvcs_set_if(struct vcpu_pvm *v, bool enable)
+{
+	struct pvm_riscv_vcpu_struct *p = pvm_pvcs_ptr(v);
+	bool was;
+
+	if (!p)
+		return;
+	was = !!(READ_ONCE(p->event_flags) & PVM_EVENT_FLAGS_IF);
+	if (enable)
+		set_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
+	else
+		clear_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
+	if (was != enable)
+		pvm_pvcs_mark_dirty(v);
+}
+
+void pvm_pvcs_mark_dirty(struct vcpu_pvm *v)
+{
+	if (v->pvcs_page)
+		set_page_dirty(v->pvcs_page);
+	if (!v->pvcs_registered)
+		return;
+	/*
+	 * Async callers (hrtimer, remote SBI IPI, KVM_INTERRUPT ioctl) defer
+	 * the dirty-bitmap update to pvm_vcpu_run(), which holds vcpu_load
+	 * and kvm->srcu for this vCPU.
+	 */
+	if (kvm_get_running_vcpu() != &v->vcpu || irqs_disabled()) {
+		WRITE_ONCE(v->pvcs_dirty, 1);
+		return;
+	}
+	mark_page_dirty(v->vcpu.kvm, v->pvcs_gpa >> PAGE_SHIFT);
+}
diff --git a/arch/riscv/kvm/pvm/pvm.c b/arch/riscv/kvm/pvm/pvm.c
index ec10128e26..c70b07be77 100644
--- a/arch/riscv/kvm/pvm/pvm.c
+++ b/arch/riscv/kvm/pvm/pvm.c
@@ -40,6 +40,8 @@ void pvm_vcpu_refresh_sip(struct vcpu_pvm *v)
 	raw_spin_lock_irqsave(&v->sip_lock, flags);
 	__pvm_vcpu_refresh_sip(v);
 	raw_spin_unlock_irqrestore(&v->sip_lock, flags);
+	if (v->pvcs_enabled)
+		pvm_pvcs_update_ip(v, (v->v_sip & v->v_sie) != 0);
 }
 
 static void pvm_vcpu_set_timer_pending(struct vcpu_pvm *v, bool pending)
@@ -50,6 +52,7 @@ static void pvm_vcpu_set_timer_pending(struct vcpu_pvm *v, bool pending)
 	v->timer_pending = pending;
 	__pvm_vcpu_refresh_sip(v);
 	raw_spin_unlock_irqrestore(&v->sip_lock, flags);
+	pvm_pvcs_update_ip(v, (READ_ONCE(v->v_sip) & READ_ONCE(v->v_sie)) != 0);
 }
 
 static void pvm_vcpu_set_sw_ssip(struct vcpu_pvm *v, unsigned long val)
@@ -60,6 +63,7 @@ static void pvm_vcpu_set_sw_ssip(struct vcpu_pvm *v, unsigned long val)
 	v->sw_ssip = val & 0x2UL;
 	__pvm_vcpu_refresh_sip(v);
 	raw_spin_unlock_irqrestore(&v->sip_lock, flags);
+	pvm_pvcs_update_ip(v, (READ_ONCE(v->v_sip) & READ_ONCE(v->v_sie)) != 0);
 }
 
 static inline unsigned long tf_get(struct pvm_trap_frame *tf, int idx)
@@ -184,6 +188,7 @@ static void pvm_deliver_trap(struct vcpu_pvm *v, unsigned long cause, unsigned l
 	v->v_stval = tval;
 	v->v_sstatus = (v->v_sstatus & ~(SR_SPP | SR_SIE | SR_SPIE | SR_FS)) |
 		       spp | (sie ? SR_SPIE : 0) | fs;
+	pvm_pvcs_set_if(v, false);
 
 	if (v->mode == PVM_MODE_USER) {
 		v->mode = PVM_MODE_SUPERVISOR;
@@ -200,6 +205,10 @@ static int pvm_maybe_inject_irq(struct vcpu_pvm *v)
 	unsigned long pending = v->v_sip & v->v_sie;
 	int bit = -1;
 
+	if (v->pvcs_enabled) {
+		pvm_pvcs_sync_if(v);
+		pvm_pvcs_update_ip(v, pending != 0);
+	}
 	if (!pending)
 		return 0;
 	if (v->mode == PVM_MODE_SUPERVISOR && !(v->v_sstatus & SR_SIE))
@@ -215,6 +224,14 @@ static int pvm_maybe_inject_irq(struct vcpu_pvm *v)
 		return 0;
 
 	pvm_vcpu_refresh_sip(v);
+	if (v->pvcs_enabled) {
+		int rc = pvm_pvcs_deliver_event(v, (1UL << 63) | (unsigned long)bit, 0);
+
+		if (rc == -EAGAIN)
+			return -EAGAIN;
+		if (!rc)
+			return 1;
+	}
 	pvm_deliver_trap(v, (1UL << 63) | (unsigned long)bit, 0);
 	return 1;
 }
@@ -227,6 +244,8 @@ static unsigned long pvm_vcsr_read(struct vcpu_pvm *v, int csr, int *ok)
 	*ok = 1;
 	switch (csr) {
 	case 0x100:
+		if (v->pvcs_enabled)
+			pvm_pvcs_sync_if(v);
 		val = (v->v_sstatus & ~SR_SD) |
 		      (((v->v_sstatus & SR_FS) == SR_FS) ? SR_SD : 0);
 		break;
@@ -310,9 +329,13 @@ static void pvm_vcsr_write(struct vcpu_pvm *v, int csr, unsigned long val, int *
 			v->hctx.loaded_satp = 0;
 		}
 		v->v_sstatus = (v->v_sstatus & SR_UXL) | val;
+		if (v->pvcs_enabled)
+			pvm_pvcs_set_if(v, val & SR_SIE);
 		break;
 	case 0x104:
 		v->v_sie = val & 0x222;
+		if (v->pvcs_enabled)
+			pvm_pvcs_update_ip(v, (v->v_sip & v->v_sie) != 0);
 		break;
 	case 0x105:
 		v->v_stvec = val & ~2UL;
@@ -408,6 +431,7 @@ static bool pvm_emulate_priv_insn(struct vcpu_pvm *v, u32 insn)
 			unsigned long new_sie = (old & SR_SPIE) ? SR_SIE : 0;
 
 			v->v_sstatus = (old & ~(SR_SPP | SR_SIE | SR_SPIE)) | SR_SPIE | new_sie;
+			pvm_pvcs_set_if(v, new_sie);
 			tf->sepc = v->v_sepc;
 			if (to_user) {
 				v->mode = PVM_MODE_USER;
@@ -675,6 +699,7 @@ static void pvm_handle_sbi(struct vcpu_pvm *v)
 				unsigned long sl_flags;
 
 				raw_spin_lock_irqsave(&tv->sip_lock, sl_flags);
+				tv->pvcs_enabled = false;
 				tv->guest_idle = false;
 				tv->mmio_pending = false;
 				tv->need_gup = false;
@@ -699,6 +724,7 @@ static void pvm_handle_sbi(struct vcpu_pvm *v)
 				smp_store_release(&tv->mp_state, KVM_MP_STATE_RUNNABLE);
 				tv->hsm_starting = false;
 				raw_spin_unlock_irqrestore(&tv->sip_lock, sl_flags);
+					pvm_pvcs_update_ip(tv, false);
 			}
 			kvm_vcpu_kick(target);
 		} else if (fid == 1) { /* hart_stop */
@@ -1210,8 +1236,22 @@ unsigned long pvm_vcpu_trap_handler(struct vcpu_pvm *v, struct pvm_trap_frame *t
 
 	if (cause == 8) {
 		if (v->mode == PVM_MODE_SUPERVISOR) {
+			int hc = pvm_pvcs_hypercall(v);
+
+			if (hc == 2)
+				goto out_host;
+			if (hc == 1)
+				goto resume_guest;
 			pvm_handle_sbi(v);
 		} else {
+			if (v->pvcs_enabled) {
+				int rc = pvm_pvcs_deliver_event(v, 8, 0);
+
+				if (rc == -EAGAIN)
+					goto out_host;
+				if (!rc)
+					goto resume_guest;
+			}
 			pvm_deliver_trap(v, 8, 0);
 			goto resume_guest;
 		}
@@ -1222,24 +1262,51 @@ unsigned long pvm_vcpu_trap_handler(struct vcpu_pvm *v, struct pvm_trap_frame *t
 			unsigned long pa = pvm_guest_walk(v, tf->sepc, NULL, NULL);
 			unsigned long hva;
 
+			if (v->need_gup)
+				goto out_host;
 			if (pa != PVM_INVALID_GPA && !pvm_gpa_to_hva(v, pa, &hva, false) &&
 			    !((tf->sepc & (PAGE_SIZE - 1)) == PAGE_SIZE - 2))
 				insn = *(u32 *)hva;
 		}
 		if (!pvm_emulate_priv_insn(v, insn)) {
+			if (v->pvcs_enabled) {
+				int rc = pvm_pvcs_deliver_event(v, 2, insn);
+
+				if (rc == -EAGAIN)
+					goto out_host;
+				if (!rc)
+					goto resume_guest;
+			}
 			pvm_deliver_trap(v, 2, insn);
 			goto resume_guest;
 		}
 	} else if (cause == 12 || cause == 13 || cause == 15) {
 		if (!pvm_resolve_fault(v)) {
+			if (v->pvcs_enabled) {
+				int rc = pvm_pvcs_deliver_event(v, cause, tf->stval);
+
+				if (rc == -EAGAIN)
+					goto out_host;
+				if (!rc)
+					goto resume_guest;
+			}
 			pvm_deliver_trap(v, cause, tf->stval);
 			goto resume_guest;
 		}
 	} else {
+		if (v->pvcs_enabled) {
+			int rc = pvm_pvcs_deliver_event(v, cause, tf->stval);
+
+			if (rc == -EAGAIN)
+				goto out_host;
+			if (!rc)
+				goto resume_guest;
+		}
 		pvm_deliver_trap(v, cause, tf->stval);
 		goto resume_guest;
 	}
 
+out_host:
 	if (v->exit_to_host) {
 		local_irq_disable();
 		srcu_read_unlock(&v->vcpu.kvm->srcu, srcu_idx);
@@ -1247,6 +1314,8 @@ unsigned long pvm_vcpu_trap_handler(struct vcpu_pvm *v, struct pvm_trap_frame *t
 	}
 
 resume_guest:
+	if (v->pvcs_enabled)
+		pvm_pvcs_sync_if(v);
 	/*
 	 * Reflect emulated sstatus writes (FS, SUM, MXR) on U-mode re-entry.
 	 * Hardware SIE must stay 0 in the switcher and SPIE=1 on sret; guest
@@ -1371,6 +1440,8 @@ int pvm_vcpu_run(struct kvm_vcpu *vcpu)
 			break;
 		}
 		pvm_service_tlb_flush(v);
+		if (xchg(&v->pvcs_dirty, 0))
+			pvm_pvcs_mark_dirty(v);
 		if (READ_ONCE(v->mp_state) != KVM_MP_STATE_RUNNABLE) {
 			kvm_pvm_vcpu_block(vcpu);
 			if (need_resched())
@@ -1643,6 +1714,10 @@ out_signal:;
 			 * re-entering the guest.
 			 */
 			pvm_vcpu_refresh_sip(v);
+			if (v->pvcs_enabled) {
+				pvm_pvcs_sync_if(v);
+				pvm_pvcs_update_ip(v, (v->v_sip & v->v_sie) != 0);
+			}
 			if ((v->v_sip & v->v_sie) &&
 			    (v->mode == PVM_MODE_USER || (v->v_sstatus & SR_SIE))) {
 				v->guest_idle = false;
@@ -2114,10 +2189,17 @@ void pvm_vcpu_uninit_pvm(struct kvm_vcpu *vcpu)
 
 	hrtimer_cancel(&v->timer);
 	{
+		struct page *old_page;
 		unsigned long sl_flags;
 
 		raw_spin_lock_irqsave(&v->sip_lock, sl_flags);
+		old_page = v->pvcs_page;
+		v->pvcs_page = NULL;
+		v->pvcs_enabled = false;
+		v->pvcs_registered = false;
 		raw_spin_unlock_irqrestore(&v->sip_lock, sl_flags);
+		if (old_page)
+			put_page(old_page);
 	}
 	kvm_pvm_aia_vcpu_deinit(vcpu);
 	pvm_mmu_destroy_vcpu(v);
diff --git a/arch/riscv/kvm/pvm/pvm.h b/arch/riscv/kvm/pvm/pvm.h
index 634e98d590..a64648e3da 100644
--- a/arch/riscv/kvm/pvm/pvm.h
+++ b/arch/riscv/kvm/pvm/pvm.h
@@ -156,6 +156,15 @@ struct vcpu_pvm {
 	int pm_level;
 	DECLARE_BITMAP(isa_ext, KVM_RISCV_ISA_EXT_MAX);
 
+	/* PVCS fast event path */
+	unsigned long pvcs_va;
+	unsigned long pvcs_gpa;
+	struct page *pvcs_page;
+	unsigned long event_entry;
+	unsigned long syscall_entry;
+	bool pvcs_enabled;
+	bool pvcs_registered;
+	int pvcs_dirty;
 	unsigned long fault_va;
 	unsigned long fault_pte;
 	unsigned long *fault_pte_hva;
@@ -300,6 +309,13 @@ int kvm_pvm_io_bus_read(struct kvm_vcpu *vcpu, gpa_t addr, int len, void *val);
 void pvm_tf_to_regs(struct vcpu_pvm *v);
 int kvm_pvm_io_bus_write(struct kvm_vcpu *vcpu, gpa_t addr, int len, const void *val);
 
+/* PVCS fast event path */
+void pvm_pvcs_sync_if(struct vcpu_pvm *v);
+void pvm_pvcs_set_if(struct vcpu_pvm *v, bool enable);
+void pvm_pvcs_mark_dirty(struct vcpu_pvm *v);
+void pvm_pvcs_update_ip(struct vcpu_pvm *v, bool pending_enabled);
+int pvm_pvcs_deliver_event(struct vcpu_pvm *v, unsigned long cause, unsigned long tval);
+int pvm_pvcs_hypercall(struct vcpu_pvm *v);
 int pvm_try_map_huge_roots(struct vcpu_pvm *v, unsigned long va, unsigned long gpa,
 			   unsigned long pte_flags, bool is_user_page,
 			   unsigned long mmu_seq);
-- 
2.43.0

