Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838662;
	b=uuZa7VG2m/MYeS/IwfbFNo92T/PTPd7oDAu5rysiVgj4FlWlnDZYjKQJeppvuz68n4dU
	 ZO/CSwjVtuL8CfKM0bs3tCSZwQAtpUyLLJbHlKOlSa1Tm1Kc1I04IB58RLWZcl65Oiefz
	 +L/e3EeagcdW2I7ugukw6/upPSy6lzepiS2uMdTWDg+bscp4qHUDg6lo34LScZhf0vsi9
	 nkWl0QUmphtlzhfh1Tmle/1RMSH/l8UqqxmZ+UMjUIQ/JbgmInja+amkKf7xRu6Q8Y7/b
	 dQ31M9eS1LtGYeWvo+MZabhqSEbqmyfz+xWEa1uY2tlbGeRj1/YxJuVWW+1pko/hcKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838662;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wxarFlJBvYxs35RM7FpxIxSD2s/vhgImKQlnq27fNQ4=;
	b=2zYUZEPrWSa/hZdaqFtDrmTGhv6pBgx5g+aYJI6LrGHlVkCtzLCST/ABVQmuTialF55C
	 cny/jb0bqfpNsTb3jUGOu7TGEevy4G/h/ab5vUJEk2Azb/+8VWwrPOPpq60d+x9YimZ2R
	 jFLEwEFQ4o16YdViLaBW0yTBpzGw32Z+jjrJrSLHYTK3VqtFyCv1a9QjO4xeczJjNSmVI
	 ovJ+WzXexFqFyTcz/9/dcDvY7x49lxQtHWbbtdPLL1Zq3N0lEHztt3e0ilE1VnZNC7Rbz
	 Q6vzgshxtAIAqiRPZQ0oREPugoU6wurV4aWiViZdGXG3kHj1ZkFzkDZuKQZ9gzloaZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lingcage.com;
	spf=pass smtp.mailfrom=lingcage.com;
	arc=none smtp.remote-ip=115.124.28.173
