Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996617;
	b=GMsObuiruLTv2jvNDHKXoomP9RYFGvVNo22+xtq/h3BprlYgcjfPJCaCzcsyjzIYJ/j4
	 s5NP/L2U9enliMptcIfqREgc1FPH50XJ2UWegP+kzd8+U3SrVlEGMAZHoy2rNi2lR9aFO
	 KzApv/78X0W79ImZFz6R+goJ2hO3/Ag63D7dccVcsPMM+hMne2KRmlF0CDfKlpT6hTaeT
	 bNrha09FYwWJ1FSypkRy973ttiDpIIxse5DgmGVEvkapanTDo5Sn8KNM5dZQBpnxDTVWt
	 6RET5ZE/gNYPb0wTqd6qJmiv3duDaOZlArH8vduHDAaGWAhy6D7gdwp5JRuU8ijmT+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996617;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=a1I1+fCBpWIr8FdlklqRiQx9Rb8VDD5wmnzRyFyWG94=;
	b=KOVs7vh4BvqABWnwwxpxpOp/S2EjzGznXkuhx4sMbGV0QVBZH3CvZaMZPqaAV0hUQSmJ
	 yN+kFSj95AB0GdH/+ciditXHKzFJqLSckIDJahFIWkA3DBZrzADeRLXD7kNij/PDkCBHE
	 tL//g8OoCO/OAi4LF7sQE99JYCvB++Z2h4+iiw9T1+lP/qgr2Ueg4VCxeL2VMVHSBd6rU
	 5w+0/FVtvDuJ5nEX0s0vo5jVkIfWftms41EFf9sNrrg6DsfpTsqM7GFC4zA34mL8Xn/6z
	 48BTSgbqK+HpCbQ7fJylVgGzHBdulveYXH2Jfa/vJ0dxdO+Pv2BXtoqv4UkJyzJa2aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=FlgV3Phz;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 034C5606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 03:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 034C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=FlgV3Phz
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=a1I1+fCBpWIr8FdlklqRiQx9Rb8VDD5wmnzRyFyWG94=;
	b=FlgV3PhzA845qnUU/ye9JoNqaoHyLgVDCf8P7AksW700X94/foggG5O5NA8JWNJMzIHNpBwfI
	POUTPDOriCqoVHJHM+/WO2qLDE/k9O3D36aqn2ZQiuXxZ0TpI2n/jCeGqsd8mLxdLkFV4zSRsrP
	2O9ZaGwxGLOb7VVEPVLesT0=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jvHWc3BFgzcZyR;
	Wed, 23 Dec 2026 11:28:12 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 29878202E6;
	Wed, 23 Dec 2026 11:30:09 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:06 +0800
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
Subject: [RFC PATCH 02/86] KVM: arm64: pvm: Call VHE helpers directly from EL1
Date: Wed, 23 Dec 2026 11:28:10 +0800
Message-ID: <20261223032939.2588-3-jiangkunkun@huawei.com>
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

Without a usable EL2, KVM cannot install an nVHE hypervisor to handle
its calls. PVM runs the hyp code in the host kernel mappings at EL1, so
it can call the VHE helpers directly.

Select the VHE symbols in PVM mode and use the kernel's per-CPU
accessors. Skip the nVHE setup and the separate hyp mappings.

The host uses the physical SPSR_EL1 for its own exceptions. Keep
the guest's SPSR_EL1 in the vCPU context when injecting an exception
through the VHE helpers.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/assembler.h |  2 +-
 arch/arm64/include/asm/kvm_asm.h   | 11 +++++++----
 arch/arm64/include/asm/kvm_hcall.h |  4 ++--
 arch/arm64/include/asm/kvm_mmu.h   |  3 +++
 arch/arm64/kvm/arm.c               |  4 ++--
 arch/arm64/kvm/hyp/exception.c     |  2 +-
 arch/arm64/kvm/mmu.c               |  5 +++--
 7 files changed, 19 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/include/asm/assembler.h b/arch/arm64/include/asm/assembler.h
index 020670814bda..4f535aa6de88 100644
--- a/arch/arm64/include/asm/assembler.h
+++ b/arch/arm64/include/asm/assembler.h
@@ -173,7 +173,7 @@ lr	.req	x30		// link register
 	/*
 	 * @dst: destination register
 	 */
-#if defined(__KVM_NVHE_HYPERVISOR__) || defined(__KVM_VHE_HYPERVISOR__)
+#if defined(__KVM_NVHE_HYPERVISOR__)
 	.macro	get_this_cpu_offset, dst
 	mrs	\dst, tpidr_el2
 	.endm
diff --git a/arch/arm64/include/asm/kvm_asm.h b/arch/arm64/include/asm/kvm_asm.h
index abda476e023d..5f964ae4f0d2 100644
--- a/arch/arm64/include/asm/kvm_asm.h
+++ b/arch/arm64/include/asm/kvm_asm.h
@@ -195,15 +195,18 @@ extern void *__vhe_undefined_symbol;
  * - Don't let the nVHE hypervisor have access to this, as it will
  *   pick the *wrong* symbol (yes, it runs at EL2...).
  */
