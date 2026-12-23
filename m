Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996624;
	b=e3GqNal8NaJyQgGxP5FohlJAAaabuEJ8GukdoQCexR6UEIYTyi2682BUJnQL5HG5+Ph/
	 3NjGD488H0YMud/ocX3rrd2yhN9NgWyZVpF/VJQ4fywvMxE74JKfMrC9llbXW3DhzkGW0
	 svzBkMJmipvbjqFkIUrWOhj54ZR/1hDQQE6BhYJFe0IblsEPMHjzwgmM+Zc2lJ3Ucls5I
	 YdsORDVTbyhdDGKxiY4c9i3dStdchEqbhy2JYEPL0yvz1zjWQVoXWgzph7nuiGKscfWgw
	 TaS7pFfeetHcykiRaQoWN/Qt/7o5F09Fhsg3L5cAjGCGXUSl3LfPOnVUrafkMq2MUSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996624;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=D9FtXLTOR673hvR77DpNbzPiBQt7GixdfvnLoHo68Qw=;
	b=dZ5gd28sOLv/pe0CNivdxi7BdsFsDRLsJsBSmkc84Y0OSBkV7QZlGgt3rUi4kuDn6+MF
	 Cg0Utw0mndfHPRuRrNkz5aBWMIchzcHjMSxcVmEBIVrno/985OVrHDbYrMlLCBLTV0H1S
	 kshtcg11yIxIKbnxhcJB/lusTHnso0jjSCGl5I/tja+ngMDvL6Oqfp6f5h4vZolq0RjKy
	 BYWt4UuoIFROVQ9yqYbWT19K6Z87rJybdnfm5pjZy9HkeenIiP1qZiAoh/U0T2T8/XLxi
	 v+Rfu10RCk1/ykBOh/frcZf1q8ChJjXAe+acpuwG7vlqn+ZAaRuxm3beRQ7DEuRsPEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=BOMbF0at;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5425606A33B
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 03:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5425606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=BOMbF0at
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=D9FtXLTOR673hvR77DpNbzPiBQt7GixdfvnLoHo68Qw=;
	b=BOMbF0atBMW8f8Omn7M9h4raNe91He1T1PdaXct0wZxzwRb2hICW3m+DYBg19/7QOecPD2Ir7
	zhybNKzGs/d23Nf/XAiF7KzzeVlk7mV5HiGBulA9EMUT9Og3wEJMcueSaPI/uIDEZDVb4DOc2S8
	NGCvHyowJSzI8TI0xP5kFQM=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jvHX04qSszLlYC;
	Wed, 23 Dec 2026 11:28:32 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id AC4C94058F;
	Wed, 23 Dec 2026 11:30:15 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:13 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 05/86] KVM: arm64: pvm: Use EL1 state for exception recovery and panic
Date: Wed, 23 Dec 2026 11:28:13 +0800
Message-ID: <20261223032939.2588-6-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)

From: Qinxiong Yang <yangqinxiong@huawei.com>

On a PVM host, ELR_EL1 holds the exception return address used for
the KVM exception table lookup. Use the hyp register accessors to
read that address and write the fixup address back to ELR_EL1.

Without a fixup, the vector unwinds its frame and executes ERET to reach
the panic path. A legal return makes ELR_EL1 and SPSR_EL1 UNKNOWN (Arm
ARM, R_BWCFK). The same applies to ESR_EL1 and FAR_EL1 on return from
EL1 (DDI0487M.c D24.2.44 and D24.2.47).

Save these registers in the per-CPU hyp context before redirecting the
return. Restore them only on that path, as an invalid vector branches
directly to the panic handler with its exception state still live.

Report the EL1 syndrome and fault address. Omit HPFAR_EL2, which an
EL1 host cannot read.

Mark the new panic entry with NOKPROBE() as it introduces another
symbol boundary in the guest switch.

Signed-off-by: Yuyi Hu <huyuyi1@huawei.com>
Signed-off-by: Qinxiong Yang <yangqinxiong@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kernel/asm-offsets.c         |  4 ++++
 arch/arm64/kvm/hyp/include/hyp/switch.h | 24 +++++++++++++++++++-----
 arch/arm64/kvm/hyp/pvm-switch.S         | 12 ++++++++++++
 arch/arm64/kvm/hyp/vhe/switch.c         |  5 +++++
 4 files changed, 40 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kernel/asm-offsets.c b/arch/arm64/kernel/asm-offsets.c
index 9d603317eeb9..953912b7ac5e 100644
--- a/arch/arm64/kernel/asm-offsets.c
+++ b/arch/arm64/kernel/asm-offsets.c
@@ -126,6 +126,10 @@ int main(void)
   DEFINE(NVHE_INIT_HCR_EL2,	offsetof(struct kvm_nvhe_init_params, hcr_el2));
   DEFINE(NVHE_INIT_VTTBR,	offsetof(struct kvm_nvhe_init_params, vttbr));
   DEFINE(NVHE_INIT_VTCR,	offsetof(struct kvm_nvhe_init_params, vtcr));
+
+	DEFINE(CPU_SPSR_EL2,	offsetof(struct kvm_cpu_context, sys_regs[SPSR_EL2]));
+	DEFINE(CPU_ESR_EL2,	offsetof(struct kvm_cpu_context, sys_regs[ESR_EL2]));
+	DEFINE(CPU_FAR_EL2,	offsetof(struct kvm_cpu_context, sys_regs[FAR_EL2]));
 #endif
 #ifdef CONFIG_CPU_PM
   DEFINE(CPU_CTX_SP,		offsetof(struct cpu_suspend_ctx, sp));
diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index 22c15e7fef0f..4b40c0461b37 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -967,9 +967,10 @@ static inline bool __fixup_guest_exit(struct kvm_vcpu *vcpu, u64 *exit_code,
 static __always_inline void __kvm_unexpected_el2_exception(void)
 {
 	extern char __guest_exit_restore_elr_and_panic[];
+	struct kvm_cpu_context *ctxt;
 	unsigned long addr, fixup;
 	struct kvm_exception_table_entry *entry, *end;
-	unsigned long elr_el2 = read_sysreg(elr_el2);
+	unsigned long elr = read_sysreg_el2(SYS_ELR);
 
 	entry = &__start___kvm_ex_table;
 	end = &__stop___kvm_ex_table;
@@ -978,18 +979,31 @@ static __always_inline void __kvm_unexpected_el2_exception(void)
 		addr = (unsigned long)&entry->insn + entry->insn;
 		fixup = (unsigned long)&entry->fixup + entry->fixup;
 
-		if (addr != elr_el2) {
+		if (addr != elr) {
 			entry++;
 			continue;
 		}
 
-		write_sysreg(fixup, elr_el2);
+		write_sysreg_el2(fixup, SYS_ELR);
 		return;
 	}
 
 	/* Trigger a panic after restoring the hyp context. */
-	this_cpu_ptr(&kvm_hyp_ctxt)->sys_regs[ELR_EL2] = elr_el2;
-	write_sysreg(__guest_exit_restore_elr_and_panic, elr_el2);
+	ctxt = this_cpu_ptr(&kvm_hyp_ctxt);
+	ctxt->sys_regs[ELR_EL2] = elr;
+
+	if (is_pvm_mode()) {
+		extern char __pvm_guest_exit_restore_elr_and_panic[];
+
+		/* ERET to the panic path makes the EL1 exception state UNKNOWN. */
+		ctxt->sys_regs[SPSR_EL2] = read_sysreg_el2(SYS_SPSR);
+		ctxt->sys_regs[ESR_EL2] = read_sysreg_el2(SYS_ESR);
+		ctxt->sys_regs[FAR_EL2] = read_sysreg_el2(SYS_FAR);
+		write_sysreg_el2(__pvm_guest_exit_restore_elr_and_panic, SYS_ELR);
+		return;
+	}
+
+	write_sysreg_el2(__guest_exit_restore_elr_and_panic, SYS_ELR);
 }
 
 #endif /* __ARM64_KVM_HYP_SWITCH_H__ */
diff --git a/arch/arm64/kvm/hyp/pvm-switch.S b/arch/arm64/kvm/hyp/pvm-switch.S
index 2ddcc17f3310..5671b2558ca5 100644
--- a/arch/arm64/kvm/hyp/pvm-switch.S
+++ b/arch/arm64/kvm/hyp/pvm-switch.S
@@ -53,6 +53,17 @@ alternative_else_nop_endif
 	eret
 	sb
 
+SYM_INNER_LABEL(__pvm_guest_exit_restore_elr_and_panic, SYM_L_GLOBAL)
+	adr_this_cpu x0, kvm_hyp_ctxt, x1
+	ldr	x1, [x0, #CPU_ELR_EL2]
+	msr	elr_el1, x1
+	ldr	x1, [x0, #CPU_SPSR_EL2]
+	msr	spsr_el1, x1
+	ldr	x1, [x0, #CPU_ESR_EL2]
+	msr	esr_el1, x1
+	ldr	x1, [x0, #CPU_FAR_EL2]
+	msr	far_el1, x1
+
 SYM_INNER_LABEL(__pvm_guest_exit_panic, SYM_L_GLOBAL)
 	/*
 	 * The vector has already unwound its frame. The normal guest exit
@@ -134,5 +145,6 @@ alternative_endif
 	ret
 SYM_FUNC_END(__pvm_guest_enter)
 NOKPROBE(__pvm_guest_enter)
+NOKPROBE(__pvm_guest_exit_restore_elr_and_panic)
 NOKPROBE(__pvm_guest_exit_panic)
 NOKPROBE(__pvm_guest_exit)
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 537903a7ec7e..2178bdd5da05 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -704,6 +704,11 @@ static void __noreturn __hyp_call_panic(u64 spsr, u64 elr, u64 par)
 		__deactivate_traps(vcpu);
 	sysreg_restore_host_state_vhe(host_ctxt);
 
+	if (is_pvm_mode())
+		panic("PVM panic at EL1:\n"
+		      "PS:%08llx PC:%016llx ESR_EL1:%08llx\nFAR_EL1:%016llx PAR_EL1:%016llx\nVCPU:%p\n",
+		      spsr, elr, read_sysreg_el2(SYS_ESR), read_sysreg_el2(SYS_FAR), par, vcpu);
+
 	panic("HYP panic:\nPS:%08llx PC:%016llx ESR:%08llx\nFAR:%016llx HPFAR:%016llx PAR:%016llx\nVCPU:%p\n",
 	      spsr, elr,
 	      read_sysreg_el2(SYS_ESR), read_sysreg_el2(SYS_FAR),