Received: from out28-173.mail.aliyun.com (out28-173.mail.aliyun.com [115.124.28.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC217606A685
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC217606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lingcage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lingcage.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00874496-0.00634293-0.984912;FP=9480696757715822334|4|2|7|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=ruoqing.he@lingcage.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kSknxNh_1797838651;
Received: from ubuntu..(mailfrom:ruoqing.he@lingcage.com fp:SMTPD_---.kSknxNh_1797838651 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 15:37:32 +0800
From: Ruoqing He <ruoqing.he@lingcage.com>
To: kvm-riscv@lists.infradead.org
Cc: kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	anup@brainfault.org,
	atish.patra@linux.dev,
	palmer@dabbelt.com,
	andrew.jones@linux.dev,
	Ruoqing He <ruoqing.he@lingcage.com>
Subject: [RFC PATCH 05/10] KVM: riscv: Introduce PVM backend
Date: Mon, 21 Dec 2026 07:36:40 +0000
Message-ID: <20261221073645.3768556-6-ruoqing.he@lingcage.com>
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

Add kvm-pvm.ko to run guests on RISC-V hosts without the H extension.
The backend uses the existing RISC-V KVM VM, vCPU, and ONE_REG UAPI.
Both guest supervisor and user modes run in hardware U-mode.

An S-mode switcher handles guest traps, saves and restores host and
guest FPU state, and emulates S-CSRs, SBI calls, virtual sip/sie
interrupts, and the timer. Also add glue for the shared in-kernel AIA
device code.

Signed-off-by: Ruoqing He <ruoqing.he@lingcage.com>
---
 arch/riscv/kvm/Makefile          |   13 +
 arch/riscv/kvm/pvm/Kconfig       |    7 +-
 arch/riscv/kvm/pvm/asm-offsets.c |   27 +
 arch/riscv/kvm/pvm/host_mmu.c    |   32 +
 arch/riscv/kvm/pvm/ops.c         |  554 ++++++++
 arch/riscv/kvm/pvm/pvm.c         | 2140 ++++++++++++++++++++++++++++++
 arch/riscv/kvm/pvm/pvm.h         |   25 +
 arch/riscv/kvm/pvm/switcher.S    |  313 +++++
 8 files changed, 3108 insertions(+), 3 deletions(-)
 create mode 100644 arch/riscv/kvm/pvm/asm-offsets.c
 create mode 100644 arch/riscv/kvm/pvm/ops.c
 create mode 100644 arch/riscv/kvm/pvm/pvm.c
 create mode 100644 arch/riscv/kvm/pvm/switcher.S

diff --git a/arch/riscv/kvm/Makefile b/arch/riscv/kvm/Makefile
index 091362b64e..5680977a0f 100644
--- a/arch/riscv/kvm/Makefile
+++ b/arch/riscv/kvm/Makefile
@@ -49,4 +49,17 @@ kvm-riscv-h-y += vmid.o
 
 obj-$(CONFIG_KVM_PVM) += kvm-pvm.o
 
+kvm-pvm-y += pvm/ops.o
+kvm-pvm-y += pvm/pvm.o
 kvm-pvm-y += pvm/host_mmu.o
+kvm-pvm-y += pvm/switcher.o
+
+CFLAGS_pvm/asm-offsets.o := -I$(src)/pvm
+AFLAGS_pvm/switcher.o := -I$(obj)/pvm
+
+$(obj)/pvm/switcher.o: $(obj)/pvm/pvm_asm_offsets.h
+
+$(obj)/pvm/pvm_asm_offsets.h: $(obj)/pvm/asm-offsets.s FORCE
+	$(call filechk,offsets,__PVM_ASM_OFFSETS_H__)
+
+targets += pvm/asm-offsets.s pvm/pvm_asm_offsets.h
diff --git a/arch/riscv/kvm/pvm/Kconfig b/arch/riscv/kvm/pvm/Kconfig
index ab08696db2..bde662e87f 100644
--- a/arch/riscv/kvm/pvm/Kconfig
+++ b/arch/riscv/kvm/pvm/Kconfig
@@ -2,8 +2,9 @@ config KVM_PVM
 	tristate "Pagetable-based Virtual Machine (PVM) support (EXPERIMENTAL)"
 	depends on 64BIT && RISCV_SBI && MMU && KVM
 	help
-	  Shadow MMU support for hosting paravirtualized PVM guests on RISC-V
-	  without the hardware Hypervisor (H) extension, using dual Sv39 shadow
-	  page tables, reverse mappings, and 2 MiB shadow leaves.
+	  Support hosting paravirtualized PVM guests on RISC-V without requiring
+	  the hardware Hypervisor (H) extension. Both PVM supervisor and PVM user
+	  execute in U-mode using dual shadow page tables, virtual S-CSR/SBI mediation,
+	  the shared in-kernel AIA irqchip (APLIC + IMSIC), and per-vCPU INTC/timer virtualization.
 
 	  If unsure, say N.
diff --git a/arch/riscv/kvm/pvm/asm-offsets.c b/arch/riscv/kvm/pvm/asm-offsets.c
new file mode 100644
index 0000000000..256f5deaca
--- /dev/null
+++ b/arch/riscv/kvm/pvm/asm-offsets.c
@@ -0,0 +1,27 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/kbuild.h>
+#include <linux/sched.h>
+#include "pvm.h"
+
+int main(void)
+{
+	OFFSET(TASK_TI_CPU_NUM, task_struct, thread_info.cpu);
+	DEFINE(PVM_TF_WORDS, sizeof(struct pvm_trap_frame) / sizeof(unsigned long));
+	DEFINE(PVM_TF_TO_HCTX, offsetof(struct vcpu_pvm, hctx) - offsetof(struct vcpu_pvm, tf));
+	OFFSET(PVM_TF_OFF, vcpu_pvm, tf_ptr);
+	OFFSET(PVM_HCTX_OFF, vcpu_pvm, hctx_ptr);
+	OFFSET(PVM_EXIT_FLAG_OFF, vcpu_pvm, exit_to_host);
+	OFFSET(PVM_HCTX_STACK_TOP, pvm_hart_ctx, stack_top);
+	OFFSET(PVM_HCTX_GP, pvm_hart_ctx, host_gp);
+	OFFSET(PVM_HCTX_TP, pvm_hart_ctx, host_tp);
+	OFFSET(PVM_HCTX_STVEC, pvm_hart_ctx, host_stvec);
+	OFFSET(PVM_HCTX_LOADED_SATP, pvm_hart_ctx, loaded_satp);
+	OFFSET(PVM_HCTX_SIE, pvm_hart_ctx, host_sie);
+	OFFSET(PVM_HCTX_SSCRATCH, pvm_hart_ctx, host_sscratch);
+	OFFSET(PVM_HCTX_SSTATUS, pvm_hart_ctx, host_sstatus);
+	OFFSET(PVM_HCTX_SATP, pvm_hart_ctx, host_satp);
+	OFFSET(PVM_HCTX_SP, pvm_hart_ctx, host_sp);
+	OFFSET(PVM_HCTX_RA, pvm_hart_ctx, host_ra);
+	OFFSET(PVM_HCTX_SREGS, pvm_hart_ctx, host_s);
+	return 0;
+}
diff --git a/arch/riscv/kvm/pvm/host_mmu.c b/arch/riscv/kvm/pvm/host_mmu.c
index a4429864fb..57ff917a52 100644
--- a/arch/riscv/kvm/pvm/host_mmu.c
+++ b/arch/riscv/kvm/pvm/host_mmu.c
@@ -1097,6 +1097,38 @@ unsigned long pvm_active_satp(struct vcpu_pvm *v)
 	return SATP_SV39 | (root >> PAGE_SHIFT);
 }
 
+void pvm_shadow_invlpg_root(struct vcpu_pvm *v, unsigned long root_pa, unsigned long va)
+{
+	unsigned long *pt = (unsigned long *)pvm_pa_to_hva(root_pa);
+	int end_slot = (root_pa == v->user_root_pa) ? 256 : PVM_GUEST_SUP_SLOT_END;
+	unsigned long irqflags;
+	int l;
+
+	/* Never descend into host-aliased PGD slots on a guest TLB flush. */
+	if (((va >> 30) & 0x1ff) >= end_slot)
+		return;
+
+	raw_spin_lock_irqsave(&v->mmu_lock, irqflags);
+	for (l = 2; l > 0; l--) {
+		unsigned int idx = (va >> (12 + 9 * l)) & 0x1ff;
+		unsigned long pte = pt[idx];
+
+		if (!(pte & PVM_PTE_V)) {
+			raw_spin_unlock_irqrestore(&v->mmu_lock, irqflags);
+			return;
+		}
+		if (pte & PVM_PTE_LEAF) {
+			if (l == 1)
+				pvm_zap_l1_slot(v->vcpu.kvm, pt, idx);
+			raw_spin_unlock_irqrestore(&v->mmu_lock, irqflags);
+			return;
+		}
+		pt = (unsigned long *)pvm_pa_to_hva((pte >> 10) << 12);
+	}
+	pvm_zap_l0_slot(v->vcpu.kvm, pt, (va >> 12) & 0x1ff);
+	raw_spin_unlock_irqrestore(&v->mmu_lock, irqflags);
+}
+
 /*
  * Detach each PGD slot under mmu_lock, then free the detached subtree outside
  * the lock so concurrent WP walks or PTE insertions never touch freed pages.
diff --git a/arch/riscv/kvm/pvm/ops.c b/arch/riscv/kvm/pvm/ops.c
new file mode 100644
index 0000000000..4d731f80f3
--- /dev/null
+++ b/arch/riscv/kvm/pvm/ops.c
@@ -0,0 +1,554 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * RISC-V PVM backend operations registered with the generic KVM core.
+ */
+#include <linux/kvm_host.h>
+#include <linux/kvm_types.h>
+#include <linux/mm.h>
+#include <linux/uaccess.h>
+#include <asm/kvm_riscv_ops.h>
+#include "pvm.h"
+
+static int kvm_pvm_vcpu_run(struct kvm_vcpu *vcpu)
+{
+	return pvm_vcpu_run(vcpu);
+}
+/* ---- vCPU lifecycle ---- */
+static int kvm_pvm_vcpu_precreate(struct kvm *kvm, unsigned int id)
+{
+	/* In-kernel AIA allocates per-vCPU IMSIC state at KVM_CREATE_VCPU time */
+	if (kvm_riscv_aia_initialized(kvm))
+		return -EBUSY;
+	return 0;
+}
+
+static int kvm_pvm_vcpu_create(struct kvm_vcpu *vcpu)
+{
+	return pvm_vcpu_init_pvm(vcpu);
+}
+
+static void kvm_pvm_vcpu_postcreate(struct kvm_vcpu *vcpu)
+{
+	struct vcpu_pvm *v = to_pvm(vcpu);
+
+	/* vcpu_idx is valid at postcreate: set boot state and hart ID. */
+	v->hart_id = vcpu->vcpu_idx;
+	v->mp_state = (vcpu->vcpu_idx == 0) ? KVM_MP_STATE_RUNNABLE :
+					     KVM_MP_STATE_UNINITIALIZED;
+}
+
+static void kvm_pvm_vcpu_destroy(struct kvm_vcpu *vcpu)
+{
+	pvm_vcpu_uninit_pvm(vcpu);
+}
+
+static int kvm_pvm_vcpu_runnable(struct kvm_vcpu *vcpu)
+{
+	struct vcpu_pvm *v = to_pvm(vcpu);
+
+	/* Wake blocked vCPUs (idle or stopped) to service shootdowns. */
+	if (READ_ONCE(v->tlb_flush_req) || READ_ONCE(v->mmu_sync_req) ||
+	    READ_ONCE(v->fence_i_req))
+		return 1;
+	if (v->mp_state != KVM_MP_STATE_RUNNABLE)
+		return 0;
+	if (READ_ONCE(v->guest_idle) && !(READ_ONCE(v->v_sip) & READ_ONCE(v->v_sie)))
+		return 0;
+	return 1;
+}
+
+static bool kvm_pvm_vcpu_in_kernel(struct kvm_vcpu *vcpu)
+{
+	return to_pvm(vcpu)->mode == PVM_MODE_SUPERVISOR;
+}
+
+static void kvm_pvm_vcpu_load(struct kvm_vcpu *vcpu, int cpu) {}
+static void kvm_pvm_vcpu_put(struct kvm_vcpu *vcpu) {}
+
+static long kvm_pvm_vcpu_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
+{
+	struct kvm_vcpu *vcpu = filp->private_data;
+	void __user *argp = (void __user *)arg;
+	int r = -ENOIOCTLCMD;
+
+	switch (ioctl) {
+	case KVM_SET_ONE_REG:
+	case KVM_GET_ONE_REG: {
+		struct kvm_one_reg reg;
+
+		if (copy_from_user(&reg, argp, sizeof(reg)))
+			return -EFAULT;
+		if (ioctl == KVM_SET_ONE_REG)
+			return pvm_vcpu_set_reg(vcpu, &reg);
+		return pvm_vcpu_get_reg(vcpu, &reg);
+	}
+	case KVM_GET_REG_LIST: {
+		static const int csr_s[] = {
+			0x100, 0x104, 0x105, 0x140, 0x141, 0x142, 0x143, 0x144, 0x180, 0x106, 0x10a
+		};
+		struct kvm_reg_list __user *user_list = argp;
+		struct kvm_reg_list reg_list;
+		u64 *regs;
+		unsigned int i, n = 0, user_n;
+		int ret = 0;
+
+		if (copy_from_user(&reg_list, user_list, sizeof(reg_list)))
+			return -EFAULT;
+		user_n = reg_list.n;
+		regs = kcalloc(192, sizeof(u64), GFP_KERNEL);
+		if (!regs)
+			return -ENOMEM;
+
+#define ADD_REG(sz, grp, idx) \
+		(regs[n++] = KVM_REG_RISCV | (sz) | (grp) | (idx))
+		ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_CONFIG, KVM_REG_RISCV_CONFIG_REG(isa));
+		ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_CONFIG,
+			KVM_REG_RISCV_CONFIG_REG(satp_mode));
+		ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_CORE, KVM_REG_RISCV_CORE_REG(regs.pc));
+		ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_CORE, KVM_REG_RISCV_CORE_REG(mode));
+		for (i = KVM_REG_RISCV_CORE_REG(regs.ra); i <= KVM_REG_RISCV_CORE_REG(regs.t6); i++)
+			ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_CORE, i);
+		for (i = 0; i < ARRAY_SIZE(csr_s); i++)
+			ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_CSR | KVM_REG_RISCV_CSR_GENERAL,
+				offsetof(struct kvm_riscv_csr, sstatus) /
+				sizeof(unsigned long) + i);
+		if (to_pvm(vcpu)->ssaia) {
+			ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_CSR | KVM_REG_RISCV_CSR_AIA,
+				KVM_REG_RISCV_CSR_AIA_REG(siselect));
+			ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_CSR | KVM_REG_RISCV_CSR_AIA,
+				KVM_REG_RISCV_CSR_AIA_REG(iprio1));
+			ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_CSR | KVM_REG_RISCV_CSR_AIA,
+				KVM_REG_RISCV_CSR_AIA_REG(iprio2));
+		}
+		ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_TIMER, KVM_REG_RISCV_TIMER_REG(frequency));
+		ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_TIMER, KVM_REG_RISCV_TIMER_REG(time));
+		ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_TIMER, KVM_REG_RISCV_TIMER_REG(compare));
+		ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_TIMER, KVM_REG_RISCV_TIMER_REG(state));
+#ifdef CONFIG_FPU
+		for (i = 0; i < 32; i++) {
+			ADD_REG(KVM_REG_SIZE_U32, KVM_REG_RISCV_FP_F, i);
+			ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_FP_D, i);
+		}
+		ADD_REG(KVM_REG_SIZE_U32, KVM_REG_RISCV_FP_F, 32);
+		ADD_REG(KVM_REG_SIZE_U32, KVM_REG_RISCV_FP_D, 32);
+#endif
+		for (i = 0; i < ARRAY_SIZE(pvm_isa_ext_whitelist); i++)
+			ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_ISA_EXT | KVM_REG_RISCV_ISA_SINGLE,
+				pvm_isa_ext_whitelist[i]);
+#undef ADD_REG
+
+		reg_list.n = n;
+		if (copy_to_user(user_list, &reg_list, sizeof(reg_list)))
+			ret = -EFAULT;
+		else if (user_n < n)
+			ret = -E2BIG;
+		else if (copy_to_user(user_list->reg, regs, n * sizeof(u64)))
+			ret = -EFAULT;
+		kfree(regs);
+		return ret;
+	}
+	default:
+		break;
+	}
+	return r;
+}
+
+static int kvm_pvm_vcpu_get_regs(struct kvm_vcpu *vcpu, struct kvm_regs *regs)
+{
+	return -EINVAL;
+}
+static int kvm_pvm_vcpu_set_regs(struct kvm_vcpu *vcpu, struct kvm_regs *regs)
+{
+	return -EINVAL;
+}
+static int kvm_pvm_vcpu_get_sregs(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs)
+{
+	return -EINVAL;
+}
+static int kvm_pvm_vcpu_set_sregs(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs)
+{
+	return -EINVAL;
+}
+static int kvm_pvm_vcpu_get_fpu(struct kvm_vcpu *vcpu, struct kvm_fpu *fpu)
+{
+	return -EINVAL;
+}
+static int kvm_pvm_vcpu_set_fpu(struct kvm_vcpu *vcpu, struct kvm_fpu *fpu)
+{
+	return -EINVAL;
+}
+static int kvm_pvm_vcpu_translate(struct kvm_vcpu *vcpu, struct kvm_translation *tr)
+{
+	return -EOPNOTSUPP;
+}
+
+static int kvm_pvm_vcpu_get_mpstate(struct kvm_vcpu *vcpu, struct kvm_mp_state *mp_state)
+{
+	mp_state->mp_state = to_pvm(vcpu)->mp_state;
+	return 0;
+}
+
+static int kvm_pvm_vcpu_set_mpstate(struct kvm_vcpu *vcpu, struct kvm_mp_state *mp_state)
+{
+	struct vcpu_pvm *v = to_pvm(vcpu);
+	unsigned long sl_flags;
+
+	if (mp_state->mp_state != KVM_MP_STATE_RUNNABLE &&
+	    mp_state->mp_state != KVM_MP_STATE_STOPPED &&
+	    mp_state->mp_state != KVM_MP_STATE_UNINITIALIZED)
+		return -EINVAL;
+	raw_spin_lock_irqsave(&v->sip_lock, sl_flags);
+	if (!v->hsm_starting)
+		/* Pair with HSM hart_start acquiring sip_lock before reading mp_state. */
+		smp_store_release(&v->mp_state, mp_state->mp_state);
+	raw_spin_unlock_irqrestore(&v->sip_lock, sl_flags);
+	if (mp_state->mp_state == KVM_MP_STATE_RUNNABLE)
+		kvm_vcpu_kick(vcpu);
+	return 0;
+}
+
+static int kvm_pvm_vcpu_set_guest_debug(struct kvm_vcpu *vcpu, struct kvm_guest_debug *dbg)
+{
+	return -EOPNOTSUPP;
+}
+
+/* ---- VM lifecycle & ioctls ---- */
+static int kvm_pvm_init_vm(struct kvm *kvm, unsigned long type)
+{
+	struct kvm_pvm_arch *kpvm;
+
+	if (type)
+		return -EINVAL;
+	kpvm = to_kvm_pvm(kvm);
+	kvm->arch.pgd_levels = 3;
+	spin_lock_init(&kpvm->mmu_lock);
+	raw_spin_lock_init(&kpvm->wp_lock);
+	hash_init(kpvm->pt_wp_hash);
+	xa_init(&kpvm->pt_wp_2m);
+	raw_spin_lock_init(&kpvm->pfn_lock);
+	xa_init(&kpvm->pfn_refs);
+	raw_spin_lock_init(&kpvm->rmap_lock);
+	hash_init(kpvm->rmap_hash);
+	hash_init(kpvm->huge_hash);
+	atomic_set(&kpvm->rmap_wp_gen, 0);
+	pvm_reap_init(kvm);
+	atomic_set(&kpvm->shadow_young, 1);
+	INIT_LIST_HEAD(&kpvm->shadow_pages);
+	kvm_riscv_aia_init_vm(kvm);
+	return 0;
+}
+
+static void kvm_pvm_destroy_vm(struct kvm *kvm)
+{
+	struct kvm_pvm_arch *kpvm = to_kvm_pvm(kvm);
+
+	cancel_delayed_work_sync(&kpvm->reap_work);
+	kvm_destroy_vcpus(kvm);
+	pvm_reap_destroy(kvm);
+	pvm_pt_wp_free_all(kvm);
+	kvm_riscv_aia_destroy_vm(kvm);
+}
+
+static int kvm_pvm_check_extension(struct kvm *kvm, long ext)
+{
+	switch (ext) {
+	case KVM_CAP_IOEVENTFD_ANY_LENGTH:
+	case KVM_CAP_IOEVENTFD_NO_LENGTH:
+	case KVM_CAP_IRQFD:
+	case KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2:
+	case KVM_CAP_SIGNAL_MSI:
+		return 1;
+	case KVM_CAP_MAX_VCPU_ID:
+		return KVM_MAX_VCPU_IDS;
+	case KVM_CAP_VM_GPA_BITS:
+		return 41;
+	default:
+		return 0;
+	}
+}
+
+static int kvm_pvm_vm_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
+{
+	return -ENOIOCTLCMD;
+}
+
+static long kvm_pvm_dev_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
+{
+	return -ENOIOCTLCMD;
+}
+
+/* Interrupt pending-bit helpers used by aia_imsic.c in emulated mode */
+static int kvm_pvm_vcpu_set_interrupt(struct kvm_vcpu *vcpu, unsigned int irq)
+{
+	if (irq >= IRQ_LOCAL_MAX)
+		return -EINVAL;
+	set_bit(irq, vcpu->arch.irqs_pending);
+	if (irq == IRQ_VS_EXT) {
+		pvm_vcpu_refresh_sip(to_pvm(vcpu));
+		/*
+		 * IMSIC RMW in the S-mode trap handler runs with
+		 * vcpu->mode == IN_GUEST_MODE on the running vCPU itself;
+		 * kicking ourselves would leave mode stuck at EXITING_GUEST_MODE.
+		 */
+		if (kvm_get_running_vcpu() != vcpu)
+			kvm_vcpu_kick(vcpu);
+	}
+	return 0;
+}
+
+static int kvm_pvm_vcpu_unset_interrupt(struct kvm_vcpu *vcpu, unsigned int irq)
+{
+	if (irq >= IRQ_LOCAL_MAX)
+		return -EINVAL;
+	clear_bit(irq, vcpu->arch.irqs_pending);
+	if (irq == IRQ_VS_EXT) {
+		pvm_vcpu_refresh_sip(to_pvm(vcpu));
+	}
+	return 0;
+}
+
+static bool kvm_pvm_vcpu_has_interrupts(struct kvm_vcpu *vcpu, u64 mask)
+{
+	return !!(READ_ONCE(vcpu->arch.irqs_pending[0]) & mask);
+}
+
+
+
+bool kvm_pvm_aia_initialized(struct kvm *kvm)
+{
+	return kvm_riscv_aia_initialized(kvm);
+}
+
+int kvm_pvm_aia_rmw_imsic(struct kvm_vcpu *vcpu, unsigned long isel,
+			  unsigned long *val, unsigned long new_val,
+			  unsigned long wr_mask)
+{
+	if (!kvm_riscv_aia_initialized(vcpu->kvm) ||
+	    !vcpu->arch.aia_context.imsic_state)
+		return -ENODEV;
+	return kvm_riscv_vcpu_aia_imsic_rmw(vcpu, isel, val, new_val, wr_mask);
+}
+
+void kvm_pvm_aia_vcpu_init(struct kvm_vcpu *vcpu) { kvm_riscv_vcpu_aia_init(vcpu); }
+
+void kvm_pvm_aia_vcpu_deinit(struct kvm_vcpu *vcpu) { kvm_riscv_vcpu_aia_deinit(vcpu); }
+
+int kvm_pvm_aia_get_csr(struct kvm_vcpu *vcpu, unsigned long reg_num, unsigned long *val)
+{
+#ifndef CONFIG_32BIT
+	if (reg_num == KVM_REG_RISCV_CSR_AIA_REG(sieh) ||
+	    reg_num == KVM_REG_RISCV_CSR_AIA_REG(siph) ||
+	    reg_num == KVM_REG_RISCV_CSR_AIA_REG(iprio1h) ||
+	    reg_num == KVM_REG_RISCV_CSR_AIA_REG(iprio2h))
+		return -EINVAL;
+#endif
+	return kvm_riscv_vcpu_aia_get_csr(vcpu, reg_num, val);
+}
+
+int kvm_pvm_aia_set_csr(struct kvm_vcpu *vcpu, unsigned long reg_num, unsigned long val)
+{
+#ifndef CONFIG_32BIT
+	if (reg_num == KVM_REG_RISCV_CSR_AIA_REG(sieh) ||
+	    reg_num == KVM_REG_RISCV_CSR_AIA_REG(siph) ||
+	    reg_num == KVM_REG_RISCV_CSR_AIA_REG(iprio1h) ||
+	    reg_num == KVM_REG_RISCV_CSR_AIA_REG(iprio2h))
+		return -EINVAL;
+#endif
+	return kvm_riscv_vcpu_aia_set_csr(vcpu, reg_num, val);
+}
+
+/* ---- Memory slots & stats ---- */
+static void kvm_pvm_commit_memory_region(struct kvm *kvm,
+				   struct kvm_memory_slot *old,
+				   const struct kvm_memory_slot *new_slot,
+				   enum kvm_mr_change change)
+{
+	if (change != KVM_MR_CREATE)
+		pvm_flush_shadow(kvm);
+}
+
+static int kvm_pvm_prepare_memory_region(struct kvm *kvm, const struct kvm_memory_slot *old,
+				   struct kvm_memory_slot *new, enum kvm_mr_change change)
+{
+	hva_t hva, reg_end, size;
+	bool writable;
+	int ret = 0;
+
+	if (change != KVM_MR_CREATE && change != KVM_MR_MOVE &&
+	    change != KVM_MR_FLAGS_ONLY)
+		return 0;
+	/* PVM Sv39 guest GPA space is 41 bits (2 TiB). */
+	if (new->base_gfn + new->npages > (1ULL << (41 - PAGE_SHIFT)))
+		return -EFAULT;
+
+	hva = new->userspace_addr;
+	size = new->npages << PAGE_SHIFT;
+	reg_end = hva + size;
+	writable = !(new->flags & KVM_MEM_READONLY);
+
+	mmap_read_lock(current->mm);
+	do {
+		struct vm_area_struct *vma = find_vma_intersection(current->mm, hva, reg_end);
+		hva_t vm_end;
+
+		if (!vma)
+			break;
+		if (writable && !(vma->vm_flags & VM_WRITE)) {
+			ret = -EPERM;
+			break;
+		}
+		vm_end = min(reg_end, vma->vm_end);
+		if ((vma->vm_flags & VM_PFNMAP) &&
+		    (new->flags & KVM_MEM_LOG_DIRTY_PAGES)) {
+			ret = -EINVAL;
+			break;
+		}
+		hva = vm_end;
+	} while (hva < reg_end);
+	mmap_read_unlock(current->mm);
+	return ret;
+}
+
+static void kvm_pvm_free_memslot(struct kvm *kvm, struct kvm_memory_slot *slot) {}
+static void kvm_pvm_memslots_updated(struct kvm *kvm, u64 gen) {}
+/*
+ * Publish mmu_sync_req and wait for running vCPUs to reload satp.
+ * Memslot changes additionally rebuild the shadow in commit_memory_region.
+ */
+static void kvm_pvm_flush_shadow_all(struct kvm *kvm)
+{
+	pvm_flush_shadow(kvm);
+}
+static void kvm_pvm_flush_shadow_memslot(struct kvm *kvm, struct kvm_memory_slot *slot)
+{
+	pvm_flush_shadow(kvm);
+}
+static void kvm_pvm_sync_dirty_log(struct kvm *kvm, struct kvm_memory_slot *memslot) {}
+static void kvm_pvm_mmu_enable_log_dirty_pt_masked(struct kvm *kvm, struct kvm_memory_slot *slot,
+					     gfn_t gfn_offset, unsigned long mask)
+{
+	pvm_shadow_wp_range(kvm, slot, gfn_offset, mask);
+}
+
+static int kvm_pvm_flush_remote_tlbs_range(struct kvm *kvm, gfn_t gfn, u64 nr_pages)
+{
+	pvm_request_tlb_sync(kvm);
+	return 0;
+}
+
+static bool kvm_pvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
+{
+	return pvm_age_gfn(kvm, range);
+}
+static bool kvm_pvm_test_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
+{
+	return atomic_read(&to_kvm_pvm(kvm)->shadow_young) != 0;
+}
+static bool kvm_pvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
+{
+	return pvm_unmap_gfn_range(kvm, range);
+}
+static int kvm_pvm_cpu_has_pending_timer(struct kvm_vcpu *vcpu)
+{
+	struct vcpu_pvm *v = to_pvm(vcpu);
+
+	if (READ_ONCE(v->mp_state) != KVM_MP_STATE_RUNNABLE)
+		return 0;
+	return READ_ONCE(v->timer_pending) != 0;
+}
+static vm_fault_t kvm_pvm_vcpu_fault(struct kvm_vcpu *vcpu, struct vm_fault *vmf)
+{
+	return VM_FAULT_SIGBUS;
+}
+
+int kvm_pvm_io_bus_read(struct kvm_vcpu *vcpu, gpa_t addr, int len, void *val)
+{
+	return kvm_io_bus_read(vcpu, KVM_MMIO_BUS, addr, len, val);
+}
+
+void kvm_pvm_vcpu_block(struct kvm_vcpu *vcpu)
+{
+	WRITE_ONCE(vcpu->cpu, raw_smp_processor_id());
+	/*
+	 * Never block with kvm->srcu held: KVM_IOEVENTFD / memslot updates
+	 * call synchronize_srcu_expedited(&kvm->srcu) from other threads.
+	 */
+	kvm_vcpu_srcu_read_unlock(vcpu);
+	kvm_vcpu_block(vcpu);
+	WRITE_ONCE(vcpu->cpu, -1);
+	kvm_vcpu_srcu_read_lock(vcpu);
+}
+
+int kvm_pvm_io_bus_write(struct kvm_vcpu *vcpu, gpa_t addr, int len, const void *val)
+{
+	return kvm_io_bus_write(vcpu, KVM_MMIO_BUS, addr, len, val);
+}
+
+static long kvm_pvm_vcpu_unlocked_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
+{
+	struct kvm_vcpu *vcpu = filp->private_data;
+
+	if (ioctl == KVM_INTERRUPT) {
+		struct kvm_interrupt irq;
+
+		if (copy_from_user(&irq, (void __user *)arg, sizeof(irq)))
+			return -EFAULT;
+		if (irq.irq == KVM_INTERRUPT_SET)
+			return kvm_pvm_vcpu_set_interrupt(vcpu, IRQ_VS_EXT);
+		return kvm_pvm_vcpu_unset_interrupt(vcpu, IRQ_VS_EXT);
+	}
+	return -ENOIOCTLCMD;
+}
+
+static int kvm_pvm_vm_enable_cap(struct kvm *kvm, struct kvm_enable_cap *cap)
+{
+	return -EINVAL;
+}
+
+const struct kvm_riscv_ops kvm_riscv_pvm_ops = {
+	.name = "pvm",
+	.check_extension = kvm_pvm_check_extension,
+	.dev_ioctl = kvm_pvm_dev_ioctl,
+	.vm_ioctl = kvm_pvm_vm_ioctl,
+	.vm_enable_cap = kvm_pvm_vm_enable_cap,
+	.init_vm = kvm_pvm_init_vm,
+	.destroy_vm = kvm_pvm_destroy_vm,
+	.vcpu_precreate = kvm_pvm_vcpu_precreate,
+	.vcpu_create = kvm_pvm_vcpu_create,
+	.vcpu_postcreate = kvm_pvm_vcpu_postcreate,
+	.vcpu_destroy = kvm_pvm_vcpu_destroy,
+	.vcpu_load = kvm_pvm_vcpu_load,
+	.vcpu_put = kvm_pvm_vcpu_put,
+	.vcpu_runnable = kvm_pvm_vcpu_runnable,
+	.vcpu_in_kernel = kvm_pvm_vcpu_in_kernel,
+	.vcpu_run = kvm_pvm_vcpu_run,
+	.vcpu_ioctl = kvm_pvm_vcpu_ioctl,
+	.vcpu_unlocked_ioctl = kvm_pvm_vcpu_unlocked_ioctl,
+	.vcpu_fault = kvm_pvm_vcpu_fault,
+	.vcpu_get_regs = kvm_pvm_vcpu_get_regs,
+	.vcpu_set_regs = kvm_pvm_vcpu_set_regs,
+	.vcpu_get_sregs = kvm_pvm_vcpu_get_sregs,
+	.vcpu_set_sregs = kvm_pvm_vcpu_set_sregs,
+	.vcpu_get_fpu = kvm_pvm_vcpu_get_fpu,
+	.vcpu_set_fpu = kvm_pvm_vcpu_set_fpu,
+	.vcpu_get_mpstate = kvm_pvm_vcpu_get_mpstate,
+	.vcpu_set_mpstate = kvm_pvm_vcpu_set_mpstate,
+	.vcpu_set_guest_debug = kvm_pvm_vcpu_set_guest_debug,
+	.vcpu_translate = kvm_pvm_vcpu_translate,
+	.vcpu_set_interrupt = kvm_pvm_vcpu_set_interrupt,
+	.vcpu_unset_interrupt = kvm_pvm_vcpu_unset_interrupt,
+	.vcpu_has_interrupts = kvm_pvm_vcpu_has_interrupts,
+	.cpu_has_pending_timer = kvm_pvm_cpu_has_pending_timer,
+	.prepare_memory_region = kvm_pvm_prepare_memory_region,
+	.commit_memory_region = kvm_pvm_commit_memory_region,
+	.free_memslot = kvm_pvm_free_memslot,
+	.memslots_updated = kvm_pvm_memslots_updated,
+	.flush_shadow_all = kvm_pvm_flush_shadow_all,
+	.flush_shadow_memslot = kvm_pvm_flush_shadow_memslot,
+	.sync_dirty_log = kvm_pvm_sync_dirty_log,
+	.mmu_enable_log_dirty_pt_masked = kvm_pvm_mmu_enable_log_dirty_pt_masked,
+	.flush_remote_tlbs_range = kvm_pvm_flush_remote_tlbs_range,
+	.unmap_gfn_range = kvm_pvm_unmap_gfn_range,
+	.age_gfn = kvm_pvm_age_gfn,
+	.test_age_gfn = kvm_pvm_test_age_gfn,
+};
diff --git a/arch/riscv/kvm/pvm/pvm.c b/arch/riscv/kvm/pvm/pvm.c
new file mode 100644
index 0000000000..7a174bbbb6
--- /dev/null
+++ b/arch/riscv/kvm/pvm/pvm.c
@@ -0,0 +1,2140 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KVM: RISC-V/PVM: vCPU execution engine (no H-extension).
+ */
+#include <linux/module.h>
+#include <linux/kvm_host.h>
+#include <asm/delay.h>
+#include <asm/kvm_aia.h>
+#include <linux/sched/signal.h>
+#include <linux/hrtimer.h>
+#include <linux/timekeeping.h>
+#include <linux/uaccess.h>
+#include <linux/percpu.h>
+#include <asm/sbi.h>
+#include <asm/kvm_vcpu_timer.h>
+#include <asm/kvm_riscv_ops.h>
+#include "pvm.h"
+
+DEFINE_PER_CPU(struct vcpu_pvm *, pvm_active_vcpu);
+
+static bool pvm_isa_ext_capable(unsigned long idx);
+static int pvm_set_isa_ext_single(struct vcpu_pvm *v, unsigned long idx, unsigned long val);
+
+/* Caller must hold v->sip_lock */
+static void __pvm_vcpu_refresh_sip(struct vcpu_pvm *v)
+{
+	unsigned long sip = v->sw_ssip;
+
+	if (v->timer_pending)
+		sip |= (1UL << 5);
+	if (test_bit(IRQ_VS_EXT, v->vcpu.arch.irqs_pending))
+		sip |= (1UL << 9);
+	v->v_sip = sip;
+}
+
+void pvm_vcpu_refresh_sip(struct vcpu_pvm *v)
+{
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&v->sip_lock, flags);
+	__pvm_vcpu_refresh_sip(v);
+	raw_spin_unlock_irqrestore(&v->sip_lock, flags);
+}
+
+static void pvm_vcpu_set_timer_pending(struct vcpu_pvm *v, bool pending)
+{
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&v->sip_lock, flags);
+	v->timer_pending = pending;
+	__pvm_vcpu_refresh_sip(v);
+	raw_spin_unlock_irqrestore(&v->sip_lock, flags);
+}
+
+static void pvm_vcpu_set_sw_ssip(struct vcpu_pvm *v, unsigned long val)
+{
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&v->sip_lock, flags);
+	v->sw_ssip = val & 0x2UL;
+	__pvm_vcpu_refresh_sip(v);
+	raw_spin_unlock_irqrestore(&v->sip_lock, flags);
+}
+
+static inline unsigned long tf_get(struct pvm_trap_frame *tf, int idx)
+{
+	if (idx == 0)
+		return 0;
+	if (idx == 2)
+		return tf->sp;
+	return ((unsigned long *)tf)[idx == 1 ? 0 : idx - 2];
+}
+
+static inline void tf_set(struct pvm_trap_frame *tf, int idx, unsigned long val)
+{
+	if (idx == 0)
+		return;
+	if (idx == 2) {
+		tf->sp = val;
+		return;
+	}
+	((unsigned long *)tf)[idx == 1 ? 0 : idx - 2] = val;
+}
+
+void pvm_tf_to_regs(struct vcpu_pvm *v)
+{
+	struct pvm_trap_frame *tf = &v->tf;
+	struct user_regs_struct *r = &v->regs;
+
+	r->pc = tf->sepc;
+	r->ra = tf->ra; r->sp = tf->sp; r->gp = tf->gp; r->tp = tf->tp;
+	r->t0 = tf->t0; r->t1 = tf->t1; r->t2 = tf->t2;
+	r->s0 = tf->s0; r->s1 = tf->s1;
+	r->a0 = tf->a0; r->a1 = tf->a1; r->a2 = tf->a2; r->a3 = tf->a3;
+	r->a4 = tf->a4; r->a5 = tf->a5; r->a6 = tf->a6; r->a7 = tf->a7;
+	r->s2 = tf->s2; r->s3 = tf->s3; r->s4 = tf->s4; r->s5 = tf->s5;
+	r->s6 = tf->s6; r->s7 = tf->s7; r->s8 = tf->s8; r->s9 = tf->s9;
+	r->s10 = tf->s10; r->s11 = tf->s11;
+	r->t3 = tf->t3; r->t4 = tf->t4; r->t5 = tf->t5; r->t6 = tf->t6;
+}
+
+static void pvm_regs_to_tf(struct vcpu_pvm *v)
+{
+	struct pvm_trap_frame *tf = &v->tf;
+	struct user_regs_struct *r = &v->regs;
+
+	tf->sepc = r->pc;
+	tf->ra = r->ra; tf->sp = r->sp; tf->gp = r->gp; tf->tp = r->tp;
+	tf->t0 = r->t0; tf->t1 = r->t1; tf->t2 = r->t2;
+	tf->s0 = r->s0; tf->s1 = r->s1;
+	tf->a0 = r->a0; tf->a1 = r->a1; tf->a2 = r->a2; tf->a3 = r->a3;
+	tf->a4 = r->a4; tf->a5 = r->a5; tf->a6 = r->a6; tf->a7 = r->a7;
+	tf->s2 = r->s2; tf->s3 = r->s3; tf->s4 = r->s4; tf->s5 = r->s5;
+	tf->s6 = r->s6; tf->s7 = r->s7; tf->s8 = r->s8; tf->s9 = r->s9;
+	tf->s10 = r->s10; tf->s11 = r->s11;
+	tf->t3 = r->t3; tf->t4 = r->t4; tf->t5 = r->t5; tf->t6 = r->t6;
+	/* Enter U-mode (SPP=0); SPIE=1 so sret enables physical IRQs in U-mode */
+	tf->sstatus = (tf->sstatus & ~(SR_SPP | SR_SIE | SR_FS)) |
+		      SR_SPIE | (v->v_sstatus & SR_FS);
+}
+
+static inline void pvm_sync_host_sie(struct vcpu_pvm *v)
+{
+	/*
+	 * Always keep host timer (STIE) and external (SEIE) interrupts enabled in
+	 * U-mode so the host scheduler and PVM hrtimer can preempt the vCPU.
+	 * Guest interrupt masking is enforced in software by pvm_maybe_inject_irq().
+	 */
+	csr_write(CSR_IE, v->hctx.host_sie | (1UL << 5) | (1UL << 9));
+}
+
+/* ---------------- Virtual timer via host hrtimer ---------------- */
+static enum hrtimer_restart pvm_timer_fn(struct hrtimer *t)
+{
+	struct vcpu_pvm *v = container_of(t, struct vcpu_pvm, timer);
+
+	v->timer_armed = false;
+	pvm_vcpu_set_timer_pending(v, true);
+	kvm_vcpu_kick(&v->vcpu);
+	return HRTIMER_NORESTART;
+}
+
+static void pvm_program_timer(struct vcpu_pvm *v, u64 stime)
+{
+	u64 now, delta_ticks, freq = v->timer_freq ? v->timer_freq : riscv_timebase;
+	u64 ns;
+
+	if (freq < 1000)
+		freq = riscv_timebase ? riscv_timebase : 10000000ULL;
+	hrtimer_cancel(&v->timer);
+	v->v_stimecmp = stime;
+	v->timer_armed = false;
+	/* stimecmp == -1ULL (or wrapped far-future value) disables the timer. */
+	if (stime == -1ULL) {
+		pvm_vcpu_set_timer_pending(v, false);
+		return;
+	}
+	__asm__ volatile("rdtime %0" : "=r"(now));
+	if (stime <= now) {
+		pvm_vcpu_set_timer_pending(v, true);
+		return;
+	}
+	pvm_vcpu_set_timer_pending(v, false);
+	delta_ticks = stime - now;
+	ns = mul_u64_u64_div_u64(delta_ticks, NSEC_PER_SEC, freq);
+	if (!ns)
+		ns = 1;
+	if (ns > KTIME_MAX)
+		ns = KTIME_MAX;
+	v->timer_armed = true;
+	hrtimer_start(&v->timer, ns_to_ktime(ns), HRTIMER_MODE_REL);
+}
+
+/* ---------------- Virtual trap & IRQ injection ---------------- */
+static void pvm_deliver_trap(struct vcpu_pvm *v, unsigned long cause, unsigned long tval)
+{
+	struct pvm_trap_frame *tf = &v->tf;
+	unsigned long spp = (v->mode == PVM_MODE_SUPERVISOR) ? SR_SPP : 0;
+	unsigned long sie = v->v_sstatus & SR_SIE;
+	unsigned long fs = v->v_sstatus & SR_FS;
+
+	v->v_sepc = tf->sepc;
+	v->v_scause = cause;
+	v->v_stval = tval;
+	v->v_sstatus = (v->v_sstatus & ~(SR_SPP | SR_SIE | SR_SPIE | SR_FS)) |
+		       spp | (sie ? SR_SPIE : 0) | fs;
+
+	if (v->mode == PVM_MODE_USER) {
+		v->mode = PVM_MODE_SUPERVISOR;
+		if (v->kernel_dirty || v->sup_synced_satp != v->v_satp)
+			v->kernel_dirty = true;
+	}
+	tf->sepc = ((v->v_stvec & 3UL) == 1 && (cause & (1UL << 63))) ?
+		   ((v->v_stvec & ~3UL) + 4 * (cause & 0xff)) : (v->v_stvec & ~3UL);
+	tf->sstatus = (tf->sstatus & ~(SR_SPP | SR_SIE)) | SR_SPIE;
+}
+
+static int pvm_maybe_inject_irq(struct vcpu_pvm *v)
+{
+	unsigned long pending = v->v_sip & v->v_sie;
+	int bit = -1;
+
+	if (!pending)
+		return 0;
+	if (v->mode == PVM_MODE_SUPERVISOR && !(v->v_sstatus & SR_SIE))
+		return 0;
+
+	if (pending & (1UL << 9))
+		bit = 9;
+	else if (pending & (1UL << 1))
+		bit = 1;
+	else if (pending & (1UL << 5))
+		bit = 5;
+	if (bit < 0)
+		return 0;
+
+	pvm_vcpu_refresh_sip(v);
+	pvm_deliver_trap(v, (1UL << 63) | (unsigned long)bit, 0);
+	return 1;
+}
+
+/* ---------------- Virtual CSRs & privileged instructions ---------------- */
+static unsigned long pvm_vcsr_read(struct vcpu_pvm *v, int csr, int *ok)
+{
+	unsigned long val = 0;
+
+	*ok = 1;
+	switch (csr) {
+	case 0x100:
+		val = (v->v_sstatus & ~SR_SD) |
+		      (((v->v_sstatus & SR_FS) == SR_FS) ? SR_SD : 0);
+		break;
+	case 0x104:
+		val = v->v_sie;
+		break;
+	case 0x105:
+		val = v->v_stvec;
+		break;
+	case 0x106:
+		val = v->v_scounteren;
+		break;
+	case 0x10a:
+		val = v->v_senvcfg;
+		break;
+	case 0x140:
+		val = v->v_sscratch;
+		break;
+	case 0x141:
+		val = v->v_sepc;
+		break;
+	case 0x142:
+		val = v->v_scause;
+		break;
+	case 0x143:
+		val = v->v_stval;
+		break;
+	case 0x144:
+		pvm_vcpu_refresh_sip(v);
+		val = v->v_sip;
+		break;
+	case 0x14d:
+		if (!test_bit(KVM_RISCV_ISA_EXT_SSTC, v->isa_ext))
+			*ok = 0;
+		else
+			val = v->v_stimecmp;
+		break;
+	case 0x180:
+		val = v->v_satp;
+		break;
+	case 0xc00:
+		if (!test_bit(KVM_RISCV_ISA_EXT_ZICNTR, v->isa_ext))
+			*ok = 0;
+		else
+			__asm__ volatile("rdcycle %0" : "=r"(val));
+		break;
+	case 0xc01:
+		if (!test_bit(KVM_RISCV_ISA_EXT_ZICNTR, v->isa_ext))
+			*ok = 0;
+		else
+			__asm__ volatile("rdtime %0" : "=r"(val));
+		break;
+	case 0xc02:
+		if (!test_bit(KVM_RISCV_ISA_EXT_ZICNTR, v->isa_ext))
+			*ok = 0;
+		else
+			__asm__ volatile("rdinstret %0" : "=r"(val));
+		break;
+	case 0xf11:
+	case 0xf12:
+	case 0xf13:
+	case 0xf14:
+		val = 0;
+		break;
+	default:
+		*ok = 0;
+		break;
+	}
+	return val;
+}
+
+static void pvm_vcsr_write(struct vcpu_pvm *v, int csr, unsigned long val, int *ok)
+{
+	*ok = 1;
+	switch (csr) {
+	case 0x100:
+		val &= SR_SIE | SR_SPIE | SR_SPP | SR_FS | SR_XS | SR_SUM | (1UL << 19);
+		if ((v->v_sstatus & SR_SUM) && !(val & SR_SUM) && v->sup_root_pa) {
+			/* SMAP: drop user-half mappings from the supervisor shadow root. */
+			pvm_shadow_clear_guest_range(v, v->sup_root_pa, 256);
+			v->hctx.loaded_satp = 0;
+		}
+		v->v_sstatus = (v->v_sstatus & SR_UXL) | val;
+		break;
+	case 0x104:
+		v->v_sie = val & 0x222;
+		break;
+	case 0x105:
+		v->v_stvec = val & ~2UL;
+		break;
+	case 0x106:
+		v->v_scounteren = val;
+		break;
+	case 0x10a:
+		v->v_senvcfg = val;
+		break;
+	case 0x140:
+		v->v_sscratch = val;
+		break;
+	case 0x141:
+		v->v_sepc = val & ~1UL;
+		break;
+	case 0x142:
+		v->v_scause = val & ((1UL << 63) | 0xffUL);
+		break;
+	case 0x143:
+		v->v_stval = val;
+		break;
+	case 0x144:
+		pvm_vcpu_set_sw_ssip(v, val);
+		break;
+	case 0x14d:
+		if (!test_bit(KVM_RISCV_ISA_EXT_SSTC, v->isa_ext))
+			*ok = 0;
+		else
+			pvm_program_timer(v, val);
+		break;
+	case 0x180: {
+		unsigned long mode = val >> 60;
+
+		if (mode != 0 && mode != 8) {
+			/* Unsupported satp mode is WARL: keep the current value */
+			break;
+		}
+		val &= SATP_SV39 | (0xffffUL << 44) | ((1UL << 44) - 1);
+		if ((v->v_satp ^ val) & (SATP_SV39 | ((1UL << 44) - 1))) {
+			v->kernel_dirty = true;
+			v->user_dirty = true;
+		}
+		v->v_satp = val;
+		break;
+	}
+	default:
+		*ok = 0;
+		break;
+	}
+}
+
+static bool pvm_emulate_priv_insn(struct vcpu_pvm *v, u32 insn)
+{
+	struct pvm_trap_frame *tf = &v->tf;
+	u32 funct3;
+	int rd, rs1;
+
+	if ((insn & 0x7f) != 0x73)
+		return false;
+	funct3 = (insn >> 12) & 7;
+	if (funct3 == 4)
+		return false;
+	if (v->mode == PVM_MODE_USER) {
+		u32 csr = (insn >> 20) & 0xfff;
+		u32 priv = (csr >> 8) & 0x3;
+
+		if (funct3 == 0) {
+			/*
+			 * Only plain U-mode ecall (0x00000073) is allowed from PVM user mode;
+			 * sret / wfi / sfence.vma are virtual illegal instructions here.
+			 */
+			if (insn != 0x00000073)
+				return false;
+		} else if (priv != 0) {
+			/* S-mode or higher CSR access from guest user mode -> virtual #ILL */
+			return false;
+		} else if (csr >= 0xc00 && csr <= 0xc02) {
+			u32 bit = 1U << (csr - 0xc00);
+
+			if (!test_bit(KVM_RISCV_ISA_EXT_ZICNTR, v->isa_ext) ||
+			    !(v->v_scounteren & bit))
+				return false;
+		}
+	}
+	rd = (insn >> 7) & 0x1f;
+	rs1 = (insn >> 15) & 0x1f;
+
+	if (funct3 == 0) {
+		if (insn == 0x10200073) { /* sret */
+			unsigned long old = v->v_sstatus;
+			bool to_user = !(old & SR_SPP);
+			unsigned long new_sie = (old & SR_SPIE) ? SR_SIE : 0;
+
+			v->v_sstatus = (old & ~(SR_SPP | SR_SIE | SR_SPIE)) | SR_SPIE | new_sie;
+			tf->sepc = v->v_sepc;
+			if (to_user) {
+				v->mode = PVM_MODE_USER;
+				if (v->user_dirty) {
+					v->exit_to_host = true;
+					v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+				}
+			}
+			tf->sstatus = (tf->sstatus & ~(SR_SPP | SR_SIE)) | SR_SPIE | new_sie;
+			tf->sstatus &= ~SR_SIE;
+			return true;
+		}
+		if (insn == 0x10500073) { /* wfi */
+			tf->sepc += 4;
+			if (!(v->v_sip & v->v_sie)) {
+				pvm_tf_to_regs(v);
+				v->guest_idle = true;
+				v->exit_to_host = true;
+				v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+			}
+			return true;
+		}
+		if ((insn >> 25) == 0x09) { /* sfence.vma */
+			tf->sepc += 4;
+			v->user_dirty = true;
+			v->kernel_dirty = true;
+			v->exit_to_host = true;
+			v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+			return true;
+		}
+		return false;
+	}
+
+	{
+		int csr = (insn >> 20) & 0xfff, ok = 0;
+		unsigned long old, src, new_val;
+		bool write = true;
+
+		src = (funct3 & 4) ? (unsigned long)rs1 : tf_get(tf, rs1);
+		old = pvm_vcsr_read(v, csr, &ok);
+		if (!ok)
+			return false;
+		switch (funct3 & 3) {
+		case 1:
+			new_val = src;
+			break;
+		case 2:
+			new_val = old | src;
+			if (rs1 == 0)
+				write = false;
+			break;
+		default:
+			new_val = old & ~src;
+			if (rs1 == 0)
+				write = false;
+			break;
+		}
+		if (write) {
+			pvm_vcsr_write(v, csr, new_val, &ok);
+			if (!ok)
+				return false;
+			if (csr == 0x180) {
+				v->user_dirty = true;
+				v->kernel_dirty = true;
+				v->exit_to_host = true;
+				v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+			}
+		}
+		tf_set(tf, rd, old);
+		tf->sepc += 4;
+		return true;
+	}
+}
+
+/* ---------------- Guest SBI virtualization ---------------- */
+static void pvm_handle_sbi(struct vcpu_pvm *v)
+{
+	struct pvm_trap_frame *tf = &v->tf;
+	unsigned long eid = tf->a7, fid = tf->a6;
+	long err = 0, val = 0;
+
+	tf->sepc += 4;
+	switch (eid) {
+	case 0x00:
+		pvm_program_timer(v, tf->a0);
+		break;
+	case 0x54494D45: /* TIME */
+		if (fid != 0) {
+			err = -2;
+			break;
+		}
+		pvm_program_timer(v, tf->a0);
+		break;
+	case 0x03: /* legacy clear_ipi */
+		pvm_vcpu_set_sw_ssip(v, 0);
+		break;
+	/* Legacy console_putchar: forward to VMM debug exit, never raw UART. */
+	case 0x01:
+	case 0x02: /* legacy console_getchar: never steal host M-mode UART RX */
+		err = -2;
+		break;
+	case 0x04:
+		/* Legacy v0.1 send_ipi takes a guest pointer; only v0.2+ sPI is supported. */
+		err = -2;
+		break;
+	case 0x735049: { /* SBI sPI: set virtual SSIP on all harts in mask */
+		unsigned long mask = tf->a0, base = tf->a1;
+		struct kvm_vcpu *tvcpu;
+		unsigned long idx;
+
+		if (fid != 0) {
+			err = -2;
+			break;
+		}
+		if (base != -1UL && base > -BITS_PER_LONG) {
+			err = -3; /* SBI_ERR_INVALID_PARAM */
+			break;
+		}
+		kvm_for_each_vcpu(idx, tvcpu, v->vcpu.kvm) {
+			struct vcpu_pvm *tv = to_pvm(tvcpu);
+			unsigned long hid = tv->hart_id;
+
+			if (base != -1UL &&
+			    (hid < base || hid >= base + BITS_PER_LONG || !(mask & BIT(hid - base))))
+				continue;
+			pvm_vcpu_set_sw_ssip(tv, 0x2UL);
+			if (tv != v)
+				kvm_vcpu_kick(tvcpu);
+		}
+		break;
+	}
+	/* SBI RFENCE: local + synchronous remote shootdown */
+	case 0x05:
+	case 0x06:
+	case 0x52464E43: {
+		unsigned long mask = tf->a0, base = (eid == 0x52464E43) ? tf->a1 : 0;
+		unsigned long fid = (eid == 0x52464E43) ? tf->a6 : (eid == 0x05 ? 0 : 2);
+		bool need_fenci = (fid == 0);
+		struct kvm_vcpu *tvcpu;
+		unsigned long idx;
+
+		if (eid == 0x52464E43 && fid > 6) {
+			tf->a0 = -2;
+			tf->a1 = 0;
+			return;
+		}
+		v->user_dirty = true;
+		v->kernel_dirty = true;
+		bitmap_zero(v->rfence_wait_map, KVM_MAX_VCPUS);
+		kvm_for_each_vcpu(idx, tvcpu, v->vcpu.kvm) {
+			struct vcpu_pvm *tv = to_pvm(tvcpu);
+			unsigned long hid = tv->hart_id;
+			int seq;
+
+			if (tv == v)
+				continue;
+			if (base != -1UL &&
+			    (hid < base || hid >= base + BITS_PER_LONG ||
+			     !(mask & BIT(hid - base))))
+				continue;
+			if (!READ_ONCE(tvcpu->arch.ran_atleast_once)) {
+				/* Never ran: no live U-mode TLB entries or shadow mappings. */
+				tv->kernel_dirty = true;
+				tv->user_dirty = true;
+				continue;
+			}
+			if (need_fenci)
+				WRITE_ONCE(tv->fence_i_req, true);
+			WRITE_ONCE(tv->tlb_flush_req, true);
+			smp_wmb(); /* Pair with smp_rmb() in pvm_service_tlb_flush(). */
+			seq = atomic_inc_return(&tv->tlb_flush_seq);
+			smp_mb(); /* Order request publication before observing state. */
+			/*
+			 * Targets outside KVM_RUN flush their TLB on exit and
+			 * service tlb_flush_req before their next U-mode entry.
+			 */
+			if (!READ_ONCE(tvcpu->wants_to_run))
+				continue;
+			v->rfence_wait_seq[idx] = seq;
+			__set_bit(idx, v->rfence_wait_map);
+			kvm_vcpu_kick(tvcpu);
+		}
+		tf->a0 = 0;
+		tf->a1 = 0;
+		/*
+		 * Wait for acknowledgments in process context (IRQs enabled).
+		 * rfence_wait_map is preserved across -EINTR so the shootdown
+		 * always completes before the guest resumes.
+		 */
+		v->rfence_pending = !bitmap_empty(v->rfence_wait_map, KVM_MAX_VCPUS);
+		v->exit_to_host = true;
+		v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+		return;
+	}
+	case 0x48534D: { /* SBI HSM: hart_start / hart_stop / hart_get_status */
+		struct kvm_vcpu *tvcpu, *target = NULL;
+		unsigned long idx, hid = tf->a0;
+
+		kvm_for_each_vcpu(idx, tvcpu, v->vcpu.kvm) {
+			if (to_pvm(tvcpu)->hart_id == hid) {
+				target = tvcpu;
+				break;
+			}
+		}
+		if (fid == 0) { /* hart_start */
+			struct vcpu_pvm *tv;
+			unsigned long saddr = tf->a1, priv = tf->a2;
+
+			if (!target || target == &v->vcpu) {
+				err = -3; /* SBI_ERR_INVALID_PARAM */
+				break;
+			}
+			tv = to_pvm(target);
+			{
+				unsigned long sl_flags;
+
+				raw_spin_lock_irqsave(&tv->sip_lock, sl_flags);
+				if (tv->mp_state == KVM_MP_STATE_RUNNABLE || tv->hsm_starting) {
+					raw_spin_unlock_irqrestore(&tv->sip_lock, sl_flags);
+					err = -6; /* SBI_ERR_ALREADY_AVAILABLE */
+					break;
+				}
+				tv->hsm_starting = true;
+				raw_spin_unlock_irqrestore(&tv->sip_lock, sl_flags);
+			}
+			if (kvm_is_error_hva(gfn_to_hva(v->vcpu.kvm, saddr >> PAGE_SHIFT))) {
+				unsigned long sl_flags;
+
+				raw_spin_lock_irqsave(&tv->sip_lock, sl_flags);
+				tv->hsm_starting = false;
+				raw_spin_unlock_irqrestore(&tv->sip_lock, sl_flags);
+				err = -4; /* SBI_ERR_INVALID_ADDRESS */
+				break;
+			}
+			/*
+			 * Target is stopped (not in trap context), so cancelling its
+			 * hrtimer cannot deadlock with sip_lock in trap handlers.
+			 */
+			hrtimer_cancel(&tv->timer);
+			{
+				unsigned long sl_flags;
+
+				raw_spin_lock_irqsave(&tv->sip_lock, sl_flags);
+				tv->guest_idle = false;
+				tv->mmio_pending = false;
+				tv->need_gup = false;
+				tv->rfence_pending = false;
+				memset(&tv->regs, 0, sizeof(tv->regs));
+				memset(&tv->fpu, 0, sizeof(tv->fpu));
+				kvm_riscv_vcpu_aia_reset(target);
+				tv->regs.pc = saddr;
+				tv->regs.a0 = hid;
+				tv->regs.a1 = priv;
+				tv->v_satp = 0;
+				tv->v_sie = 0;
+				tv->v_sstatus = SR_SPP;
+				tv->sw_ssip = 0;
+				tv->timer_pending = false;
+				tv->timer_armed = false;
+				tv->mode = PVM_MODE_SUPERVISOR;
+				tv->bare_dropped = false;
+				tv->kernel_dirty = true;
+				tv->user_dirty = true;
+				__pvm_vcpu_refresh_sip(tv); /* sip_lock already held */
+				smp_store_release(&tv->mp_state, KVM_MP_STATE_RUNNABLE);
+				tv->hsm_starting = false;
+				raw_spin_unlock_irqrestore(&tv->sip_lock, sl_flags);
+			}
+			kvm_vcpu_kick(target);
+		} else if (fid == 1) { /* hart_stop */
+			/*
+			 * Publish UNINITIALIZED only after pvm_vcpu_run has saved all
+			 * registers to v->regs, so a concurrent hart_start cannot have
+			 * its new PC/args overwritten by the trap-frame writeback.
+			 */
+			tf->a0 = 0;
+			tf->a1 = 0;
+			v->hsm_stop_req = true;
+			v->exit_to_host = true;
+			v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+			return;
+		} else if (fid == 2) { /* hart_get_status */
+			if (!target)
+				err = -3;
+			else
+				val = (READ_ONCE(to_pvm(target)->mp_state) ==
+				       KVM_MP_STATE_RUNNABLE) ? 0 : 1;
+		} else {
+			err = -2;
+		}
+		break;
+	}
+	case 0x08: /* legacy shutdown */
+		pvm_tf_to_regs(v);
+		v->exit_to_host = true;
+		v->vcpu.run->exit_reason = KVM_EXIT_SYSTEM_EVENT;
+		v->vcpu.run->system_event.type = KVM_SYSTEM_EVENT_SHUTDOWN;
+		v->vcpu.run->system_event.ndata = 0;
+		memset(v->vcpu.run->system_event.data, 0,
+		       sizeof(v->vcpu.run->system_event.data));
+		return;
+	case 0x53525354: /* SRST */
+		if (fid != 0) {
+			err = -2;
+			break;
+		}
+		pvm_tf_to_regs(v);
+		v->exit_to_host = true;
+		v->vcpu.run->exit_reason = KVM_EXIT_SYSTEM_EVENT;
+		v->vcpu.run->system_event.type = (tf->a0 == 0) ?
+			KVM_SYSTEM_EVENT_SHUTDOWN : KVM_SYSTEM_EVENT_RESET;
+		v->vcpu.run->system_event.ndata = 0;
+		memset(v->vcpu.run->system_event.data, 0,
+		       sizeof(v->vcpu.run->system_event.data));
+		return;
+	case 0x10: /* BASE */
+		if (fid == 0)
+			val = 2; /* SBI spec version 0.2: (0 << 24) | 2 */
+		else if (fid == 1)
+			val = 1;
+		else if (fid == 2)
+			val = 1;
+		else if (fid == 3)
+			val = (tf->a0 == 0x10 || tf->a0 == 0x54494D45 ||
+			       tf->a0 == 0x735049 || tf->a0 == 0x52464E43 ||
+			       tf->a0 == 0x53525354 || tf->a0 == 0x48534D);
+		break;
+	default:
+		err = -2;
+		break;
+	}
+	tf->a0 = (unsigned long)err;
+	tf->a1 = (unsigned long)val;
+}
+
+/* ---------------- MMIO decode & KVM_EXIT_MMIO ---------------- */
+static int pvm_exit_mmio(struct vcpu_pvm *v, unsigned long gpa, bool is_write)
+{
+	struct pvm_trap_frame *tf = &v->tf;
+	unsigned long insn_pa, insn_hva;
+	u32 insn = 0;
+	u16 h0;
+	int len = 0, reg = -1, insn_len = 4;
+	bool sign_ext = false;
+	u64 data = 0;
+
+	insn_pa = pvm_guest_walk(v, tf->sepc, NULL, NULL);
+	if (insn_pa == PVM_INVALID_GPA)
+		return -EFAULT;
+	if (pvm_gpa_to_hva(v, insn_pa, &insn_hva, false))
+		return -EFAULT;
+
+	h0 = *(u16 *)insn_hva;
+	if ((h0 & 3) != 3) {
+		insn = h0;
+		insn_len = 2;
+		/* Compressed loads/stores (register set x8..x15) */
+		switch (h0 & 0xe003) {
+		case 0x4000:
+			len = 4;
+			reg = 8 + ((h0 >> 2) & 7);
+			sign_ext = true;
+			break;
+			/* c.lw rd'[4:2] */
+		case 0x6000:
+			len = 8;
+			reg = 8 + ((h0 >> 2) & 7);
+			break;
+			/* c.ld rd'[4:2] */
+		case 0xc000:
+			len = 4;
+			reg = 8 + ((h0 >> 2) & 7);
+			is_write = true;
+			break;
+			/* c.sw rs2'[4:2] */
+		case 0xe000:
+			len = 8;
+			reg = 8 + ((h0 >> 2) & 7);
+			is_write = true;
+			break;
+			/* c.sd rs2'[4:2] */
+		case 0x4002:
+			len = 4;
+			reg = (h0 >> 7) & 0x1f;
+			if (!reg)
+				return -EOPNOTSUPP;
+			sign_ext = true;
+			break;
+			/* c.lwsp */
+		case 0x6002:
+			len = 8;
+			reg = (h0 >> 7) & 0x1f;
+			if (!reg)
+				return -EOPNOTSUPP;
+			break;
+			/* c.ldsp */
+		case 0xc002:
+			len = 4;
+			reg = (h0 >> 2) & 0x1f;
+			is_write = true;
+			break;
+			/* c.swsp */
+		case 0xe002:
+			len = 8;
+			reg = (h0 >> 2) & 0x1f;
+			is_write = true;
+			break;
+			/* c.sdsp */
+		default:
+			return -EOPNOTSUPP;
+		}
+	} else {
+		unsigned long hva_hi;
+		u16 h1;
+
+		if (pvm_gpa_to_hva(v, insn_pa + 2, &hva_hi, false))
+			return -EFAULT;
+		h1 = *(u16 *)hva_hi;
+		insn = (u32)h0 | ((u32)h1 << 16);
+		if ((insn & 0x7f) == 0x03) { /* LOAD */
+			reg = (insn >> 7) & 0x1f;
+			switch ((insn >> 12) & 7) {
+			case 0:
+				len = 1;
+				sign_ext = true;
+				break;
+			case 1:
+				len = 2;
+				sign_ext = true;
+				break;
+			case 2:
+				len = 4;
+				sign_ext = true;
+				break;
+			case 3:
+				len = 8;
+				break;
+			case 4:
+				len = 1;
+				break;
+			case 5:
+				len = 2;
+				break;
+			case 6:
+				len = 4;
+				break;
+			default:
+				return -EOPNOTSUPP;
+			}
+		} else if ((insn & 0x7f) == 0x23) { /* STORE */
+			is_write = true;
+			reg = (insn >> 20) & 0x1f;
+			switch ((insn >> 12) & 7) {
+			case 0:
+				len = 1;
+				break;
+			case 1:
+				len = 2;
+				break;
+			case 2:
+				len = 4;
+				break;
+			case 3:
+				len = 8;
+				break;
+			default:
+				return -EOPNOTSUPP;
+			}
+		} else {
+			return -EOPNOTSUPP;
+		}
+	}
+
+	if (is_write) {
+		u64 wdata = tf_get(tf, reg);
+
+		if (kvm_pvm_io_bus_write(&v->vcpu, gpa, len, &wdata) == 0) {
+			tf->sepc += insn_len;
+			return 0;
+		}
+	} else {
+		u64 rdata = 0;
+
+		if (kvm_pvm_io_bus_read(&v->vcpu, gpa, len, &rdata) == 0) {
+			if (sign_ext) {
+				if (len == 1)
+					rdata = (s64)(s8)rdata;
+				else if (len == 2)
+					rdata = (s64)(s16)rdata;
+				else if (len == 4)
+					rdata = (s64)(s32)rdata;
+			}
+			tf_set(tf, reg, rdata);
+			tf->sepc += insn_len;
+			return 0;
+		}
+	}
+
+	pvm_tf_to_regs(v);
+	v->vcpu.run->exit_reason = KVM_EXIT_MMIO;
+	v->vcpu.run->mmio.phys_addr = gpa;
+	v->vcpu.run->mmio.len = len;
+	v->vcpu.run->mmio.is_write = is_write ? 1 : 0;
+
+	if (is_write) {
+		data = tf_get(tf, reg);
+		memcpy(v->vcpu.run->mmio.data, &data, len);
+		v->mmio_pending = false;
+		tf->sepc += insn_len;
+		pvm_tf_to_regs(v);
+	} else {
+		v->mmio_pending = true;
+		v->mmio_rd = reg;
+		v->mmio_len = len;
+		v->mmio_sign_ext = sign_ext;
+		v->mmio_pc_next = tf->sepc + insn_len;
+	}
+	v->exit_to_host = true;
+	return 0;
+}
+
+struct pvm_fault_map_req {
+	unsigned long va, gpa, hpa, pte, mmu_seq, scause;
+	bool is_user_page;
+	int level;
+};
+
+static int pvm_install_fault_mapping(struct vcpu_pvm *v, const struct pvm_fault_map_req *r);
+
+/* ---------------- Shadow fault resolution ---------------- */
+static int pvm_resolve_fault(struct vcpu_pvm *v)
+{
+	struct pvm_trap_frame *tf = &v->tf;
+	unsigned long va = tf->stval, pte = 0, gpa, page_gpa, hpa = 0;
+	int level = 0;
+	bool is_user_page;
+
+	kvm_pfn_t pfn;
+
+	v->fault_write = (tf->scause == 15);
+	gpa = pvm_guest_walk(v, va, &pte, &level);
+	if (gpa == PVM_INVALID_GPA) {
+		/* Guest page-table page itself may need process-context fault-in */
+		if (v->need_gup) {
+			v->fault_pte = 0;
+			return 1;
+		}
+		return 0; /* genuine guest fault */
+	}
+	if (tf->scause == 15 && !(pte & PVM_PTE_W))
+		return 0;
+	if (tf->scause == 13 && !(pte & PVM_PTE_R) &&
+	    !((pte & PVM_PTE_X) && (v->v_sstatus & (1UL << 19))))
+		return 0;
+	if (tf->scause == 12 && !(pte & PVM_PTE_X))
+		return 0;
+	/*
+	 * Read and instruction-fetch faults pin the host page without
+	 * FOLL_WRITE. Install the shadow PTE read-only so the first guest
+	 * store faults back here and pins with FOLL_WRITE, resolving host
+	 * COW or KSM sharing before the guest can write to the page.
+	 */
+	if (tf->scause != 15)
+		pte &= ~PVM_PTE_W;
+
+	is_user_page = !!(pte & PVM_PTE_U);
+	/* Guest U-mode cannot access supervisor (PTE_U=0) pages. */
+	if (v->mode == PVM_MODE_USER && !is_user_page)
+		return 0;
+	/*
+	 * SMEP: guest supervisor must never execute a PTE_U page. Data loads
+	 * and stores to PTE_U pages from S-mode require sstatus.SUM because
+	 * sup_root maps both halves with physical PTE_U=1.
+	 */
+	if (v->mode == PVM_MODE_SUPERVISOR && is_user_page) {
+		if (tf->scause == 12)
+			return 0;
+		if ((tf->scause == 13 || tf->scause == 15) && !(v->v_sstatus & SR_SUM))
+			return 0;
+	}
+	if (!pvm_guest_va_ok(va, is_user_page))
+		return 0;
+
+	page_gpa = gpa & ~(PAGE_SIZE - 1);
+	if (tf->scause == 15 && (pte & PVM_PTE_W)) {
+		gfn_t gfn = page_gpa >> PAGE_SHIFT;
+
+		/*
+		 * Guest is modifying a write-protected guest page-table page:
+		 * temporarily unprotect it; the subsequent sfence.vma
+		 * (INVLPG/TLB_FLUSH) invalidates any stale shadow entries.
+		 */
+		if (pvm_pt_wp_check(v->vcpu.kvm, gfn))
+			pvm_pt_wp_unmark(v->vcpu.kvm, gfn);
+		if (pvm_gfn_needs_dirty_wp(v, gfn))
+			mark_page_dirty(v->vcpu.kvm, gfn);
+	}
+	if (pvm_pt_wp_check(v->vcpu.kvm, page_gpa >> PAGE_SHIFT) ||
+	    pvm_gfn_needs_dirty_wp(v, page_gpa >> PAGE_SHIFT))
+		pte &= ~PVM_PTE_W;
+	if (pvm_gfn_is_readonly(v, page_gpa >> PAGE_SHIFT)) {
+		pte &= ~PVM_PTE_W;
+		/* Guest store to a read-only memslot: emulate as MMIO write */
+		if (tf->scause == 15) {
+			if (pvm_exit_mmio(v, gpa, true) == 0)
+				return 1;
+			return v->exit_to_host ? 1 : 0;
+		}
+	}
+	{
+		unsigned long mmu_seq = READ_ONCE(v->vcpu.kvm->mmu_invalidate_seq);
+		int r = pvm_gfn_to_pfn_atomic(v, page_gpa >> PAGE_SHIFT, tf->scause == 15, &pfn);
+
+		if (r == -EAGAIN)
+			return 1; /* will fault in process context and retry */
+		if (r) {
+			/* MMIO GPA: exit to userspace VMM */
+			if (pvm_exit_mmio(v, gpa, tf->scause == 15) == 0)
+				return 1;
+			return v->exit_to_host ? 1 : 0;
+		}
+		hpa = pfn << PAGE_SHIFT;
+		v->fault_mmu_seq = mmu_seq;
+	}
+
+	{
+		struct pvm_fault_map_req r = {
+			.va = va, .gpa = gpa, .hpa = hpa, .pte = pte,
+			.mmu_seq = v->fault_mmu_seq, .scause = tf->scause,
+			.is_user_page = is_user_page, .level = level,
+		};
+
+		if (pvm_install_fault_mapping(v, &r) != -EBUSY)
+			return 1;
+	}
+	/*
+	 * kvm->mmu_lock is contended by an mmu_notifier / dirty-log caller that
+	 * may be waiting for this CPU's IPI acknowledgement: defer to process
+	 * context so IRQs are re-enabled before blocking on kvm->mmu_lock.
+	 */
+	v->pending_map = true;
+	v->pm_is_user_page = is_user_page;
+	v->pm_scause = tf->scause;
+	v->pm_va = va;
+	v->pm_gpa = gpa;
+	v->pm_hpa = hpa;
+	v->pm_pte = pte;
+	v->pm_mmu_seq = v->fault_mmu_seq;
+	v->pm_level = level;
+	pvm_tf_to_regs(v);
+	v->exit_to_host = true;
+	v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+	return 1;
+}
+
+/*
+ * Install shadow PTE(s) for a resolved guest fault. Acquires kvm->mmu_lock
+ * via spin_trylock when called from IRQ-off trap context (returning
+ * -EBUSY on contention so the caller defers to process context).
+ */
+static int pvm_install_fault_mapping(struct vcpu_pvm *v, const struct pvm_fault_map_req *r)
+{
+	unsigned long va = r->va, gpa = r->gpa, hpa = r->hpa, pte = r->pte;
+	unsigned long page_gpa = gpa & ~(PAGE_SIZE - 1);
+	unsigned long tf_scause = r->scause;
+	bool is_user_page = r->is_user_page;
+	int level = r->level;
+	int rc1 = 0, rc2 = 0;
+
+	v->fault_mmu_seq = r->mmu_seq;
+	/*
+	 * Never install a read-only 2M leaf for a store fault if other pages in
+	 * the 2M block still require WP (guest PT pages or clean dirty-log
+	 * pages); the same store would fault again right away.
+	 */
+	if (level >= 1 &&
+	    !(tf_scause == 15 && (pvm_gfn_is_readonly(v, page_gpa >> PAGE_SHIFT) ||
+				  pvm_huge_range_needs_wp(v, gpa >> PAGE_SHIFT)))) {
+		int hrc = pvm_try_map_huge_roots(v, va, gpa, pte, is_user_page, r->mmu_seq);
+
+		if (hrc == -EBUSY)
+			return -EBUSY;
+		if (hrc == 0 || hrc == 1) {
+			v->hctx.loaded_satp = 0;
+			if (hrc == 0)
+				return 0;
+		}
+	}
+
+	if (v->mode == PVM_MODE_USER) {
+		if (!is_user_page)
+			return 0;
+		rc1 = pvm_map_leaf_seq(v, v->user_root_pa, va, hpa, pte & 0x3ff, 0,
+				       r->mmu_seq, page_gpa >> PAGE_SHIFT);
+		if (rc1 != -EBUSY)
+			rc2 = pvm_map_leaf_seq(v, v->sup_root_pa, va, hpa,
+					       ((pte & 0x3ff) & ~PVM_PTE_X) | PVM_PTE_U, 0,
+					       r->mmu_seq, page_gpa >> PAGE_SHIFT);
+	} else if (!is_user_page) {
+		rc1 = pvm_map_leaf_seq(v, v->sup_root_pa, va, hpa, (pte & 0x3ff) | PVM_PTE_U, 0,
+				       r->mmu_seq, page_gpa >> PAGE_SHIFT);
+	} else if (is_user_page && va < (1UL << 38)) {
+		/* Only cache user mappings in sup_root while SUM=1; SUM=0 clears them. */
+		if (v->v_sstatus & SR_SUM)
+			rc1 = pvm_map_leaf_seq(v, v->sup_root_pa, va, hpa,
+					       ((pte & 0x3ff) & ~PVM_PTE_X) | PVM_PTE_U, 0,
+					       r->mmu_seq, page_gpa >> PAGE_SHIFT);
+	} else {
+		return 0;
+	}
+	v->hctx.loaded_satp = 0;
+	if (rc1 == -EBUSY || rc2 == -EBUSY)
+		return -EBUSY;
+	if (rc1 == -EAGAIN || rc2 == -EAGAIN)
+		return 0; /* split / concurrent mmu_notifier: retry fault in U-mode */
+	if (rc1 || rc2) {
+		v->exit_to_host = true;
+		v->vcpu.run->exit_reason = KVM_EXIT_INTERNAL_ERROR;
+	}
+	return 0;
+}
+
+static int pvm_finish_fault_map(struct vcpu_pvm *v)
+{
+	struct pvm_fault_map_req r = {
+		.va = v->pm_va,
+		.gpa = v->pm_gpa,
+		.hpa = v->pm_hpa,
+		.pte = v->pm_pte,
+		.mmu_seq = v->pm_mmu_seq,
+		.scause = v->pm_scause,
+		.is_user_page = v->pm_is_user_page,
+		.level = v->pm_level,
+	};
+
+	if (READ_ONCE(v->tlb_flush_req) || READ_ONCE(v->mmu_sync_req))
+		return 1;
+	pvm_install_fault_mapping(v, &r);
+	if (v->exit_to_host && v->vcpu.run->exit_reason != KVM_EXIT_INTR)
+		return 0;
+	return 1;
+}
+
+/* Called from switcher.S on every guest trap (preemption disabled, host IRQs disabled) */
+unsigned long pvm_vcpu_trap_handler(struct vcpu_pvm *v, struct pvm_trap_frame *tf)
+{
+	unsigned long cause = tf->scause;
+	int srcu_idx = srcu_read_lock(&v->vcpu.kvm->srcu);
+	unsigned long ret_satp;
+
+	/* Capture lazy FPU state transitions made while running in U-mode. */
+	v->v_sstatus = (v->v_sstatus & ~SR_FS) | (tf->sstatus & SR_FS);
+	v->traps++;
+	/*
+	 * Bound IRQ-off time in the trap loop: periodically return to
+	 * pvm_vcpu_run so host IRQs, RCU, and remote shootdowns make progress.
+	 */
+	if (++v->trap_budget >= 256 || READ_ONCE(v->tlb_flush_req)) {
+		pvm_tf_to_regs(v);
+		v->exit_to_host = true;
+		v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+		srcu_read_unlock(&v->vcpu.kvm->srcu, srcu_idx);
+		return 0;
+	}
+		if (cause & (1UL << 63)) {
+		/*
+		 * Return to pvm_vcpu_run on the real host task stack so host Linux
+		 * services its timer/IPI/IRQ and hrtimer callbacks normally.
+		 */
+		pvm_tf_to_regs(v);
+		v->exit_to_host = true;
+		v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+		srcu_read_unlock(&v->vcpu.kvm->srcu, srcu_idx);
+		return 0;
+	}
+
+	if (cause == 8) {
+		if (v->mode == PVM_MODE_SUPERVISOR) {
+			pvm_handle_sbi(v);
+		} else {
+			pvm_deliver_trap(v, 8, 0);
+			goto resume_guest;
+		}
+	} else if (cause == 2) {
+		u32 insn = (u32)tf->stval;
+
+		if (insn == 0 || insn == 1) {
+			unsigned long pa = pvm_guest_walk(v, tf->sepc, NULL, NULL);
+			unsigned long hva;
+
+			if (pa != PVM_INVALID_GPA && !pvm_gpa_to_hva(v, pa, &hva, false) &&
+			    !((tf->sepc & (PAGE_SIZE - 1)) == PAGE_SIZE - 2))
+				insn = *(u32 *)hva;
+		}
+		if (!pvm_emulate_priv_insn(v, insn)) {
+			pvm_deliver_trap(v, 2, insn);
+			goto resume_guest;
+		}
+	} else if (cause == 12 || cause == 13 || cause == 15) {
+		if (!pvm_resolve_fault(v)) {
+			pvm_deliver_trap(v, cause, tf->stval);
+			goto resume_guest;
+		}
+	} else {
+		pvm_deliver_trap(v, cause, tf->stval);
+		goto resume_guest;
+	}
+
+	if (v->exit_to_host) {
+		local_irq_disable();
+		srcu_read_unlock(&v->vcpu.kvm->srcu, srcu_idx);
+		return 0;
+	}
+
+resume_guest:
+	/*
+	 * Reflect emulated sstatus writes (FS, SUM, MXR) on U-mode re-entry.
+	 * Hardware SIE must stay 0 in the switcher and SPIE=1 on sret; guest
+	 * interrupt masking is virtualized in v_sstatus.SR_SIE / PVCS IF.
+	 */
+	tf->sstatus = (tf->sstatus & ~(SR_SPP | SR_SIE | SR_FS | SR_SUM | (1UL << 19))) |
+		      SR_SPIE | (v->v_sstatus & (SR_FS | SR_SUM | (1UL << 19)));
+
+	if ((v->mode == PVM_MODE_SUPERVISOR &&
+	     (v->kernel_dirty || v->sup_synced_satp != v->v_satp)) &&
+	    v->exit_to_host == false) {
+		v->exit_to_host = true;
+		v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+	}
+	if (v->exit_to_host || READ_ONCE(v->tlb_flush_req)) {
+		if (!v->exit_to_host) {
+			pvm_tf_to_regs(v);
+			v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+		}
+		v->exit_to_host = true;
+		local_irq_disable();
+		srcu_read_unlock(&v->vcpu.kvm->srcu, srcu_idx);
+		return 0;
+	}
+
+	if (v->mode == PVM_MODE_USER) {
+		if (v->user_dirty) {
+			pvm_tf_to_regs(v);
+			v->exit_to_host = true;
+			v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+			local_irq_disable();
+			srcu_read_unlock(&v->vcpu.kvm->srcu, srcu_idx);
+			return 0;
+		}
+		if (pvm_maybe_inject_irq(v) == -EAGAIN) {
+			pvm_tf_to_regs(v);
+			v->exit_to_host = true;
+			v->vcpu.run->exit_reason = KVM_EXIT_INTR;
+			local_irq_disable();
+			srcu_read_unlock(&v->vcpu.kvm->srcu, srcu_idx);
+			return 0;
+		}
+	} else if ((v->v_sstatus & SR_SIE) && (v->v_sip & v->v_sie) &&
+		   tf->sepc != (v->v_stvec & ~3UL)) {
+		pvm_maybe_inject_irq(v);
+	}
+	pvm_sync_host_sie(v);
+	local_irq_disable();
+	ret_satp = pvm_active_satp(v);
+	srcu_read_unlock(&v->vcpu.kvm->srcu, srcu_idx);
+	return ret_satp;
+}
+
+#ifdef CONFIG_FPU
+void pvm_fpu_save(struct __riscv_d_ext_state *s)
+{
+	unsigned long sstatus;
+
+	if (!riscv_has_extension_likely(RISCV_ISA_EXT_D))
+		return;
+	sstatus = csr_read(CSR_STATUS);
+	csr_set(CSR_STATUS, SR_FS);
+	__asm__ volatile(
+		".option arch, +d\n\t"
+		"fsd f0, 0(%0)\n\tfsd f1, 8(%0)\n\tfsd f2, 16(%0)\n\tfsd f3, 24(%0)\n\t"
+		"fsd f4, 32(%0)\n\tfsd f5, 40(%0)\n\tfsd f6, 48(%0)\n\tfsd f7, 56(%0)\n\t"
+		"fsd f8, 64(%0)\n\tfsd f9, 72(%0)\n\tfsd f10, 80(%0)\n\tfsd f11, 88(%0)\n\t"
+		"fsd f12, 96(%0)\n\tfsd f13, 104(%0)\n\tfsd f14, 112(%0)\n\tfsd f15, 120(%0)\n\t"
+		"fsd f16, 128(%0)\n\tfsd f17, 136(%0)\n\tfsd f18, 144(%0)\n\tfsd f19, 152(%0)\n\t"
+		"fsd f20, 160(%0)\n\tfsd f21, 168(%0)\n\tfsd f22, 176(%0)\n\tfsd f23, 184(%0)\n\t"
+		"fsd f24, 192(%0)\n\tfsd f25, 200(%0)\n\tfsd f26, 208(%0)\n\tfsd f27, 216(%0)\n\t"
+		"fsd f28, 224(%0)\n\tfsd f29, 232(%0)\n\tfsd f30, 240(%0)\n\tfsd f31, 248(%0)\n\t"
+		"frcsr t0\n\tsw t0, 256(%0)\n\t"
+		: : "r"(s) : "t0", "memory");
+	csr_write(CSR_STATUS, sstatus);
+}
+
+void pvm_fpu_restore(struct __riscv_d_ext_state *s)
+{
+	unsigned long sstatus;
+
+	if (!riscv_has_extension_likely(RISCV_ISA_EXT_D))
+		return;
+	sstatus = csr_read(CSR_STATUS);
+	csr_set(CSR_STATUS, SR_FS);
+	__asm__ volatile(
+		".option arch, +d\n\t"
+		"fld f0, 0(%0)\n\tfld f1, 8(%0)\n\tfld f2, 16(%0)\n\tfld f3, 24(%0)\n\t"
+		"fld f4, 32(%0)\n\tfld f5, 40(%0)\n\tfld f6, 48(%0)\n\tfld f7, 56(%0)\n\t"
+		"fld f8, 64(%0)\n\tfld f9, 72(%0)\n\tfld f10, 80(%0)\n\tfld f11, 88(%0)\n\t"
+		"fld f12, 96(%0)\n\tfld f13, 104(%0)\n\tfld f14, 112(%0)\n\tfld f15, 120(%0)\n\t"
+		"fld f16, 128(%0)\n\tfld f17, 136(%0)\n\tfld f18, 144(%0)\n\tfld f19, 152(%0)\n\t"
+		"fld f20, 160(%0)\n\tfld f21, 168(%0)\n\tfld f22, 176(%0)\n\tfld f23, 184(%0)\n\t"
+		"fld f24, 192(%0)\n\tfld f25, 200(%0)\n\tfld f26, 208(%0)\n\tfld f27, 216(%0)\n\t"
+		"fld f28, 224(%0)\n\tfld f29, 232(%0)\n\tfld f30, 240(%0)\n\tfld f31, 248(%0)\n\t"
+		"lw t0, 256(%0)\n\tfscsr t0\n\t"
+		: : "r"(s) : "t0", "memory");
+	/* Mark host FS clean so the next host switch_to does not redundantly save it. */
+	csr_write(CSR_STATUS, (sstatus & ~SR_FS) | SR_FS_CLEAN);
+}
+#endif
+
+
+/* ---------------- KVM_RUN loop ---------------- */
+int pvm_vcpu_run(struct kvm_vcpu *vcpu)
+{
+	struct vcpu_pvm *v = to_pvm(vcpu);
+	int ret = 0;
+
+	vcpu->run->exit_reason = KVM_EXIT_UNKNOWN;
+
+	if (!vcpu->wants_to_run)
+		return -EINTR;
+
+	kvm_vcpu_srcu_read_lock(vcpu);
+	vcpu_load(vcpu);
+	kvm_sigset_activate(vcpu);
+
+	for (;;) {
+		if (!vcpu->wants_to_run) {
+			ret = -EINTR;
+			break;
+		}
+		pvm_service_tlb_flush(v);
+		if (READ_ONCE(v->mp_state) != KVM_MP_STATE_RUNNABLE) {
+			kvm_pvm_vcpu_block(vcpu);
+			if (need_resched())
+				cond_resched();
+			if (signal_pending(current)) {
+				ret = -EINTR;
+				vcpu->run->exit_reason = KVM_EXIT_INTR;
+				break;
+			}
+			continue;
+		}
+		if (v->rfence_pending) {
+			unsigned long idx;
+
+			for_each_set_bit(idx, v->rfence_wait_map, KVM_MAX_VCPUS) {
+				struct kvm_vcpu *tvcpu = kvm_get_vcpu(vcpu->kvm, idx);
+				struct vcpu_pvm *tv;
+				int seq;
+
+				if (!tvcpu) {
+					__clear_bit(idx, v->rfence_wait_map);
+					continue;
+				}
+				tv = to_pvm(tvcpu);
+				seq = v->rfence_wait_seq[idx];
+				/*
+				 * Wrap-safe monotonic comparison: coalesced flushes
+				 * advancing ack past seq also cover this request.
+				 */
+				while ((int)(atomic_read(&tv->tlb_flush_ack) - seq) < 0) {
+					/*
+					 * If the target left KVM_RUN (e.g. SRST/MMIO exit to
+					 * VMM), it is OUTSIDE_GUEST_MODE and will rebuild its
+					 * shadow on next entry (kernel_dirty/user_dirty set).
+					 */
+					if (!READ_ONCE(tvcpu->wants_to_run))
+						break;
+					/*
+					 * Service local pending shootdowns while waiting for
+					 * remote acks so concurrent all-CPU SBI RFENCE callers
+					 * cannot deadlock waiting on each other.
+					 */
+					pvm_service_tlb_flush(v);
+					if (signal_pending(current))
+						goto out_signal;
+					if (need_resched())
+						cond_resched();
+					else
+						cpu_relax();
+				}
+				__clear_bit(idx, v->rfence_wait_map);
+			}
+			v->rfence_pending = false;
+		}
+out_signal:;
+		if (signal_pending(current)) {
+			ret = -EINTR;
+			vcpu->run->exit_reason = KVM_EXIT_INTR;
+			break;
+		}
+		if (need_resched())
+			cond_resched();
+		if (v->need_gup) {
+			/*
+			 * Batch fault-in up to 256 contiguous GFNs (1 MiB) in process context
+			 * to amortize nested page-fault + GUP overhead. In bare mode also
+			 * populate the supervisor shadow directly.
+			 */
+			gfn_t start = v->fault_gfn & ~255UL;
+			gfn_t end = start + 256;
+			struct kvm_memory_slot *slot = gfn_to_memslot(vcpu->kvm, v->fault_gfn);
+			bool bare = ((v->v_satp >> 60) == 0) && !v->bare_dropped;
+			gfn_t gfn;
+
+			if (!slot) {
+				v->need_gup = false;
+				v->exit_to_host = true;
+				vcpu->run->exit_reason = KVM_EXIT_INTERNAL_ERROR;
+				break;
+			}
+			if (start < slot->base_gfn)
+				start = slot->base_gfn;
+			if (end > slot->base_gfn + slot->npages)
+				end = slot->base_gfn + slot->npages;
+			for (gfn = start; gfn < end; gfn++) {
+				unsigned long hva = gfn_to_hva(vcpu->kvm, gfn);
+				struct page *page = NULL;
+
+				kvm_pfn_t pfn;
+				bool writable = false;
+
+				unsigned long mmu_seq = READ_ONCE(vcpu->kvm->mmu_invalidate_seq);
+
+				if (kvm_is_error_hva(hva)) {
+					if (gfn == v->fault_gfn) {
+						v->need_gup = false;
+						v->exit_to_host = true;
+						vcpu->run->exit_reason = KVM_EXIT_INTERNAL_ERROR;
+					}
+					continue;
+				}
+				/*
+				 * Resolve COW with FOLL_WRITE before installing
+				 * writable shadow PTEs. Mark only the faulting
+				 * GFN dirty when it was written.
+				 */
+				unsigned int gup_flags =
+					(v->fault_write && !pvm_gfn_is_readonly(v, gfn)) ? FOLL_WRITE : 0;
+
+				if (get_user_pages_unlocked(hva, 1, &page, gup_flags) == 1) {
+					pfn = page_to_pfn(page);
+					writable = (gup_flags & FOLL_WRITE) != 0;
+					if (writable && gfn == v->fault_gfn && v->fault_write) {
+						set_page_dirty(page);
+						mark_page_dirty(vcpu->kvm, gfn);
+					}
+				} else {
+					if (gfn == v->fault_gfn) {
+						v->need_gup = false;
+						v->exit_to_host = true;
+						vcpu->run->exit_reason = KVM_EXIT_INTERNAL_ERROR;
+					}
+					continue;
+				}
+				if (bare && v->mode == PVM_MODE_SUPERVISOR) {
+					unsigned long fl = PVM_PTE_R | PVM_PTE_X | PVM_PTE_U;
+
+					if (writable && !pvm_gfn_is_readonly(v, gfn) &&
+					    !pvm_pt_wp_check(vcpu->kvm, gfn) &&
+					    !pvm_gfn_needs_dirty_wp(v, gfn))
+						fl |= PVM_PTE_W;
+					pvm_map_leaf_seq(v, v->sup_root_pa, gfn << PAGE_SHIFT,
+							 pfn << PAGE_SHIFT, fl, 0, mmu_seq, gfn);
+				}
+				if (page)
+					put_page(page);
+			}
+			v->need_gup = false;
+			v->hctx.loaded_satp = 0;
+		}
+
+		/* Complete pending MMIO read from userspace VMM */
+		if (v->mmio_pending) {
+			u64 val = 0;
+
+			memcpy(&val, vcpu->run->mmio.data, v->mmio_len);
+			if (v->mmio_sign_ext) {
+				if (v->mmio_len == 1)
+					val = (s64)(s8)val;
+				else if (v->mmio_len == 2)
+					val = (s64)(s16)val;
+				else if (v->mmio_len == 4)
+					val = (s64)(s32)val;
+			}
+			pvm_regs_to_tf(v);
+			tf_set(&v->tf, v->mmio_rd, val);
+			v->tf.sepc = v->mmio_pc_next;
+			pvm_tf_to_regs(v);
+			v->mmio_pending = false;
+		} else {
+			pvm_regs_to_tf(v);
+		}
+
+		if (v->kernel_dirty || v->sup_synced_satp != v->v_satp)
+			pvm_sync_kernel_shadow(v);
+		if (v->mode == PVM_MODE_USER && v->user_dirty)
+			pvm_sync_user_shadow(v);
+		pvm_sync_host_slots(v);
+		v->hctx.loaded_satp = 0;
+		v->trap_budget = 0;
+
+		/*
+		 * Keep kvm->srcu read lock held across U-mode execution and trap
+		 * handling: trap handlers access memslots and dirty_bitmap.
+		 */
+		preempt_disable();
+		local_irq_disable();
+		/*
+		 * Re-check invalidation/dirty requests after disabling IRQs so a
+		 * concurrent dirty-log clear or RFENCE cannot slip in right before
+		 * entering U-mode with stale writable shadow PTEs.
+		 */
+		if (READ_ONCE(v->tlb_flush_req) || READ_ONCE(v->mmu_sync_req) ||
+		    READ_ONCE(v->fence_i_req) ||
+		    v->kernel_dirty ||
+		    (v->mode == PVM_MODE_USER && v->user_dirty)) {
+			local_irq_enable();
+			preempt_enable();
+			continue;
+		}
+		pvm_vcpu_refresh_sip(v);
+		if (pvm_maybe_inject_irq(v) == -EAGAIN) {
+			local_irq_enable();
+			preempt_enable();
+			continue;
+		}
+		vcpu->arch.ran_atleast_once = true;
+		atomic_set(&to_kvm_pvm(vcpu->kvm)->shadow_young, 1);
+		v->exit_to_host = false;
+		/*
+		 * Publish IN_GUEST_MODE and vcpu->cpu so generic kvm_vcpu_kick()
+		 * from RFENCE / SBI IPI / timer / AIA sends smp_send_reschedule().
+		 */
+		WRITE_ONCE(vcpu->cpu, raw_smp_processor_id());
+		/* Pair with kvm_vcpu_kick() reading mode/cpu after requesting kicks. */
+		smp_store_mb(vcpu->mode, IN_GUEST_MODE);
+		/*
+		 * Pair with remote shooters reading vcpu->mode/cpu in
+		 * kvm_vcpu_kick() after publishing flush requests: either
+		 * this check observes the request, or the shooter observes
+		 * IN_GUEST_MODE and sends a reschedule IPI.
+		 */
+		smp_mb(); /* Order request publication before observing state. */
+		if (READ_ONCE(v->tlb_flush_req) || READ_ONCE(v->mmu_sync_req) ||
+		    READ_ONCE(v->fence_i_req) ||
+		    v->kernel_dirty ||
+		    (v->mode == PVM_MODE_USER && v->user_dirty)) {
+			/* Mark exit before clearing cpu for remote kickers. */
+			smp_store_mb(vcpu->mode, EXITING_GUEST_MODE);
+			WRITE_ONCE(vcpu->cpu, -1);
+			/* Publish that this vCPU left U-mode to pending reapers. */
+			smp_store_release(&vcpu->mode, OUTSIDE_GUEST_MODE);
+			local_irq_enable();
+			preempt_enable();
+			continue;
+		}
+#ifdef CONFIG_FPU
+		pvm_fpu_save(&v->host_fpu);
+		pvm_fpu_restore(&v->fpu);
+#endif
+		kvm_vcpu_srcu_read_unlock(vcpu);
+		smp_mb__after_srcu_read_unlock();
+		pvm_switcher_enter(v, pvm_active_satp(v));
+		kvm_vcpu_srcu_read_lock(vcpu);
+		/* Returns here via longjmp when v->exit_to_host is set */
+		smp_store_mb(vcpu->mode, EXITING_GUEST_MODE);
+		WRITE_ONCE(vcpu->cpu, -1);
+		smp_store_release(&vcpu->mode, OUTSIDE_GUEST_MODE);
+#ifdef CONFIG_FPU
+		pvm_fpu_save(&v->fpu);
+		pvm_fpu_restore(&v->host_fpu);
+#endif
+		local_irq_enable();
+		preempt_enable();
+
+		pvm_tf_to_regs(v);
+		if (v->pending_map) {
+			v->pending_map = false;
+			if (pvm_finish_fault_map(v))
+				continue;
+		}
+		if (v->hsm_stop_req) {
+			unsigned long sl_flags;
+
+			raw_spin_lock_irqsave(&v->sip_lock, sl_flags);
+			v->hsm_stop_req = false;
+			if (!v->hsm_starting)
+				/* Publish stop after saving registers for a later restart. */
+				smp_store_release(&v->mp_state, KVM_MP_STATE_UNINITIALIZED);
+			raw_spin_unlock_irqrestore(&v->sip_lock, sl_flags);
+			/* Do not touch v->regs again once UNINITIALIZED is visible. */
+			continue;
+		}
+		if (v->need_gup)
+			continue;
+		if (vcpu->run->exit_reason == KVM_EXIT_INTR) {
+			/*
+			 * Host IRQs are enabled here on the host task stack; hrtimer/IRQ
+			 * callbacks have run. Inject any pending guest virtual IRQ before
+			 * re-entering the guest.
+			 */
+			pvm_vcpu_refresh_sip(v);
+			if ((v->v_sip & v->v_sie) &&
+			    (v->mode == PVM_MODE_USER || (v->v_sstatus & SR_SIE))) {
+				v->guest_idle = false;
+				pvm_regs_to_tf(v);
+				if (pvm_maybe_inject_irq(v) == -EAGAIN)
+					continue;
+				pvm_tf_to_regs(v);
+			} else if (v->guest_idle) {
+				/*
+				 * Guest executed wfi with no virtual IRQ pending:
+				 * sleep until timer or IRQ.
+				 * Keep guest_idle set so kvm_arch_vcpu_runnable() reports false.
+				 */
+				pvm_vcpu_refresh_sip(v);
+				if (!(v->v_sip & v->v_sie))
+					kvm_pvm_vcpu_block(vcpu);
+				v->guest_idle = false;
+			}
+			if (signal_pending(current)) {
+				ret = -EINTR;
+				break;
+			}
+			continue;
+		}
+		if (vcpu->run->exit_reason == KVM_EXIT_MMIO ||
+		    vcpu->run->exit_reason == KVM_EXIT_SYSTEM_EVENT ||
+		    vcpu->run->exit_reason == KVM_EXIT_INTERNAL_ERROR) {
+			ret = 0;
+			break;
+		}
+		if (signal_pending(current)) {
+			ret = -EINTR;
+			vcpu->run->exit_reason = KVM_EXIT_INTR;
+			break;
+		}
+	}
+
+	kvm_sigset_deactivate(vcpu);
+	vcpu_put(vcpu);
+	kvm_vcpu_srcu_read_unlock(vcpu);
+	return ret;
+}
+
+/* ---------------- KVM ONE_REG interface ---------------- */
+int pvm_vcpu_set_reg(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg)
+{
+	struct vcpu_pvm *v = to_pvm(vcpu);
+	unsigned long __user *uaddr = (unsigned long __user *)(unsigned long)reg->addr;
+	unsigned long reg_num = reg->id & ~(KVM_REG_ARCH_MASK | KVM_REG_SIZE_MASK);
+	unsigned long val, type = reg->id & KVM_REG_RISCV_TYPE_MASK;
+
+#ifdef CONFIG_FPU
+	if (KVM_REG_SIZE(reg->id) == 4 &&
+	    (type == KVM_REG_RISCV_FP_F || type == KVM_REG_RISCV_FP_D)) {
+		u32 idx = reg_num & ~(type | KVM_REG_RISCV_SUBTYPE_MASK);
+		u32 lo;
+
+		if (idx > 32)
+			return -ENOENT;
+		if (copy_from_user(&lo, uaddr, 4))
+			return -EFAULT;
+		if (idx == 32)
+			v->fpu.fcsr = lo;
+		else
+			v->fpu.f[idx] = 0xffffffff00000000ULL | lo;
+		return 0;
+	}
+#endif
+	if (KVM_REG_SIZE(reg->id) != sizeof(unsigned long))
+		return -EINVAL;
+	if (copy_from_user(&val, uaddr, sizeof(val)))
+		return -EFAULT;
+
+	switch (type) {
+	case KVM_REG_RISCV_CONFIG:
+		reg_num &= ~KVM_REG_RISCV_CONFIG;
+		if (vcpu->arch.ran_atleast_once)
+			return -EBUSY;
+		if (reg_num == KVM_REG_RISCV_CONFIG_REG(isa)) {
+			v->isa = val & 0x14112dUL; /* imafdc + s + u */
+			return 0;
+		}
+		if (reg_num == KVM_REG_RISCV_CONFIG_REG(satp_mode))
+			return (val == (SATP_SV39 >> SATP_MODE_SHIFT)) ? 0 : -EINVAL;
+		if (reg_num == KVM_REG_RISCV_CONFIG_REG(mvendorid) ||
+		    reg_num == KVM_REG_RISCV_CONFIG_REG(marchid) ||
+		    reg_num == KVM_REG_RISCV_CONFIG_REG(mimpid))
+			return 0;
+		return -ENOENT;
+	case KVM_REG_RISCV_CORE:
+		reg_num &= ~KVM_REG_RISCV_CORE;
+		if (reg_num < sizeof(struct user_regs_struct) / sizeof(unsigned long)) {
+			((unsigned long *)&v->regs)[reg_num] = val;
+			return 0;
+		}
+		if (reg_num == KVM_REG_RISCV_CORE_REG(mode)) {
+			if (val != KVM_RISCV_MODE_U && val != KVM_RISCV_MODE_S)
+				return -EINVAL;
+			v->mode = (val == KVM_RISCV_MODE_U) ? PVM_MODE_USER : PVM_MODE_SUPERVISOR;
+			if (v->mode == PVM_MODE_SUPERVISOR)
+				v->v_sstatus |= SR_SPP;
+			else
+				v->v_sstatus &= ~SR_SPP;
+			return 0;
+		}
+		break;
+	case KVM_REG_RISCV_CSR: {
+		static const int csr_map[] = {
+			0x100, 0x104, 0x105, 0x140, 0x141, 0x142, 0x143, 0x144, 0x180, 0x106, 0x10a
+		};
+		unsigned long subtype = reg_num & KVM_REG_RISCV_SUBTYPE_MASK;
+		int ok;
+
+		reg_num &= ~(KVM_REG_RISCV_CSR | KVM_REG_RISCV_SUBTYPE_MASK);
+		if (subtype == KVM_REG_RISCV_CSR_GENERAL && reg_num < ARRAY_SIZE(csr_map)) {
+			pvm_vcsr_write(v, csr_map[reg_num], val, &ok);
+			return ok ? 0 : -EINVAL;
+		}
+		if (subtype == KVM_REG_RISCV_CSR_AIA)
+			return kvm_pvm_aia_set_csr(vcpu, reg_num, val);
+		break;
+	}
+	case KVM_REG_RISCV_TIMER:
+		reg_num &= ~KVM_REG_RISCV_TIMER;
+		if (reg_num == KVM_REG_RISCV_TIMER_REG(frequency)) {
+			if (val && val < 1000)
+				return -EINVAL;
+			v->timer_freq = val ? val : (riscv_timebase ? riscv_timebase : 10000000ULL);
+			return 0;
+		}
+		if (reg_num == KVM_REG_RISCV_TIMER_REG(compare)) {
+			pvm_program_timer(v, val);
+			return 0;
+		}
+		if (reg_num == KVM_REG_RISCV_TIMER_REG(state)) {
+			if (val & ~1UL)
+				return -EINVAL;
+			pvm_vcpu_set_timer_pending(v, val & 1);
+			return 0;
+		}
+		break;
+#ifdef CONFIG_FPU
+	case KVM_REG_RISCV_FP_F:
+	case KVM_REG_RISCV_FP_D: {
+		u32 reg_size = KVM_REG_SIZE(reg->id);
+		u32 idx;
+
+		if (reg_size != 4 && reg_size != 8)
+			return -EINVAL;
+		idx = reg_num & ~(type | KVM_REG_RISCV_SUBTYPE_MASK);
+		if (idx >= 32) {
+			if (idx == 32 && reg_size == 4) {
+				u32 fcsr;
+
+				if (copy_from_user(&fcsr, uaddr, 4))
+					return -EFAULT;
+				v->fpu.fcsr = fcsr;
+				return 0;
+			}
+			return -ENOENT;
+		}
+		if (reg_size == 8) {
+			if (copy_from_user(&v->fpu.f[idx], uaddr, 8))
+				return -EFAULT;
+		} else {
+			u32 lo;
+
+			if (copy_from_user(&lo, uaddr, 4))
+				return -EFAULT;
+			v->fpu.f[idx] = 0xffffffff00000000ULL | lo;
+		}
+		return 0;
+	}
+#endif
+	case KVM_REG_RISCV_ISA_EXT: {
+		unsigned long subtype = reg_num & KVM_REG_RISCV_SUBTYPE_MASK;
+		unsigned long idx = reg_num & ~KVM_REG_RISCV_SUBTYPE_MASK & ~KVM_REG_RISCV_ISA_EXT;
+		unsigned long i, ext_id;
+
+		if (vcpu->arch.ran_atleast_once)
+			return -EBUSY;
+		switch (subtype) {
+		case KVM_REG_RISCV_ISA_SINGLE:
+			return pvm_set_isa_ext_single(v, idx, val);
+		case KVM_REG_RISCV_ISA_MULTI_EN:
+		case KVM_REG_RISCV_ISA_MULTI_DIS:
+			if (idx > KVM_REG_RISCV_ISA_MULTI_REG_LAST)
+				return -ENOENT;
+			for_each_set_bit(i, &val, BITS_PER_LONG) {
+				int rc;
+
+				ext_id = i + idx * BITS_PER_LONG;
+				if (ext_id >= KVM_RISCV_ISA_EXT_MAX)
+					break;
+				rc = pvm_set_isa_ext_single(v, ext_id,
+					subtype == KVM_REG_RISCV_ISA_MULTI_EN);
+				if (rc)
+					return rc;
+			}
+			return 0;
+		default:
+			return -ENOENT;
+		}
+	}
+	default:
+		break;
+	}
+	return -ENOENT;
+}
+
+int pvm_vcpu_get_reg(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg)
+{
+	struct vcpu_pvm *v = to_pvm(vcpu);
+
+#ifdef CONFIG_FPU
+	if (KVM_REG_SIZE(reg->id) == 4 &&
+	    ((reg->id & KVM_REG_RISCV_TYPE_MASK) == KVM_REG_RISCV_FP_F ||
+	     (reg->id & KVM_REG_RISCV_TYPE_MASK) == KVM_REG_RISCV_FP_D)) {
+		unsigned long __user *uaddr = (unsigned long __user *)(unsigned long)reg->addr;
+		unsigned long reg_num = reg->id & ~(KVM_REG_ARCH_MASK | KVM_REG_SIZE_MASK);
+		u32 idx = reg_num & ~(reg->id & KVM_REG_RISCV_TYPE_MASK) &
+			  ~KVM_REG_RISCV_SUBTYPE_MASK;
+		u32 lo;
+
+		if (idx > 32)
+			return -ENOENT;
+		lo = (idx == 32) ? v->fpu.fcsr : (u32)v->fpu.f[idx];
+		return copy_to_user(uaddr, &lo, 4) ? -EFAULT : 0;
+	}
+#endif
+	unsigned long __user *uaddr = (unsigned long __user *)(unsigned long)reg->addr;
+	unsigned long reg_num = reg->id & ~(KVM_REG_ARCH_MASK | KVM_REG_SIZE_MASK);
+	unsigned long val = 0, type = reg->id & KVM_REG_RISCV_TYPE_MASK;
+	int ok = 1;
+
+	if (KVM_REG_SIZE(reg->id) != sizeof(unsigned long))
+		return -EINVAL;
+
+	switch (type) {
+	case KVM_REG_RISCV_CONFIG:
+		reg_num &= ~KVM_REG_RISCV_CONFIG;
+		if (reg_num == KVM_REG_RISCV_CONFIG_REG(isa))
+			val = v->isa;
+		else if (reg_num == KVM_REG_RISCV_CONFIG_REG(satp_mode))
+			val = SATP_SV39 >> SATP_MODE_SHIFT;
+		else if (reg_num == KVM_REG_RISCV_CONFIG_REG(mvendorid))
+			val = sbi_get_mvendorid();
+		else if (reg_num == KVM_REG_RISCV_CONFIG_REG(marchid))
+			val = sbi_get_marchid();
+		else if (reg_num == KVM_REG_RISCV_CONFIG_REG(mimpid))
+			val = sbi_get_mimpid();
+		else
+			return -ENOENT;
+		break;
+	case KVM_REG_RISCV_CORE:
+		reg_num &= ~KVM_REG_RISCV_CORE;
+		if (reg_num < sizeof(struct user_regs_struct) / sizeof(unsigned long))
+			val = ((unsigned long *)&v->regs)[reg_num];
+		else if (reg_num == KVM_REG_RISCV_CORE_REG(mode))
+			val = (v->mode == PVM_MODE_USER) ? KVM_RISCV_MODE_U : KVM_RISCV_MODE_S;
+		else
+			return -ENOENT;
+		break;
+	case KVM_REG_RISCV_CSR: {
+		static const int csr_map[] = {
+			0x100, 0x104, 0x105, 0x140, 0x141, 0x142, 0x143, 0x144, 0x180, 0x106, 0x10a
+		};
+		unsigned long subtype = reg_num & KVM_REG_RISCV_SUBTYPE_MASK;
+
+		reg_num &= ~(KVM_REG_RISCV_CSR | KVM_REG_RISCV_SUBTYPE_MASK);
+		if (subtype == KVM_REG_RISCV_CSR_GENERAL && reg_num < ARRAY_SIZE(csr_map))
+			val = pvm_vcsr_read(v, csr_map[reg_num], &ok);
+		else if (subtype == KVM_REG_RISCV_CSR_AIA) {
+			int rc = kvm_pvm_aia_get_csr(vcpu, reg_num, &val);
+
+			if (rc)
+				return rc;
+		} else {
+			return -ENOENT;
+		}
+		break;
+	}
+#ifdef CONFIG_FPU
+	case KVM_REG_RISCV_FP_F:
+	case KVM_REG_RISCV_FP_D: {
+		u32 reg_size = KVM_REG_SIZE(reg->id);
+		u32 idx = reg_num & ~(type | KVM_REG_RISCV_SUBTYPE_MASK);
+
+		if (idx == 32 && reg_size == 4) {
+			u32 fcsr = v->fpu.fcsr;
+
+			return copy_to_user(uaddr, &fcsr, 4) ? -EFAULT : 0;
+		}
+		if (idx >= 32)
+			return -ENOENT;
+		if (reg_size == 8)
+			return copy_to_user(uaddr, &v->fpu.f[idx], 8) ? -EFAULT : 0;
+		if (reg_size == 4) {
+			u32 lo = (u32)v->fpu.f[idx];
+
+			return copy_to_user(uaddr, &lo, 4) ? -EFAULT : 0;
+		}
+		return -EINVAL;
+	}
+#endif
+	case KVM_REG_RISCV_TIMER:
+		reg_num &= ~KVM_REG_RISCV_TIMER;
+		if (reg_num == KVM_REG_RISCV_TIMER_REG(frequency))
+			val = v->timer_freq;
+		else if (reg_num == KVM_REG_RISCV_TIMER_REG(compare))
+			val = v->v_stimecmp;
+		else if (reg_num == KVM_REG_RISCV_TIMER_REG(time))
+			__asm__ volatile("rdtime %0" : "=r"(val));
+		else if (reg_num == KVM_REG_RISCV_TIMER_REG(state))
+			val = v->timer_pending ? 1 : 0;
+		else
+			return -ENOENT;
+		break;
+	case KVM_REG_RISCV_ISA_EXT: {
+		unsigned long subtype = reg_num & KVM_REG_RISCV_SUBTYPE_MASK;
+		unsigned long idx = reg_num & ~KVM_REG_RISCV_SUBTYPE_MASK & ~KVM_REG_RISCV_ISA_EXT;
+		unsigned long i, ext_id;
+
+		switch (subtype) {
+		case KVM_REG_RISCV_ISA_SINGLE:
+			if (idx >= KVM_RISCV_ISA_EXT_MAX)
+				return -ENOENT;
+			if (!pvm_isa_ext_capable(idx))
+				return -ENOENT;
+			val = test_bit(idx, v->isa_ext) ? 1 : 0;
+			break;
+		case KVM_REG_RISCV_ISA_MULTI_EN:
+		case KVM_REG_RISCV_ISA_MULTI_DIS:
+			if (idx > KVM_REG_RISCV_ISA_MULTI_REG_LAST)
+				return -ENOENT;
+			for (i = 0; i < BITS_PER_LONG; i++) {
+				ext_id = i + idx * BITS_PER_LONG;
+				if (ext_id >= KVM_RISCV_ISA_EXT_MAX)
+					break;
+				if (pvm_isa_ext_capable(ext_id) && test_bit(ext_id, v->isa_ext))
+					val |= KVM_REG_RISCV_ISA_MULTI_MASK(ext_id);
+			}
+			if (subtype == KVM_REG_RISCV_ISA_MULTI_DIS)
+				val = ~val;
+			break;
+		default:
+			return -ENOENT;
+		}
+		break;
+	}
+	default:
+		return -ENOENT;
+	}
+	if (copy_to_user(uaddr, &val, sizeof(val)))
+		return -EFAULT;
+	return 0;
+}
+
+static bool pvm_isa_ext_capable(unsigned long idx)
+{
+	int i;
+
+	if (idx == KVM_RISCV_ISA_EXT_SSAIA && !kvm_riscv_aia_available())
+		return false;
+
+	for (i = 0; i < ARRAY_SIZE(pvm_isa_ext_whitelist); i++) {
+		if (pvm_isa_ext_whitelist[i] == idx)
+			return true;
+	}
+	return false;
+}
+
+static int pvm_set_isa_ext_single(struct vcpu_pvm *v, unsigned long idx, unsigned long val)
+{
+	if (idx >= KVM_RISCV_ISA_EXT_MAX || !pvm_isa_ext_capable(idx))
+		return -ENOENT;
+	if (!!val == !!test_bit(idx, v->isa_ext))
+		return 0;
+	if (val) {
+		set_bit(idx, v->isa_ext);
+	} else {
+		/* Base single-letter ISA extensions cannot be disabled */
+		switch (idx) {
+		case KVM_RISCV_ISA_EXT_A:
+		case KVM_RISCV_ISA_EXT_C:
+		case KVM_RISCV_ISA_EXT_D:
+		case KVM_RISCV_ISA_EXT_F:
+		case KVM_RISCV_ISA_EXT_I:
+		case KVM_RISCV_ISA_EXT_M:
+			return -EINVAL;
+		default:
+			clear_bit(idx, v->isa_ext);
+			break;
+		}
+	}
+	if (idx == KVM_RISCV_ISA_EXT_SSAIA) {
+		v->ssaia = !!val;
+		if (v->ssaia)
+			__set_bit(RISCV_ISA_EXT_SSAIA, v->vcpu.arch.isa);
+		else
+			__clear_bit(RISCV_ISA_EXT_SSAIA, v->vcpu.arch.isa);
+	}
+	return 0;
+}
+
+/* ---------------- Module init/exit ---------------- */
+int pvm_vcpu_init_pvm(struct kvm_vcpu *vcpu)
+{
+	struct vcpu_pvm *v = to_pvm(vcpu);
+
+	v->switcher_stack = (void *)__get_free_pages(GFP_KERNEL, 3);
+	if (!v->switcher_stack)
+		return -ENOMEM;
+	v->tf_ptr = &v->tf;
+	v->hctx_ptr = &v->hctx;
+	/*
+	 * Reserve top 16 bytes of the per-vCPU switcher stack: [top+8] holds v
+	 * so U-mode trap entry can locate this vCPU without any global state.
+	 */
+	v->hctx.stack_top = (unsigned long)v->switcher_stack + (8 * PAGE_SIZE) - 16;
+	*(struct vcpu_pvm **)((unsigned long)v->switcher_stack + (8 * PAGE_SIZE) - 8) = v;
+	v->mode = PVM_MODE_SUPERVISOR;
+	v->hart_id = vcpu->vcpu_idx;
+	v->mp_state = (vcpu->vcpu_idx == 0) ? KVM_MP_STATE_RUNNABLE : KVM_MP_STATE_UNINITIALIZED;
+	raw_spin_lock_init(&v->sip_lock);
+	raw_spin_lock_init(&v->mmu_lock);
+	atomic_set(&v->tlb_flush_seq, 0);
+	atomic_set(&v->tlb_flush_ack, 0);
+	/* Base ISA bitmap: a(0), c(2), i(8), m(12), s(18), u(20), plus f/d if host has D */
+	v->isa = (1UL << 0) | (1UL << 2) | (1UL << 8) | (1UL << 12) |
+		 (1UL << 18) | (1UL << 20);
+	if (riscv_has_extension_likely(RISCV_ISA_EXT_D))
+		v->isa |= (1UL << 3) | (1UL << 5);
+	v->ssaia = kvm_riscv_aia_available();
+	if (v->ssaia)
+		__set_bit(RISCV_ISA_EXT_SSAIA, vcpu->arch.isa);
+	{
+		int i;
+
+		for (i = 0; i < ARRAY_SIZE(pvm_isa_ext_whitelist); i++)
+			set_bit(pvm_isa_ext_whitelist[i], v->isa_ext);
+	}
+	v->timer_freq = riscv_timebase ? riscv_timebase : 10000000ULL;
+	hrtimer_setup(&v->timer, pvm_timer_fn, CLOCK_MONOTONIC, HRTIMER_MODE_REL);
+	kvm_pvm_aia_vcpu_init(vcpu);
+	if (pvm_mmu_init_vcpu(v)) {
+		kvm_pvm_aia_vcpu_deinit(vcpu);
+		free_pages((unsigned long)v->switcher_stack, 3);
+		v->switcher_stack = NULL;
+		return -ENOMEM;
+	}
+	v->huge_gup_pages = kcalloc(512, sizeof(struct page *), GFP_KERNEL);
+	if (!v->huge_gup_pages) {
+		pvm_mmu_destroy_vcpu(v);
+		kvm_pvm_aia_vcpu_deinit(vcpu);
+		free_pages((unsigned long)v->switcher_stack, 3);
+		v->switcher_stack = NULL;
+		return -ENOMEM;
+	}
+	return 0;
+}
+
+void pvm_vcpu_uninit_pvm(struct kvm_vcpu *vcpu)
+{
+	struct vcpu_pvm *v = to_pvm(vcpu);
+
+	kfree(v->huge_gup_pages);
+	v->huge_gup_pages = NULL;
+
+	hrtimer_cancel(&v->timer);
+	{
+		unsigned long sl_flags;
+
+		raw_spin_lock_irqsave(&v->sip_lock, sl_flags);
+		raw_spin_unlock_irqrestore(&v->sip_lock, sl_flags);
+	}
+	kvm_pvm_aia_vcpu_deinit(vcpu);
+	pvm_mmu_destroy_vcpu(v);
+	if (v->switcher_stack) {
+		free_pages((unsigned long)v->switcher_stack, 3);
+		v->switcher_stack = NULL;
+	}
+}
+
+static int __init pvm_init(void)
+{
+	int r;
+
+	if (IS_ENABLED(CONFIG_PVM_GUEST))
+		return -ENODEV;
+	if ((csr_read(CSR_SATP) >> 60) != 8) {
+		pr_err("kvm-pvm: host kernel must run with Sv39 paging\n");
+		return -ENODEV;
+	}
+
+	/* Claim backend exclusivity BEFORE mutating any shared AIA state. */
+	r = kvm_riscv_backend_register(&kvm_riscv_pvm_ops);
+	if (r)
+		return r;
+	r = kvm_init(sizeof(struct vcpu_pvm), __alignof__(struct vcpu_pvm), THIS_MODULE);
+	if (r)
+		goto err_unregister;
+	pr_info("kvm-pvm: RISC-V PVM backend registered\n");
+	return 0;
+err_unregister:
+	kvm_riscv_backend_unregister(&kvm_riscv_pvm_ops);
+	return r;
+}
+module_init(pvm_init);
+
+static void __exit pvm_exit(void)
+{
+	kvm_exit();
+	kvm_riscv_backend_unregister(&kvm_riscv_pvm_ops);
+}
+module_exit(pvm_exit);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("RISC-V Pagetable-based Virtual Machine (PVM) KVM backend");
diff --git a/arch/riscv/kvm/pvm/pvm.h b/arch/riscv/kvm/pvm/pvm.h
index 6356ea1d89..a9c8d0194f 100644
--- a/arch/riscv/kvm/pvm/pvm.h
+++ b/arch/riscv/kvm/pvm/pvm.h
@@ -216,6 +216,9 @@ static inline struct vcpu_pvm *to_pvm(struct kvm_vcpu *vcpu)
 }
 
 /* host_mmu.c */
