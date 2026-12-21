Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838659;
	b=lr3OoLEdr0+8Db1hvjvJRcA2qMg+dQpwYoFP5/imAeq85MP5+izkwAmRWRvAxjv2Rv+m
	 lO3apcsEZ6POIh9QVQWM0nYQnv3xh4oCVJTRUtOtxhV4OPTAp3hhqPCQDls9oiOqKGtvC
	 AnKOjetM5xPL+wTrGbuWnCyKNNoiLr87+Q1fudgTbApyquVeI+RUdM4sMN+N9SWeEX3TM
	 XI2s40J/vRr0cJ5hsFLPsYxJtcX+RO2ks1ip1vYnASvo9Txkp+WNc8p6EoG4itdQBaZgA
	 /CDohsqz6WyU7marTH3px8Ekwhb5rChLWY3IeCx291yO22PEvdV2GUtwpl09uqpTOuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838659;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CEgC4NPnGIfep5xvZ3a9YbhISFecwsb5voBamJ8X98w=;
	b=RJXgt792TeAbvPEfYrSy/YW0qM9jYi4B/E9m1NFWwLyb1s4rzQVPLT8IjgXjdHWsvNK/
	 omBKmM4qAkhwDpyOVYHC4S6CentgMRDnDjmQhlYTedIa20QJooIJ5Wo4E6+vTERdVG1Wr
	 62bnqOJhyvpawBdR5kZu5XM542PlSYFw35pD6mZFyOjnm8EEyOYEfEy5rUevzdG0tApV5
	 J3dxIa0M1HRDPUpvKkOY9AFWKKkJ7b9mUZcQ39KcoB6u0TPbJNdjiir7Mp94AGYKVIdq8
	 J5TMdU509G6+Ou+6frRd+xnEtgX9YMZ51rLZe0tRMqWYTfM6ri+H06inKmcs5kElG6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lingcage.com;
	spf=pass smtp.mailfrom=lingcage.com;
	arc=none smtp.remote-ip=115.124.28.122