-#define CHOOSE_HYP_SYM(sym)		(is_kernel_in_hyp_mode()	\
+#define CHOOSE_HYP_SYM(sym)		((is_kernel_in_hyp_mode() ||	\
+					  is_pvm_mode())		\
 					   ? CHOOSE_VHE_SYM(sym)	\
 					   : CHOOSE_NVHE_SYM(sym))
 
-#define this_cpu_ptr_hyp_sym(sym)	(is_kernel_in_hyp_mode()	\
+#define this_cpu_ptr_hyp_sym(sym)	((is_kernel_in_hyp_mode() ||	\
+					  is_pvm_mode())		\
 					   ? this_cpu_ptr(&sym)		\
 					   : this_cpu_ptr_nvhe_sym(sym))
 
-#define per_cpu_ptr_hyp_sym(sym, cpu)	(is_kernel_in_hyp_mode()	\
+#define per_cpu_ptr_hyp_sym(sym, cpu)	((is_kernel_in_hyp_mode() ||	\
+					  is_pvm_mode())		\
 					   ? per_cpu_ptr(&sym, cpu)	\
 					   : per_cpu_ptr_nvhe_sym(sym, cpu))
 
@@ -244,7 +247,7 @@ struct kvm_nvhe_stacktrace_info {
 #define kvm_ksym_ref(ptr)						\
 	({								\
 		void *val = (ptr);					\
-		if (!is_kernel_in_hyp_mode())				\
+		if (!is_kernel_in_hyp_mode() && !is_pvm_mode())	\
 			val = lm_alias((ptr));				\
 		val;							\
 	 })
diff --git a/arch/arm64/include/asm/kvm_hcall.h b/arch/arm64/include/asm/kvm_hcall.h
index 5f77a8aa2963..53a165da73bf 100644
--- a/arch/arm64/include/asm/kvm_hcall.h
+++ b/arch/arm64/include/asm/kvm_hcall.h
@@ -108,7 +108,7 @@ struct vgic_v5_cpu_if;
  */
 #define kvm_call_hyp(f, ...)						\
 	do {								\
-		if (has_vhe()) {					\
+		if (has_vhe() || is_pvm_mode()) {					\
 			f(__VA_ARGS__);					\
 			isb();						\
 		} else {						\
@@ -120,7 +120,7 @@ struct vgic_v5_cpu_if;
 	({								\
 		typeof(f(__VA_ARGS__)) ret;				\
 									\
-		if (has_vhe()) {					\
+		if (has_vhe() || is_pvm_mode()) {					\
 			ret = f(__VA_ARGS__);				\
 		} else {						\
 			ret = kvm_call_hyp_nvhe(f, ##__VA_ARGS__);	\
diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
index 32392abf2e21..7f03e0e8a00c 100644
--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -122,6 +122,9 @@ void kvm_apply_hyp_relocations(void);
  */
 static __always_inline unsigned long __kern_hyp_va(unsigned long v)
 {
+	if (is_pvm_mode())
+		return v;
+
 /*
  * This #ifndef is an optimisation for when this is called from VHE hyp
  * context.  When called from a VHE non-hyp context, kvm_update_va_mask() will
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 157bf4b81202..22cae93d6483 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -2459,7 +2459,7 @@ static void cpu_init_hyp_mode(void)
 
 static void cpu_hyp_reset(void)
 {
-	if (!is_kernel_in_hyp_mode())
+	if (!is_kernel_in_hyp_mode() && !is_pvm_mode())
 		__hyp_reset_vectors();
 }
 
@@ -2499,7 +2499,7 @@ static void cpu_hyp_init_context(void)
 	kvm_init_host_cpu_context(host_data_ptr(host_ctxt));
 	kvm_init_host_debug_data();
 
-	if (!is_kernel_in_hyp_mode())
+	if (!is_kernel_in_hyp_mode() && !is_pvm_mode())
 		cpu_init_hyp_mode();
 }
 
diff --git a/arch/arm64/kvm/hyp/exception.c b/arch/arm64/kvm/hyp/exception.c
index 7521bddf73e4..8023d30579d0 100644
--- a/arch/arm64/kvm/hyp/exception.c
+++ b/arch/arm64/kvm/hyp/exception.c
@@ -23,7 +23,7 @@
 static void __vcpu_write_spsr(struct kvm_vcpu *vcpu, unsigned long target_mode,
 			      u64 val)
 {
-	if (has_vhe()) {
+	if (has_vhe() && !is_pvm_mode()) {
 		if (target_mode == PSR_MODE_EL1h)
 			vcpu_write_sys_reg(vcpu, val, SPSR_EL1);
 		else
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 1db10d8d6db7..0cebb55aed3c 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -610,7 +610,7 @@ int kvm_share_hyp(void *from, void *to)
 	int ret = 0;
 	u64 pfn;
 
-	if (is_kernel_in_hyp_mode())
+	if (is_kernel_in_hyp_mode() || is_pvm_mode())
 		return 0;
 
 	/*
@@ -655,7 +655,8 @@ void kvm_unshare_hyp(void *from, void *to)
 	phys_addr_t start, end, cur;
 	u64 pfn;
 
-	if (is_kernel_in_hyp_mode() || kvm_host_owns_hyp_mappings() || !from)
+	if (is_kernel_in_hyp_mode() || is_pvm_mode() ||
+	    kvm_host_owns_hyp_mappings() || !from)
 		return;
 
 	start = ALIGN_DOWN(__pa(from), PAGE_SIZE);
