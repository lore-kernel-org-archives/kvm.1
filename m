Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996646;
	b=VjxskIATS6ZxFdxFM/Bl+tceuj2xUqbjBhGbEOKlfvLGPHBjx+3P3iOzAt0UQOlCbA20
	 oodwX1JdSi3SvlApBqTqIs7sMXDq26vQqVredZfBtNWy+oKOzxSHQxWwyL1H5JXu5PGhO
	 DlEmiFLCvMFblwOGes4xQSz4DBDbIuGfR0RegRwsUkzxFX4Z3LAjPTqFVo+vihk05l/Fy
	 /JLahQ0wbJVd/Uye2V98s7EyP6D1jfh5y0+mlWZAIEMGHR498cUrV+FBQZdRAlWz1Uebv
	 285iI/Gx75dYDLlpo44ni0rRyBZs2sz2aIoGje2Z+Z3ZZFkj6O7sEu1+nEar72/JV2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996646;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ojRDii5J1fIQutbD344t4EUZlRS8pRrRVCZ2mxU87Y4=;
	b=kQnXs/6HHQoQzVIP9Q9S8GyVwnkNA7D+eWo1JVTfqd/Gghd6NTp70pFt5C3rSowOUcpv
	 wWjIhFx/+TOTPRzlYE9H4FLbof9Ozt6W5BGJjvilkA4OWfZSc5rJ4dUxU0YD6WBRif1Ta
	 X5hg+ETZsftPqbDJlQoaqjWfHT/pNZ6glDKxPel3YFdv2z7Hj58DuktJmN18uXDauksZA
	 +w2q+L0IGuFpmsul2Jcm98dGzQ4/eX58zisHwMF+HX3rrcTQIar2mmiIBgM7xPtub1hj1
	 6mxCkRAjp+gjP5/kntTUvRdwhXJuYyHYBbqicobR1/u8PoESQgv7hN1LtIfhaA8iclw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Ocsor372;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AB3606A333
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 03:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93AB3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Ocsor372
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ojRDii5J1fIQutbD344t4EUZlRS8pRrRVCZ2mxU87Y4=;
	b=Ocsor372FGvYWcLGnO6efucVzRCP3dWZzGjtFjrm8oh5ReF2Ap6R6Ygwp2tHOsWPBT4oR6ews
	bWROCU4w9R3C4HDbmYrjtwosWTReuOBGiRuwmXGN+gv0E4OX7NfwAFfI+9TJQo2gLk+0PiOo3u6
	ARqRRnlZSrKsmxI6TIcHvZY=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXf4kN3zRhRy;
	Wed, 23 Dec 2026 11:29:06 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id B844B40591;
	Wed, 23 Dec 2026 11:30:43 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:41 +0800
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
Subject: [RFC PATCH 18/86] KVM: arm64: pvm: Fetch guest instructions on UNKNOWN exceptions
Date: Wed, 23 Dec 2026 11:28:26 +0800
Message-ID: <20261223032939.2588-19-jiangkunkun@huawei.com>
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

For EC=UNKNOWN the ISS is RES0 (DDI0487M.c D24.2.44), so KVM has to
read the instruction. By the time the host handles the exit, the guest
PC may no longer be mapped.

Fetch the instruction in hyp while the guest mappings are still
active. Only guest kernel traps need decoding. If the load itself
faults, use a KVM exception table fixup to restore the original exit
state.

Use trapped_insn_valid to distinguish a failed instruction fetch from
UDF #0, which is encoded as zero.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_host.h       |  5 ++
 arch/arm64/kvm/hyp/include/hyp/switch.h | 82 +++++++++++++++++++++++++
 arch/arm64/kvm/hyp/vhe/switch.c         |  1 +
 3 files changed, 88 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index e0cef2f375ae..03ca9fb96a8d 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -1028,6 +1028,11 @@ struct kvm_vcpu_arch {
 
 	/* Hyp-readable copy of kvm_vcpu::pid */
 	pid_t pid;
+
+	/* PVM state */
+	/* Opcode handed from hyp to host for the current UNKNOWN exit. */
+	u32 trapped_insn;
+	bool trapped_insn_valid;
 };
 
 #if ARM64_S390_COMMON == 1
diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index 2db3c27e294b..95056f9bb3d7 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -14,6 +14,7 @@
 #include <linux/kvm_host.h>
 #include <linux/types.h>
 #include <linux/jump_label.h>
+#include <linux/uaccess.h>
 #include <uapi/linux/psci.h>
 
 #include <kvm/arm_psci.h>
@@ -1019,4 +1020,85 @@ static __always_inline void __kvm_unexpected_el2_exception(void)
 	write_sysreg_el2(__guest_exit_restore_elr_and_panic, SYS_ELR);
 }
 
+/*
+ * The live shadow S1 can lose the guest PC mapping while PVM handles an
+ * exit.  The normal host exception table does not serve the PVM vector, so
+ * use the KVM exception table for this load and recover through its fixup.
+ */
+#define __pvm_load_insn(op, addr, insn)                          \
+({                                                              \
+	int __err = 0;                                          \
+	asm volatile(                                           \
+	"1: " op " %w[i], [%[a]]\n"                            \
+	"   b 3f\n"                                            \
+	"2: mov %w[e], %[efault]\n"                           \
+	"3:\n"                                                \
+	__KVM_EXTABLE(1b, 2b)                                  \
+	: [e] "+r" (__err), [i] "+r" (insn)                     \
+	: [a] "r" (addr), [efault] "i" (-EFAULT)                \
+	: "memory");                                            \
+	__err;                                                  \
+})
+
+static __always_inline int kvm_pvm_guest_insn_read(u32 *insnp)
+{
+	u64 elr, spsr, esr, far;
+	u32 insn = 0;
+	int err;
+
+	/* An intervening data abort overwrites these exit registers. */
+	elr = read_sysreg_el2(SYS_ELR);
+	spsr = read_sysreg_el2(SYS_SPSR);
+	esr = read_sysreg_el2(SYS_ESR);
+	far = read_sysreg_el2(SYS_FAR);
+
+	if (elr & BIT(55)) {
+		__uaccess_disable_hw_pan();
+		err = __pvm_load_insn("ldr", elr, insn);
+		__uaccess_enable_hw_pan();
+	} else {
+		err = __pvm_load_insn("ldtr", elr, insn);
+	}
+
+	if (err) {
+		write_sysreg_el2(elr, SYS_ELR);
+		write_sysreg_el2(spsr, SYS_SPSR);
+		write_sysreg_el2(esr, SYS_ESR);
+		write_sysreg_el2(far, SYS_FAR);
+		*insnp = 0;
+		return err;
+	}
+
+	*insnp = le32_to_cpu((__force __le32)insn);
+	return 0;
+}
+
+static inline bool kvm_hyp_handle_unknown(struct kvm_vcpu *vcpu,
+					  u64 *exit_code)
+{
+	u32 insn;
+
+	if (!is_pvm_mode())
+		return false;
+
+	vcpu->arch.trapped_insn_valid = false;
+
+	/*
+	 * Only the guest kernel's privileged instructions are emulated here;
+	 * those of its userspace are UNDEFINED at EL0, which the host delivers.
+	 */
+	if (!vcpu_mode_priv(vcpu))
+		return false;
+
+	/* A failed read leaves EC=UNKNOWN. */
+	if (kvm_pvm_guest_insn_read(&insn))
+		return false;
+
+	/* Hand the opcode to the host without reading guest memory again. */
+	vcpu->arch.trapped_insn = insn;
+	vcpu->arch.trapped_insn_valid = true;
+
+	return false;
+}
+
 #endif /* __ARM64_KVM_HYP_SWITCH_H__ */
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index d5dd0fc05a7f..044ac4f21e61 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -638,6 +638,7 @@ static bool kvm_hyp_handle_impdef(struct kvm_vcpu *vcpu, u64 *exit_code)
 
 static const exit_handler_fn hyp_exit_handlers[] = {
 	[0 ... ESR_ELx_EC_MAX]		= NULL,
+	[ESR_ELx_EC_UNKNOWN]		= kvm_hyp_handle_unknown,
 	[ESR_ELx_EC_PC_ALIGN]		= kvm_hyp_handle_pc_align,
 	[ESR_ELx_EC_CP15_32]		= kvm_hyp_handle_cp15_32,
 	[ESR_ELx_EC_SYS64]		= kvm_hyp_handle_sysreg_vhe,
