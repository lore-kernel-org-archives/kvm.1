Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838658;
	b=CeWzuw/agq3gfHoSyaOWcyLRlNy8Z4fmIghpfYqGeKc1Bs3O3oSI2k7JtIL08rhbPnEI
	 eROBH+K39nx8KoTQh7L/iU1UvhtelE8LlyPb7paDwndIuLaEXKfK3ToMujR4t+FD5UefQ
	 TPorlXU/fs7NpLol2dBfjz2okhq3pK2tblNVJAS3DzJROzRHPeu/J6kkgb043VpnYNto7
	 I+Gmxx0cgH4J6r7JlNJYGN8oe3q5/KcDQpVBG8xtyNola4tym0mUh4cquJiGCRC2jCZIb
	 iUOfwsepdxrXY/Q4r9xholf4HZ2SozSYLngf/9plROYSW7GnDNHY89EVSS2Rze2KfYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838658;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mv9G0gykb9/2fL8TpCYatat69K48sdKBOOJHw7d4J1k=;
	b=p3oOUM68IqtOyMfWEempH8tV/FpaTB3v5MynwmeHofrJi6SDP/5zgLAd4OsbYzuB1Sri
	 dZy1Q3S1c3nSkPNU7X2cbxAp2d3ZhJR1r4XBuuhyhR7QvHFb8smCZX/vGdi22R21C4uNZ
	 yT3XvqQKnS4YlTw3uM5vKSrfmY1EH+tgEP6BRSQGbu31JcTZlFoeGtyH61Q3/Fa/wz/+d
	 k+7IbPBD7Mtj8izor82zW4cZkT2dg0h+FVRAjFknBO27oipzuAt7d2WUIICFfh+d0XPAr
	 3Rd2AhAAcBCoSPlUbnrWb8paXnxZQiAD92Rm6BVHBU5DYTzjT/YACc4/a/IzsjrIdwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lingcage.com;
	spf=pass smtp.mailfrom=lingcage.com;
	arc=none smtp.remote-ip=115.124.28.147
