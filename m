Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838661;
	b=FTYdYaNSiEGCKDw5tjuuAC2UOT+6bTQe3DDQ+GcByDPs+C5y8fn3GDXXIubT5xo8dzQz
	 HWZo0LT7kqxWnR4BnhEiwlrr1qdP6+qRL886QG+ITBJlhRmYHU1ziCk7NJhYZAIcNaRLe
	 h6UyfYZhOBfLLnDm3TQCHLVRvG3At9oCa9t+QJmDPdnPYBl+1yohYwddObOq6VCwDVQCu
	 cWm79o2U6TpzXuayxbzEvl28lk5eNnVse2oYRu6rxGbu7oW1Q5uze6MnoIF5Rm/Jrc5x4
	 rReqdicPpSaESfRgfHwf6/B27XhP8fpsE4C3bqCwoIRBLkUOT64oXw7LMAaeehizdhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838661;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jn8w+LWAhd+5xr+1NLsKsaGSTzUnh+p6efb9ZTaRxlk=;
	b=wZXpCzdCYpyuYRWAx/670eMNO9KYdtby9CZcA6dqUZdw+rhTlO/6ewIwin3BxFdMXt22
	 w3j/z/wDqlKxRJ4fgzHZJlsDiCPygz+3Z29MnxAXQ95HF4zQgvCsuv2zU6kVVSlvT3qde
	 fsxYBoTyBrXKpE7DLMjZrehFlOcNTCktzY4xo9u6WrA2Moq1qA1u88Hpo+vyBk+pLBDNY
	 HTZitJvyAfo4FGhhhXUahag2oDgTt18U0bYRUpKNB0My/8KI+uNvE9LIHuyGZIZWxvWQY
	 BLO8uZpL0EQtFosN1T8XhqiKtGBRrg0j4zp4MSLRMD3BX220Rh7Kn8y/5nt23GLNoxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lingcage.com;
	spf=pass smtp.mailfrom=lingcage.com;
	arc=none smtp.remote-ip=115.124.28.76