Received: from out28-122.mail.aliyun.com (out28-122.mail.aliyun.com [115.124.28.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE8D606A685
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FE8D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lingcage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lingcage.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.018525-0.00539335-0.976082;FP=1347481399032628662|4|2|7|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=ruoqing.he@lingcage.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kSknxKe_1797838648;
Received: from ubuntu..(mailfrom:ruoqing.he@lingcage.com fp:SMTPD_---.kSknxKe_1797838648 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 15:37:29 +0800
From: Ruoqing He <ruoqing.he@lingcage.com>
To: kvm-riscv@lists.infradead.org
Cc: kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	anup@brainfault.org,
	atish.patra@linux.dev,
	palmer@dabbelt.com,
	andrew.jones@linux.dev,
	Ruoqing He <ruoqing.he@lingcage.com>
Subject: [RFC PATCH 01/10] KVM: riscv: Introduce backend operations
Date: Mon, 21 Dec 2026 07:36:36 +0000
Message-ID: <20261221073645.3768556-2-ruoqing.he@lingcage.com>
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

Add kvm_riscv_ops and let kvm.ko dispatch architecture hooks to the
registered backend. Move the H-extension implementation into
kvm-riscv-h.ko and keep common dispatch, stats descriptors, AIA, and
NaCl code in kvm.ko. Move KVM_GENERIC_HARDWARE_ENABLING selection to
KVM_RISCV_H.

Each backend checks hardware support, registers its operations, and
calls kvm_init() last. Loading kvm.ko alone no longer creates /dev/kvm;
load a backend module such as kvm-riscv-h.ko to get /dev/kvm.

Signed-off-by: Ruoqing He <ruoqing.he@lingcage.com>
---
 arch/riscv/include/asm/kvm_riscv_ops.h | 104 ++++
 arch/riscv/include/asm/kvm_types.h     |  15 +
 arch/riscv/kvm/Kconfig                 |  14 +-
 arch/riscv/kvm/Makefile                |  58 +--
 arch/riscv/kvm/aia.c                   |  21 +
 arch/riscv/kvm/aia_device.c            |   8 +
 arch/riscv/kvm/aia_imsic.c             |   2 +
 arch/riscv/kvm/backend.c               | 628 +++++++++++++++++++++++++
 arch/riscv/kvm/gstage.c                |   2 +
 arch/riscv/kvm/h_ops.c                 |  81 ++++
 arch/riscv/kvm/h_ops.h                 |  84 ++++
 arch/riscv/kvm/isa.c                   |   4 +
 arch/riscv/kvm/main.c                  |  32 +-
 arch/riscv/kvm/mmu.c                   |  34 +-
 arch/riscv/kvm/nacl.c                  |  12 +
 arch/riscv/kvm/tlb.c                   |   4 +-
 arch/riscv/kvm/vcpu.c                  |  95 ++--
 arch/riscv/kvm/vcpu_config.c           |   2 +
 arch/riscv/kvm/vcpu_exit.c             |   2 +
 arch/riscv/kvm/vcpu_fp.c               |   2 +
 arch/riscv/kvm/vcpu_insn.c             |   4 +-
 arch/riscv/kvm/vcpu_onereg.c           |   2 +
 arch/riscv/kvm/vcpu_pmu.c              |   4 +-
 arch/riscv/kvm/vcpu_sbi.c              |   2 +
 arch/riscv/kvm/vcpu_sbi_base.c         |   2 +
 arch/riscv/kvm/vcpu_sbi_forward.c      |   2 +
 arch/riscv/kvm/vcpu_sbi_fwft.c         |   2 +
 arch/riscv/kvm/vcpu_sbi_hsm.c          |   2 +
 arch/riscv/kvm/vcpu_sbi_pmu.c          |   2 +
 arch/riscv/kvm/vcpu_sbi_replace.c      |   4 +-
 arch/riscv/kvm/vcpu_sbi_sta.c          |   2 +
 arch/riscv/kvm/vcpu_sbi_system.c       |   2 +
 arch/riscv/kvm/vcpu_sbi_v01.c          |   8 +-
 arch/riscv/kvm/vcpu_timer.c            |   6 +-
 arch/riscv/kvm/vcpu_vector.c           |   2 +
 arch/riscv/kvm/vm.c                    | 182 +------
 arch/riscv/kvm/vmid.c                  |   2 +
 virt/kvm/dirty_ring.c                  |   1 +
 virt/kvm/kvm_main.c                    |  19 +-
 39 files changed, 1152 insertions(+), 302 deletions(-)
 create mode 100644 arch/riscv/include/asm/kvm_riscv_ops.h
 create mode 100644 arch/riscv/kvm/backend.c
 create mode 100644 arch/riscv/kvm/h_ops.c
 create mode 100644 arch/riscv/kvm/h_ops.h

diff --git a/arch/riscv/include/asm/kvm_riscv_ops.h b/arch/riscv/include/asm/kvm_riscv_ops.h
new file mode 100644
index 0000000000..9fd7229d49
--- /dev/null
+++ b/arch/riscv/include/asm/kvm_riscv_ops.h
@@ -0,0 +1,104 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * RISC-V KVM backend operations.
+ */
+#ifndef __ASM_KVM_RISCV_OPS_H
+#define __ASM_KVM_RISCV_OPS_H
+
+#include <linux/kvm_types.h>
+#include <linux/mm_types.h>
+
+struct kvm;
+struct kvm_vcpu;
+struct file;
+struct vm_fault;
+struct kvm_memory_slot;
+struct kvm_gfn_range;
+struct kvm_enable_cap;
+struct kvm_pre_fault_memory;
+enum kvm_mr_change;
+
+struct kvm_riscv_ops {
+	const char *name;
+	int (*check_extension)(struct kvm *kvm, long ext);
+	long (*dev_ioctl)(struct file *filp,
+			unsigned int ioctl, unsigned long arg);
+	int (*enable_virtualization_cpu)(void);
+	void (*disable_virtualization_cpu)(void);
+	int (*init_vm)(struct kvm *kvm, unsigned long type);
+	void (*destroy_vm)(struct kvm *kvm);
+	int (*vm_enable_cap)(struct kvm *kvm, struct kvm_enable_cap *cap);
+	int (*vm_ioctl)(struct file *filp, unsigned int ioctl, unsigned long arg);
+	void (*mmu_enable_log_dirty_pt_masked)(struct kvm *kvm,
+					     struct kvm_memory_slot *slot,
+					     gfn_t gfn_offset,
+					     unsigned long mask);
+	void (*sync_dirty_log)(struct kvm *kvm, struct kvm_memory_slot *memslot);
+	void (*free_memslot)(struct kvm *kvm, struct kvm_memory_slot *free);
+	void (*memslots_updated)(struct kvm *kvm, u64 gen);
+	void (*flush_shadow_all)(struct kvm *kvm);
+	void (*flush_shadow_memslot)(struct kvm *kvm,
+				   struct kvm_memory_slot *slot);
+	void (*commit_memory_region)(struct kvm *kvm,
+				struct kvm_memory_slot *old,
+				const struct kvm_memory_slot *new,
+				enum kvm_mr_change change);
+	int (*prepare_memory_region)(struct kvm *kvm,
+				const struct kvm_memory_slot *old,
+				struct kvm_memory_slot *new,
+				enum kvm_mr_change change);
+	int (*pre_fault_allowed)(struct kvm_vcpu *vcpu);
+	long (*vcpu_pre_fault_memory)(struct kvm_vcpu *vcpu,
+				    struct kvm_pre_fault_memory *range);
+	int (*mmu_ioremap)(struct kvm *kvm, gpa_t gpa, phys_addr_t hpa,
+			  unsigned long size, bool writable, bool in_atomic);
+	void (*mmu_iounmap)(struct kvm *kvm, gpa_t gpa, unsigned long size);
+	bool (*unmap_gfn_range)(struct kvm *kvm, struct kvm_gfn_range *range);
+	bool (*age_gfn)(struct kvm *kvm, struct kvm_gfn_range *range);
+	bool (*test_age_gfn)(struct kvm *kvm, struct kvm_gfn_range *range);
+	int (*flush_remote_tlbs_range)(struct kvm *kvm, gfn_t gfn, u64 nr_pages);
+	int (*vcpu_precreate)(struct kvm *kvm, unsigned int id);
+	int (*vcpu_create)(struct kvm_vcpu *vcpu);
+	void (*vcpu_postcreate)(struct kvm_vcpu *vcpu);
+	void (*vcpu_destroy)(struct kvm_vcpu *vcpu);
+	int (*vcpu_runnable)(struct kvm_vcpu *vcpu);
+	bool (*vcpu_in_kernel)(struct kvm_vcpu *vcpu);
+#ifdef CONFIG_GUEST_PERF_EVENTS
+	unsigned long (*vcpu_get_ip)(struct kvm_vcpu *vcpu);
+#endif
+	vm_fault_t (*vcpu_fault)(struct kvm_vcpu *vcpu, struct vm_fault *vmf);
+	long (*vcpu_unlocked_ioctl)(struct file *filp, unsigned int ioctl,
+				  unsigned long arg);
+	long (*vcpu_ioctl)(struct file *filp,
+			 unsigned int ioctl, unsigned long arg);
+	int (*vcpu_get_sregs)(struct kvm_vcpu *vcpu,
+				  struct kvm_sregs *sregs);
+	int (*vcpu_set_sregs)(struct kvm_vcpu *vcpu,
+				  struct kvm_sregs *sregs);
+	int (*vcpu_get_fpu)(struct kvm_vcpu *vcpu, struct kvm_fpu *fpu);
+	int (*vcpu_set_fpu)(struct kvm_vcpu *vcpu, struct kvm_fpu *fpu);
+	int (*vcpu_translate)(struct kvm_vcpu *vcpu,
+				  struct kvm_translation *tr);
+	int (*vcpu_get_regs)(struct kvm_vcpu *vcpu, struct kvm_regs *regs);
+	int (*vcpu_set_regs)(struct kvm_vcpu *vcpu, struct kvm_regs *regs);
+	int (*vcpu_get_mpstate)(struct kvm_vcpu *vcpu,
+				    struct kvm_mp_state *mp_state);
+	int (*vcpu_set_mpstate)(struct kvm_vcpu *vcpu,
+				    struct kvm_mp_state *mp_state);
+	int (*vcpu_set_guest_debug)(struct kvm_vcpu *vcpu,
+					struct kvm_guest_debug *dbg);
+	void (*vcpu_load)(struct kvm_vcpu *vcpu, int cpu);
+	void (*vcpu_put)(struct kvm_vcpu *vcpu);
+	int (*vcpu_run)(struct kvm_vcpu *vcpu);
+	int (*vcpu_set_interrupt)(struct kvm_vcpu *vcpu, unsigned int irq);
+	int (*vcpu_unset_interrupt)(struct kvm_vcpu *vcpu, unsigned int irq);
+	bool (*vcpu_has_interrupts)(struct kvm_vcpu *vcpu, u64 mask);
+	int (*cpu_has_pending_timer)(struct kvm_vcpu *vcpu);
+};
+
+int kvm_arch_enable_virtualization_cpu(void);
+void kvm_arch_disable_virtualization_cpu(void);
+int kvm_riscv_backend_register(const struct kvm_riscv_ops *ops);
+void kvm_riscv_backend_unregister(const struct kvm_riscv_ops *ops);
+
+#endif /* __ASM_KVM_RISCV_OPS_H */
diff --git a/arch/riscv/include/asm/kvm_types.h b/arch/riscv/include/asm/kvm_types.h
index e15765f98d..bb4591be26 100644
--- a/arch/riscv/include/asm/kvm_types.h
+++ b/arch/riscv/include/asm/kvm_types.h
@@ -2,6 +2,21 @@
 #ifndef _ASM_RISCV_KVM_TYPES_H
 #define _ASM_RISCV_KVM_TYPES_H
 
+#if IS_MODULE(CONFIG_KVM_RISCV_H) && IS_MODULE(CONFIG_KVM_PVM)
+#define KVM_SUB_MODULES kvm-riscv-h,kvm-pvm
+#elif IS_MODULE(CONFIG_KVM_RISCV_H)
+#define KVM_SUB_MODULES kvm-riscv-h
+#elif IS_MODULE(CONFIG_KVM_PVM)
+#define KVM_SUB_MODULES kvm-pvm
+#else
+#undef KVM_SUB_MODULES
+/*
+ * Don't export symbols for KVM without backend modules, as kvm.ko is built
+ * only if at least one backend module is enabled.
+ */
+#define EXPORT_SYMBOL_FOR_KVM(symbol)
+#endif
+
 #define KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE 32
 
 #endif /* _ASM_RISCV_KVM_TYPES_H */
diff --git a/arch/riscv/kvm/Kconfig b/arch/riscv/kvm/Kconfig
index b6b2671d5d..f100d5a764 100644
--- a/arch/riscv/kvm/Kconfig
+++ b/arch/riscv/kvm/Kconfig
@@ -25,7 +25,6 @@ config KVM
 	select HAVE_KVM_DIRTY_RING_ACQ_REL
 	select KVM_COMMON
 	select KVM_GENERIC_DIRTYLOG_READ_PROTECT
-	select KVM_GENERIC_HARDWARE_ENABLING
 	select KVM_GENERIC_PRE_FAULT_MEMORY
 	select KVM_MMU_LOCKLESS_AGING
 	select VIRT_XFER_TO_GUEST_WORK
@@ -36,4 +35,17 @@ config KVM
 
 	  If unsure, say N.
 
+config KVM_RISCV_H
+	tristate "RISC-V Hypervisor extension KVM backend"
+	depends on KVM
+	default KVM
+	select KVM_GENERIC_HARDWARE_ENABLING
+	help
+	  Hardware virtualization backend for RISC-V processors implementing
+	  the Hypervisor (H) extension. This backend uses G-stage page tables,
+	  virtual interrupts, and hardware guest context switching to execute
+	  guest supervisor mode in HS-mode.
+
+	  If unsure, say Y.
+
 endif # VIRTUALIZATION
diff --git a/arch/riscv/kvm/Makefile b/arch/riscv/kvm/Makefile
index 296c2ba050..16bad4de5f 100644
--- a/arch/riscv/kvm/Makefile
+++ b/arch/riscv/kvm/Makefile
@@ -9,36 +9,40 @@ include $(srctree)/virt/kvm/Makefile.kvm
 
 obj-$(CONFIG_KVM) += kvm.o
 
-# Ordered alphabetically
 kvm-y += aia.o
 kvm-y += aia_aplic.o
 kvm-y += aia_device.o
 kvm-y += aia_imsic.o
-kvm-y += gstage.o
+kvm-y += backend.o
 kvm-y += isa.o
-kvm-y += main.o
-kvm-y += mmu.o
 kvm-y += nacl.o
-kvm-y += tlb.o
-kvm-y += vcpu.o
-kvm-y += vcpu_config.o
-kvm-y += vcpu_exit.o
-kvm-y += vcpu_fp.o
-kvm-y += vcpu_insn.o
-kvm-y += vcpu_onereg.o
-kvm-$(CONFIG_RISCV_PMU_SBI) += vcpu_pmu.o
-kvm-y += vcpu_sbi.o
-kvm-y += vcpu_sbi_base.o
-kvm-y += vcpu_sbi_forward.o
-kvm-y += vcpu_sbi_fwft.o
-kvm-y += vcpu_sbi_hsm.o
-kvm-$(CONFIG_RISCV_PMU_SBI) += vcpu_sbi_pmu.o
-kvm-y += vcpu_sbi_replace.o
-kvm-y += vcpu_sbi_sta.o
-kvm-y += vcpu_sbi_system.o
-kvm-$(CONFIG_RISCV_SBI_V01) += vcpu_sbi_v01.o
-kvm-y += vcpu_switch.o
-kvm-y += vcpu_timer.o
-kvm-y += vcpu_vector.o
-kvm-y += vm.o
-kvm-y += vmid.o
+
+obj-$(CONFIG_KVM_RISCV_H) += kvm-riscv-h.o
+
+kvm-riscv-h-y += gstage.o
+kvm-riscv-h-y += h_ops.o
+kvm-riscv-h-y += main.o
+kvm-riscv-h-y += mmu.o
+kvm-riscv-h-y += tlb.o
+kvm-riscv-h-y += vcpu.o
+kvm-riscv-h-y += vcpu_config.o
+kvm-riscv-h-y += vcpu_exit.o
+kvm-riscv-h-y += vcpu_fp.o
+kvm-riscv-h-y += vcpu_insn.o
+kvm-riscv-h-y += vcpu_onereg.o
+kvm-riscv-h-$(CONFIG_RISCV_PMU_SBI) += vcpu_pmu.o
+kvm-riscv-h-y += vcpu_sbi.o
+kvm-riscv-h-y += vcpu_sbi_base.o
+kvm-riscv-h-y += vcpu_sbi_forward.o
+kvm-riscv-h-y += vcpu_sbi_fwft.o
+kvm-riscv-h-y += vcpu_sbi_hsm.o
+kvm-riscv-h-$(CONFIG_RISCV_PMU_SBI) += vcpu_sbi_pmu.o
+kvm-riscv-h-y += vcpu_sbi_replace.o
+kvm-riscv-h-y += vcpu_sbi_sta.o
+kvm-riscv-h-y += vcpu_sbi_system.o
+kvm-riscv-h-$(CONFIG_RISCV_SBI_V01) += vcpu_sbi_v01.o
+kvm-riscv-h-y += vcpu_switch.o
+kvm-riscv-h-y += vcpu_timer.o
+kvm-riscv-h-y += vcpu_vector.o
+kvm-riscv-h-y += vm.o
+kvm-riscv-h-y += vmid.o
diff --git a/arch/riscv/kvm/aia.c b/arch/riscv/kvm/aia.c
index b3b466e4db..82d4c66635 100644
--- a/arch/riscv/kvm/aia.c
+++ b/arch/riscv/kvm/aia.c
@@ -31,8 +31,10 @@ static DEFINE_PER_CPU(struct aia_hgei_control, aia_hgei);
 static int hgei_parent_irq;
 
 atomic_t kvm_riscv_aia_nr_hgei;
+EXPORT_SYMBOL_GPL(kvm_riscv_aia_nr_hgei);
 unsigned int kvm_riscv_aia_max_ids;
 DEFINE_STATIC_KEY_FALSE(kvm_riscv_aia_available);
+EXPORT_SYMBOL_GPL(kvm_riscv_aia_available);
 
 static inline unsigned long aia_hvictl_value(bool ext_irq_pending)
 {
@@ -78,6 +80,8 @@ void kvm_riscv_vcpu_aia_sync_interrupts(struct kvm_vcpu *vcpu)
 	if (kvm_riscv_aia_available())
 		csr->vsieh = ncsr_read(CSR_VSIEH);
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_flush_interrupts);
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_sync_interrupts);
 #endif
 
 bool kvm_riscv_vcpu_aia_has_interrupts(struct kvm_vcpu *vcpu, u64 mask)
@@ -111,6 +115,7 @@ bool kvm_riscv_vcpu_aia_has_interrupts(struct kvm_vcpu *vcpu, u64 mask)
 
 	return kvm_riscv_vcpu_aia_imsic_has_interrupt(vcpu);
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_has_interrupts);
 
 void kvm_riscv_vcpu_aia_update_hvip(struct kvm_vcpu *vcpu)
 {
@@ -124,6 +129,7 @@ void kvm_riscv_vcpu_aia_update_hvip(struct kvm_vcpu *vcpu)
 #endif
 	ncsr_write(CSR_HVICTL, aia_hvictl_value(!!(csr->hvip & BIT(IRQ_VS_EXT))));
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_update_hvip);
 
 void kvm_riscv_vcpu_aia_load(struct kvm_vcpu *vcpu, int cpu)
 {
@@ -159,6 +165,7 @@ void kvm_riscv_vcpu_aia_load(struct kvm_vcpu *vcpu, int cpu)
 	if (kvm_riscv_aia_initialized(vcpu->kvm))
 		kvm_riscv_vcpu_aia_imsic_load(vcpu, cpu);
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_load);
 
 void kvm_riscv_vcpu_aia_put(struct kvm_vcpu *vcpu)
 {
@@ -194,6 +201,7 @@ void kvm_riscv_vcpu_aia_put(struct kvm_vcpu *vcpu)
 #endif
 	}
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_put);
 
 int kvm_riscv_vcpu_aia_get_csr(struct kvm_vcpu *vcpu,
 			       unsigned long reg_num,
@@ -215,6 +223,7 @@ int kvm_riscv_vcpu_aia_get_csr(struct kvm_vcpu *vcpu,
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_get_csr);
 
 int kvm_riscv_vcpu_aia_set_csr(struct kvm_vcpu *vcpu,
 			       unsigned long reg_num,
@@ -248,6 +257,7 @@ int kvm_riscv_vcpu_aia_set_csr(struct kvm_vcpu *vcpu,
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_set_csr);
 
 int kvm_riscv_vcpu_aia_rmw_topei(struct kvm_vcpu *vcpu,
 				 unsigned int csr_num,
@@ -266,6 +276,7 @@ int kvm_riscv_vcpu_aia_rmw_topei(struct kvm_vcpu *vcpu,
 	return kvm_riscv_vcpu_aia_imsic_rmw(vcpu, KVM_RISCV_AIA_IMSIC_TOPEI,
 					    val, new_val, wr_mask);
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_rmw_topei);
 
 /*
  * External IRQ priority always read-only zero. This means default
@@ -431,6 +442,7 @@ int kvm_riscv_vcpu_aia_rmw_ireg(struct kvm_vcpu *vcpu, unsigned int csr_num,
 	/* We can't handle it here so redirect to user space */
 	return KVM_INSN_EXIT_TO_USER_SPACE;
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_rmw_ireg);
 
 int kvm_riscv_aia_alloc_hgei(int cpu, struct kvm_vcpu *owner,
 			     void __iomem **hgei_va, phys_addr_t *hgei_pa)
@@ -578,6 +590,7 @@ void kvm_riscv_aia_pm_exit(void)
 	if (__riscv_isa_extension_available(NULL, RISCV_ISA_EXT_SSCOFPMF))
 		csr_set(CSR_HVIEN, BIT(IRQ_PMU_OVF));
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_aia_pm_exit);
 
 void kvm_riscv_aia_pm_enter(void)
 {
@@ -594,6 +607,7 @@ void kvm_riscv_aia_pm_enter(void)
 	hgctrl = this_cpu_ptr(&aia_hgei);
 	hgctrl->saved_hgeie = csr_read(CSR_HGEIE);
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_aia_pm_enter);
 
 void kvm_riscv_aia_enable(void)
 {
@@ -658,6 +672,7 @@ void kvm_riscv_aia_enable(void)
 	if (__riscv_isa_extension_available(NULL, RISCV_ISA_EXT_SSCOFPMF))
 		csr_set(CSR_HVIEN, BIT(IRQ_PMU_OVF));
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_aia_enable);
 
 void kvm_riscv_aia_disable(void)
 {
@@ -710,6 +725,7 @@ void kvm_riscv_aia_disable(void)
 
 	put_cpu_ptr(&aia_hgei);
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_aia_disable);
 
 int kvm_riscv_aia_init(void)
 {
@@ -749,6 +765,7 @@ int kvm_riscv_aia_init(void)
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_aia_init);
 
 void kvm_riscv_aia_exit(void)
 {
@@ -760,4 +777,8 @@ void kvm_riscv_aia_exit(void)
 
 	/* Cleanup the HGEI state */
 	aia_hgei_exit();
+	static_branch_disable(&kvm_riscv_aia_available);
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_aia_exit);
+
+
diff --git a/arch/riscv/kvm/aia_device.c b/arch/riscv/kvm/aia_device.c
index 2eaf3db3ee..5e88fb9ae5 100644
--- a/arch/riscv/kvm/aia_device.c
+++ b/arch/riscv/kvm/aia_device.c
@@ -559,6 +559,7 @@ int kvm_riscv_vcpu_aia_update(struct kvm_vcpu *vcpu)
 	/* Update the IMSIC HW state before entering guest mode */
 	return kvm_riscv_vcpu_aia_imsic_update(vcpu);
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_update);
 
 void kvm_riscv_vcpu_aia_reset(struct kvm_vcpu *vcpu)
 {
@@ -575,6 +576,7 @@ void kvm_riscv_vcpu_aia_reset(struct kvm_vcpu *vcpu)
 	/* Reset the IMSIC context */
 	kvm_riscv_vcpu_aia_imsic_reset(vcpu);
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_reset);
 
 void kvm_riscv_vcpu_aia_init(struct kvm_vcpu *vcpu)
 {
@@ -594,6 +596,7 @@ void kvm_riscv_vcpu_aia_init(struct kvm_vcpu *vcpu)
 	vaia->imsic_addr = KVM_RISCV_AIA_UNDEF_ADDR;
 	vaia->hart_index = vcpu->vcpu_idx;
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_init);
 
 void kvm_riscv_vcpu_aia_deinit(struct kvm_vcpu *vcpu)
 {
@@ -604,6 +607,7 @@ void kvm_riscv_vcpu_aia_deinit(struct kvm_vcpu *vcpu)
 	/* Cleanup IMSIC context */
 	kvm_riscv_vcpu_aia_imsic_cleanup(vcpu);
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_deinit);
 
 int kvm_riscv_aia_inject_msi_by_id(struct kvm *kvm, u32 hart_index,
 				   u32 guest_index, u32 iid)
@@ -654,6 +658,7 @@ int kvm_riscv_aia_inject_msi(struct kvm *kvm, struct kvm_msi *msi)
 	toff = target & (IMSIC_MMIO_PAGE_SZ - 1);
 	return kvm_riscv_vcpu_aia_imsic_inject(vcpu, g, toff, iid);
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_aia_inject_msi);
 
 int kvm_riscv_aia_inject_irq(struct kvm *kvm, unsigned int irq, bool level)
 {
@@ -664,6 +669,7 @@ int kvm_riscv_aia_inject_irq(struct kvm *kvm, unsigned int irq, bool level)
 	/* Inject interrupt level change in APLIC */
 	return kvm_riscv_aia_aplic_inject(kvm, irq, level);
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_aia_inject_irq);
 
 void kvm_riscv_aia_init_vm(struct kvm *kvm)
 {
@@ -690,6 +696,7 @@ void kvm_riscv_aia_init_vm(struct kvm *kvm)
 	aia->nr_guest_bits = 0;
 	aia->aplic_addr = KVM_RISCV_AIA_UNDEF_ADDR;
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_aia_init_vm);
 
 void kvm_riscv_aia_destroy_vm(struct kvm *kvm)
 {
@@ -705,3 +712,4 @@ void kvm_riscv_aia_destroy_vm(struct kvm *kvm)
 	/* Cleanup APLIC context */
 	kvm_riscv_aia_aplic_cleanup(kvm);
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_aia_destroy_vm);
diff --git a/arch/riscv/kvm/aia_imsic.c b/arch/riscv/kvm/aia_imsic.c
index c5966019cd..bfb264a43b 100644
--- a/arch/riscv/kvm/aia_imsic.c
+++ b/arch/riscv/kvm/aia_imsic.c
@@ -860,6 +860,7 @@ int kvm_riscv_vcpu_aia_imsic_rmw(struct kvm_vcpu *vcpu, unsigned long isel,
 
 	return rc;
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_imsic_rmw);
 
 int kvm_riscv_aia_imsic_rw_attr(struct kvm *kvm, unsigned long type,
 				bool write, unsigned long *val)
