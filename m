Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596200;
	b=BLVxZGu7HdqesQHpnNkK3Yu33SuBbkEAWd4UM+gj6ni1pF5gXsXg0XOuIPUGuMUJPpCl
	 VKchdBzWGb+APhGfAxiP85BnBvz2kac8obLGZuGJfZ6/2G1sEVg+BPmZAXBuzjcXfQliH
	 FT/B5FxmveEZqviuaR3dWeKxLPt0aawRwJHq3tAqMjsq/sx8alzI+fvoH0sY1FthMt4JJ
	 ziKG9nOxbWJ41tFHbl4hCHJs/4cqcep3v24oqJUMN+DIrJJvIhgxIlKEyI+QkqacfgYZe
	 tH9sAD4XY6iwN1+LCI5yKVinQfltOr08DLSMrjVyZhyiLOvbW2qDNkLAdAVwJN9OLWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596200;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zAAeBVX4qu/Hbf3YfrFvBIUFHIkQP09G9kA1hMqIxkU=;
	b=1N+C6V5UgHALY/QAb2osjIiTvDMvW/5Dikh5EgHOGc8hwDuEOs27Q4bEv/MyDgkTbKQA
	 UkDeeSqEzbS5I1cbkxZlwi45z8YW1aaUFUhQlUL8buwjUel87tLjGJGByoAbxjUDwuktM
	 OGtgrCxsbH6AtKcUSeUYZG51q+RNgRGZETBRjrmOs95zzzSx6ra+QtcribyYbQqSf+SGb
	 TwnRTg6qkw+0fJoKSSe63eIzFT+3rfAbirSI0cLBq5qlh7RdfuPV9RtgwVbuiui8Z4eun
	 BHDEBgvRWcbZrDNGAcOhG9EmDyD8Iz1GxgisqJ79NJpNS80Ii1D642+x1e0sj2jQhGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=iaU4RFar;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41EE2606A32D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 12:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41EE2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=iaU4RFar
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797596195; bh=zAAeBVX4qu/Hbf3YfrFvBIUFHIkQP09G9kA1hMqIxkU=;
	h=From:To:Cc:Subject:Date;
	b=iaU4RFary0PPUiZQj8uKnWWRUiJ07KJe/KbcRj3pKr8MolD3ePrQ7iaKnVIJG7LXU
	 5mQgq2+RsLiz4tDiY8sOFfWaakngO8daxjzIZS/F+WAkV2qu53XnbLSiOXZv8eExxw
	 y1AMBGSqMtpciigJ4GvJaitOwOO7aI594T/OYoiE=
Received: from DESKTOP-B8A9UI9.lan ([111.193.19.182])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 419B963C; Fri, 18 Dec 2026 20:16:25 +0800
X-QQ-mid: xmsmtpt1797596185t63ohrpqk
Message-ID: <tencent_AB5D379B053955DCEF6A55923421DD276B05@qq.com>
X-QQ-XMAILINFO: M2rJoAAR5VBflFI5WSffc2S6eF55TAL9EF+NOqvGmgbLmJ5ZXe7nen0Nye/rE0
	 Pk2FGIbVC/1Qb+JQKzaDbO5eHxBLUC//Adr1Pn0+b8/Q9lRcsjVSNiQf6x5fARqssJozlOVR5sPg
	 Xh9y9uBFYf+QZ8OYLIof+IsZ1TocyLRH7eqp+3ljqmFTYbjgAtXhyFkrlmKplCZGgspoRzOTistR
	 uiq4cEJHx1xrChG+iPpXQDXv8L7SP/nJpuyqvxaQlcRvk2vBkgB3VIJqpX20AkM8AsxVXIa8Zzkh
	 YmN5tIPqH79Vjl1GrEkfpF6yHE7c9VVz2f5sw3iE8Z51BhHRHbIZH5Vbj98YJ9dWeUb8HQCjIXIb
	 7YidXCgYmLjznLDNkION1LB9nu7jMW+oqGvx8rbKW1UN1q8A/Rq+ea7T2Hgxugm6p8GEG/PCiH/p
	 jAQJATqVJ4oCK9Qn6vikF0U5fwitkMdCTgfWoSqZQNJWOiCbFcGDdfLqSxqxJWhw1Xk3cIh1D71L
	 6KJPfC1kj1JkOByqhoww+KkrgmOFNTtcT0AHWL4SmZjWyGXSx+ZRoBQMA5NZ1ylEDsOQ4aBBy+c+
	 XTUkJSZtIEG21GbQQsGyRHvcV283x8idMvmFKIXGVNPRJ1iumi6TscQgHIwSOmWbKM3jTdBIG/Xf
	 TkaZ2OSCqUhJtvTgSiiRx+vs+Mh75AkIYegYgLtnC9B78muq43PE60VeOERHoisvOz4JslotRLz5
	 XDxdtHyqEWCYXnlUsjBMXHuaQsvLZlhh60IqzdLTck0dgRtozF5RO7PJIYP0cu3VGaAcinnwKk9O
	 JyMmV+Ua7ZsXZhBKpMEns9E9Or1CRoczF++w7Qa+JM4vFyFuumE3Pv43m7LuT7oNpWnWNS6mi5PD
	 yDQ1aHTzhJI56QX9seEEPM49GuVtrJ0aTk+5II9QrSR4WWLf+2AjJLksjzYz+AuQNlkqiEHsideP
	 Bwbw2oNsVYTMoqusqtU6NE6Yu5BMBoNf4SxAFPNzDO2PH79E4b+r8B0cZ9o5ZQtZTLhiYaaV69qk
	 AN6jerIeNOePO24pQXd3NT3K/1a9u/mb+fr773hgqAXzRawK59aMgYXj0yUsToCwn2i4jVzplfkr
	 xJ844kYyVCJieDT2h8kttLdfo244Y78h5E+O+mmAT6k3kqF3ZdPwtp78RXbJSy8nTq0VI/9A9eUV
	 mK4ks=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Haichen Wu <970308389@qq.com>