Received: from out28-147.mail.aliyun.com (out28-147.mail.aliyun.com [115.124.28.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90848606A686
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90848606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lingcage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lingcage.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06893431|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0179348-0.00206963-0.979996;FP=10905204238433801451|4|2|7|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=ruoqing.he@lingcage.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kSknxQU_1797838654;
Received: from ubuntu..(mailfrom:ruoqing.he@lingcage.com fp:SMTPD_---.kSknxQU_1797838654 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 15:37:34 +0800
From: Ruoqing He <ruoqing.he@lingcage.com>
To: kvm-riscv@lists.infradead.org
Cc: kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	anup@brainfault.org,
	atish.patra@linux.dev,
	palmer@dabbelt.com,
	andrew.jones@linux.dev,
	Ruoqing He <ruoqing.he@lingcage.com>
Subject: [RFC PATCH 09/10] RISC-V: Add PVM guest PVCS support
Date: Mon, 21 Dec 2026 07:36:44 +0000
Message-ID: <20261221073645.3768556-10-ruoqing.he@lingcage.com>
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

Register a per-CPU PVCS page at boot and secondary CPU bringup, and hook
ret_from_exception to return through PVCS. Interrupt flags are handled
in shared PVCS memory without hypercalls. Event entry, return,
page-granular TLB invalidation, full TLB flushes, and satp switches use
PVCS entries and hypercalls inside KVM_RUN without exiting to the VMM.

Signed-off-by: Ruoqing He <ruoqing.he@lingcage.com>
---
 MAINTAINERS                       |   2 +
 arch/riscv/include/asm/irqflags.h |  43 ++++++-
 arch/riscv/include/asm/pvm_pvcs.h | 102 +++++++++++++++++
 arch/riscv/include/asm/tlbflush.h |  15 +++
 arch/riscv/kernel/Makefile        |   2 +
 arch/riscv/kernel/asm-offsets.c   |  16 +++
 arch/riscv/kernel/entry.S         |  10 ++
 arch/riscv/kernel/entry_pvm.S     | 180 +++++++++++++++++++++++++++++
 arch/riscv/kernel/pvm_guest.c     | 182 ++++++++++++++++++++++++++++++
 arch/riscv/kernel/setup.c         |   3 +-
 arch/riscv/kernel/smpboot.c       |   2 +
 arch/riscv/mm/context.c           |  14 ++-
 12 files changed, 565 insertions(+), 6 deletions(-)
 create mode 100644 arch/riscv/include/asm/pvm_pvcs.h
 create mode 100644 arch/riscv/kernel/entry_pvm.S
 create mode 100644 arch/riscv/kernel/pvm_guest.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 06176e966d..57a09d9d79 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14733,8 +14733,10 @@ S:	Maintained
 T:	git https://github.com/kvm-riscv/linux.git riscv_kvm_next
 F:	Documentation/virt/kvm/riscv/
 F:	arch/riscv/include/asm/kvm*
+F:	arch/riscv/include/asm/pvm_pvcs.h
 F:	arch/riscv/include/uapi/asm/kvm*
 F:	arch/riscv/include/uapi/asm/pvm*.h
+F:	arch/riscv/kernel/*pvm*
 F:	arch/riscv/kvm/
 F:	tools/testing/selftests/kvm/*/riscv/
 F:	tools/testing/selftests/kvm/riscv/
diff --git a/arch/riscv/include/asm/irqflags.h b/arch/riscv/include/asm/irqflags.h
index 6fd8cbfcfc..7b0f6203b2 100644
--- a/arch/riscv/include/asm/irqflags.h
+++ b/arch/riscv/include/asm/irqflags.h
@@ -3,33 +3,57 @@
  * Copyright (C) 2012 Regents of the University of California
  */
 
-
 #ifndef _ASM_RISCV_IRQFLAGS_H
 #define _ASM_RISCV_IRQFLAGS_H
 
 #include <asm/csr.h>
+#include <asm/pvm_pvcs.h>
 
 /* read interrupt enabled status */
 static inline unsigned long arch_local_save_flags(void)
 {
+#ifdef CONFIG_PVM_GUEST
+	if (READ_ONCE(pvm_pvcs_available)) {
+		unsigned long fl;
+
+		if (pvm_pvcs_save_flags(&fl))
+			return fl;
+	}
+#endif
 	return csr_read(CSR_STATUS);
 }
 
 /* unconditionally enable interrupts */
 static inline void arch_local_irq_enable(void)
 {
+#ifdef CONFIG_PVM_GUEST
+	if (READ_ONCE(pvm_pvcs_available) && pvm_pvcs_irq_enable())
+		return;
+#endif
 	csr_set(CSR_STATUS, SR_IE);
 }
 
 /* unconditionally disable interrupts */
 static inline void arch_local_irq_disable(void)
 {
+#ifdef CONFIG_PVM_GUEST
+	if (READ_ONCE(pvm_pvcs_available) && pvm_pvcs_irq_disable())
+		return;
+#endif
 	csr_clear(CSR_STATUS, SR_IE);
 }
 
 /* get status and disable interrupts */
 static inline unsigned long arch_local_irq_save(void)
 {
+#ifdef CONFIG_PVM_GUEST
+	if (READ_ONCE(pvm_pvcs_available)) {
+		unsigned long flags;
+
+		if (pvm_pvcs_irq_save(&flags))
+			return flags;
+	}
+#endif
 	return csr_read_clear(CSR_STATUS, SR_IE);
 }
 
@@ -42,12 +66,29 @@ static inline int arch_irqs_disabled_flags(unsigned long flags)
 /* test hardware interrupt enable bit */
 static inline int arch_irqs_disabled(void)
 {
+#ifdef CONFIG_PVM_GUEST
+	if (READ_ONCE(pvm_pvcs_available)) {
+		int ret = pvm_pvcs_irqs_disabled();
+
+		if (ret >= 0)
+			return ret;
+	}
+#endif
 	return arch_irqs_disabled_flags(arch_local_save_flags());
 }
 
 /* set interrupt enabled status */
 static inline void arch_local_irq_restore(unsigned long flags)
 {
+#ifdef CONFIG_PVM_GUEST
+	if (READ_ONCE(pvm_pvcs_available)) {
+		if (flags & SR_IE)
+			arch_local_irq_enable();
+		else
+			arch_local_irq_disable();
+		return;
+	}
+#endif
 	csr_set(CSR_STATUS, flags & SR_IE);
 }
 
diff --git a/arch/riscv/include/asm/pvm_pvcs.h b/arch/riscv/include/asm/pvm_pvcs.h
new file mode 100644
index 0000000000..f0e6ecebd4
--- /dev/null
+++ b/arch/riscv/include/asm/pvm_pvcs.h
@@ -0,0 +1,102 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_RISCV_PVM_PVCS_H
+#define _ASM_RISCV_PVM_PVCS_H
+
+#ifdef CONFIG_PVM_GUEST
+#include <linux/types.h>
+#include <linux/compiler.h>
+#include <asm/csr.h>
+#include <uapi/asm/pvm_para.h>
+
+static inline unsigned long pvm_hypercall0(unsigned long nr)
+{
+	register unsigned long a7 __asm__("a7") = nr;
+	register unsigned long a0 __asm__("a0");
+	register unsigned long a1 __asm__("a1");
+	__asm__ volatile("ecall" : "=r"(a0), "=r"(a1) : "r"(a7) : "memory");
+	return a0;
+}
+
+static inline unsigned long pvm_hypercall1(unsigned long nr, unsigned long arg0)
+{
+	register unsigned long a7 __asm__("a7") = nr;
+	register unsigned long a0 __asm__("a0") = arg0;
+	register unsigned long a1 __asm__("a1");
+	__asm__ volatile("ecall" : "+r"(a0), "=r"(a1) : "r"(a7) : "memory");
+	return a0;
+}
+
+static inline unsigned long pvm_hypercall2(unsigned long nr, unsigned long arg0,
+					   unsigned long arg1)
+{
+	register unsigned long a7 __asm__("a7") = nr;
+	register unsigned long a0 __asm__("a0") = arg0;
+	register unsigned long a1 __asm__("a1") = arg1;
+	__asm__ volatile("ecall" : "+r"(a0), "+r"(a1) : "r"(a7) : "memory");
+	return a0;
+}
+
+/*
+ * Probe for a PVM host with ecall(PVM_HC_FEATURES). U-mode cannot read
+ * sstatus.SPP to detect its privilege level. PVM_HC_FEATURES lies outside
+ * the allocated SBI EID ranges, so M-mode firmware returns
+ * SBI_ERR_NOT_SUPPORTED, as does a native S-mode kernel.
+ */
+static inline bool pvm_detect(void)
+{
+	return pvm_hypercall0(PVM_HC_FEATURES) == PVM_RISCV_MAGIC;
+}
+
+extern bool pvm_pvcs_available;
+bool pvm_pvcs_cpu_active(void);
+struct pvm_riscv_vcpu_struct *pvm_pvcs(void);
+int pvm_pvcs_irq_enable(void);
+bool pvm_pvcs_irq_disable(void);
+int pvm_pvcs_save_flags(unsigned long *flags);
+bool pvm_pvcs_irq_save(unsigned long *flags);
+int pvm_pvcs_irqs_disabled(void);
+extern char pvm_event_entry[];
+extern char pvm_syscall_entry[];
+void pvm_guest_init(void);
+void pvm_cpu_init(unsigned int cpu);
+
+static inline void pvm_pvcs_fence(void)
+{
+	__asm__ __volatile__ ("fence rw, rw" : : : "memory");
+}
+
+static inline void pvm_write_satp(unsigned long satp)
+{
+	if (READ_ONCE(pvm_pvcs_available) && pvm_pvcs_cpu_active())
+		pvm_hypercall2(PVM_HC_LOAD_PGTBL, PVM_LOAD_PGTBL_FLAGS_TLB, satp);
+	else
+		csr_write(CSR_SATP, satp);
+}
+
+static inline void pvm_local_flush_tlb_all(void)
+{
+	if (READ_ONCE(pvm_pvcs_available) && pvm_pvcs_cpu_active())
+		pvm_hypercall0(PVM_HC_TLB_FLUSH);
+	else
+		__asm__ __volatile__ ("sfence.vma" : : : "memory");
+}
+
+static inline void pvm_local_flush_tlb_page(unsigned long addr)
+{
+	if (READ_ONCE(pvm_pvcs_available) && pvm_pvcs_cpu_active())
+		pvm_hypercall1(PVM_HC_TLB_INVLPG, addr);
+	else
+		__asm__ __volatile__ ("sfence.vma %0" : : "r" (addr) : "memory");
+}
+#else
+#include <asm/csr.h>
+static inline bool pvm_detect(void) { return false; }
+static inline void pvm_guest_init(void) {}
+static inline void pvm_cpu_init(unsigned int cpu) {}
+static inline void pvm_write_satp(unsigned long satp)
+{
+	csr_write(CSR_SATP, satp);
+}
+#endif
+
+#endif /* _ASM_RISCV_PVM_PVCS_H */
diff --git a/arch/riscv/include/asm/tlbflush.h b/arch/riscv/include/asm/tlbflush.h
index 9636d07fe9..8e9d5d980f 100644
--- a/arch/riscv/include/asm/tlbflush.h
+++ b/arch/riscv/include/asm/tlbflush.h
@@ -10,6 +10,9 @@
 #include <linux/mm_types.h>
 #include <asm/smp.h>
 #include <asm/errata_list.h>
+#ifdef CONFIG_PVM_GUEST
+#include <asm/pvm_pvcs.h>
+#endif
 
 #define FLUSH_TLB_MAX_SIZE      ((unsigned long)-1)
 #define FLUSH_TLB_NO_ASID       ((unsigned long)-1)
@@ -40,6 +43,12 @@ static inline void local_sinval_vma(unsigned long vma, unsigned long asid)
 
 static inline void local_flush_tlb_all(void)
 {
+#ifdef CONFIG_PVM_GUEST
+	if (READ_ONCE(pvm_pvcs_available) && pvm_pvcs_cpu_active()) {
+		pvm_local_flush_tlb_all();
+		return;
+	}
+#endif
 	__asm__ __volatile__ ("sfence.vma" : : : "memory");
 }
 
@@ -54,6 +63,12 @@ static inline void local_flush_tlb_all_asid(unsigned long asid)
 /* Flush one page from local TLB */
 static inline void local_flush_tlb_page(unsigned long addr)
 {
+#ifdef CONFIG_PVM_GUEST
+	if (READ_ONCE(pvm_pvcs_available) && pvm_pvcs_cpu_active()) {
+		pvm_local_flush_tlb_page(addr);
+		return;
+	}
+#endif
 	ALT_SFENCE_VMA_ADDR(addr);
 }
 
diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
index f54c336bf5..e1cdb60500 100644
--- a/arch/riscv/kernel/Makefile
+++ b/arch/riscv/kernel/Makefile
@@ -131,3 +131,5 @@ obj-$(CONFIG_GENERIC_CPU_VULNERABILITIES) += bugs.o
 obj-$(CONFIG_RISCV_USER_CFI) += usercfi.o
 
 obj-$(CONFIG_RISCV_ISA_SSQOSID) += qos.o
+
+obj-$(CONFIG_PVM_GUEST)	+= pvm_guest.o entry_pvm.o
diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offsets.c
index a75f0cfea1..f9889d18fa 100644
--- a/arch/riscv/kernel/asm-offsets.c
+++ b/arch/riscv/kernel/asm-offsets.c
@@ -6,6 +6,7 @@
 #define COMPILE_OFFSETS
 
 #include <linux/kbuild.h>
+#include <uapi/asm/pvm_para.h>
 #include <linux/mm.h>
 #include <linux/sched.h>
 #include <linux/ftrace.h>
@@ -539,4 +540,19 @@ void asm_offsets(void)
 	DEFINE(SBI_FWFT_SHADOW_STACK, SBI_FWFT_SHADOW_STACK);
 	DEFINE(SBI_FWFT_SET_FLAG_LOCK, SBI_FWFT_SET_FLAG_LOCK);
 #endif
+
+#ifdef CONFIG_PVM_GUEST
+	OFFSET(PVCS_EVENT_FLAGS, pvm_riscv_vcpu_struct, event_flags);
+	OFFSET(PVCS_SEPC, pvm_riscv_vcpu_struct, sepc);
+	OFFSET(PVCS_SSTATUS, pvm_riscv_vcpu_struct, sstatus);
+	OFFSET(PVCS_SP, pvm_riscv_vcpu_struct, sp);
+	OFFSET(PVCS_TP, pvm_riscv_vcpu_struct, tp);
+	OFFSET(PVCS_RA, pvm_riscv_vcpu_struct, ra);
+	OFFSET(PVCS_GP, pvm_riscv_vcpu_struct, gp);
+	OFFSET(PVCS_T0, pvm_riscv_vcpu_struct, t0);
+	OFFSET(PVCS_A0, pvm_riscv_vcpu_struct, a0);
+	OFFSET(PVCS_S0, pvm_riscv_vcpu_struct, s0);
+	OFFSET(PVCS_KERNEL_SP, pvm_riscv_vcpu_struct, kernel_sp);
+	OFFSET(PVCS_KERNEL_TP, pvm_riscv_vcpu_struct, kernel_tp);
+#endif
 }
diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
index 628b85e391..086a41c93a 100644
--- a/arch/riscv/kernel/entry.S
+++ b/arch/riscv/kernel/entry.S
@@ -210,6 +210,7 @@ SYM_CODE_START(handle_exception)
 	/* Load the kernel shadow call stack pointer if coming from userspace */
 	scs_load_current_if_from_user s1, s5
 
+SYM_CODE_START(pvm_handle_exception_common)
 #ifdef CONFIG_RISCV_ISA_V_PREEMPTIVE
 	move a0, sp
 	call riscv_v_context_nesting_start
@@ -250,6 +251,15 @@ ASM_NOKPROBE(handle_exception)
  *  - ret_from_fork
  */
 SYM_CODE_START_NOALIGN(ret_from_exception)
+#ifdef CONFIG_PVM_GUEST
+	lw t0, TASK_TI_CPU_NUM(tp)
+	la t1, pvm_pvcs_actives
+	add t1, t1, t0
+	lbu t0, 0(t1)
+	beqz t0, 991f
+	tail pvm_ret_from_exception
+991:
+#endif
 	REG_L s0, PT_STATUS(sp)
 #ifdef CONFIG_RISCV_M_MODE
 	/* the MPP value is too large to be used as an immediate arg for addi */
diff --git a/arch/riscv/kernel/entry_pvm.S b/arch/riscv/kernel/entry_pvm.S
new file mode 100644
index 0000000000..76e0b3538a
--- /dev/null
+++ b/arch/riscv/kernel/entry_pvm.S
@@ -0,0 +1,180 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * RISC-V PVM PVCS event entries and return path.
+ *
+ * The hypervisor has already built a standard struct pt_regs on the guest
+ * kernel stack (pvcs->kernel_sp for user-origin events, interrupted sp for
+ * supervisor-origin events) and masked PVCS IF.
+ */
+#include <linux/linkage.h>
+#include <asm/asm.h>
+#include <asm/csr.h>
+#include <asm/asm-offsets.h>
+#include <asm/scs.h>
+#include <uapi/asm/pvm_para.h>
+
+/* PVCS_* offsets are generated from asm-offsets.c */
+
+	.section .irqentry.text, "ax"
+	.option push
+	.option norelax
+	.option norvc
+	.align 6
+SYM_CODE_START(pvm_syscall_entry)
+	j .Lpvm_from_user
+	.align 6
+SYM_CODE_START(pvm_event_entry)
+.Lpvm_from_user:
+	nop
+	load_global_pointer
+	scs_load_current
+	REG_L t0, PT_SP(sp)
+	REG_S t0, TASK_TI_USER_SP(tp)
+	REG_L s4, PT_CAUSE(sp)
+	tail pvm_handle_exception_common
+
+	. = pvm_event_entry + PVM_EVENT_ENTRY_SUP_OFFSET
+SYM_CODE_START(pvm_sup_event_entry)
+	load_global_pointer
+	REG_L s4, PT_CAUSE(sp)
+	/* Kernel page fault: flush shadow TLB in case a vmalloc mapping appeared */
+	li t0, 12
+	beq s4, t0, .Lpvm_sup_pf
+	li t0, 13
+	beq s4, t0, .Lpvm_sup_pf
+	li t0, 15
+	beq s4, t0, .Lpvm_sup_pf
+	tail pvm_handle_exception_common
+.Lpvm_sup_pf:
+	REG_L t0, PT_BADADDR(sp)
+	bltz t0, 1f
+	tail pvm_handle_exception_common
+1:
+	li a7, PVM_HC_TLB_FLUSH
+	ecall
+	REG_L s4, PT_CAUSE(sp)
+	tail pvm_handle_exception_common
+SYM_CODE_END(pvm_sup_event_entry)
+
+/*
+ * Called from ret_from_exception when pvm_pvcs_actives[cpu] is set.
+ * All GPRs are saved in pt_regs(sp).
+ */
+SYM_CODE_START_NOALIGN(pvm_ret_from_exception)
+	REG_L s0, PT_STATUS(sp)
+	andi s0, s0, SR_SPP
+	bnez s0, .Lpvm_ret_sup
+
+	/* Return to PVM user mode via PVCS + PVM_HC_ERETU. */
+#ifdef CONFIG_RISCV_ISA_V_PREEMPTIVE
+	move a0, sp
+	call riscv_v_context_nesting_end
+#endif
+#ifdef CONFIG_KSTACK_ERASE
+	call stackleak_erase_on_task_stack
+#endif
+	addi t0, sp, PT_SIZE_ON_STACK
+	REG_S t0, TASK_TI_KERNEL_SP(tp)
+	scs_save_current
+	addi t0, sp, PT_SIZE_ON_STACK
+
+	lw t2, TASK_TI_CPU_NUM(tp)
+	slli t2, t2, 3
+	la t1, pvm_pvcs_vas
+	add t1, t1, t2
+	ld t1, 0(t1)
+	sd tp, PVCS_KERNEL_TP(t1)
+	sd t0, PVCS_KERNEL_SP(t1)
+
+	REG_L a2, PT_EPC(sp)
+
+	sd a2, PVCS_SEPC(t1)
+	REG_L t0, PT_STATUS(sp)
+	sd t0, PVCS_SSTATUS(t1)
+	REG_L t0, PT_SP(sp)
+	sd t0, PVCS_SP(t1)
+	REG_L t0, PT_TP(sp)
+	sd t0, PVCS_TP(t1)
+	REG_L t0, PT_RA(sp)
+	sd t0, PVCS_RA(t1)
+	REG_L t0, PT_GP(sp)
+	sd t0, PVCS_GP(t1)
+	REG_L t0, PT_T0(sp)
+	sd t0, (PVCS_T0 + 0)(t1)
+	REG_L t0, PT_T1(sp)
+	sd t0, (PVCS_T0 + 8)(t1)
+	REG_L t0, PT_T2(sp)
+	sd t0, (PVCS_T0 + 16)(t1)
+	REG_L t0, PT_T3(sp)
+	sd t0, (PVCS_T0 + 24)(t1)
+	REG_L t0, PT_T4(sp)
+	sd t0, (PVCS_T0 + 32)(t1)
+	REG_L t0, PT_T5(sp)
+	sd t0, (PVCS_T0 + 40)(t1)
+	REG_L t0, PT_T6(sp)
+	sd t0, (PVCS_T0 + 48)(t1)
+	REG_L t0, PT_A0(sp)
+	sd t0, (PVCS_A0 + 0)(t1)
+	REG_L t0, PT_A1(sp)
+	sd t0, (PVCS_A0 + 8)(t1)
+	REG_L t0, PT_A2(sp)
+	sd t0, (PVCS_A0 + 16)(t1)
+	REG_L t0, PT_A3(sp)
+	sd t0, (PVCS_A0 + 24)(t1)
+	REG_L t0, PT_A4(sp)
+	sd t0, (PVCS_A0 + 32)(t1)
+	REG_L t0, PT_A5(sp)
+	sd t0, (PVCS_A0 + 40)(t1)
+	REG_L t0, PT_A6(sp)
+	sd t0, (PVCS_A0 + 48)(t1)
+	REG_L t0, PT_A7(sp)
+	sd t0, (PVCS_A0 + 56)(t1)
+	REG_L t0, PT_S0(sp)
+	sd t0, (PVCS_S0 + 0)(t1)
+	REG_L t0, PT_S1(sp)
+	sd t0, (PVCS_S0 + 8)(t1)
+	REG_L t0, PT_S2(sp)
+	sd t0, (PVCS_S0 + 16)(t1)
+	REG_L t0, PT_S3(sp)
+	sd t0, (PVCS_S0 + 24)(t1)
+	REG_L t0, PT_S4(sp)
+	sd t0, (PVCS_S0 + 32)(t1)
+	REG_L t0, PT_S5(sp)
+	sd t0, (PVCS_S0 + 40)(t1)
+	REG_L t0, PT_S6(sp)
+	sd t0, (PVCS_S0 + 48)(t1)
+	REG_L t0, PT_S7(sp)
+	sd t0, (PVCS_S0 + 56)(t1)
+	REG_L t0, PT_S8(sp)
+	sd t0, (PVCS_S0 + 64)(t1)
+	REG_L t0, PT_S9(sp)
+	sd t0, (PVCS_S0 + 72)(t1)
+	REG_L t0, PT_S10(sp)
+	sd t0, (PVCS_S0 + 80)(t1)
+	REG_L t0, PT_S11(sp)
+	sd t0, (PVCS_S0 + 88)(t1)
+
+	/*
+	 * Keep PVCS IF masked until PVM_HC_ERETU: the hypervisor switches to
+	 * user mode, sets IF and delivers any pending interrupt atomically as
+	 * a user-origin event. Enabling IF before ERETU would allow an IRQ to
+	 * preempt or migrate this task while its user registers reside in the
+	 * per-CPU PVCS page rather than in pt_regs on its own kernel stack.
+	 */
+	fence rw, rw
+	li a7, PVM_HC_ERETU
+	ecall
+1:	j 1b
+
+.Lpvm_ret_sup:
+#ifdef CONFIG_RISCV_ISA_V_PREEMPTIVE
+	move a0, sp
+	call riscv_v_context_nesting_end
+#endif
+	mv a0, sp
+	li a7, PVM_HC_SRET
+	ecall
+1:	j 1b
+SYM_CODE_END(pvm_ret_from_exception)
+
+	.option pop
diff --git a/arch/riscv/kernel/pvm_guest.c b/arch/riscv/kernel/pvm_guest.c
new file mode 100644
index 0000000000..59e36a4fe6
--- /dev/null
+++ b/arch/riscv/kernel/pvm_guest.c
@@ -0,0 +1,182 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * RISC-V PVM guest paravirtualization: per-CPU PVCS setup.
+ */
+#include <linux/init.h>
+#include <linux/memblock.h>
+#include <linux/printk.h>
+#include <linux/cpumask.h>
+#include <linux/percpu.h>
+#include <linux/preempt.h>
+#include <linux/pgtable.h>
+#include <asm/fixmap.h>
+#include <uapi/asm/pvm_para.h>
+#include <linux/export.h>
+#include <asm/pvm_pvcs.h>
+
+static bool pvm_disabled;
+static bool pvm_detected;
+
+static int __init pvm_nopvcs_setup(char *str)
+{
+	pvm_disabled = true;
+	return 1;
+}
+early_param("nopvcs", pvm_nopvcs_setup);
+
+bool pvm_pvcs_available __ro_after_init;
+u8 pvm_pvcs_actives[NR_CPUS];
+unsigned long pvm_pvcs_vas[NR_CPUS];
+
+bool pvm_pvcs_cpu_active(void)
+{
+	return READ_ONCE(pvm_pvcs_actives[raw_smp_processor_id()]) != 0;
+}
+
+/*
+ * Single lookup helper: returns NULL if PVCS is not active on this CPU.
+ * Uses raw_smp_processor_id() because irqflags helpers run in both
+ * preemptible (IF=1) and non-preemptible (IF=0) contexts.
+ */
+struct pvm_riscv_vcpu_struct *pvm_pvcs(void)
+{
+	unsigned int cpu = raw_smp_processor_id();
+
+	if (!READ_ONCE(pvm_pvcs_actives[cpu]))
+		return NULL;
+	return (struct pvm_riscv_vcpu_struct *)READ_ONCE(pvm_pvcs_vas[cpu]);
+}
+
+void pvm_cpu_init(unsigned int cpu)
+{
+	if (!pvm_detected)
+		return;
+
+	if (pvm_hypercall1(PVM_HC_SET_PVCS, pvm_pvcs_vas[cpu]))
+		return;
+	if (pvm_hypercall1(PVM_HC_SET_EVENT_ENTRY, (unsigned long)pvm_event_entry))
+		return;
+	if (pvm_hypercall1(PVM_HC_SET_SYSCALL_ENTRY, (unsigned long)pvm_syscall_entry))
+		return;
+
+	WRITE_ONCE(pvm_pvcs_actives[cpu], 1);
+	pr_info_once("pvm: PVCS fast event path enabled\n");
+}
+
+void __init pvm_guest_init(void)
+{
+	BUILD_BUG_ON(FIX_PVCS <= FIX_FDT);
+
+	int cpu;
+
+	if (pvm_disabled || !pvm_detect())
+		return;
+
+	for_each_possible_cpu(cpu) {
+		void *pvcs_page = memblock_alloc(PAGE_SIZE, PAGE_SIZE);
+
+		if (!pvcs_page)
+			return;
+		memset(pvcs_page, 0, PAGE_SIZE);
+		set_fixmap(FIX_PVCS + cpu, __pa(pvcs_page));
+		pvm_pvcs_vas[cpu] = (unsigned long)__fix_to_virt(FIX_PVCS + cpu);
+	}
+
+	pvm_detected = true;
+	pvm_pvcs_available = true;
+	pvm_cpu_init(0);
+}
+
+/*
+ * Preempt-safe per-CPU PVCS irqflag helpers: pin preemption across the
+ * per-CPU PVCS lookup, event_flags RMW, and IRQ_WIN check so a task
+ * migrating between CPUs (when IF=1) never updates the wrong CPU's PVCS.
+ */
+notrace int pvm_pvcs_save_flags(unsigned long *flags)
+{
+	struct pvm_riscv_vcpu_struct *p;
+
+	preempt_disable_notrace();
+	p = pvm_pvcs();
+	if (p)
+		*flags = (READ_ONCE(p->event_flags) & PVM_EVENT_FLAGS_IF) ? SR_IE : 0;
+	preempt_enable_no_resched();
+	return p != NULL;
+}
+
+notrace int pvm_pvcs_irq_enable(void)
+{
+	struct pvm_riscv_vcpu_struct *p;
+	bool pending;
+
+	preempt_disable_notrace();
+	p = pvm_pvcs();
+	if (!p) {
+		preempt_enable_no_resched();
+		return 0;
+	}
+	set_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
+	pvm_pvcs_fence();
+	pending = (READ_ONCE(p->event_flags) & PVM_EVENT_FLAGS_IP) != 0;
+	/*
+	 * Drop the preempt-disable reference before PVM_HC_IRQ_WIN: the host
+	 * may synchronously vector into the guest IRQ handler, which must run
+	 * with normal preemption state.
+	 */
+	preempt_enable();
+	if (pending)
+		pvm_hypercall0(PVM_HC_IRQ_WIN);
+	return 1;
+}
+
+notrace bool pvm_pvcs_irq_disable(void)
+{
+	struct pvm_riscv_vcpu_struct *p;
+
+	preempt_disable_notrace();
+	p = pvm_pvcs();
+	if (p) {
+		clear_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
+		pvm_pvcs_fence();
+	}
+	preempt_enable_no_resched();
+	return p != NULL;
+}
+
+notrace bool pvm_pvcs_irq_save(unsigned long *flags)
+{
+	struct pvm_riscv_vcpu_struct *p;
+
+	preempt_disable_notrace();
+	p = pvm_pvcs();
+	if (!p) {
+		preempt_enable_no_resched();
+		return false;
+	}
+	*flags = (READ_ONCE(p->event_flags) & PVM_EVENT_FLAGS_IF) ? SR_IE : 0;
+	clear_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
+	pvm_pvcs_fence();
+	preempt_enable_no_resched();
+	return true;
+}
+
+int pvm_pvcs_irqs_disabled(void)
+{
+	struct pvm_riscv_vcpu_struct *p;
+	int disabled = 0;
+
+	preempt_disable_notrace();
+	p = pvm_pvcs();
+	if (p)
+		disabled = !(READ_ONCE(p->event_flags) & PVM_EVENT_FLAGS_IF);
+	preempt_enable_no_resched();
+	return p ? disabled : -1;
+}
+
+EXPORT_SYMBOL_GPL(pvm_pvcs_available);
+EXPORT_SYMBOL_GPL(pvm_pvcs_cpu_active);
+EXPORT_SYMBOL_GPL(pvm_pvcs_irq_enable);
+EXPORT_SYMBOL_GPL(pvm_pvcs_irq_disable);
+EXPORT_SYMBOL_GPL(pvm_pvcs_irq_save);
+EXPORT_SYMBOL_GPL(pvm_pvcs_save_flags);
+EXPORT_SYMBOL_GPL(pvm_pvcs_irqs_disabled);
diff --git a/arch/riscv/kernel/setup.c b/arch/riscv/kernel/setup.c
index d79f99b860..8fb01daab6 100644
--- a/arch/riscv/kernel/setup.c
+++ b/arch/riscv/kernel/setup.c
@@ -29,6 +29,7 @@
 #include <asm/cacheflush.h>
 #include <asm/cpufeature.h>
 #include <asm/early_ioremap.h>
+#include <asm/pvm_pvcs.h>
 #include <asm/pgtable.h>
 #include <asm/setup.h>
 #include <asm/set_memory.h>
@@ -345,7 +346,7 @@ void __init setup_arch(char **cmdline_p)
 #ifdef CONFIG_SMP
 	setup_smp();
 #endif
-
+	pvm_guest_init();
 	if (!acpi_disabled) {
 		acpi_init_rintc_map();
 		acpi_map_cpus_to_nodes();
diff --git a/arch/riscv/kernel/smpboot.c b/arch/riscv/kernel/smpboot.c
index a9de2dae80..8c15f1dce0 100644
--- a/arch/riscv/kernel/smpboot.c
+++ b/arch/riscv/kernel/smpboot.c
@@ -34,6 +34,7 @@
 #include <asm/tlbflush.h>
 #include <asm/sections.h>
 #include <asm/smp.h>
+#include <asm/pvm_pvcs.h>
 #include <uapi/asm/hwcap.h>
 #include <asm/vector.h>
 
@@ -239,6 +240,7 @@ asmlinkage __visible void smp_callin(void)
 
 	store_cpu_topology(curr_cpuid);
 	notify_cpu_starting(curr_cpuid);
+	pvm_cpu_init(curr_cpuid);
 
 	riscv_ipi_enable();
 
diff --git a/arch/riscv/mm/context.c b/arch/riscv/mm/context.c
index 55c20ad1f7..9426d816a9 100644
--- a/arch/riscv/mm/context.c
+++ b/arch/riscv/mm/context.c
@@ -16,6 +16,7 @@
 #include <asm/cacheflush.h>
 #include <asm/mmu_context.h>
 #include <asm/switch_to.h>
+#include <asm/pvm_pvcs.h>
 
 #ifdef CONFIG_MMU
 
@@ -189,9 +190,9 @@ static void set_mm_asid(struct mm_struct *mm, unsigned int cpu)
 	raw_spin_unlock_irqrestore(&context_lock, flags);
 
 switch_mm_fast:
-	csr_write(CSR_SATP, virt_to_pfn(mm->pgd) |
-		  (cntx2asid(cntx) << SATP_ASID_SHIFT) |
-		  satp_mode);
+	pvm_write_satp(virt_to_pfn(mm->pgd) |
+		       (cntx2asid(cntx) << SATP_ASID_SHIFT) |
+		       satp_mode);
 
 	if (need_flush_tlb)
 		local_flush_tlb_all();
@@ -200,7 +201,7 @@ static void set_mm_asid(struct mm_struct *mm, unsigned int cpu)
 static void set_mm_noasid(struct mm_struct *mm)
 {
 	/* Switch the page table and blindly nuke entire local TLB */
-	csr_write(CSR_SATP, virt_to_pfn(mm->pgd) | satp_mode);
+	pvm_write_satp(virt_to_pfn(mm->pgd) | satp_mode);
 	local_flush_tlb_all_asid(0);
 }
 
@@ -228,6 +229,11 @@ static int __init asids_init(void)
 {
 	unsigned long asid_bits, old;
 
+#ifdef CONFIG_PVM_GUEST
+	if ((READ_ONCE(pvm_pvcs_available) && pvm_pvcs_cpu_active()))
+		return 0;
+#endif
+
 	/* Figure-out number of ASID bits in HW */
 	old = csr_read(CSR_SATP);
 	asid_bits = old | (SATP_ASID_MASK << SATP_ASID_SHIFT);
-- 
2.43.0