@@ -993,6 +994,7 @@ int kvm_riscv_vcpu_aia_imsic_inject(struct kvm_vcpu *vcpu,
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_vcpu_aia_imsic_inject);
 
 static int imsic_mmio_read(struct kvm_vcpu *vcpu, struct kvm_io_device *dev,
 			   gpa_t addr, int len, void *val)
diff --git a/arch/riscv/kvm/backend.c b/arch/riscv/kvm/backend.c
new file mode 100644
index 0000000000..deaf08eff9
--- /dev/null
+++ b/arch/riscv/kvm/backend.c
@@ -0,0 +1,628 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Generic RISC-V KVM architecture entry points.
+ * Dispatches hardware-dependent operations to the active virtualization
+ * backend (kvm-riscv-h.ko). Backend-independent facilities
+ * (stats, IRQ routing into the shared in-kernel AIA, common capabilities)
+ * live here once for all backends.
+ */
+#include <linux/kvm_host.h>
+#include <linux/kvm_types.h>
+#include <linux/mm.h>
+#include <linux/mutex.h>
+#include <linux/module.h>
+#include <asm/kvm_mmu.h>
+#include <asm/kvm_riscv_ops.h>
+
+void kvm_arch_disable_virtualization_cpu(void);
+
+static const struct kvm_riscv_ops *riscv_kvm_ops;
+static DEFINE_MUTEX(riscv_kvm_backend_lock);
+
+int kvm_riscv_backend_register(const struct kvm_riscv_ops *ops)
+{
+	int rc = 0;
+
+	mutex_lock(&riscv_kvm_backend_lock);
+	if (riscv_kvm_ops) {
+		pr_err("kvm: RISC-V backend '%s' already registered\n",
+		       riscv_kvm_ops->name);
+		rc = -EBUSY;
+	} else {
+		/* Publish before kvm_init() exposes /dev/kvm to userspace. */
+		WRITE_ONCE(riscv_kvm_ops, ops);
+	}
+	mutex_unlock(&riscv_kvm_backend_lock);
+	return rc;
+}
+EXPORT_SYMBOL_GPL(kvm_riscv_backend_register);
+
+void kvm_riscv_backend_unregister(const struct kvm_riscv_ops *ops)
+{
+	mutex_lock(&riscv_kvm_backend_lock);
+	if (riscv_kvm_ops == ops)
+		WRITE_ONCE(riscv_kvm_ops, NULL);
+	mutex_unlock(&riscv_kvm_backend_lock);
+}
+EXPORT_SYMBOL_GPL(kvm_riscv_backend_unregister);
+
+#define KVM_RISCV_OPS() (READ_ONCE(riscv_kvm_ops))
+
+/* ---- Stats (shared layout in struct kvm_vcpu_arch / kvm_arch) ---- */
+const struct kvm_stats_desc kvm_vcpu_stats_desc[] = {
+	KVM_GENERIC_VCPU_STATS(),
+	STATS_DESC_COUNTER(VCPU, ecall_exit_stat),
+	STATS_DESC_COUNTER(VCPU, wfi_exit_stat),
+	STATS_DESC_COUNTER(VCPU, wrs_exit_stat),
+	STATS_DESC_COUNTER(VCPU, mmio_exit_user),
+	STATS_DESC_COUNTER(VCPU, mmio_exit_kernel),
+	STATS_DESC_COUNTER(VCPU, csr_exit_user),
+	STATS_DESC_COUNTER(VCPU, csr_exit_kernel),
+	STATS_DESC_COUNTER(VCPU, signal_exits),
+	STATS_DESC_COUNTER(VCPU, exits),
+	STATS_DESC_COUNTER(VCPU, instr_illegal_exits),
+	STATS_DESC_COUNTER(VCPU, load_misaligned_exits),
+	STATS_DESC_COUNTER(VCPU, store_misaligned_exits),
+	STATS_DESC_COUNTER(VCPU, load_access_exits),
+	STATS_DESC_COUNTER(VCPU, store_access_exits),
+};
+
+const struct kvm_stats_header kvm_vcpu_stats_header = {
+	.name_size = KVM_STATS_NAME_SIZE,
+	.num_desc = ARRAY_SIZE(kvm_vcpu_stats_desc),
+	.id_offset = sizeof(struct kvm_stats_header),
+	.desc_offset = sizeof(struct kvm_stats_header) + KVM_STATS_NAME_SIZE,
+	.data_offset = sizeof(struct kvm_stats_header) + KVM_STATS_NAME_SIZE +
+		       sizeof(kvm_vcpu_stats_desc),
+};
+
+const struct kvm_stats_desc kvm_vm_stats_desc[] = {
+	KVM_GENERIC_VM_STATS(),
+};
+static_assert(ARRAY_SIZE(kvm_vm_stats_desc) ==
+		sizeof(struct kvm_vm_stat) / sizeof(u64));
+
+const struct kvm_stats_header kvm_vm_stats_header = {
+	.name_size = KVM_STATS_NAME_SIZE,
+	.num_desc = ARRAY_SIZE(kvm_vm_stats_desc),
+	.id_offset =  sizeof(struct kvm_stats_header),
+	.desc_offset = sizeof(struct kvm_stats_header) + KVM_STATS_NAME_SIZE,
+	.data_offset = sizeof(struct kvm_stats_header) + KVM_STATS_NAME_SIZE +
+		       sizeof(kvm_vm_stats_desc),
+};
+
+/* ---- Capabilities & VM/device ioctls ---- */
+int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	switch (ext) {
+	case KVM_CAP_IRQCHIP:
+		return kvm_riscv_aia_available() ? 1 : 0;
+	case KVM_CAP_IOEVENTFD:
+	case KVM_CAP_USER_MEMORY:
+	case KVM_CAP_DESTROY_MEMORY_REGION_WORKS:
+	case KVM_CAP_ONE_REG:
+	case KVM_CAP_READONLY_MEM:
+	case KVM_CAP_MP_STATE:
+	case KVM_CAP_IMMEDIATE_EXIT:
+		return 1;
+	case KVM_CAP_NR_VCPUS:
+		return min_t(unsigned int, num_online_cpus(), KVM_MAX_VCPUS);
+	case KVM_CAP_MAX_VCPUS:
+		return KVM_MAX_VCPUS;
+	case KVM_CAP_NR_MEMSLOTS:
+		return KVM_USER_MEM_SLOTS;
+	default:
+		return (ops && ops->check_extension) ?
+			ops->check_extension(kvm, ext) : 0;
+	}
+}
+
+long kvm_arch_dev_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->dev_ioctl) ? ops->dev_ioctl(filp, ioctl, arg) : -EINVAL;
+}
+
+int kvm_arch_vm_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vm_ioctl) ? ops->vm_ioctl(filp, ioctl, arg) : -EINVAL;
+}
+
+int kvm_arch_enable_virtualization_cpu(void)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->enable_virtualization_cpu) ?
+		ops->enable_virtualization_cpu() : 0;
+}
+
+void kvm_arch_disable_virtualization_cpu(void)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	if (ops && ops->disable_virtualization_cpu)
+		ops->disable_virtualization_cpu();
+}
+
+int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->init_vm) ? ops->init_vm(kvm, type) : -ENODEV;
+}
+
+void kvm_arch_destroy_vm(struct kvm *kvm)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	if (ops && ops->destroy_vm)
+		ops->destroy_vm(kvm);
+}
+
+/* ---- vCPU lifecycle & scheduling ---- */
+int kvm_arch_vcpu_precreate(struct kvm *kvm, unsigned int id)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_precreate) ? ops->vcpu_precreate(kvm, id) : -ENODEV;
+}
+
+int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_create) ? ops->vcpu_create(vcpu) : -ENODEV;
+}
+
+void kvm_arch_vcpu_postcreate(struct kvm_vcpu *vcpu)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	if (ops && ops->vcpu_postcreate)
+		ops->vcpu_postcreate(vcpu);
+}
+
+void kvm_arch_vcpu_destroy(struct kvm_vcpu *vcpu)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	if (ops && ops->vcpu_destroy)
+		ops->vcpu_destroy(vcpu);
+}
+
+void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	if (ops && ops->vcpu_load)
+		ops->vcpu_load(vcpu, cpu);
+}
+
+void kvm_arch_vcpu_put(struct kvm_vcpu *vcpu)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	if (ops && ops->vcpu_put)
+		ops->vcpu_put(vcpu);
+}
+
+int kvm_arch_vcpu_runnable(struct kvm_vcpu *vcpu)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_runnable) ? ops->vcpu_runnable(vcpu) : 0;
+}
+
+bool kvm_arch_vcpu_in_kernel(struct kvm_vcpu *vcpu)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_in_kernel) ? ops->vcpu_in_kernel(vcpu) : false;
+}
+
+int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_run) ? ops->vcpu_run(vcpu) : -ENODEV;
+}
+
+long kvm_arch_vcpu_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_ioctl) ?
+		ops->vcpu_ioctl(filp, ioctl, arg) : -ENOIOCTLCMD;
+}
+
+vm_fault_t kvm_arch_vcpu_fault(struct kvm_vcpu *vcpu, struct vm_fault *vmf)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_fault) ? ops->vcpu_fault(vcpu, vmf) : VM_FAULT_SIGBUS;
+}
+
+int kvm_arch_vcpu_ioctl_get_regs(struct kvm_vcpu *vcpu, struct kvm_regs *regs)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_get_regs) ? ops->vcpu_get_regs(vcpu, regs) : -EINVAL;
+}
+
+int kvm_arch_vcpu_ioctl_set_regs(struct kvm_vcpu *vcpu, struct kvm_regs *regs)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_set_regs) ? ops->vcpu_set_regs(vcpu, regs) : -EINVAL;
+}
+
+int kvm_arch_vcpu_ioctl_get_sregs(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_get_sregs) ? ops->vcpu_get_sregs(vcpu, sregs) : -EINVAL;
+}
+
+int kvm_arch_vcpu_ioctl_set_sregs(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_set_sregs) ? ops->vcpu_set_sregs(vcpu, sregs) : -EINVAL;
+}
+
+int kvm_arch_vcpu_ioctl_get_fpu(struct kvm_vcpu *vcpu, struct kvm_fpu *fpu)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_get_fpu) ? ops->vcpu_get_fpu(vcpu, fpu) : -EINVAL;
+}
+
+int kvm_arch_vcpu_ioctl_set_fpu(struct kvm_vcpu *vcpu, struct kvm_fpu *fpu)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_set_fpu) ? ops->vcpu_set_fpu(vcpu, fpu) : -EINVAL;
+}
+
+int kvm_arch_vcpu_ioctl_get_mpstate(struct kvm_vcpu *vcpu, struct kvm_mp_state *mp_state)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_get_mpstate) ?
+		ops->vcpu_get_mpstate(vcpu, mp_state) : -EINVAL;
+}
+
+int kvm_arch_vcpu_ioctl_set_mpstate(struct kvm_vcpu *vcpu, struct kvm_mp_state *mp_state)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_set_mpstate) ?
+		ops->vcpu_set_mpstate(vcpu, mp_state) : -EINVAL;
+}
+
+int kvm_arch_vcpu_ioctl_set_guest_debug(struct kvm_vcpu *vcpu, struct kvm_guest_debug *dbg)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_set_guest_debug) ?
+		ops->vcpu_set_guest_debug(vcpu, dbg) : -EOPNOTSUPP;
+}
+
+int kvm_arch_vcpu_ioctl_translate(struct kvm_vcpu *vcpu, struct kvm_translation *tr)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_translate) ? ops->vcpu_translate(vcpu, tr) : -EOPNOTSUPP;
+}
+
+/* ---- Interrupt pending helpers (used by in-kernel AIA / irqfd) ---- */
+int kvm_riscv_vcpu_set_interrupt(struct kvm_vcpu *vcpu, unsigned int irq)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_set_interrupt) ?
+		ops->vcpu_set_interrupt(vcpu, irq) : -ENODEV;
+}
+
+int kvm_riscv_vcpu_unset_interrupt(struct kvm_vcpu *vcpu, unsigned int irq)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_unset_interrupt) ?
+		ops->vcpu_unset_interrupt(vcpu, irq) : -ENODEV;
+}
+
+bool kvm_riscv_vcpu_has_interrupts(struct kvm_vcpu *vcpu, u64 mask)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_has_interrupts) ?
+		ops->vcpu_has_interrupts(vcpu, mask) : false;
+}
+
+int kvm_cpu_has_pending_timer(struct kvm_vcpu *vcpu)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->cpu_has_pending_timer) ?
+		ops->cpu_has_pending_timer(vcpu) : 0;
+}
+
+/* ---- Memory slots & MMU notifier hooks ---- */
+int kvm_arch_prepare_memory_region(struct kvm *kvm, const struct kvm_memory_slot *old,
+				   struct kvm_memory_slot *new, enum kvm_mr_change change)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->prepare_memory_region) ?
+		ops->prepare_memory_region(kvm, old, new, change) : 0;
+}
+
+void kvm_arch_commit_memory_region(struct kvm *kvm, struct kvm_memory_slot *old,
+				   const struct kvm_memory_slot *new_slot,
+				   enum kvm_mr_change change)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	if (ops && ops->commit_memory_region)
+		ops->commit_memory_region(kvm, old, new_slot, change);
+}
+
+void kvm_arch_free_memslot(struct kvm *kvm, struct kvm_memory_slot *slot)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	if (ops && ops->free_memslot)
+		ops->free_memslot(kvm, slot);
+}
+
+void kvm_arch_memslots_updated(struct kvm *kvm, u64 gen)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	if (ops && ops->memslots_updated)
+		ops->memslots_updated(kvm, gen);
+}
+
+void kvm_arch_flush_shadow_all(struct kvm *kvm)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	if (ops && ops->flush_shadow_all)
+		ops->flush_shadow_all(kvm);
+}
+
+void kvm_arch_flush_shadow_memslot(struct kvm *kvm, struct kvm_memory_slot *slot)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	if (ops && ops->flush_shadow_memslot)
+		ops->flush_shadow_memslot(kvm, slot);
+}
+
+void kvm_arch_sync_dirty_log(struct kvm *kvm, struct kvm_memory_slot *memslot)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	if (ops && ops->sync_dirty_log)
+		ops->sync_dirty_log(kvm, memslot);
+}
+
+void kvm_arch_mmu_enable_log_dirty_pt_masked(struct kvm *kvm, struct kvm_memory_slot *slot,
+					     gfn_t gfn_offset, unsigned long mask)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	if (ops && ops->mmu_enable_log_dirty_pt_masked)
+		ops->mmu_enable_log_dirty_pt_masked(kvm, slot, gfn_offset, mask);
+}
+
+bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->unmap_gfn_range) ? ops->unmap_gfn_range(kvm, range) : false;
+}
+
+bool kvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->age_gfn) ? ops->age_gfn(kvm, range) : false;
+}
+
+bool kvm_test_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->test_age_gfn) ? ops->test_age_gfn(kvm, range) : false;
+}
+
+int kvm_vm_ioctl_enable_cap(struct kvm *kvm, struct kvm_enable_cap *cap)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vm_enable_cap) ? ops->vm_enable_cap(kvm, cap) : -EINVAL;
+}
+
+#ifdef CONFIG_GUEST_PERF_EVENTS
+unsigned long kvm_arch_vcpu_get_ip(struct kvm_vcpu *vcpu)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_get_ip) ? ops->vcpu_get_ip(vcpu) : 0;
+}
+#endif
+
+long kvm_arch_vcpu_unlocked_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_unlocked_ioctl) ?
+		ops->vcpu_unlocked_ioctl(filp, ioctl, arg) : -ENOIOCTLCMD;
+}
+
+int kvm_arch_pre_fault_allowed(struct kvm_vcpu *vcpu)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->pre_fault_allowed) ? ops->pre_fault_allowed(vcpu) : 0;
+}
+
+long kvm_arch_vcpu_pre_fault_memory(struct kvm_vcpu *vcpu,
+				    struct kvm_pre_fault_memory *range)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->vcpu_pre_fault_memory) ?
+		ops->vcpu_pre_fault_memory(vcpu, range) : -EOPNOTSUPP;
+}
+
+int kvm_arch_flush_remote_tlbs_range(struct kvm *kvm, gfn_t gfn, u64 nr_pages)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->flush_remote_tlbs_range) ?
+		ops->flush_remote_tlbs_range(kvm, gfn, nr_pages) : -EOPNOTSUPP;
+}
+
+int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa, phys_addr_t hpa,
+			  unsigned long size, bool writable, bool in_atomic)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	return (ops && ops->mmu_ioremap) ?
+		ops->mmu_ioremap(kvm, gpa, hpa, size, writable, in_atomic) : -EOPNOTSUPP;
+}
+
+void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long size)
+{
+	const struct kvm_riscv_ops *ops = KVM_RISCV_OPS();
+
+	if (ops && ops->mmu_iounmap)
+		ops->mmu_iounmap(kvm, gpa, size);
+}
+
+/* ---- Shared in-kernel irqchip (AIA) routing ---- */
+int kvm_vm_ioctl_irq_line(struct kvm *kvm, struct kvm_irq_level *irql,
+			  bool line_status)
+{
+	if (!irqchip_in_kernel(kvm))
+		return -ENXIO;
+
+	return kvm_riscv_aia_inject_irq(kvm, irql->irq, irql->level);
+}
+
+int kvm_set_msi(struct kvm_kernel_irq_routing_entry *e,
+		struct kvm *kvm, int irq_source_id,
+		int level, bool line_status)
+{
+	struct kvm_msi msi;
+
+	if (!level)
+		return -1;
+
+	msi.address_lo = e->msi.address_lo;
+	msi.address_hi = e->msi.address_hi;
+	msi.data = e->msi.data;
+	msi.flags = e->msi.flags;
+	msi.devid = e->msi.devid;
+
+	return kvm_riscv_aia_inject_msi(kvm, &msi);
+}
+
+static int kvm_riscv_set_irq(struct kvm_kernel_irq_routing_entry *e,
+			     struct kvm *kvm, int irq_source_id,
+			     int level, bool line_status)
+{
+	return kvm_riscv_aia_inject_irq(kvm, e->irqchip.pin, level);
+}
+
+int kvm_riscv_setup_default_irq_routing(struct kvm *kvm, u32 lines)
+{
+	struct kvm_irq_routing_entry *ents;
+	int i, rc;
+
+	ents = kzalloc_objs(*ents, lines);
+	if (!ents)
+		return -ENOMEM;
+
+	for (i = 0; i < lines; i++) {
+		ents[i].gsi = i;
+		ents[i].type = KVM_IRQ_ROUTING_IRQCHIP;
+		ents[i].u.irqchip.irqchip = 0;
+		ents[i].u.irqchip.pin = i;
+	}
+	rc = kvm_set_irq_routing(kvm, ents, lines, 0);
+	kfree(ents);
+
+	return rc;
+}
+
+bool kvm_arch_can_set_irq_routing(struct kvm *kvm)
+{
+	return irqchip_in_kernel(kvm);
+}
+
+int kvm_set_routing_entry(struct kvm *kvm,
+			  struct kvm_kernel_irq_routing_entry *e,
+			  const struct kvm_irq_routing_entry *ue)
+{
+	int r = -EINVAL;
+
+	switch (ue->type) {
+	case KVM_IRQ_ROUTING_IRQCHIP:
+		e->set = kvm_riscv_set_irq;
+		e->irqchip.irqchip = ue->u.irqchip.irqchip;
+		e->irqchip.pin = ue->u.irqchip.pin;
+		if ((e->irqchip.pin >= KVM_IRQCHIP_NUM_PINS) ||
+		    (e->irqchip.irqchip >= KVM_NR_IRQCHIPS))
+			goto out;
+		break;
+	case KVM_IRQ_ROUTING_MSI:
+		e->set = kvm_set_msi;
+		e->msi.address_lo = ue->u.msi.address_lo;
+		e->msi.address_hi = ue->u.msi.address_hi;
+		e->msi.data = ue->u.msi.data;
+		e->msi.flags = ue->flags;
+		e->msi.devid = ue->u.msi.devid;
+		break;
+	default:
+		goto out;
+	}
+	r = 0;
+out:
+	return r;
+}
+
+int kvm_arch_set_irq_inatomic(struct kvm_kernel_irq_routing_entry *e,
+			      struct kvm *kvm, int irq_source_id, int level,
+			      bool line_status)
+{
+	if (!level)
+		return -EWOULDBLOCK;
+
+	switch (e->type) {
+	case KVM_IRQ_ROUTING_MSI:
+		return kvm_set_msi(e, kvm, irq_source_id, level, line_status);
+
+	case KVM_IRQ_ROUTING_IRQCHIP:
+		return kvm_riscv_set_irq(e, kvm, irq_source_id,
+					 level, line_status);
+	}
+
+	return -EWOULDBLOCK;
+}
+
+bool kvm_arch_irqchip_in_kernel(struct kvm *kvm)
+{
+	return irqchip_in_kernel(kvm);
+}
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("RISC-V KVM core and backend dispatcher");
diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index 8aba426a32..1bd849f7c5 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -8,6 +8,8 @@
 #include <linux/cpufeature.h>
 #include <linux/errno.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <linux/module.h>
 #include <linux/pgtable.h>
 #include <asm/kvm_gstage.h>