+DECLARE_PER_CPU(struct vcpu_pvm *, pvm_active_vcpu);
+int pvm_vcpu_init_pvm(struct kvm_vcpu *vcpu);
+void pvm_vcpu_uninit_pvm(struct kvm_vcpu *vcpu);
 int pvm_mmu_init_vcpu(struct vcpu_pvm *v);
 int pvm_map_leaf_seq(struct vcpu_pvm *v, unsigned long root_pa, unsigned long va,
 		     unsigned long hpa, unsigned long flags, int level,
@@ -246,9 +249,15 @@ unsigned long pvm_active_satp(struct vcpu_pvm *v);
 
 /* switcher.S */
 void pvm_switcher_enter(struct vcpu_pvm *v, unsigned long satp);
+unsigned long pvm_vcpu_trap_handler(struct vcpu_pvm *v, struct pvm_trap_frame *tf);
 
+/* pvm.c */
+int pvm_vcpu_run(struct kvm_vcpu *vcpu);
+int pvm_vcpu_get_reg(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg);
+int pvm_vcpu_set_reg(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg);
 
 /* Virtual interrupt, timer, and AIA state */
+void pvm_vcpu_refresh_sip(struct vcpu_pvm *v);
 
 /* Whitelist of ISA extensions actually virtualized by PVM */
 static const unsigned short pvm_isa_ext_whitelist[] = {
@@ -269,9 +278,24 @@ static const unsigned short pvm_isa_ext_whitelist[] = {
 };
 
 bool kvm_pvm_aia_initialized(struct kvm *kvm);
+int kvm_pvm_aia_rmw_imsic(struct kvm_vcpu *vcpu, unsigned long isel,
+			  unsigned long *val, unsigned long new_val,
+			  unsigned long wr_mask);
+void kvm_pvm_aia_vcpu_init(struct kvm_vcpu *vcpu);
+void kvm_pvm_aia_vcpu_deinit(struct kvm_vcpu *vcpu);
+int kvm_pvm_aia_get_csr(struct kvm_vcpu *vcpu, unsigned long reg_num, unsigned long *val);
+int kvm_pvm_aia_set_csr(struct kvm_vcpu *vcpu, unsigned long reg_num, unsigned long val);
+#ifdef CONFIG_FPU
+void pvm_fpu_save(struct __riscv_d_ext_state *s);
+void pvm_fpu_restore(struct __riscv_d_ext_state *s);
+#endif
 
+extern const struct kvm_riscv_ops kvm_riscv_pvm_ops;
 
+void kvm_pvm_vcpu_block(struct kvm_vcpu *vcpu);
+int kvm_pvm_io_bus_read(struct kvm_vcpu *vcpu, gpa_t addr, int len, void *val);
 void pvm_tf_to_regs(struct vcpu_pvm *v);
+int kvm_pvm_io_bus_write(struct kvm_vcpu *vcpu, gpa_t addr, int len, const void *val);
 
 int pvm_try_map_huge_roots(struct vcpu_pvm *v, unsigned long va, unsigned long gpa,
 			   unsigned long pte_flags, bool is_user_page,
@@ -281,6 +305,7 @@ void pvm_reap_init(struct kvm *kvm);
 void pvm_reap_destroy(struct kvm *kvm);
 void pvm_reap_try(struct kvm *kvm);
 
+void pvm_shadow_invlpg_root(struct vcpu_pvm *v, unsigned long root_pa, unsigned long va);
 void pvm_shadow_clear_guest_range(struct vcpu_pvm *v, unsigned long root_pa, int end_slot);
 
 #endif /* __KVM_RISCV_PVM_BACKEND_H */
diff --git a/arch/riscv/kvm/pvm/switcher.S b/arch/riscv/kvm/pvm/switcher.S
new file mode 100644
index 0000000000..b953fbf7ad
--- /dev/null
+++ b/arch/riscv/kvm/pvm/switcher.S
@@ -0,0 +1,313 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * KVM RISC-V PVM Switcher.
+ *
+ * Enter:  pvm_switcher_enter(v, satp) saves host C context (setjmp-style),
+ *         installs PVM stvec/sscratch, loads shadow satp, and srets to U-mode.
+ * Resume: Guest traps -> pvm_switcher_trap_entry saves guest GPRs to v->tf,
+ *         restores host gp/tp, calls pvm_vcpu_trap_handler(v, tf).
+ *         - If v->exit_to_host == 0: reload shadow satp (if changed) and sret
+ *           back to guest U-mode.
+ *         - If v->exit_to_host == 1: restore full host context and return to
+ *           the caller of pvm_switcher_enter() (longjmp-style).
+ */
+#include <linux/linkage.h>
+#include <asm/asm.h>
+#include <asm/csr.h>
+#include "pvm_asm_offsets.h"
+
+	.macro LDPTR rd, base, off
+	li \rd, \off
+	add \rd, \base, \rd
+	ld \rd, 0(\rd)
+	.endm
+	.section .text
+	.align 2
+SYM_FUNC_START(pvm_switcher_trap_entry)
+	csrrw sp, sscratch, sp
+	bnez sp, .Lpvm_from_guest
+
+	/*
+	 * Trap originated in host S-mode (sscratch == 0): restore host stvec and
+	 * re-enable SIE so host Linux handle_exception services the IRQ/fault.
+	 */
+	csrrw sp, sscratch, sp		/* restore interrupted host sp; sscratch = 0 */
+	addi sp, sp, -16
+	sd t0, 0(sp)
+	sd t1, 8(sp)
+	asm_per_cpu t0, pvm_active_vcpu, t1
+	ld t0, 0(t0)
+	LDPTR t1, t0, PVM_HCTX_OFF
+	ld t0, PVM_HCTX_STVEC(t1)
+	csrw stvec, t0
+	ld t0, PVM_HCTX_SSCRATCH(t1)
+	csrw sscratch, t0
+	li t0, SR_SPIE
+	csrs sstatus, t0
+	ld t0, 0(sp)
+	ld t1, 8(sp)
+	addi sp, sp, 16
+	sret
+
+.Lpvm_from_guest:
+	/* sp = hctx.stack_top, sscratch = guest sp */
+	addi sp, sp, -288
+	sd ra, 0(sp)
+	sd gp, 8(sp)
+	sd tp, 16(sp)
+	sd t0, 24(sp)
+	sd t1, 32(sp)
+	sd t2, 40(sp)
+	sd s0, 48(sp)
+	sd s1, 56(sp)
+	sd a0, 64(sp)
+	sd a1, 72(sp)
+	sd a2, 80(sp)
+	sd a3, 88(sp)
+	sd a4, 96(sp)
+	sd a5, 104(sp)
+	sd a6, 112(sp)
+	sd a7, 120(sp)
+	sd s2, 128(sp)
+	sd s3, 136(sp)
+	sd s4, 144(sp)
+	sd s5, 152(sp)
+	sd s6, 160(sp)
+	sd s7, 168(sp)
+	sd s8, 176(sp)
+	sd s9, 184(sp)
+	sd s10, 192(sp)
+	sd s11, 200(sp)
+	sd t3, 208(sp)
+	sd t4, 216(sp)
+	sd t5, 224(sp)
+	sd t6, 232(sp)
+	csrr t0, sscratch
+	sd t0, 240(sp)			/* tf->sp = guest sp */
+	csrw sscratch, zero
+	csrr t0, sepc
+	sd t0, 248(sp)
+	csrr t0, sstatus
+	sd t0, 256(sp)
+	csrr t0, scause
+	sd t0, 264(sp)
+	csrr t0, stval
+	sd t0, 272(sp)
+
+	/* Restore host gp/tp so C code can use current/preempt_count/percpu.
+	 * v is stored at (stack_top + 8) = sp + 296 (sp was decremented by 288). */
+	ld t0, 296(sp)
+	mv s2, t0			/* keep v in host s2 during C call */
+	LDPTR t1, t0, PVM_HCTX_OFF
+	ld gp, PVM_HCTX_GP(t1)
+	ld tp, PVM_HCTX_TP(t1)
+	ld t2, PVM_HCTX_STVEC(t1)
+	csrw stvec, t2
+	ld t2, PVM_HCTX_SIE(t1)
+	csrw sie, t2
+
+	/* Copy 288-byte trap frame to v->tf */
+	LDPTR t2, t0, PVM_TF_OFF
+	mv t3, sp
+	li t4, PVM_TF_WORDS
+.Lcopy_tf:
+	ld t5, 0(t3)
+	sd t5, 0(t2)
+	addi t3, t3, 8
+	addi t2, t2, 8
+	addi t4, t4, -1
+	bnez t4, .Lcopy_tf
+
+	mv a0, s2
+	LDPTR a1, s2, PVM_TF_OFF
+	call pvm_vcpu_trap_handler
+	mv s1, a0			/* target shadow satp */
+
+	asm_per_cpu t0, pvm_active_vcpu, t1
+	ld t0, 0(t0)
+	li t1, PVM_EXIT_FLAG_OFF
+	add t1, t0, t1
+	lb t1, 0(t1)
+	bnez t1, .Lreturn_to_host
+
+	/* Switch back from host satp to guest shadow satp before sret to U-mode */
+	csrw satp, s1
+	sfence.vma
+.Lskip_satp:
+	la t2, pvm_switcher_trap_entry
+	csrw stvec, t2
+	asm_per_cpu t0, pvm_active_vcpu, t1
+	ld t0, 0(t0)
+	LDPTR t3, t0, PVM_TF_OFF
+	ld t0, 248(t3)
+	csrw sepc, t0
+	ld t0, 256(t3)
+	csrw sstatus, t0
+
+	ld ra, 0(t3)
+	ld gp, 8(t3)
+	ld tp, 16(t3)
+	ld t1, 32(t3)
+	ld t2, 40(t3)
+	ld s0, 48(t3)
+	ld s1, 56(t3)
+	ld a0, 64(t3)
+	ld a1, 72(t3)
+	ld a2, 80(t3)
+	ld a3, 88(t3)
+	ld a4, 96(t3)
+	ld a5, 104(t3)
+	ld a6, 112(t3)
+	ld a7, 120(t3)
+	ld s2, 128(t3)
+	ld s3, 136(t3)
+	ld s4, 144(t3)
+	ld s5, 152(t3)
+	ld s6, 160(t3)
+	ld s7, 168(t3)
+	ld s8, 176(t3)
+	ld s9, 184(t3)
+	ld s10, 192(t3)
+	ld s11, 200(t3)
+	ld t4, 216(t3)
+	ld t5, 224(t3)
+	ld t6, 232(t3)
+
+	addi t1, t3, PVM_TF_TO_HCTX
+	ld t0, 240(t3)
+	csrw sscratch, t0		/* sscratch = guest sp */
+	ld sp, PVM_HCTX_STACK_TOP(t1)	/* sp = hctx.stack_top */
+	ld t1, 32(t3)
+	ld t0, 24(t3)
+	ld t3, 208(t3)
+	csrrw sp, sscratch, sp		/* sp = guest sp, sscratch = hctx.stack_top */
+	sret
+
+.Lreturn_to_host:
+	/* Longjmp back to pvm_switcher_enter's caller with host context restored */
+	asm_per_cpu t0, pvm_active_vcpu, t1
+	ld t0, 0(t0)
+	LDPTR t1, t0, PVM_HCTX_OFF
+	ld t2, PVM_HCTX_SATP(t1)
+	csrw satp, t2
+	sfence.vma
+	ld t2, PVM_HCTX_STVEC(t1)
+	csrw stvec, t2
+	ld t2, PVM_HCTX_SIE(t1)
+	csrw sie, t2
+	ld t2, PVM_HCTX_SSCRATCH(t1)
+	csrw sscratch, t2
+	ld t2, PVM_HCTX_SSTATUS(t1)
+	csrw sstatus, t2
+
+	ld gp, PVM_HCTX_GP(t1)
+	ld tp, PVM_HCTX_TP(t1)
+	ld ra, PVM_HCTX_RA(t1)
+	ld s0, (PVM_HCTX_SREGS + 0)(t1)
+	ld s1, (PVM_HCTX_SREGS + 8)(t1)
+	ld s2, (PVM_HCTX_SREGS + 16)(t1)
+	ld s3, (PVM_HCTX_SREGS + 24)(t1)
+	ld s4, (PVM_HCTX_SREGS + 32)(t1)
+	ld s5, (PVM_HCTX_SREGS + 40)(t1)
+	ld s6, (PVM_HCTX_SREGS + 48)(t1)
+	ld s7, (PVM_HCTX_SREGS + 56)(t1)
+	ld s8, (PVM_HCTX_SREGS + 64)(t1)
+	ld s9, (PVM_HCTX_SREGS + 72)(t1)
+	ld s10, (PVM_HCTX_SREGS + 80)(t1)
+	ld s11, (PVM_HCTX_SREGS + 88)(t1)
+	ld sp, PVM_HCTX_SP(t1)
+	asm_per_cpu t0, pvm_active_vcpu, t1
+	sd zero, 0(t0)
+	ret
+SYM_FUNC_END(pvm_switcher_trap_entry)
+
+/* void pvm_switcher_enter(struct vcpu_pvm *v, unsigned long satp) */
+SYM_FUNC_START(pvm_switcher_enter)
+	asm_per_cpu t0, pvm_active_vcpu, t1
+	sd a0, 0(t0)
+
+	LDPTR t1, a0, PVM_HCTX_OFF
+	sd gp, PVM_HCTX_GP(t1)
+	sd tp, PVM_HCTX_TP(t1)
+	csrr t2, stvec
+	sd t2, PVM_HCTX_STVEC(t1)
+	csrr t2, sie
+	sd t2, PVM_HCTX_SIE(t1)
+	csrr t2, sscratch
+	sd t2, PVM_HCTX_SSCRATCH(t1)
+	csrr t2, sstatus
+	sd t2, PVM_HCTX_SSTATUS(t1)
+	csrr t2, satp
+	sd t2, PVM_HCTX_SATP(t1)
+
+	sd sp, PVM_HCTX_SP(t1)
+	sd ra, PVM_HCTX_RA(t1)
+	sd s0, (PVM_HCTX_SREGS + 0)(t1)
+	sd s1, (PVM_HCTX_SREGS + 8)(t1)
+	sd s2, (PVM_HCTX_SREGS + 16)(t1)
+	sd s3, (PVM_HCTX_SREGS + 24)(t1)
+	sd s4, (PVM_HCTX_SREGS + 32)(t1)
+	sd s5, (PVM_HCTX_SREGS + 40)(t1)
+	sd s6, (PVM_HCTX_SREGS + 48)(t1)
+	sd s7, (PVM_HCTX_SREGS + 56)(t1)
+	sd s8, (PVM_HCTX_SREGS + 64)(t1)
+	sd s9, (PVM_HCTX_SREGS + 72)(t1)
+	sd s10, (PVM_HCTX_SREGS + 80)(t1)
+	sd s11, (PVM_HCTX_SREGS + 88)(t1)
+
+	la t2, pvm_switcher_trap_entry
+	csrw stvec, t2
+	csrw sscratch, zero
+
+	sd a1, PVM_HCTX_LOADED_SATP(t1)
+	csrw satp, a1
+	sfence.vma
+
+	/* Restore guest GPRs from v->tf and enter U-mode */
+	LDPTR t3, a0, PVM_TF_OFF
+	ld t0, 248(t3)
+	csrw sepc, t0
+	ld t0, 256(t3)
+	csrw sstatus, t0
+
+	ld ra, 0(t3)
+	ld gp, 8(t3)
+	ld tp, 16(t3)
+	ld t1, 32(t3)
+	ld t2, 40(t3)
+	ld s0, 48(t3)
+	ld s1, 56(t3)
+	ld a0, 64(t3)
+	ld a1, 72(t3)
+	ld a2, 80(t3)
+	ld a3, 88(t3)
+	ld a4, 96(t3)
+	ld a5, 104(t3)
+	ld a6, 112(t3)
+	ld a7, 120(t3)
+	ld s2, 128(t3)
+	ld s3, 136(t3)
+	ld s4, 144(t3)
+	ld s5, 152(t3)
+	ld s6, 160(t3)
+	ld s7, 168(t3)
+	ld s8, 176(t3)
+	ld s9, 184(t3)
+	ld s10, 192(t3)
+	ld s11, 200(t3)
+	ld t4, 216(t3)
+	ld t5, 224(t3)
+	ld t6, 232(t3)
+
+	addi t1, t3, PVM_TF_TO_HCTX
+	ld t0, 240(t3)
+	csrw sscratch, t0
+	ld sp, PVM_HCTX_STACK_TOP(t1)
+	ld t1, 32(t3)
+	ld t2, 40(t3)
+	ld a0, 64(t3)
+	ld t0, 24(t3)
+	ld t3, 208(t3)
+	csrrw sp, sscratch, sp
+	sret
+SYM_FUNC_END(pvm_switcher_enter)
-- 
2.43.0