Received: from out28-76.mail.aliyun.com (out28-76.mail.aliyun.com [115.124.28.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82404606A6A4
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82404606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lingcage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lingcage.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0085465-0.000253743-0.9912;FP=7373347013991711421|4|2|7|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=ruoqing.he@lingcage.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kSknxOS_1797838652;
Received: from ubuntu..(mailfrom:ruoqing.he@lingcage.com fp:SMTPD_---.kSknxOS_1797838652 cluster:ay29)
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
Subject: [RFC PATCH 06/10] KVM: riscv: Enable in-kernel AIA for PVM backend
Date: Mon, 21 Dec 2026 07:36:41 +0000
Message-ID: <20261221073645.3768556-7-ruoqing.he@lingcage.com>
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

Register the shared in-kernel AIA in emulated mode on PVM hosts, as
there are no guest external interrupt files without the H extension. Let
AIA AUTO mode fall back to EMUL when no HGEIs are available. Emulate
S-mode AIA CSRs so guests can use APLIC and IMSIC.

Signed-off-by: Ruoqing He <ruoqing.he@lingcage.com>
---
 arch/riscv/include/asm/kvm_aia.h |   5 ++
 arch/riscv/kvm/Makefile          |   1 +
 arch/riscv/kvm/aia.c             |  28 +++++++
 arch/riscv/kvm/aia_device.c      |  10 ++-
 arch/riscv/kvm/pvm/aia_pvm.c     | 125 +++++++++++++++++++++++++++++++
 arch/riscv/kvm/pvm/pvm.c         |  33 +++++++-
 arch/riscv/kvm/pvm/pvm.h         |   3 +
 7 files changed, 202 insertions(+), 3 deletions(-)
 create mode 100644 arch/riscv/kvm/pvm/aia_pvm.c

diff --git a/arch/riscv/include/asm/kvm_aia.h b/arch/riscv/include/asm/kvm_aia.h
index 4b3a8ff763..6183cf79ea 100644
--- a/arch/riscv/include/asm/kvm_aia.h
+++ b/arch/riscv/include/asm/kvm_aia.h
@@ -176,5 +176,10 @@ void kvm_riscv_aia_enable(void);
 void kvm_riscv_aia_disable(void);
 int kvm_riscv_aia_init(void);
 void kvm_riscv_aia_exit(void);
+int kvm_riscv_aia_pvm_register(void);
+void kvm_riscv_aia_pvm_unregister(void);
+DECLARE_STATIC_KEY_FALSE(kvm_riscv_aia_sw_only);
+#define kvm_riscv_aia_sw_only_enabled() \
+	static_branch_unlikely(&kvm_riscv_aia_sw_only)
 
 #endif
diff --git a/arch/riscv/kvm/Makefile b/arch/riscv/kvm/Makefile
index 5680977a0f..28d87da85b 100644
--- a/arch/riscv/kvm/Makefile
+++ b/arch/riscv/kvm/Makefile
@@ -51,6 +51,7 @@ obj-$(CONFIG_KVM_PVM) += kvm-pvm.o
 
 kvm-pvm-y += pvm/ops.o
 kvm-pvm-y += pvm/pvm.o
+kvm-pvm-y += pvm/aia_pvm.o
 kvm-pvm-y += pvm/host_mmu.o
 kvm-pvm-y += pvm/switcher.o
 
diff --git a/arch/riscv/kvm/aia.c b/arch/riscv/kvm/aia.c
index 82d4c66635..08ebbfd3a5 100644
--- a/arch/riscv/kvm/aia.c
+++ b/arch/riscv/kvm/aia.c
@@ -35,6 +35,7 @@ EXPORT_SYMBOL_GPL(kvm_riscv_aia_nr_hgei);
 unsigned int kvm_riscv_aia_max_ids;
 DEFINE_STATIC_KEY_FALSE(kvm_riscv_aia_available);
 EXPORT_SYMBOL_GPL(kvm_riscv_aia_available);
+DEFINE_STATIC_KEY_FALSE(kvm_riscv_aia_sw_only);
 
 static inline unsigned long aia_hvictl_value(bool ext_irq_pending)
 {
@@ -781,4 +782,31 @@ void kvm_riscv_aia_exit(void)
 }
 EXPORT_SYMBOL_GPL(kvm_riscv_aia_exit);
 
+int kvm_riscv_aia_pvm_register(void)
+{
+	int rc;
+
+	/* Pure software AIA (EMUL mode): no HGEI hardware files on PVM hosts */
+	atomic_set(&kvm_riscv_aia_nr_hgei, 0);
+	kvm_riscv_aia_max_ids = IMSIC_MAX_ID;
+
+	rc = kvm_register_device_ops(&kvm_riscv_aia_device_ops,
+				     KVM_DEV_TYPE_RISCV_AIA);
+	if (rc)
+		return rc;
+	static_branch_enable(&kvm_riscv_aia_available);
+	static_branch_enable(&kvm_riscv_aia_sw_only);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(kvm_riscv_aia_pvm_register);
+
+void kvm_riscv_aia_pvm_unregister(void)
+{
+	if (!kvm_riscv_aia_available())
+		return;
+	kvm_unregister_device_ops(KVM_DEV_TYPE_RISCV_AIA);
+	static_branch_disable(&kvm_riscv_aia_sw_only);
+	static_branch_disable(&kvm_riscv_aia_available);
+}
+EXPORT_SYMBOL_GPL(kvm_riscv_aia_pvm_unregister);
 
diff --git a/arch/riscv/kvm/aia_device.c b/arch/riscv/kvm/aia_device.c
index 5e88fb9ae5..f67b79b4c2 100644
--- a/arch/riscv/kvm/aia_device.c
+++ b/arch/riscv/kvm/aia_device.c
@@ -25,7 +25,7 @@ static int aia_create(struct kvm_device *dev, u32 type)
 	if (irqchip_in_kernel(kvm))
 		return -EEXIST;
 
-	if (kvm_riscv_isa_check_host(SSAIA))
+	if (!kvm_riscv_aia_sw_only_enabled() && kvm_riscv_isa_check_host(SSAIA))
 		return -ENODEV;
 
 	ret = -EBUSY;
@@ -65,8 +65,14 @@ static int aia_config(struct kvm *kvm, unsigned long type,
 			switch (*nr) {
 			case KVM_DEV_RISCV_AIA_MODE_EMUL:
 				break;
-			case KVM_DEV_RISCV_AIA_MODE_HWACCEL:
 			case KVM_DEV_RISCV_AIA_MODE_AUTO:
+				/* Fall back to EMUL if no guest external interrupts exist */
+				if (!atomic_read(&kvm_riscv_aia_nr_hgei)) {
+					*nr = KVM_DEV_RISCV_AIA_MODE_EMUL;
+					break;
+				}
+				fallthrough;
+			case KVM_DEV_RISCV_AIA_MODE_HWACCEL:
 				/*
 				 * HW Acceleration and Auto modes only
 				 * supported on host with non-zero guest
diff --git a/arch/riscv/kvm/pvm/aia_pvm.c b/arch/riscv/kvm/pvm/aia_pvm.c
new file mode 100644
index 0000000000..8adac8167e
--- /dev/null
+++ b/arch/riscv/kvm/pvm/aia_pvm.c
@@ -0,0 +1,125 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KVM: RISC-V/PVM: S-mode AIA v1.0 CSR virtualization over the in-kernel
+ * AIA device model (APLIC + emulated IMSIC).
+ * Guest S-mode uses ratified AIA v1.0 siselect/sireg/stopei/stopi CSRs;
+ * kvm-pvm.ko emulates them atomically against the per-vCPU software IMSIC
+ * file and mirrors IRQ_VS_EXT into virtual sip.SEIP (cause 9, matching
+ * hvictl.IID=9 on H-extension hosts).
+ */
+#include <linux/kvm_host.h>
+#include <linux/irqchip/riscv-imsic.h>
+#include <asm/kvm_vcpu_insn.h>
+#include "pvm.h"
+
+#define PVM_CSR_SISELECT	0x150
+#define PVM_CSR_SIREG		0x151
+#define PVM_CSR_STOPEI		0x15c
+#define PVM_CSR_STOPI		0xdb0
+
+bool pvm_aia_is_csr(int csr)
+{
+	return csr == PVM_CSR_SISELECT || csr == PVM_CSR_SIREG ||
+	       csr == PVM_CSR_STOPEI || csr == PVM_CSR_STOPI;
+}
+
+static int pvm_aia_sireg_rmw(struct vcpu_pvm *v, unsigned long *old,
+			     unsigned long new_val, unsigned long wr_mask)
+{
+	unsigned long isel = v->vcpu.arch.aia_context.guest_csr.vsiselect & ISELECT_MASK;
+	int rc;
+
+	/*
+	 * Major interrupt priority array iprio0..iprio15: default priorities (read-only 0).
+	 * On RV64, odd iprio indices are reserved and must raise #ILL.
+	 */
+	if (isel >= ISELECT_IPRIO0 && isel <= ISELECT_IPRIO15) {
+#ifndef CONFIG_32BIT
+		if (isel & 1)
+			return -EINVAL;
+#endif
+		*old = 0;
+		return 0;
+	}
+
+	/* IMSIC indirect registers: eidelivery(0x70), eithreshold(0x72), eip0..63, eie0..63 */
+	if (isel == IMSIC_EIDELIVERY || isel == IMSIC_EITHRESHOLD ||
+	    (isel >= IMSIC_EIP0 && isel <= IMSIC_LAST)) {
+		rc = kvm_pvm_aia_rmw_imsic(&v->vcpu, isel, old, new_val, wr_mask);
+		return (rc == KVM_INSN_CONTINUE_NEXT_SEPC) ? 0 : -EINVAL;
+	}
+
+	/* Reserved IMSIC indirect range 0x71 and 0x73..0x7f: read 0, ignore writes */
+	if (isel == 0x71 || (isel >= 0x73 && isel <= 0x7f)) {
+		*old = 0;
+		return 0;
+	}
+	return -EINVAL;
+}
+
+static int pvm_aia_topei_rmw(struct vcpu_pvm *v, unsigned long *old,
+			     unsigned long wr_mask)
+{
+	unsigned long topei = 0;
+	int rc;
+
+	/*
+	 * Per AIA v1.0, stopei reads/clears the IMSIC top pending-and-enabled IID
+	 * independently of eidelivery and sie.SEIE. A write clears the pending bit
+	 * of the reported IID (EOI).
+	 */
+	rc = kvm_pvm_aia_rmw_imsic(&v->vcpu, KVM_RISCV_AIA_IMSIC_TOPEI,
+				   &topei, 0, wr_mask ? -1UL : 0);
+	if (rc != KVM_INSN_CONTINUE_NEXT_SEPC)
+		return -EINVAL;
+	*old = topei;
+	return 0;
+}
+
+/*
+ * Single-call atomic read-modify-write for AIA CSRs.
+ * wr_mask == 0 means a pure read (e.g. csrrs/csrrc with rs1=x0).
+ */
+bool pvm_aia_vcsr_rmw(struct vcpu_pvm *v, int csr, unsigned long *old,
+		      unsigned long new_val, unsigned long wr_mask)
+{
+	unsigned long pending;
+
+	if (!v->ssaia || !kvm_pvm_aia_initialized(v->vcpu.kvm))
+		return false;
+
+	*old = 0;
+	switch (csr) {
+	/* PVM guests have no VS-mode; guest_csr.vsiselect stores S-mode siselect. */
+	case PVM_CSR_SISELECT:
+		*old = v->vcpu.arch.aia_context.guest_csr.vsiselect & ISELECT_MASK;
+		if (wr_mask)
+			v->vcpu.arch.aia_context.guest_csr.vsiselect =
+				((*old & ~wr_mask) | (new_val & wr_mask)) & ISELECT_MASK;
+		return true;
+	case PVM_CSR_SIREG:
+		return pvm_aia_sireg_rmw(v, old, new_val, wr_mask) == 0;
+	case PVM_CSR_STOPEI:
+		return pvm_aia_topei_rmw(v, old, wr_mask) == 0;
+	case PVM_CSR_STOPI:
+		if (wr_mask)
+			return false; /* read-only CSR */
+		pvm_vcpu_refresh_sip(v);
+		pending = v->v_sip & v->v_sie;
+		/*
+		 * AIA default priority order at S-mode: SEI(9) > SSI(1) > STI(5).
+		 * With iprio[i]==0, stopi.IPRIO is 0 for SEI and 255 for lower-priority IIDs.
+		 */
+		if (pending & (1UL << IRQ_S_EXT))
+			*old = ((unsigned long)IRQ_S_EXT << TOPEI_ID_SHIFT) | 0UL;
+		else if (pending & (1UL << IRQ_S_SOFT))
+			*old = ((unsigned long)IRQ_S_SOFT << TOPEI_ID_SHIFT) | 255UL;
+		else if (pending & (1UL << IRQ_S_TIMER))
+			*old = ((unsigned long)IRQ_S_TIMER << TOPEI_ID_SHIFT) | 255UL;
+		else
+			*old = 0;
+		return true;
+	default:
+		return false;
+	}
+}
diff --git a/arch/riscv/kvm/pvm/pvm.c b/arch/riscv/kvm/pvm/pvm.c
index 7a174bbbb6..ec10128e26 100644
--- a/arch/riscv/kvm/pvm/pvm.c
+++ b/arch/riscv/kvm/pvm/pvm.c
@@ -447,6 +447,30 @@ static bool pvm_emulate_priv_insn(struct vcpu_pvm *v, u32 insn)
 		bool write = true;
 
 		src = (funct3 & 4) ? (unsigned long)rs1 : tf_get(tf, rs1);
+		if (pvm_aia_is_csr(csr)) {
+			unsigned long wr_mask;
+			/* Single atomic RMW against the software IMSIC state */
+			switch (funct3 & 3) {
+			case 1:
+				wr_mask = -1UL;
+				new_val = src;
+				break;
+			case 2:
+				wr_mask = (rs1 == 0) ? 0 : src;
+				new_val = -1UL;
+				break;
+			default:
+				wr_mask = (rs1 == 0) ? 0 : src;
+				new_val = 0;
+				break;
+			}
+			if (!pvm_aia_vcsr_rmw(v, csr, &old, new_val, wr_mask))
+				return false;
+			tf_set(tf, rd, old);
+			tf->sepc += 4;
+			return true;
+		}
+
 		old = pvm_vcsr_read(v, csr, &ok);
 		if (!ok)
 			return false;
@@ -2118,11 +2142,17 @@ static int __init pvm_init(void)
 	r = kvm_riscv_backend_register(&kvm_riscv_pvm_ops);
 	if (r)
 		return r;
-	r = kvm_init(sizeof(struct vcpu_pvm), __alignof__(struct vcpu_pvm), THIS_MODULE);
+	r = kvm_riscv_aia_pvm_register();
 	if (r)
 		goto err_unregister;
+	r = kvm_init(sizeof(struct vcpu_pvm), __alignof__(struct vcpu_pvm), THIS_MODULE);
+	if (r)
+		goto err_aia_unreg;
+	pr_info("kvm-pvm: in-kernel AIA (APLIC + IMSIC EMUL) registered\n");
 	pr_info("kvm-pvm: RISC-V PVM backend registered\n");
 	return 0;
+err_aia_unreg:
+	kvm_riscv_aia_pvm_unregister();
 err_unregister:
 	kvm_riscv_backend_unregister(&kvm_riscv_pvm_ops);
 	return r;
@@ -2132,6 +2162,7 @@ module_init(pvm_init);
 static void __exit pvm_exit(void)
 {
 	kvm_exit();
+	kvm_riscv_aia_pvm_unregister();
 	kvm_riscv_backend_unregister(&kvm_riscv_pvm_ops);
 }
 module_exit(pvm_exit);
diff --git a/arch/riscv/kvm/pvm/pvm.h b/arch/riscv/kvm/pvm/pvm.h
index a9c8d0194f..634e98d590 100644
--- a/arch/riscv/kvm/pvm/pvm.h
+++ b/arch/riscv/kvm/pvm/pvm.h
@@ -258,6 +258,9 @@ int pvm_vcpu_set_reg(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg);
 
 /* Virtual interrupt, timer, and AIA state */
 void pvm_vcpu_refresh_sip(struct vcpu_pvm *v);
+bool pvm_aia_is_csr(int csr);
+bool pvm_aia_vcsr_rmw(struct vcpu_pvm *v, int csr, unsigned long *old,
+		      unsigned long new_val, unsigned long wr_mask);
 
 /* Whitelist of ISA extensions actually virtualized by PVM */
 static const unsigned short pvm_isa_ext_whitelist[] = {
-- 
2.43.0