diff --git a/arch/riscv/kvm/h_ops.c b/arch/riscv/kvm/h_ops.c
new file mode 100644
index 0000000000..6655b8926b
--- /dev/null
+++ b/arch/riscv/kvm/h_ops.c
@@ -0,0 +1,81 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * RISC-V Hypervisor-extension KVM backend operations.
+ */
+#include <linux/kvm_host.h>
+#include <linux/kvm_types.h>
+#include <asm/kvm_gstage.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
+
+static int kvm_h_check_extension(struct kvm *kvm, long ext)
+{
+	switch (ext) {
+	case KVM_CAP_PRE_FAULT_MEMORY:
+	case KVM_CAP_SET_GUEST_DEBUG:
+		return 1;
+	case KVM_CAP_VM_GPA_BITS:
+		if (!kvm)
+			return kvm_riscv_gstage_gpa_bits(kvm_riscv_gstage_max_pgd_levels);
+		return kvm_riscv_gstage_gpa_bits(kvm->arch.pgd_levels);
+	default:
+		return 0;
+	}
+}
+
+const struct kvm_riscv_ops kvm_riscv_h_ops = {
+	.name = "riscv-h",
+	.check_extension = kvm_h_check_extension,
+	.dev_ioctl = kvm_h_dev_ioctl,
+	.enable_virtualization_cpu = kvm_h_enable_virtualization_cpu,
+	.disable_virtualization_cpu = kvm_h_disable_virtualization_cpu,
+	.init_vm = kvm_h_init_vm,
+	.destroy_vm = kvm_h_destroy_vm,
+	.vm_enable_cap = kvm_h_vm_enable_cap,
+	.vm_ioctl = kvm_h_vm_ioctl,
+	.mmu_enable_log_dirty_pt_masked = kvm_h_mmu_enable_log_dirty_pt_masked,
+	.sync_dirty_log = kvm_h_sync_dirty_log,
+	.free_memslot = kvm_h_free_memslot,
+	.memslots_updated = kvm_h_memslots_updated,
+	.flush_shadow_all = kvm_h_flush_shadow_all,
+	.flush_shadow_memslot = kvm_h_flush_shadow_memslot,
+	.commit_memory_region = kvm_h_commit_memory_region,
+	.prepare_memory_region = kvm_h_prepare_memory_region,
+	.pre_fault_allowed = kvm_h_pre_fault_allowed,
+	.vcpu_pre_fault_memory = kvm_h_vcpu_pre_fault_memory,
+	.mmu_ioremap = kvm_h_mmu_ioremap,
+	.mmu_iounmap = kvm_h_mmu_iounmap,
+	.unmap_gfn_range = kvm_h_unmap_gfn_range,
+	.age_gfn = kvm_h_age_gfn,
+	.test_age_gfn = kvm_h_test_age_gfn,
+	.flush_remote_tlbs_range = kvm_h_flush_remote_tlbs_range,
+	.vcpu_precreate = kvm_h_vcpu_precreate,
+	.vcpu_create = kvm_h_vcpu_create,
+	.vcpu_postcreate = kvm_h_vcpu_postcreate,
+	.vcpu_destroy = kvm_h_vcpu_destroy,
+	.vcpu_runnable = kvm_h_vcpu_runnable,
+	.vcpu_in_kernel = kvm_h_vcpu_in_kernel,
+#ifdef CONFIG_GUEST_PERF_EVENTS
+	.vcpu_get_ip = kvm_h_vcpu_get_ip,
+#endif
+	.vcpu_fault = kvm_h_vcpu_fault,
+	.vcpu_unlocked_ioctl = kvm_h_vcpu_unlocked_ioctl,
+	.vcpu_ioctl = kvm_h_vcpu_ioctl,
+	.vcpu_get_sregs = kvm_h_vcpu_get_sregs,
+	.vcpu_set_sregs = kvm_h_vcpu_set_sregs,
+	.vcpu_get_fpu = kvm_h_vcpu_get_fpu,
+	.vcpu_set_fpu = kvm_h_vcpu_set_fpu,
+	.vcpu_translate = kvm_h_vcpu_translate,
+	.vcpu_get_regs = kvm_h_vcpu_get_regs,
+	.vcpu_set_regs = kvm_h_vcpu_set_regs,
+	.vcpu_get_mpstate = kvm_h_vcpu_get_mpstate,
+	.vcpu_set_mpstate = kvm_h_vcpu_set_mpstate,
+	.vcpu_set_guest_debug = kvm_h_vcpu_set_guest_debug,
+	.vcpu_load = kvm_h_vcpu_load,
+	.vcpu_put = kvm_h_vcpu_put,
+	.vcpu_run = kvm_h_vcpu_run,
+	.vcpu_set_interrupt = kvm_h_vcpu_set_interrupt,
+	.vcpu_unset_interrupt = kvm_h_vcpu_unset_interrupt,
+	.vcpu_has_interrupts = kvm_h_vcpu_has_interrupts,
+	.cpu_has_pending_timer = kvm_h_cpu_has_pending_timer,
+};
diff --git a/arch/riscv/kvm/h_ops.h b/arch/riscv/kvm/h_ops.h
new file mode 100644
index 0000000000..ff5bfa12ce
--- /dev/null
+++ b/arch/riscv/kvm/h_ops.h
@@ -0,0 +1,84 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef __KVM_RISCV_H_OPS_H
+#define __KVM_RISCV_H_OPS_H
+
+#include <linux/kvm_host.h>
+#include <linux/kvm_types.h>
+
+long kvm_h_dev_ioctl(struct file *filp,
+			unsigned int ioctl, unsigned long arg);
+int kvm_h_enable_virtualization_cpu(void);
+void kvm_h_disable_virtualization_cpu(void);
+int kvm_h_init_vm(struct kvm *kvm, unsigned long type);
+void kvm_h_destroy_vm(struct kvm *kvm);
+int kvm_h_vm_enable_cap(struct kvm *kvm, struct kvm_enable_cap *cap);
+int kvm_h_vm_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg);
+void kvm_h_mmu_enable_log_dirty_pt_masked(struct kvm *kvm,
+					     struct kvm_memory_slot *slot,
+					     gfn_t gfn_offset,
+					     unsigned long mask);
+void kvm_h_sync_dirty_log(struct kvm *kvm, struct kvm_memory_slot *memslot);
+void kvm_h_free_memslot(struct kvm *kvm, struct kvm_memory_slot *free);
+void kvm_h_memslots_updated(struct kvm *kvm, u64 gen);
+void kvm_h_flush_shadow_all(struct kvm *kvm);
+void kvm_h_flush_shadow_memslot(struct kvm *kvm,
+				   struct kvm_memory_slot *slot);
+void kvm_h_commit_memory_region(struct kvm *kvm,
+				struct kvm_memory_slot *old,
+				const struct kvm_memory_slot *new,
+				enum kvm_mr_change change);
+int kvm_h_prepare_memory_region(struct kvm *kvm,
+				const struct kvm_memory_slot *old,
+				struct kvm_memory_slot *new,
+				enum kvm_mr_change change);
+int kvm_h_pre_fault_allowed(struct kvm_vcpu *vcpu);
+long kvm_h_vcpu_pre_fault_memory(struct kvm_vcpu *vcpu,
+				    struct kvm_pre_fault_memory *range);
+int kvm_h_mmu_ioremap(struct kvm *kvm, gpa_t gpa, phys_addr_t hpa,
+			  unsigned long size, bool writable, bool in_atomic);
+void kvm_h_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long size);
+bool kvm_h_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range);
+bool kvm_h_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range);
+bool kvm_h_test_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range);
+int kvm_h_flush_remote_tlbs_range(struct kvm *kvm, gfn_t gfn, u64 nr_pages);
+int kvm_h_vcpu_precreate(struct kvm *kvm, unsigned int id);
+int kvm_h_vcpu_create(struct kvm_vcpu *vcpu);
+void kvm_h_vcpu_postcreate(struct kvm_vcpu *vcpu);
+void kvm_h_vcpu_destroy(struct kvm_vcpu *vcpu);
+int kvm_h_vcpu_runnable(struct kvm_vcpu *vcpu);
+bool kvm_h_vcpu_in_kernel(struct kvm_vcpu *vcpu);
+#ifdef CONFIG_GUEST_PERF_EVENTS
+unsigned long kvm_h_vcpu_get_ip(struct kvm_vcpu *vcpu);
+#endif
+vm_fault_t kvm_h_vcpu_fault(struct kvm_vcpu *vcpu, struct vm_fault *vmf);
+long kvm_h_vcpu_unlocked_ioctl(struct file *filp, unsigned int ioctl,
+				  unsigned long arg);
+long kvm_h_vcpu_ioctl(struct file *filp,
+			 unsigned int ioctl, unsigned long arg);
+int kvm_h_vcpu_get_sregs(struct kvm_vcpu *vcpu,
+				  struct kvm_sregs *sregs);
+int kvm_h_vcpu_set_sregs(struct kvm_vcpu *vcpu,
+				  struct kvm_sregs *sregs);
+int kvm_h_vcpu_get_fpu(struct kvm_vcpu *vcpu, struct kvm_fpu *fpu);
+int kvm_h_vcpu_set_fpu(struct kvm_vcpu *vcpu, struct kvm_fpu *fpu);
+int kvm_h_vcpu_translate(struct kvm_vcpu *vcpu,
+				  struct kvm_translation *tr);
+int kvm_h_vcpu_get_regs(struct kvm_vcpu *vcpu, struct kvm_regs *regs);
+int kvm_h_vcpu_set_regs(struct kvm_vcpu *vcpu, struct kvm_regs *regs);
+int kvm_h_vcpu_get_mpstate(struct kvm_vcpu *vcpu,
+				    struct kvm_mp_state *mp_state);
+int kvm_h_vcpu_set_mpstate(struct kvm_vcpu *vcpu,
+				    struct kvm_mp_state *mp_state);
+int kvm_h_vcpu_set_guest_debug(struct kvm_vcpu *vcpu,
+					struct kvm_guest_debug *dbg);
+void kvm_h_vcpu_load(struct kvm_vcpu *vcpu, int cpu);
+void kvm_h_vcpu_put(struct kvm_vcpu *vcpu);
+int kvm_h_vcpu_run(struct kvm_vcpu *vcpu);
+int kvm_h_vcpu_set_interrupt(struct kvm_vcpu *vcpu, unsigned int irq);
+int kvm_h_vcpu_unset_interrupt(struct kvm_vcpu *vcpu, unsigned int irq);
+bool kvm_h_vcpu_has_interrupts(struct kvm_vcpu *vcpu, u64 mask);
+int kvm_h_cpu_has_pending_timer(struct kvm_vcpu *vcpu);
+
+extern const struct kvm_riscv_ops kvm_riscv_h_ops;
+
+#endif
diff --git a/arch/riscv/kvm/isa.c b/arch/riscv/kvm/isa.c
index 72e3dc15d2..becaa5bce4 100644
--- a/arch/riscv/kvm/isa.c
+++ b/arch/riscv/kvm/isa.c
@@ -115,6 +115,7 @@ unsigned long kvm_riscv_base2isa_ext(unsigned long base_ext)
 
 	return KVM_RISCV_ISA_EXT_MAX;
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_base2isa_ext);
 
 int __kvm_riscv_isa_check_host(unsigned long kvm_ext, unsigned long *base_ext)
 {
@@ -148,6 +149,7 @@ int __kvm_riscv_isa_check_host(unsigned long kvm_ext, unsigned long *base_ext)
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(__kvm_riscv_isa_check_host);
 
 bool kvm_riscv_isa_enable_allowed(unsigned long ext)
 {
@@ -171,6 +173,7 @@ bool kvm_riscv_isa_enable_allowed(unsigned long ext)
 
 	return true;
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_isa_enable_allowed);
 
 bool kvm_riscv_isa_disable_allowed(unsigned long ext)
 {
@@ -261,3 +264,4 @@ bool kvm_riscv_isa_disable_allowed(unsigned long ext)
 
 	return true;
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_isa_disable_allowed);
diff --git a/arch/riscv/kvm/main.c b/arch/riscv/kvm/main.c
index 0725c8e03c..19024715c9 100644
--- a/arch/riscv/kvm/main.c
+++ b/arch/riscv/kvm/main.c
@@ -10,6 +10,8 @@
 #include <linux/err.h>
 #include <linux/module.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <linux/cpu_pm.h>
 #include <asm/cpufeature.h>
 #include <asm/kvm_mmu.h>
@@ -40,7 +42,7 @@ static void kvm_riscv_setup_vendor_features(void)
 	}
 }
 