To: Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev
Subject: [PATCH] LoongArch: KVM: Don't write emulation results to $r0
Date: Fri, 18 Dec 2026 04:16:23 -0800
X-OQ-MSGID: <20261218121623.63454-1-970308389@qq.com>
X-Mailer: git-send-email 2.43.0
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

The LoongArch register $r0 always reads as zero and writes to it are
discarded. KVM does not follow this when it emulates an instruction: the
results of CPUCFG, CSR, IOCSR and MMIO read emulation are stored in
vcpu->arch.gprs[rd] even if rd is 0.

The guest entry code does not load $r0 from gprs[0], so the guest still
reads zero from the real register. But gprs[0] keeps the stale value,
because nothing clears it except KVM_SET_REGS, and KVM uses it as the
operand of the instructions it emulates later. For example, after
"ld.w $zero" from an emulated device, "st.w $zero" to a device writes
the old load result instead of 0.

This was seen with a clang-built Android guest kernel on QEMU. Tracing on
the host showed the virtio-pci driver executing "st.w $zero" to select
feature word 0, while KVM passed non-zero values such as 0x21 to QEMU.
The driver then read the wrong feature bits, and virtio-gpu came up
without 3D support. A load into $zero is what a compiler may generate
for a readl() whose result is not used.

Discard writes to $r0 in kvm_write_reg(), and use it for all registers
written by instruction emulation.

RISC-V had the same problem with MMIO loads, see commit d8538f942fd1
("RISC-V: KVM: Don't write MMIO load result to x0").

Tested on a Loongson-3A6000 host running mainline after v7.4-rc7, with a
small test that uses the KVM API directly: all four paths fail without
this patch and pass with it. An Android guest still boots and works.

The problem was analysed, and this patch and the test were written, with
the help of an AI assistant (Claude Opus 5.5).

Fixes: da50f5a693ff ("LoongArch: KVM: Implement handle csr exception")
Fixes: 81efe043a351 ("LoongArch: KVM: Implement handle iocsr exception")
Fixes: 13c82f5e6e50 ("LoongArch: KVM: Implement handle gspr exception")
Fixes: d5b65882d57c ("LoongArch: KVM: Implement handle mmio exception")
Cc: stable@vger.kernel.org
Signed-off-by: Haichen Wu <970308389@qq.com>
---
 arch/loongarch/include/asm/kvm_vcpu.h |  4 ++-
 arch/loongarch/kvm/exit.c             | 40 +++++++++++++--------------
 2 files changed, 23 insertions(+), 21 deletions(-)

diff --git a/arch/loongarch/include/asm/kvm_vcpu.h b/arch/loongarch/include/asm/kvm_vcpu.h
index a70a32103..b69d48471 100644
--- a/arch/loongarch/include/asm/kvm_vcpu.h
+++ b/arch/loongarch/include/asm/kvm_vcpu.h
@@ -139,7 +139,9 @@ static inline unsigned long kvm_read_reg(struct kvm_vcpu *vcpu, int num)
 
 static inline void kvm_write_reg(struct kvm_vcpu *vcpu, int num, unsigned long val)
 {
-	vcpu->arch.gprs[num] = val;
+	/* $r0 always reads as zero, writes to it are discarded */
+	if (num)
+		vcpu->arch.gprs[num] = val;
 }
 
 static inline bool kvm_pvtime_supported(void)
diff --git a/arch/loongarch/kvm/exit.c b/arch/loongarch/kvm/exit.c
index 3b6daa946..e8f6849d6 100644
--- a/arch/loongarch/kvm/exit.c
+++ b/arch/loongarch/kvm/exit.c
@@ -43,18 +43,18 @@ static int kvm_emu_cpucfg(struct kvm_vcpu *vcpu, larch_inst inst)
 	preempt_disable();
 	switch (index) {
 	case 0 ... (KVM_MAX_CPUCFG_REGS - 1):
-		vcpu->arch.gprs[rd] = vcpu->arch.cpucfg[index];
+		kvm_write_reg(vcpu, rd, vcpu->arch.cpucfg[index]);
 		break;
 	case CPUCFG_KVM_SIG:
 		/* CPUCFG emulation between 0x40000000 -- 0x400000ff */
-		vcpu->arch.gprs[rd] = *(unsigned int *)KVM_SIGNATURE;
+		kvm_write_reg(vcpu, rd, *(unsigned int *)KVM_SIGNATURE);
 		break;
 	case CPUCFG_KVM_FEATURE:
 		ret = vcpu->kvm->arch.pv_features & LOONGARCH_PV_FEAT_MASK;
-		vcpu->arch.gprs[rd] = ret;
+		kvm_write_reg(vcpu, rd, ret);
 		break;
 	default:
-		vcpu->arch.gprs[rd] = 0;
+		kvm_write_reg(vcpu, rd, 0);
 		break;
 	}
 	preempt_enable();