-long kvm_arch_dev_ioctl(struct file *filp,
+long kvm_h_dev_ioctl(struct file *filp,
 			unsigned int ioctl, unsigned long arg)
 {
 	return -EINVAL;
@@ -75,7 +77,7 @@ static void kvm_riscv_csr_cleanup(void)
 	kvm_riscv_clear_former_vcpu();
 }
 
-int kvm_arch_enable_virtualization_cpu(void)
+int kvm_h_enable_virtualization_cpu(void)
 {
 	int rc;
 
@@ -91,7 +93,7 @@ int kvm_arch_enable_virtualization_cpu(void)
 	return 0;
 }
 
-void kvm_arch_disable_virtualization_cpu(void)
+void kvm_h_disable_virtualization_cpu(void)
 {
 	kvm_riscv_aia_disable();
 	kvm_riscv_csr_cleanup();
@@ -165,9 +167,13 @@ static int __init riscv_kvm_init(void)
 		return -ENODEV;
 	}
 
+	rc = kvm_riscv_backend_register(&kvm_riscv_h_ops);
+	if (rc)
+		return rc;
+
 	rc = kvm_riscv_nacl_init();
 	if (rc && rc != -ENODEV)
-		return rc;
+		goto err_unregister_backend;
 
 	kvm_riscv_gstage_mode_detect();
 	switch (kvm_riscv_gstage_max_pgd_levels) {
@@ -184,17 +190,15 @@ static int __init riscv_kvm_init(void)
 		str = "Sv57x4";
 		break;
 	default:
-		kvm_riscv_nacl_exit();
-		return -ENODEV;
+		rc = -ENODEV;
+		goto err_exit_nacl;
 	}
 
 	kvm_riscv_gstage_vmid_detect();
 
 	rc = kvm_riscv_aia_init();
-	if (rc && rc != -ENODEV) {
-		kvm_riscv_nacl_exit();
-		return rc;
-	}
+	if (rc && rc != -ENODEV)
+		goto err_exit_nacl;
 
 	kvm_info("hypervisor extension available\n");
 
@@ -263,6 +267,10 @@ static int __init riscv_kvm_init(void)
 		cpu_pm_unregister_notifier(&kvm_riscv_cpu_pm_nb);
 err_teardown:
 	kvm_riscv_teardown();
+err_exit_nacl:
+	kvm_riscv_nacl_exit();
+err_unregister_backend:
+	kvm_riscv_backend_unregister(&kvm_riscv_h_ops);
 	return rc;
 }
 module_init(riscv_kvm_init);
@@ -276,5 +284,9 @@ static void __exit riscv_kvm_exit(void)
 		cpu_pm_unregister_notifier(&kvm_riscv_cpu_pm_nb);
 
 	kvm_riscv_teardown();
+	kvm_riscv_backend_unregister(&kvm_riscv_h_ops);
 }
 module_exit(riscv_kvm_exit);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("RISC-V Hypervisor extension KVM backend");
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index 6b7fd567d8..b79d718b06 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -12,6 +12,8 @@
 #include <linux/uaccess.h>
 #include <linux/vmalloc.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <linux/sched/signal.h>
 #include <asm/kvm_mmu.h>
 #include <asm/kvm_nacl.h>
@@ -37,7 +39,7 @@ static void mmu_wp_memory_region(struct kvm *kvm, int slot)
 		kvm_flush_remote_tlbs_memslot(kvm, memslot);
 }
 
-int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa, phys_addr_t hpa,
+int kvm_h_mmu_ioremap(struct kvm *kvm, gpa_t gpa, phys_addr_t hpa,
 			  unsigned long size, bool writable, bool in_atomic)
 {
 	int ret = 0;
@@ -90,7 +92,7 @@ static void riscv_mmu_resched_rwlock_write(struct kvm *kvm)
 	cond_resched_rwlock_write(&kvm->mmu_lock);
 }
 
-void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long size)
+void kvm_h_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long size)
 {
 	struct kvm_gstage gstage;
 
@@ -159,7 +161,7 @@ static bool mmu_split_huge_pages(struct kvm_gstage *gstage,
 	return flush;
 }
 
-void kvm_arch_mmu_enable_log_dirty_pt_masked(struct kvm *kvm,
+void kvm_h_mmu_enable_log_dirty_pt_masked(struct kvm *kvm,
 					     struct kvm_memory_slot *slot,
 					     gfn_t gfn_offset,
 					     unsigned long mask)
@@ -180,28 +182,28 @@ void kvm_arch_mmu_enable_log_dirty_pt_masked(struct kvm *kvm,
 
 	/*
 	 * Remote TLB flush is not needed here since callers of
-	 * kvm_arch_mmu_enable_log_dirty_pt_masked() already do it.
+	 * kvm_h_mmu_enable_log_dirty_pt_masked() already do it.
 	 */
 }
 
-void kvm_arch_sync_dirty_log(struct kvm *kvm, struct kvm_memory_slot *memslot)
+void kvm_h_sync_dirty_log(struct kvm *kvm, struct kvm_memory_slot *memslot)
 {
 }
 
-void kvm_arch_free_memslot(struct kvm *kvm, struct kvm_memory_slot *free)
+void kvm_h_free_memslot(struct kvm *kvm, struct kvm_memory_slot *free)
 {
 }
 
-void kvm_arch_memslots_updated(struct kvm *kvm, u64 gen)
+void kvm_h_memslots_updated(struct kvm *kvm, u64 gen)
 {
 }
 
-void kvm_arch_flush_shadow_all(struct kvm *kvm)
+void kvm_h_flush_shadow_all(struct kvm *kvm)
 {
 	kvm_riscv_mmu_free_pgd(kvm);
 }
 
-void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
+void kvm_h_flush_shadow_memslot(struct kvm *kvm,
 				   struct kvm_memory_slot *slot)
 {
 	gpa_t gpa = slot->base_gfn << PAGE_SHIFT;
@@ -237,7 +239,7 @@ static void mmu_split_memory_region(struct kvm *kvm, int slot)
 		kvm_flush_remote_tlbs_memslot(kvm, memslot);
 }
 
-void kvm_arch_commit_memory_region(struct kvm *kvm,
+void kvm_h_commit_memory_region(struct kvm *kvm,
 				struct kvm_memory_slot *old,
 				const struct kvm_memory_slot *new,
 				enum kvm_mr_change change)
@@ -256,7 +258,7 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
 	}
 }
 
-int kvm_arch_prepare_memory_region(struct kvm *kvm,
+int kvm_h_prepare_memory_region(struct kvm *kvm,
 				const struct kvm_memory_slot *old,
 				struct kvm_memory_slot *new,
 				enum kvm_mr_change change)
@@ -330,7 +332,7 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
 	return ret;
 }
 
-bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
+bool kvm_h_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 {
 	struct kvm_gstage gstage;
 
@@ -364,12 +366,12 @@ static bool kvm_riscv_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range,
 					  range->end << PAGE_SHIFT, test_only);
 }
 
-bool kvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
+bool kvm_h_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
 {
 	return kvm_riscv_age_gfn(kvm, range, false);
 }
 
-bool kvm_test_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
+bool kvm_h_test_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
 {
 	return kvm_riscv_age_gfn(kvm, range, true);
 }
@@ -751,12 +753,12 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct kvm_memory_slot *memslot,
 	return ret;
 }
 
-int kvm_arch_pre_fault_allowed(struct kvm_vcpu *vcpu)
+int kvm_h_pre_fault_allowed(struct kvm_vcpu *vcpu)
 {
 	return 0;
 }
 
-long kvm_arch_vcpu_pre_fault_memory(struct kvm_vcpu *vcpu,
+long kvm_h_vcpu_pre_fault_memory(struct kvm_vcpu *vcpu,
 				    struct kvm_pre_fault_memory *range)
 {
 	struct kvm_gstage_mapping out_map = { 0 };
diff --git a/arch/riscv/kvm/nacl.c b/arch/riscv/kvm/nacl.c
index 87bcdc0c76..de3e02b59f 100644
--- a/arch/riscv/kvm/nacl.c
+++ b/arch/riscv/kvm/nacl.c
@@ -8,11 +8,17 @@
 #include <asm/kvm_nacl.h>
 
 DEFINE_STATIC_KEY_FALSE(kvm_riscv_nacl_available);
+EXPORT_SYMBOL_GPL(kvm_riscv_nacl_available);
 DEFINE_STATIC_KEY_FALSE(kvm_riscv_nacl_sync_csr_available);
+EXPORT_SYMBOL_GPL(kvm_riscv_nacl_sync_csr_available);
 DEFINE_STATIC_KEY_FALSE(kvm_riscv_nacl_sync_hfence_available);
+EXPORT_SYMBOL_GPL(kvm_riscv_nacl_sync_hfence_available);
 DEFINE_STATIC_KEY_FALSE(kvm_riscv_nacl_sync_sret_available);
+EXPORT_SYMBOL_GPL(kvm_riscv_nacl_sync_sret_available);
 DEFINE_STATIC_KEY_FALSE(kvm_riscv_nacl_autoswap_csr_available);
+EXPORT_SYMBOL_GPL(kvm_riscv_nacl_autoswap_csr_available);
 DEFINE_PER_CPU(struct kvm_riscv_nacl, kvm_riscv_nacl);
+EXPORT_SYMBOL_GPL(kvm_riscv_nacl);
 
 void __kvm_riscv_nacl_hfence(void *shmem,
 			     unsigned long control,
@@ -61,6 +67,7 @@ void __kvm_riscv_nacl_hfence(void *shmem,
 	entp = shmem + SBI_NACL_SHMEM_HFENCE_ENTRY_CONFIG(i);
 	WRITE_ONCE(*entp, cpu_to_lelong(control));
 }
+EXPORT_SYMBOL_GPL(__kvm_riscv_nacl_hfence);
 
 int kvm_riscv_nacl_enable(void)
 {
@@ -80,6 +87,7 @@ int kvm_riscv_nacl_enable(void)
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_nacl_enable);
 
 void kvm_riscv_nacl_disable(void)
 {
@@ -89,6 +97,7 @@ void kvm_riscv_nacl_disable(void)
 	sbi_ecall(SBI_EXT_NACL, SBI_EXT_NACL_SET_SHMEM,
 		  SBI_SHMEM_DISABLE, SBI_SHMEM_DISABLE, 0);
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_nacl_disable);
 
 void kvm_riscv_nacl_exit(void)
 {
@@ -109,7 +118,9 @@ void kvm_riscv_nacl_exit(void)
 		nacl->shmem = NULL;
 		nacl->shmem_phys = 0;
 	}
+	static_branch_disable(&kvm_riscv_nacl_available);
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_nacl_exit);
 
 static long nacl_probe_feature(long feature_id)
 {
@@ -161,3 +172,4 @@ int kvm_riscv_nacl_init(void)
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(kvm_riscv_nacl_init);
diff --git a/arch/riscv/kvm/tlb.c b/arch/riscv/kvm/tlb.c
index cfff35d017..287abf75d6 100644
--- a/arch/riscv/kvm/tlb.c
+++ b/arch/riscv/kvm/tlb.c
@@ -11,6 +11,8 @@
 #include <linux/overflow.h>
 #include <linux/smp.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <asm/cacheflush.h>
 #include <asm/csr.h>
 #include <asm/cpufeature.h>
@@ -550,7 +552,7 @@ void kvm_riscv_hfence_vvma_all(struct kvm *kvm,
 			    KVM_REQ_HFENCE_VVMA_ALL, &data);
 }
 
-int kvm_arch_flush_remote_tlbs_range(struct kvm *kvm, gfn_t gfn, u64 nr_pages)
+int kvm_h_flush_remote_tlbs_range(struct kvm *kvm, gfn_t gfn, u64 nr_pages)
 {
 	kvm_riscv_hfence_gvma_vmid_gpa(kvm, -1UL, 0,
 				       gfn << PAGE_SHIFT, nr_pages << PAGE_SHIFT,
diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
index 1fe48918f5..62c5bac745 100644
--- a/arch/riscv/kvm/vcpu.c
+++ b/arch/riscv/kvm/vcpu.c
@@ -16,6 +16,8 @@
 #include <linux/sched/signal.h>
 #include <linux/fs.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <asm/cacheflush.h>
 #include <asm/kvm_mmu.h>
 #include <asm/kvm_nacl.h>
@@ -37,33 +39,6 @@ void kvm_riscv_clear_former_vcpu(void)
 	__this_cpu_write(kvm_former_vcpu, NULL);
 }
 
-const struct kvm_stats_desc kvm_vcpu_stats_desc[] = {
-	KVM_GENERIC_VCPU_STATS(),
-	STATS_DESC_COUNTER(VCPU, ecall_exit_stat),
-	STATS_DESC_COUNTER(VCPU, wfi_exit_stat),
-	STATS_DESC_COUNTER(VCPU, wrs_exit_stat),
-	STATS_DESC_COUNTER(VCPU, mmio_exit_user),
-	STATS_DESC_COUNTER(VCPU, mmio_exit_kernel),
-	STATS_DESC_COUNTER(VCPU, csr_exit_user),
-	STATS_DESC_COUNTER(VCPU, csr_exit_kernel),
-	STATS_DESC_COUNTER(VCPU, signal_exits),
-	STATS_DESC_COUNTER(VCPU, exits),
-	STATS_DESC_COUNTER(VCPU, instr_illegal_exits),
-	STATS_DESC_COUNTER(VCPU, load_misaligned_exits),
-	STATS_DESC_COUNTER(VCPU, store_misaligned_exits),
-	STATS_DESC_COUNTER(VCPU, load_access_exits),
-	STATS_DESC_COUNTER(VCPU, store_access_exits),
-};
-
-const struct kvm_stats_header kvm_vcpu_stats_header = {
-	.name_size = KVM_STATS_NAME_SIZE,
-	.num_desc = ARRAY_SIZE(kvm_vcpu_stats_desc),
-	.id_offset = sizeof(struct kvm_stats_header),
-	.desc_offset = sizeof(struct kvm_stats_header) + KVM_STATS_NAME_SIZE,
-	.data_offset = sizeof(struct kvm_stats_header) + KVM_STATS_NAME_SIZE +
-		       sizeof(kvm_vcpu_stats_desc),
-};
-
 static void kvm_riscv_vcpu_context_reset(struct kvm_vcpu *vcpu,
 					 bool kvm_sbi_reset)
 {
@@ -103,7 +78,7 @@ static void kvm_riscv_reset_vcpu(struct kvm_vcpu *vcpu, bool kvm_sbi_reset)
 	get_cpu();
 	loaded = (vcpu->cpu != -1);
 	if (loaded)
-		kvm_arch_vcpu_put(vcpu);
+		kvm_h_vcpu_put(vcpu);
 
 	vcpu->arch.last_exit_cpu = -1;
 
@@ -134,11 +109,11 @@ static void kvm_riscv_reset_vcpu(struct kvm_vcpu *vcpu, bool kvm_sbi_reset)
 
 	/* Reset the guest CSRs for hotplug usecase */
 	if (loaded)
-		kvm_arch_vcpu_load(vcpu, smp_processor_id());
+		kvm_h_vcpu_load(vcpu, smp_processor_id());
 	put_cpu();
 }
 
-int kvm_arch_vcpu_precreate(struct kvm *kvm, unsigned int id)
+int kvm_h_vcpu_precreate(struct kvm *kvm, unsigned int id)
 {
 	if (kvm_riscv_aia_initialized(kvm))
 		return -EBUSY;
@@ -146,7 +121,7 @@ int kvm_arch_vcpu_precreate(struct kvm *kvm, unsigned int id)
 	return 0;
 }
 
-int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
+int kvm_h_vcpu_create(struct kvm_vcpu *vcpu)
 {
 	int rc;
 
@@ -200,7 +175,7 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
 	return 0;
 }
 
-void kvm_arch_vcpu_postcreate(struct kvm_vcpu *vcpu)
+void kvm_h_vcpu_postcreate(struct kvm_vcpu *vcpu)
 {
 	/**
 	 * vcpu with id 0 is the designated boot cpu.
@@ -211,7 +186,7 @@ void kvm_arch_vcpu_postcreate(struct kvm_vcpu *vcpu)
 		kvm_riscv_vcpu_power_off(vcpu);
 }
 
-void kvm_arch_vcpu_destroy(struct kvm_vcpu *vcpu)
+void kvm_h_vcpu_destroy(struct kvm_vcpu *vcpu)
 {
 	kvm_riscv_vcpu_sbi_deinit(vcpu);
 
@@ -230,35 +205,35 @@ void kvm_arch_vcpu_destroy(struct kvm_vcpu *vcpu)
 	kvm_riscv_vcpu_free_vector_context(vcpu);
 }
 
-int kvm_cpu_has_pending_timer(struct kvm_vcpu *vcpu)
+int kvm_h_cpu_has_pending_timer(struct kvm_vcpu *vcpu)
 {
 	return kvm_riscv_vcpu_timer_pending(vcpu);
 }
 
-int kvm_arch_vcpu_runnable(struct kvm_vcpu *vcpu)
+int kvm_h_vcpu_runnable(struct kvm_vcpu *vcpu)
 {
-	return (kvm_riscv_vcpu_has_interrupts(vcpu, -1ULL) &&
+	return (kvm_h_vcpu_has_interrupts(vcpu, -1ULL) &&
 		!kvm_riscv_vcpu_stopped(vcpu) && !vcpu->arch.pause);
 }
 
-bool kvm_arch_vcpu_in_kernel(struct kvm_vcpu *vcpu)
+bool kvm_h_vcpu_in_kernel(struct kvm_vcpu *vcpu)
 {
 	return (vcpu->arch.guest_context.sstatus & SR_SPP) ? true : false;
 }
 
 #ifdef CONFIG_GUEST_PERF_EVENTS
-unsigned long kvm_arch_vcpu_get_ip(struct kvm_vcpu *vcpu)
+unsigned long kvm_h_vcpu_get_ip(struct kvm_vcpu *vcpu)
 {
 	return vcpu->arch.guest_context.sepc;
 }
 #endif
 
-vm_fault_t kvm_arch_vcpu_fault(struct kvm_vcpu *vcpu, struct vm_fault *vmf)
+vm_fault_t kvm_h_vcpu_fault(struct kvm_vcpu *vcpu, struct vm_fault *vmf)
 {
 	return VM_FAULT_SIGBUS;
 }
 
-long kvm_arch_vcpu_unlocked_ioctl(struct file *filp, unsigned int ioctl,
+long kvm_h_vcpu_unlocked_ioctl(struct file *filp, unsigned int ioctl,
 				  unsigned long arg)
 {
 	struct kvm_vcpu *vcpu = filp->private_data;
@@ -271,15 +246,15 @@ long kvm_arch_vcpu_unlocked_ioctl(struct file *filp, unsigned int ioctl,
 			return -EFAULT;
 
 		if (irq.irq == KVM_INTERRUPT_SET)
-			return kvm_riscv_vcpu_set_interrupt(vcpu, IRQ_VS_EXT);
+			return kvm_h_vcpu_set_interrupt(vcpu, IRQ_VS_EXT);
 		else
-			return kvm_riscv_vcpu_unset_interrupt(vcpu, IRQ_VS_EXT);
+			return kvm_h_vcpu_unset_interrupt(vcpu, IRQ_VS_EXT);
 	}
 
 	return -ENOIOCTLCMD;
 }
 
-long kvm_arch_vcpu_ioctl(struct file *filp,
+long kvm_h_vcpu_ioctl(struct file *filp,
 			 unsigned int ioctl, unsigned long arg)
 {
 	struct kvm_vcpu *vcpu = filp->private_data;
@@ -326,40 +301,40 @@ long kvm_arch_vcpu_ioctl(struct file *filp,
 	return r;
 }
 
-int kvm_arch_vcpu_ioctl_get_sregs(struct kvm_vcpu *vcpu,
+int kvm_h_vcpu_get_sregs(struct kvm_vcpu *vcpu,
 				  struct kvm_sregs *sregs)
 {
 	return -EINVAL;
 }
 
-int kvm_arch_vcpu_ioctl_set_sregs(struct kvm_vcpu *vcpu,
+int kvm_h_vcpu_set_sregs(struct kvm_vcpu *vcpu,
 				  struct kvm_sregs *sregs)
 {
 	return -EINVAL;
 }
 
-int kvm_arch_vcpu_ioctl_get_fpu(struct kvm_vcpu *vcpu, struct kvm_fpu *fpu)
+int kvm_h_vcpu_get_fpu(struct kvm_vcpu *vcpu, struct kvm_fpu *fpu)
 {
 	return -EINVAL;
 }
 
-int kvm_arch_vcpu_ioctl_set_fpu(struct kvm_vcpu *vcpu, struct kvm_fpu *fpu)
+int kvm_h_vcpu_set_fpu(struct kvm_vcpu *vcpu, struct kvm_fpu *fpu)
 {
 	return -EINVAL;
 }
 
-int kvm_arch_vcpu_ioctl_translate(struct kvm_vcpu *vcpu,
+int kvm_h_vcpu_translate(struct kvm_vcpu *vcpu,
 				  struct kvm_translation *tr)
 {
 	return -EINVAL;
 }
 
-int kvm_arch_vcpu_ioctl_get_regs(struct kvm_vcpu *vcpu, struct kvm_regs *regs)
+int kvm_h_vcpu_get_regs(struct kvm_vcpu *vcpu, struct kvm_regs *regs)
 {
 	return -EINVAL;
 }
 
-int kvm_arch_vcpu_ioctl_set_regs(struct kvm_vcpu *vcpu, struct kvm_regs *regs)
+int kvm_h_vcpu_set_regs(struct kvm_vcpu *vcpu, struct kvm_regs *regs)
 {
 	return -EINVAL;
 }
@@ -430,7 +405,7 @@ void kvm_riscv_vcpu_sync_interrupts(struct kvm_vcpu *vcpu)
 	kvm_riscv_vcpu_timer_sync(vcpu);
 }
 
-int kvm_riscv_vcpu_set_interrupt(struct kvm_vcpu *vcpu, unsigned int irq)
+int kvm_h_vcpu_set_interrupt(struct kvm_vcpu *vcpu, unsigned int irq)
 {
 	unsigned long flags;
 
@@ -458,7 +433,7 @@ int kvm_riscv_vcpu_set_interrupt(struct kvm_vcpu *vcpu, unsigned int irq)
 	return 0;
 }
 
-int kvm_riscv_vcpu_unset_interrupt(struct kvm_vcpu *vcpu, unsigned int irq)
+int kvm_h_vcpu_unset_interrupt(struct kvm_vcpu *vcpu, unsigned int irq)
 {
 	unsigned long flags;
 
@@ -484,7 +459,7 @@ int kvm_riscv_vcpu_unset_interrupt(struct kvm_vcpu *vcpu, unsigned int irq)
 	return 0;
 }
 
-bool kvm_riscv_vcpu_has_interrupts(struct kvm_vcpu *vcpu, u64 mask)
+bool kvm_h_vcpu_has_interrupts(struct kvm_vcpu *vcpu, u64 mask)
 {
 	unsigned long flags;
 	unsigned long ie;
@@ -536,7 +511,7 @@ bool kvm_riscv_vcpu_stopped(struct kvm_vcpu *vcpu)
 	return READ_ONCE(vcpu->arch.mp_state.mp_state) == KVM_MP_STATE_STOPPED;
 }
 
-int kvm_arch_vcpu_ioctl_get_mpstate(struct kvm_vcpu *vcpu,
+int kvm_h_vcpu_get_mpstate(struct kvm_vcpu *vcpu,
 				    struct kvm_mp_state *mp_state)
 {
 	*mp_state = READ_ONCE(vcpu->arch.mp_state);
@@ -544,7 +519,7 @@ int kvm_arch_vcpu_ioctl_get_mpstate(struct kvm_vcpu *vcpu,
 	return 0;
 }
 
-int kvm_arch_vcpu_ioctl_set_mpstate(struct kvm_vcpu *vcpu,
+int kvm_h_vcpu_set_mpstate(struct kvm_vcpu *vcpu,
 				    struct kvm_mp_state *mp_state)
 {
 	int ret = 0;
@@ -573,7 +548,7 @@ int kvm_arch_vcpu_ioctl_set_mpstate(struct kvm_vcpu *vcpu,
 	return ret;
 }
 
-int kvm_arch_vcpu_ioctl_set_guest_debug(struct kvm_vcpu *vcpu,
+int kvm_h_vcpu_set_guest_debug(struct kvm_vcpu *vcpu,
 					struct kvm_guest_debug *dbg)
 {
 	if (dbg->control & KVM_GUESTDBG_ENABLE)
@@ -585,7 +560,7 @@ int kvm_arch_vcpu_ioctl_set_guest_debug(struct kvm_vcpu *vcpu,
 	return 0;
 }
 
-void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
+void kvm_h_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
 {
 	void *nsh;
 	struct kvm_vcpu_csr *csr = &vcpu->arch.guest_csr;
@@ -657,7 +632,7 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
 	vcpu->cpu = cpu;
 }
 
-void kvm_arch_vcpu_put(struct kvm_vcpu *vcpu)
+void kvm_h_vcpu_put(struct kvm_vcpu *vcpu)
 {
 	void *nsh;
 	struct kvm_vcpu_csr *csr = &vcpu->arch.guest_csr;
@@ -812,7 +787,7 @@ static void noinstr kvm_riscv_vcpu_enter_exit(struct kvm_vcpu *vcpu,
 	/*
 	 * We save trap CSRs (such as SEPC, SCAUSE, STVAL, HTVAL, and
 	 * HTINST) here because we do local_irq_enable() after this
-	 * function in kvm_arch_vcpu_ioctl_run() which can result in
+	 * function in kvm_h_vcpu_run() which can result in
 	 * an interrupt immediately after local_irq_enable() and can
 	 * potentially change trap CSRs.
 	 */
@@ -890,7 +865,7 @@ static void noinstr kvm_riscv_vcpu_enter_exit(struct kvm_vcpu *vcpu,
 	kvm_riscv_vcpu_swap_in_host_state(vcpu);
 }
 
-int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
+int kvm_h_vcpu_run(struct kvm_vcpu *vcpu)
 {
 	int ret;
 	struct kvm_cpu_trap trap;
diff --git a/arch/riscv/kvm/vcpu_config.c b/arch/riscv/kvm/vcpu_config.c
index 9b8e4f1f12..545fbf3cd8 100644
--- a/arch/riscv/kvm/vcpu_config.c
+++ b/arch/riscv/kvm/vcpu_config.c
@@ -4,6 +4,8 @@
  */
 
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <asm/kvm_nacl.h>
 
 #define KVM_HEDELEG_DEFAULT	(BIT(EXC_INST_MISALIGNED) | \
diff --git a/arch/riscv/kvm/vcpu_exit.c b/arch/riscv/kvm/vcpu_exit.c
index cab46eb32e..d8d1630fab 100644
--- a/arch/riscv/kvm/vcpu_exit.c
+++ b/arch/riscv/kvm/vcpu_exit.c
@@ -7,6 +7,8 @@
  */
 
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <asm/csr.h>
 #include <asm/insn-def.h>
 #include <asm/kvm_mmu.h>
diff --git a/arch/riscv/kvm/vcpu_fp.c b/arch/riscv/kvm/vcpu_fp.c
index bb11e6757d..aad0eed090 100644
--- a/arch/riscv/kvm/vcpu_fp.c
+++ b/arch/riscv/kvm/vcpu_fp.c
@@ -10,6 +10,8 @@
 #include <linux/errno.h>
 #include <linux/err.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <linux/nospec.h>
 #include <linux/uaccess.h>
 #include <asm/cpufeature.h>
diff --git a/arch/riscv/kvm/vcpu_insn.c b/arch/riscv/kvm/vcpu_insn.c
index af752275c2..5a02b1d6ca 100644
--- a/arch/riscv/kvm/vcpu_insn.c
+++ b/arch/riscv/kvm/vcpu_insn.c
@@ -6,6 +6,8 @@
 
 #include <linux/bitops.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 
 #include <asm/cpufeature.h>
 #include <asm/insn.h>
@@ -67,7 +69,7 @@ static int truly_virtual_insn(struct kvm_vcpu *vcpu, struct kvm_run *run,
  */
 void kvm_riscv_vcpu_wfi(struct kvm_vcpu *vcpu)
 {
-	if (!kvm_arch_vcpu_runnable(vcpu)) {
+	if (!kvm_h_vcpu_runnable(vcpu)) {
 		kvm_vcpu_srcu_read_unlock(vcpu);
 		kvm_vcpu_halt(vcpu);
 		kvm_vcpu_srcu_read_lock(vcpu);
diff --git a/arch/riscv/kvm/vcpu_onereg.c b/arch/riscv/kvm/vcpu_onereg.c
index f16e25098a..4bb64e1c0a 100644
--- a/arch/riscv/kvm/vcpu_onereg.c
+++ b/arch/riscv/kvm/vcpu_onereg.c
@@ -13,6 +13,8 @@
 #include <linux/nospec.h>
 #include <linux/uaccess.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <asm/cacheflush.h>
 #include <asm/cpufeature.h>
 #include <asm/kvm_isa.h>
diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index ea78861909..2a8271c97c 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -11,6 +11,8 @@
 #include <linux/errno.h>
 #include <linux/err.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <linux/nospec.h>
 #include <linux/overflow.h>
 #include <linux/perf/riscv_pmu.h>
@@ -329,7 +331,7 @@ static void kvm_riscv_pmu_overflow(struct perf_event *perf_event,
 	perf_event->hw.sample_period = period;
 
 	set_bit(pmc->idx, kvpmu->pmc_overflown);
-	kvm_riscv_vcpu_set_interrupt(vcpu, IRQ_PMU_OVF);
+	kvm_h_vcpu_set_interrupt(vcpu, IRQ_PMU_OVF);
 
 	rpmu->pmu.start(perf_event, PERF_EF_RELOAD);
 }
diff --git a/arch/riscv/kvm/vcpu_sbi.c b/arch/riscv/kvm/vcpu_sbi.c
index 1c4f874368..8e17f8029e 100644
--- a/arch/riscv/kvm/vcpu_sbi.c
+++ b/arch/riscv/kvm/vcpu_sbi.c
@@ -9,6 +9,8 @@
 #include <linux/errno.h>
 #include <linux/err.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <asm/sbi.h>
 #include <asm/kvm_vcpu_sbi.h>
 
diff --git a/arch/riscv/kvm/vcpu_sbi_base.c b/arch/riscv/kvm/vcpu_sbi_base.c
index 06fdd5f693..e999fffa26 100644
--- a/arch/riscv/kvm/vcpu_sbi_base.c
+++ b/arch/riscv/kvm/vcpu_sbi_base.c
@@ -9,6 +9,8 @@
 #include <linux/errno.h>
 #include <linux/err.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <linux/version.h>
 #include <asm/sbi.h>
 #include <asm/kvm_vcpu_sbi.h>
diff --git a/arch/riscv/kvm/vcpu_sbi_forward.c b/arch/riscv/kvm/vcpu_sbi_forward.c
index 5a3c75eb23..c6f07eac9d 100644
--- a/arch/riscv/kvm/vcpu_sbi_forward.c
+++ b/arch/riscv/kvm/vcpu_sbi_forward.c
@@ -4,6 +4,8 @@
  */
 
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <asm/kvm_vcpu_sbi.h>
 #include <asm/sbi.h>
 
diff --git a/arch/riscv/kvm/vcpu_sbi_fwft.c b/arch/riscv/kvm/vcpu_sbi_fwft.c
index 79a83f1145..91de24679e 100644
--- a/arch/riscv/kvm/vcpu_sbi_fwft.c
+++ b/arch/riscv/kvm/vcpu_sbi_fwft.c
@@ -9,6 +9,8 @@
 #include <linux/errno.h>
 #include <linux/err.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <asm/cpufeature.h>
 #include <asm/sbi.h>
 #include <asm/kvm_vcpu_sbi.h>
diff --git a/arch/riscv/kvm/vcpu_sbi_hsm.c b/arch/riscv/kvm/vcpu_sbi_hsm.c
index 06a15629c2..e2b6861e24 100644
--- a/arch/riscv/kvm/vcpu_sbi_hsm.c
+++ b/arch/riscv/kvm/vcpu_sbi_hsm.c
@@ -9,6 +9,8 @@
 #include <linux/errno.h>
 #include <linux/err.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <linux/wordpart.h>
 #include <asm/sbi.h>
 #include <asm/kvm_vcpu_sbi.h>
diff --git a/arch/riscv/kvm/vcpu_sbi_pmu.c b/arch/riscv/kvm/vcpu_sbi_pmu.c
index a020d979d1..dcba1d129c 100644
--- a/arch/riscv/kvm/vcpu_sbi_pmu.c
+++ b/arch/riscv/kvm/vcpu_sbi_pmu.c
@@ -9,6 +9,8 @@
 #include <linux/errno.h>
 #include <linux/err.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <asm/csr.h>
 #include <asm/sbi.h>
 #include <asm/kvm_vcpu_sbi.h>
diff --git a/arch/riscv/kvm/vcpu_sbi_replace.c b/arch/riscv/kvm/vcpu_sbi_replace.c
index c2f1f7f264..78af505c43 100644
--- a/arch/riscv/kvm/vcpu_sbi_replace.c
+++ b/arch/riscv/kvm/vcpu_sbi_replace.c
@@ -9,6 +9,8 @@
 #include <linux/errno.h>
 #include <linux/err.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <asm/sbi.h>
 #include <asm/kvm_vcpu_timer.h>
 #include <asm/kvm_vcpu_pmu.h>
@@ -78,7 +80,7 @@ static int kvm_sbi_ext_ipi_handler(struct kvm_vcpu *vcpu, struct kvm_run *run,
 			if (!(hmask & (1UL << hart_bit)))
 				continue;
 		}
-		ret = kvm_riscv_vcpu_set_interrupt(tmp, IRQ_VS_SOFT);
+		ret = kvm_h_vcpu_set_interrupt(tmp, IRQ_VS_SOFT);
 		if (ret < 0)
 			break;
 		sentmask |= 1UL << hart_bit;
diff --git a/arch/riscv/kvm/vcpu_sbi_sta.c b/arch/riscv/kvm/vcpu_sbi_sta.c
index ebdd1435ab..b2e911d0ee 100644
--- a/arch/riscv/kvm/vcpu_sbi_sta.c
+++ b/arch/riscv/kvm/vcpu_sbi_sta.c
@@ -6,6 +6,8 @@
 #include <linux/kconfig.h>
 #include <linux/kernel.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <linux/mm.h>
 #include <linux/sizes.h>
 #include <linux/uaccess.h>
diff --git a/arch/riscv/kvm/vcpu_sbi_system.c b/arch/riscv/kvm/vcpu_sbi_system.c
index 6f64a59e5d..298e60cfa1 100644
--- a/arch/riscv/kvm/vcpu_sbi_system.c
+++ b/arch/riscv/kvm/vcpu_sbi_system.c
@@ -4,6 +4,8 @@
  */
 
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <linux/wordpart.h>
 
 #include <asm/kvm_vcpu_sbi.h>
diff --git a/arch/riscv/kvm/vcpu_sbi_v01.c b/arch/riscv/kvm/vcpu_sbi_v01.c
index de544ea3f2..75899714c4 100644
--- a/arch/riscv/kvm/vcpu_sbi_v01.c
+++ b/arch/riscv/kvm/vcpu_sbi_v01.c
@@ -9,6 +9,8 @@
 #include <linux/errno.h>
 #include <linux/err.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <asm/sbi.h>
 #include <asm/kvm_vcpu_timer.h>
 #include <asm/kvm_vcpu_sbi.h>
@@ -44,7 +46,7 @@ static int kvm_sbi_ext_v01_handler(struct kvm_vcpu *vcpu, struct kvm_run *run,
 		ret = kvm_riscv_vcpu_timer_next_event(vcpu, next_cycle);
 		break;
 	case SBI_EXT_0_1_CLEAR_IPI:
-		ret = kvm_riscv_vcpu_unset_interrupt(vcpu, IRQ_VS_SOFT);
+		ret = kvm_h_vcpu_unset_interrupt(vcpu, IRQ_VS_SOFT);
 		break;
 	case SBI_EXT_0_1_SEND_IPI:
 		if (cp->a0) {
@@ -56,13 +58,13 @@ static int kvm_sbi_ext_v01_handler(struct kvm_vcpu *vcpu, struct kvm_run *run,
 				rvcpu = kvm_get_vcpu_by_id(vcpu->kvm, i);
 				if (!rvcpu)
 					continue;
-				ret = kvm_riscv_vcpu_set_interrupt(rvcpu, IRQ_VS_SOFT);
+				ret = kvm_h_vcpu_set_interrupt(rvcpu, IRQ_VS_SOFT);
 				if (ret < 0)
 					break;
 			}
 		} else {
 			kvm_for_each_vcpu(i, rvcpu, kvm) {
-				ret = kvm_riscv_vcpu_set_interrupt(rvcpu, IRQ_VS_SOFT);
+				ret = kvm_h_vcpu_set_interrupt(rvcpu, IRQ_VS_SOFT);
 				if (ret < 0)
 					break;
 			}
diff --git a/arch/riscv/kvm/vcpu_timer.c b/arch/riscv/kvm/vcpu_timer.c
index 79500aa611..89fdb4bf6c 100644
--- a/arch/riscv/kvm/vcpu_timer.c
+++ b/arch/riscv/kvm/vcpu_timer.c
@@ -9,6 +9,8 @@
 #include <linux/errno.h>
 #include <linux/err.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <linux/uaccess.h>
 #include <clocksource/timer-riscv.h>
 #include <asm/delay.h>
@@ -54,7 +56,7 @@ static enum hrtimer_restart kvm_riscv_vcpu_hrtimer_expired(struct hrtimer *h)
 	}
 
 	t->next_set = false;
-	kvm_riscv_vcpu_set_interrupt(vcpu, IRQ_VS_TIMER);
+	kvm_h_vcpu_set_interrupt(vcpu, IRQ_VS_TIMER);
 
 	return HRTIMER_NORESTART;
 }
@@ -94,7 +96,7 @@ static int kvm_riscv_vcpu_update_hrtimer(struct kvm_vcpu *vcpu, u64 ncycles)
 	if (!t->init_done)
 		return -EINVAL;
 
-	kvm_riscv_vcpu_unset_interrupt(vcpu, IRQ_VS_TIMER);
+	kvm_h_vcpu_unset_interrupt(vcpu, IRQ_VS_TIMER);
 
 	delta_ns = kvm_riscv_delta_cycles2ns(ncycles, gt, t);
 	t->next_cycles = ncycles;
diff --git a/arch/riscv/kvm/vcpu_vector.c b/arch/riscv/kvm/vcpu_vector.c
index fefc2857f7..0be5ee3598 100644
--- a/arch/riscv/kvm/vcpu_vector.c
+++ b/arch/riscv/kvm/vcpu_vector.c
@@ -10,6 +10,8 @@
 #include <linux/errno.h>
 #include <linux/err.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <linux/nospec.h>
 #include <linux/uaccess.h>
 #include <asm/cpufeature.h>
diff --git a/arch/riscv/kvm/vm.c b/arch/riscv/kvm/vm.c
index e524983543..bde1b93391 100644
--- a/arch/riscv/kvm/vm.c
+++ b/arch/riscv/kvm/vm.c
@@ -11,24 +11,11 @@
 #include <linux/module.h>
 #include <linux/uaccess.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <asm/kvm_mmu.h>
 
-const struct kvm_stats_desc kvm_vm_stats_desc[] = {
-	KVM_GENERIC_VM_STATS()
-};
-static_assert(ARRAY_SIZE(kvm_vm_stats_desc) ==
-		sizeof(struct kvm_vm_stat) / sizeof(u64));
-
-const struct kvm_stats_header kvm_vm_stats_header = {
-	.name_size = KVM_STATS_NAME_SIZE,
-	.num_desc = ARRAY_SIZE(kvm_vm_stats_desc),
-	.id_offset =  sizeof(struct kvm_stats_header),
-	.desc_offset = sizeof(struct kvm_stats_header) + KVM_STATS_NAME_SIZE,
-	.data_offset = sizeof(struct kvm_stats_header) + KVM_STATS_NAME_SIZE +
-		       sizeof(kvm_vm_stats_desc),
-};
-
-int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
+int kvm_h_init_vm(struct kvm *kvm, unsigned long type)
 {
 	int r;
 
@@ -49,7 +36,7 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 	return 0;
 }
 
-void kvm_arch_destroy_vm(struct kvm *kvm)
+void kvm_h_destroy_vm(struct kvm *kvm)
 {
 	kvm_destroy_vcpus(kvm);
 
@@ -61,164 +48,7 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
 	kvm_mmu_free_memory_cache(&kvm->arch.pgd_split_page_cache);
 }
 
-int kvm_vm_ioctl_irq_line(struct kvm *kvm, struct kvm_irq_level *irql,
-			  bool line_status)
-{
-	if (!irqchip_in_kernel(kvm))
-		return -ENXIO;
-
-	return kvm_riscv_aia_inject_irq(kvm, irql->irq, irql->level);
-}
-
-int kvm_set_msi(struct kvm_kernel_irq_routing_entry *e,
-		struct kvm *kvm, int irq_source_id,
-		int level, bool line_status)
-{
-	struct kvm_msi msi;
-
-	if (!level)
-		return -1;
-
-	msi.address_lo = e->msi.address_lo;
-	msi.address_hi = e->msi.address_hi;
-	msi.data = e->msi.data;
-	msi.flags = e->msi.flags;
-	msi.devid = e->msi.devid;
-
-	return kvm_riscv_aia_inject_msi(kvm, &msi);
-}
-
-static int kvm_riscv_set_irq(struct kvm_kernel_irq_routing_entry *e,
-			     struct kvm *kvm, int irq_source_id,
-			     int level, bool line_status)
-{
-	return kvm_riscv_aia_inject_irq(kvm, e->irqchip.pin, level);
-}
-
-int kvm_riscv_setup_default_irq_routing(struct kvm *kvm, u32 lines)
-{
-	struct kvm_irq_routing_entry *ents;
-	int i, rc;
-
-	ents = kzalloc_objs(*ents, lines);
-	if (!ents)
-		return -ENOMEM;
-
-	for (i = 0; i < lines; i++) {
-		ents[i].gsi = i;
-		ents[i].type = KVM_IRQ_ROUTING_IRQCHIP;
-		ents[i].u.irqchip.irqchip = 0;
-		ents[i].u.irqchip.pin = i;
-	}
-	rc = kvm_set_irq_routing(kvm, ents, lines, 0);
-	kfree(ents);
-
-	return rc;
-}
-
-bool kvm_arch_can_set_irq_routing(struct kvm *kvm)
-{
-	return irqchip_in_kernel(kvm);
-}
-
-int kvm_set_routing_entry(struct kvm *kvm,
-			  struct kvm_kernel_irq_routing_entry *e,
-			  const struct kvm_irq_routing_entry *ue)
-{
-	int r = -EINVAL;
-
-	switch (ue->type) {
-	case KVM_IRQ_ROUTING_IRQCHIP:
-		e->set = kvm_riscv_set_irq;
-		e->irqchip.irqchip = ue->u.irqchip.irqchip;
-		e->irqchip.pin = ue->u.irqchip.pin;
-		if ((e->irqchip.pin >= KVM_IRQCHIP_NUM_PINS) ||
-		    (e->irqchip.irqchip >= KVM_NR_IRQCHIPS))
-			goto out;
-		break;
-	case KVM_IRQ_ROUTING_MSI:
-		e->set = kvm_set_msi;
-		e->msi.address_lo = ue->u.msi.address_lo;
-		e->msi.address_hi = ue->u.msi.address_hi;
-		e->msi.data = ue->u.msi.data;
-		e->msi.flags = ue->flags;
-		e->msi.devid = ue->u.msi.devid;
-		break;
-	default:
-		goto out;
-	}
-	r = 0;
-out:
-	return r;
-}
-
-int kvm_arch_set_irq_inatomic(struct kvm_kernel_irq_routing_entry *e,
-			      struct kvm *kvm, int irq_source_id, int level,
-			      bool line_status)
-{
-	if (!level)
-		return -EWOULDBLOCK;
-
-	switch (e->type) {
-	case KVM_IRQ_ROUTING_MSI:
-		return kvm_set_msi(e, kvm, irq_source_id, level, line_status);
-
-	case KVM_IRQ_ROUTING_IRQCHIP:
-		return kvm_riscv_set_irq(e, kvm, irq_source_id,
-					 level, line_status);
-	}
-
-	return -EWOULDBLOCK;
-}
-
-bool kvm_arch_irqchip_in_kernel(struct kvm *kvm)
-{
-	return irqchip_in_kernel(kvm);
-}
-
-int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
-{
-	int r;
-
-	switch (ext) {
-	case KVM_CAP_IRQCHIP:
-		r = kvm_riscv_aia_available();
-		break;
-	case KVM_CAP_IOEVENTFD:
-	case KVM_CAP_USER_MEMORY:
-	case KVM_CAP_DESTROY_MEMORY_REGION_WORKS:
-	case KVM_CAP_ONE_REG:
-	case KVM_CAP_READONLY_MEM:
-	case KVM_CAP_MP_STATE:
-	case KVM_CAP_IMMEDIATE_EXIT:
-	case KVM_CAP_SET_GUEST_DEBUG:
-	case KVM_CAP_PRE_FAULT_MEMORY:
-		r = 1;
-		break;
-	case KVM_CAP_NR_VCPUS:
-		r = min_t(unsigned int, num_online_cpus(), KVM_MAX_VCPUS);
-		break;
-	case KVM_CAP_MAX_VCPUS:
-		r = KVM_MAX_VCPUS;
-		break;
-	case KVM_CAP_NR_MEMSLOTS:
-		r = KVM_USER_MEM_SLOTS;
-		break;
-	case KVM_CAP_VM_GPA_BITS:
-		if (!kvm)
-			r = kvm_riscv_gstage_gpa_bits(kvm_riscv_gstage_max_pgd_levels);
-		else
-			r = kvm_riscv_gstage_gpa_bits(kvm->arch.pgd_levels);
-		break;
-	default:
-		r = 0;
-		break;
-	}
-
-	return r;
-}
-
-int kvm_vm_ioctl_enable_cap(struct kvm *kvm, struct kvm_enable_cap *cap)
+int kvm_h_vm_enable_cap(struct kvm *kvm, struct kvm_enable_cap *cap)
 {
 	if (cap->flags)
 		return -EINVAL;
@@ -272,7 +102,7 @@ int kvm_vm_ioctl_enable_cap(struct kvm *kvm, struct kvm_enable_cap *cap)
 	}
 }
 
-int kvm_arch_vm_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
+int kvm_h_vm_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
 {
 	return -EINVAL;
 }
diff --git a/arch/riscv/kvm/vmid.c b/arch/riscv/kvm/vmid.c
index c15bdb1dd8..d83ba78d6d 100644
--- a/arch/riscv/kvm/vmid.c
+++ b/arch/riscv/kvm/vmid.c
@@ -13,6 +13,8 @@
 #include <linux/module.h>
 #include <linux/smp.h>
 #include <linux/kvm_host.h>
+#include <asm/kvm_riscv_ops.h>
+#include "h_ops.h"
 #include <asm/csr.h>
 #include <asm/kvm_mmu.h>
 #include <asm/kvm_tlb.h>
diff --git a/virt/kvm/dirty_ring.c b/virt/kvm/dirty_ring.c
index 572b854edf..aa058b82e4 100644
--- a/virt/kvm/dirty_ring.c
+++ b/virt/kvm/dirty_ring.c
@@ -259,6 +259,7 @@ bool kvm_dirty_ring_check_request(struct kvm_vcpu *vcpu)
 
 	return false;
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_dirty_ring_check_request);
 
 struct page *kvm_dirty_ring_get_page(struct kvm_dirty_ring *ring, u32 offset)
 {
diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index be9f4cc6e2..a5f26844fa 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -69,7 +69,6 @@
 
 #include <linux/kvm_dirty_ring.h>
 
-
 /* Worst case buffer size needed for holding an integer. */
 #define ITOA_MAX_LEN 12
 
@@ -274,6 +273,7 @@ bool kvm_make_vcpus_request_mask(struct kvm *kvm, unsigned int req,
 
 	return called;
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_make_vcpus_request_mask);
 
 bool kvm_make_all_cpus_request(struct kvm *kvm, unsigned int req)
 {
@@ -331,6 +331,7 @@ void kvm_flush_remote_tlbs_range(struct kvm *kvm, gfn_t gfn, u64 nr_pages)
 	 */
 	kvm_flush_remote_tlbs(kvm);
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_flush_remote_tlbs_range);
 
 void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
 				   const struct kvm_memory_slot *memslot)
@@ -345,6 +346,7 @@ void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
 	lockdep_assert_held(&kvm->slots_lock);
 	kvm_flush_remote_tlbs_range(kvm, memslot->base_gfn, memslot->npages);
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_flush_remote_tlbs_memslot);
 
 #ifdef KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE
 static inline void *mmu_memory_cache_alloc_obj(struct kvm_mmu_memory_cache *mc,
@@ -401,16 +403,19 @@ int __kvm_mmu_topup_memory_cache(struct kvm_mmu_memory_cache *mc, int capacity,
 	}
 	return 0;
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(__kvm_mmu_topup_memory_cache);
 
 int kvm_mmu_topup_memory_cache(struct kvm_mmu_memory_cache *mc, int min)
 {
 	return __kvm_mmu_topup_memory_cache(mc, KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE, min);
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_mmu_topup_memory_cache);
 
 int kvm_mmu_memory_cache_nr_free_objects(struct kvm_mmu_memory_cache *mc)
 {
 	return mc->nobjs;
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_mmu_memory_cache_nr_free_objects);
 
 void kvm_mmu_free_memory_cache(struct kvm_mmu_memory_cache *mc)
 {
@@ -426,6 +431,7 @@ void kvm_mmu_free_memory_cache(struct kvm_mmu_memory_cache *mc)
 	mc->objects = NULL;
 	mc->capacity = 0;
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_mmu_free_memory_cache);
 
 void *kvm_mmu_memory_cache_alloc(struct kvm_mmu_memory_cache *mc)
 {
@@ -438,6 +444,7 @@ void *kvm_mmu_memory_cache_alloc(struct kvm_mmu_memory_cache *mc)
 	BUG_ON(!p);
 	return p;
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_mmu_memory_cache_alloc);
 #endif
 
 static void kvm_vcpu_init(struct kvm_vcpu *vcpu, struct kvm *kvm, unsigned id)
@@ -1007,7 +1014,6 @@ static umode_t kvm_stats_debugfs_mode(const struct kvm_stats_desc *desc)
 	}
 }
 
-
 static void kvm_destroy_vm_debugfs(struct kvm *kvm)
 {
 	int i;
@@ -2351,7 +2357,6 @@ static int kvm_get_dirty_log_protect(struct kvm *kvm, struct kvm_dirty_log *log)
 	return 0;
 }
 
-
 /**
  * kvm_vm_ioctl_get_dirty_log - get and clear the log of dirty pages in a slot
  * @kvm: kvm instance
@@ -2882,6 +2887,7 @@ unsigned long gfn_to_hva_memslot_prot(struct kvm_memory_slot *slot,
 
 	return hva;
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(gfn_to_hva_memslot_prot);
 
 unsigned long gfn_to_hva_prot(struct kvm *kvm, gfn_t gfn, bool *writable)
 {
@@ -2896,6 +2902,7 @@ unsigned long kvm_vcpu_gfn_to_hva_prot(struct kvm_vcpu *vcpu, gfn_t gfn, bool *w
 
 	return gfn_to_hva_memslot_prot(slot, gfn, writable);
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_vcpu_gfn_to_hva_prot);
 
 static bool kvm_is_ad_tracked_page(struct page *page)
 {
@@ -3684,6 +3691,7 @@ void kvm_sigset_activate(struct kvm_vcpu *vcpu)
 	 */
 	sigprocmask(SIG_SETMASK, &vcpu->sigset, &current->real_blocked);
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_sigset_activate);
 
 void kvm_sigset_deactivate(struct kvm_vcpu *vcpu)
 {
@@ -3693,6 +3701,7 @@ void kvm_sigset_deactivate(struct kvm_vcpu *vcpu)
 	sigprocmask(SIG_SETMASK, &current->real_blocked, NULL);
 	sigemptyset(&current->real_blocked);
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_sigset_deactivate);
 
 static void grow_halt_poll_ns(struct kvm_vcpu *vcpu)
 {
@@ -3788,6 +3797,7 @@ bool kvm_vcpu_block(struct kvm_vcpu *vcpu)
 
 	return waited;
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_vcpu_block);
 
 static inline void update_halt_poll_stats(struct kvm_vcpu *vcpu, ktime_t start,
 					  ktime_t end, bool success)
@@ -6567,6 +6577,7 @@ struct kvm_vcpu * __percpu *kvm_get_running_vcpus(void)
 {
         return &kvm_running_vcpu;
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_get_running_vcpus);
 
 #ifdef CONFIG_GUEST_PERF_EVENTS
 static unsigned int kvm_guest_state(void)
@@ -6610,10 +6621,12 @@ void __kvm_register_perf_callbacks(unsigned int (*pt_intr_handler)(void),
 
 	perf_register_guest_info_callbacks(&kvm_guest_cbs);
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(__kvm_register_perf_callbacks);
 void kvm_unregister_perf_callbacks(void)
 {
 	perf_unregister_guest_info_callbacks(&kvm_guest_cbs);
 }
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_unregister_perf_callbacks);
 #endif
 
 int kvm_init(unsigned vcpu_size, unsigned vcpu_align, struct module *module)
-- 
2.43.0