@@ -136,18 +136,18 @@ static int kvm_handle_csr(struct kvm_vcpu *vcpu, larch_inst inst)
 	switch (rj) {
 	case 0: /* process csrrd */
 		val = kvm_emu_read_csr(vcpu, csrid);
-		vcpu->arch.gprs[rd] = val;
+		kvm_write_reg(vcpu, rd, val);
 		break;
 	case 1: /* process csrwr */
 		val = vcpu->arch.gprs[rd];
 		val = kvm_emu_write_csr(vcpu, csrid, val);
-		vcpu->arch.gprs[rd] = val;
+		kvm_write_reg(vcpu, rd, val);
 		break;
 	default: /* process csrxchg */
 		val = vcpu->arch.gprs[rd];
 		csr_mask = vcpu->arch.gprs[rj];
 		val = kvm_emu_xchg_csr(vcpu, csrid, csr_mask, val);
-		vcpu->arch.gprs[rd] = val;
+		kvm_write_reg(vcpu, rd, val);
 	}
 
 	return EMULATE_DONE;
@@ -236,20 +236,20 @@ int kvm_emu_iocsr(larch_inst inst, struct kvm_run *run, struct kvm_vcpu *vcpu)
 int kvm_complete_iocsr_read(struct kvm_vcpu *vcpu, struct kvm_run *run)
 {
 	enum emulation_result er = EMULATE_DONE;
-	unsigned long *gpr = &vcpu->arch.gprs[vcpu->arch.io_gpr];
+	unsigned int rd = vcpu->arch.io_gpr;
 
 	switch (run->iocsr_io.len) {
 	case 1:
-		*gpr = *(s8 *)run->iocsr_io.data;
+		kvm_write_reg(vcpu, rd, *(s8 *)run->iocsr_io.data);
 		break;
 	case 2:
-		*gpr = *(s16 *)run->iocsr_io.data;
+		kvm_write_reg(vcpu, rd, *(s16 *)run->iocsr_io.data);
 		break;
 	case 4:
-		*gpr = *(s32 *)run->iocsr_io.data;
+		kvm_write_reg(vcpu, rd, *(s32 *)run->iocsr_io.data);
 		break;
 	case 8:
-		*gpr = *(s64 *)run->iocsr_io.data;
+		kvm_write_reg(vcpu, rd, *(s64 *)run->iocsr_io.data);
 		break;
 	default:
 		kvm_pr_unimpl("Bad IOCSR length: %d, addr is 0x%lx\n",
@@ -501,31 +501,31 @@ int kvm_emu_mmio_read(struct kvm_vcpu *vcpu, larch_inst inst)
 int kvm_complete_mmio_read(struct kvm_vcpu *vcpu, struct kvm_run *run)
 {
 	enum emulation_result er = EMULATE_DONE;
-	unsigned long *gpr = &vcpu->arch.gprs[vcpu->arch.io_gpr];
+	unsigned int rd = vcpu->arch.io_gpr;
 
 	/* Update with new PC */
 	update_pc(&vcpu->arch);
 	switch (run->mmio.len) {
 	case 1:
 		if (vcpu->mmio_needed == 2)
-			*gpr = *(s8 *)run->mmio.data;
+			kvm_write_reg(vcpu, rd, *(s8 *)run->mmio.data);
 		else
-			*gpr = *(u8 *)run->mmio.data;
+			kvm_write_reg(vcpu, rd, *(u8 *)run->mmio.data);
 		break;
 	case 2:
 		if (vcpu->mmio_needed == 2)
-			*gpr = *(s16 *)run->mmio.data;
+			kvm_write_reg(vcpu, rd, *(s16 *)run->mmio.data);
 		else
-			*gpr = *(u16 *)run->mmio.data;
+			kvm_write_reg(vcpu, rd, *(u16 *)run->mmio.data);
 		break;
 	case 4:
 		if (vcpu->mmio_needed == 2)
-			*gpr = *(s32 *)run->mmio.data;
+			kvm_write_reg(vcpu, rd, *(s32 *)run->mmio.data);
 		else
-			*gpr = *(u32 *)run->mmio.data;
+			kvm_write_reg(vcpu, rd, *(u32 *)run->mmio.data);
 		break;
 	case 8:
-		*gpr = *(s64 *)run->mmio.data;
+		kvm_write_reg(vcpu, rd, *(s64 *)run->mmio.data);
 		break;
 	default:
 		kvm_pr_unimpl("Bad MMIO length: %d, addr is 0x%lx\n",

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.43.0

