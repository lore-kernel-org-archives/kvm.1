Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912050;
	b=h9uf1F1cdQHL7x7fhYbC23/OworzW5cbGtzFDrWP7Ai3LSOjU1k1m7l0+5s/8Mmp91jb
	 jNyqQTksv41/F+hT0W7pmBLQobVn5X57hMXmH2HBrVjzQHLrgCZ9/W1gYcxJnzNG8nJwS
	 qaC5wVQhPaMbyo0K4TApz6ZW3BgwHUX+tmJ4dS935H1MgEnb9Wcz4yr97C6CLZgDLHBvN
	 2x4y55/4ZfLnpnGLY44aJ3e5f5gdVeI1UtYou8wMJlvm2N0b24E2PxU+m1auOkRfD+93f
	 L/pXrs4TwBvHTfCRB1yjKb7tk+mSgHtBPxtulrFbX8CvCxnXpTpBFNsbmagJLBg6zkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wmpoay+hHfLMFqsqOMdozADT803ZbLPk4xxpEatqilw=;
	b=s78YemaFTP859f1GAsyOvD6eaFnVekkEOIrF3dbXrVMFt3Wjw7Wu2rZpDibB7JIHd1zL
	 YAPKRBbYig9J2zZLIY/hPifMDyv4s4ZSRSgASqSCzrN7Uynd2nQsh6kUyBJrpLZDcPfzG
	 KU2kqHWP5HZS3S3aUF9tAi0LX/lStIrukzhibEQZT72Q8P2gAkIXytLFiaETV+Ms+bFyi
	 3aNYsZ5+rhU6ic/dlNQ9ZDBwvvbRtQ6ggWdeTg7lK2Zr23W8TVzrBZmXEDcOwra8MHX1H
	 v/E46LL3YrgVEGQzBlz32owzQ57ry44er7qwm0lyyWfDOjJC9oePG1UVo3Rl0p0PEIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="diL6/xnJ";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A91A606A331
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 14:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A91A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diL6/xnJ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so6682635e9.2
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 06:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912048; x=1797516848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wmpoay+hHfLMFqsqOMdozADT803ZbLPk4xxpEatqilw=;
        b=diL6/xnJq1orrFGeVs1YAhewO0GM9PGFA4zL0bahVdycIE3o0FpfGD8iiJCrmYEboK
         o76LlaIpViAveFFtmublqMva8EZAHTnGsMQyG+X4TqrClnWsnl/VQq+jCohJpIPWCoHn
         LBU+Exmr6byYiFgLjCJlhdXoC9YqmnUaznrMsamBHej2T7BL8KfZj5Wz08+9lJcUbsFd
         smSpo3TdQ+KZU3lmHhyPd7gSbJFrRFU7YTf+bp6xgEV4gWxlbjj9r0UkIY+GPTOEeUvy
         aYerOq3LOlhIKM2Q7LiRY4wLtECaAW49rrtiB7Iwlt5dlVQAjHw4RJ0pPPAMfK2dTn79
         G4nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912048; x=1797516848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wmpoay+hHfLMFqsqOMdozADT803ZbLPk4xxpEatqilw=;
        b=Ez/turPg30rQa5Eq8TRIUcKBG7MzhHMTT/ZL6SB0124H/MYFprlDzsjr6WGB0OunXJ
         ksUPUJFxQBaB/3EpstT6IPI5nfY/N33pd7iGdu5m+3getHF+5QENZBz0i2pYY4F9d3h1
         1cqgm7za7cg+hJVnl8k9palLE3pmdWYdeUAd4v3+4WyXsniGOEGf6MA9suJTqjoue/E7
         jPlX/wgiRt0+7gytabNi5fI6nk87z6/BL5RJOv0K58+hdZ99PIyCrw/0vqznsOnwfJld
         vxaCN9tev7h2JCEgwNCxhkwmvOLgUM4sqyrzMq80Mr2PqJXz4syFay2s1SnlQKz7t5XB
         lR7w==
X-Forwarded-Encrypted: i=1; AL+hErEYA+IZeiCMrHUpfRU07PtOnyzH/e/Gp5F7xsc62Wba2mlZhx+MjEeAOFb/SPji2F2axq4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8zrzk23OJ/ruUFZ8WwrcuTzPmVeFa8XF6z9DUgYxvI+WMJsXD
	ldtWP/oSKIOprVqeJ1QfUUZGDAa2pEszw33iZPxhPBcfiGwonts+VgjQ
X-Gm-Gg: AZFdTZfzVS8g6LS5sLgEuOoR86kwuUWO3/g4IXCoOxWt/0k2dxoVa7uu8+gA8aRctMb
	wMWHu+z9pwnksCudofvpTK9ZJ8bH9jkYkQrH7c4KMX5A7KLQCciYzjBgB3twFKwbMWR9CKABLAz
	QwAWz1Nc0uueYbj2C8vPkevKwtL2uW/wiXp6AEm6pDAZxIs13s2PwTlo6WshRrIRum56MbhrpjC
	wnRtIuX7yrtiv+ZYJnPEiNikrMtl7NlwdCzzb2Bw9multFRLzAHWHy5Xir8BoZFLMSL1aq6AzZP
	5jzHnQP5xJWH4UDWYeAJAe5CC5pMqoLBywrKq91XR5TkyMj7l0n8WOZDCApUkGtrR0XR1qI//O6
	B4BKY8OJGCxAuXyN8ub27OzidvSJYCNyZpFFvRRPriXglD7NJ5+pFmgIwczniJQAiawvTn9Ksc+
	RDx++wKkIc9Wqy2iHzTp9gKbj+JE1xld61PUewv17Zt5KbyXeyT+P4vrm60CMh8+U7FbgY3p51Z
	XbGFV7gWqWPRWl8M4K6v+nM9lBBnI7jFCYgjsyI7KUXi/zYBaHEplYv2JBfxBse1MLDi4HXyl/u
	JsscHXyU1OTTSopcgg3DH6XEsGvYUkkl9REQ8dWf+JMvL2e/veZavdRkI98nf6JQKCeFzBVglLo
	TNSRb0QDgCA2EdeDaEMG17oWHoEoMtg==
X-Received: by 2002:a05:600c:4e8a:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bc0ed48385mr115817015e9.24.1796912048384;
        Thu, 10 Dec 2026 06:14:08 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.15.109])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm26137395e9.3.2026.12.10.06.14.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:14:07 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 5/5] KVM: selftests: arm64: Test the nested vtimer offset and an L2 timer
Date: Thu, 10 Dec 2026 19:13:28 +0500
Message-ID: <d876936c775d5a3f5f08427c174964212e72bb7e.1796901286.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796901286.git.haseeb.ashraf@siemens.com>
References: <cover.1796901286.git.haseeb.ashraf@siemens.com>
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

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

The virtual timer of a guest hypervisor's guest is emulated by KVM
while the guest hypervisor runs, and the guest hypervisor changes the
counter of its guest through CNTVOFF_EL2: NV2 turns that into a memory
access that KVM does not see. Check what the guest hypervisor reads
back through the EL02 registers, which needs ECV to trap them:

 - A deadline UINT64_MAX counts away, or a minute ahead, is not met,
   and CVAL reads back as written.
 - Moving the counter past the deadline and back is seen by the next
   read of CTL, without CVAL and CTL being touched.

With a vGICv3, also enter an L2 guest with a non-zero virtual offset.
Check the counter, all-ones CVAL readback and status, and that a normal
deadline delivers the virtual timer interrupt no earlier than its
deadline. Skip this part if a vGICv3 is unavailable.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 tools/testing/selftests/kvm/arm64/hello_el2.c | 160 +++++++++++++++++-
 1 file changed, 159 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/arm64/hello_el2.c b/tools/testing/selftests/kvm/arm64/hello_el2.c
index 3bd3596f5fb1..793cc3065cfa 100644
--- a/tools/testing/selftests/kvm/arm64/hello_el2.c
+++ b/tools/testing/selftests/kvm/arm64/hello_el2.c
@@ -8,9 +8,130 @@
 #include "processor.h"
 #include "test_util.h"
 #include "ucall.h"
+#include "arch_timer.h"
+#include "gic.h"
+#include "gic_v3.h"
 
 #include <asm/sysreg.h>
 
+static bool has_vgic;
+static u32 l2_vtimer_irq;
+static u32 l2_timer_irqs;
+static u64 l2_irq_time;
+
+static void l2_irq_handler(struct ex_regs *regs)
+{
+	u32 intid = gic_get_and_ack_irq();
+
+	GUEST_ASSERT_EQ(intid, l2_vtimer_irq);
+	WRITE_ONCE(l2_irq_time, timer_get_cntct(VIRTUAL));
+	timer_set_ctl(VIRTUAL, CTL_IMASK);
+	WRITE_ONCE(l2_timer_irqs, READ_ONCE(l2_timer_irqs) + 1);
+	gic_set_eoi(intid);
+}
+
+static void guest_l2_code(void)
+{
+	u64 margin = msec_to_cycles(1000);
+	u64 before, counter, after, deadline;
+
+	GUEST_ASSERT_EQ(get_current_el(), 1);
+	gic_init(GIC_V3, 1);
+	gic_irq_enable(l2_vtimer_irq);
+	local_irq_enable();
+
+	before = timer_get_cntct(PHYSICAL);
+	counter = timer_get_cntct(VIRTUAL);
+	after = timer_get_cntct(PHYSICAL);
+	GUEST_ASSERT(before <= UINT64_MAX - margin);
+	GUEST_ASSERT(after <= UINT64_MAX - margin);
+	GUEST_ASSERT(counter >= before + margin);
+	GUEST_ASSERT(counter <= after + margin);
+	GUEST_ASSERT(counter < UINT64_MAX - msec_to_cycles(3000));
+
+	timer_set_cval(VIRTUAL, UINT64_MAX);
+	timer_set_ctl(VIRTUAL, CTL_ENABLE);
+	GUEST_ASSERT_EQ(timer_get_cval(VIRTUAL), UINT64_MAX);
+	GUEST_ASSERT_EQ(timer_get_ctl(VIRTUAL) & CTL_ISTATUS, 0);
+	deadline = timer_get_cntct(VIRTUAL) + msec_to_cycles(100);
+	while (timer_get_cntct(VIRTUAL) < deadline)
+		cpu_relax();
+	GUEST_ASSERT_EQ(READ_ONCE(l2_timer_irqs), 0);
+	GUEST_ASSERT_EQ(timer_get_ctl(VIRTUAL) & CTL_ISTATUS, 0);
+
+	deadline = timer_get_cntct(VIRTUAL) + msec_to_cycles(50);
+	timer_set_cval(VIRTUAL, deadline);
+	while (!READ_ONCE(l2_timer_irqs) &&
+	       timer_get_cntct(VIRTUAL) < deadline + msec_to_cycles(1000))
+		cpu_relax();
+	GUEST_ASSERT_EQ(READ_ONCE(l2_timer_irqs), 1);
+	GUEST_ASSERT(READ_ONCE(l2_irq_time) >= deadline);
+
+	GUEST_DONE();
+}
+
+static void enter_l2(void)
+{
+	u64 hcr = read_sysreg(hcr_el2);
+
+	write_sysreg(-msec_to_cycles(1000), cntvoff_el2);
+	write_sysreg(BIT(10) | BIT(11), cnthctl_el2);
+	write_sysreg_s(ICC_SRE_EL2_ENABLE | ICC_SRE_EL2_SRE, SYS_ICC_SRE_EL2);
+	write_sysreg(hcr & ~(HCR_EL2_TGE | HCR_EL2_IMO | HCR_EL2_FMO), hcr_el2);
+	write_sysreg((u64)guest_l2_code, elr_el2);
+	write_sysreg(PSR_MODE_EL1h | PSR_I_BIT | PSR_F_BIT, spsr_el2);
+	isb();
+	asm volatile("eret");
+	__builtin_unreachable();
+}
+
+/*
+ * The virtual timer of a guest hypervisor's guest is emulated by KVM while
+ * the guest hypervisor runs, and the guest hypervisor changes the counter of
+ * its guest through CNTVOFF_EL2, which NV2 turns into a memory access that
+ * KVM does not see. Check what the guest hypervisor reads back: a deadline
+ * far away stays unmet, and moving the counter past the deadline and back is
+ * seen by the next read, without CVAL and CTL being touched.
+ */
+static void test_timer_offset(void)
+{
+	u64 offset = read_sysreg(cntvoff_el2);
+	u64 margin = msec_to_cycles(60000);
+	u64 now = timer_get_cntct(PHYSICAL);
+	u64 cval = now + margin;
+
+	GUEST_ASSERT(now < INT64_MAX - margin);
+
+	/* An all-ones deadline is not met, and reads back */
+	write_sysreg_s(CTL_IMASK, SYS_CNTV_CTL_EL02);
+	write_sysreg(0, cntvoff_el2);
+	write_sysreg_s(UINT64_MAX, SYS_CNTV_CVAL_EL02);
+	write_sysreg_s(CTL_ENABLE | CTL_IMASK, SYS_CNTV_CTL_EL02);
+	isb();
+	GUEST_ASSERT_EQ(read_sysreg_s(SYS_CNTV_CVAL_EL02), UINT64_MAX);
+	GUEST_ASSERT_EQ(read_sysreg_s(SYS_CNTV_CTL_EL02) & CTL_ISTATUS, 0);
+
+	/* So is a deadline a minute ahead */
+	write_sysreg_s(cval, SYS_CNTV_CVAL_EL02);
+	isb();
+	GUEST_ASSERT_EQ(read_sysreg_s(SYS_CNTV_CVAL_EL02), cval);
+	GUEST_ASSERT_EQ(read_sysreg_s(SYS_CNTV_CTL_EL02) & CTL_ISTATUS, 0);
+
+	/* Move the counter past the deadline, and back: CVAL and CTL are untouched */
+	write_sysreg(-2 * margin, cntvoff_el2);
+	isb();
+	GUEST_ASSERT(read_sysreg_s(SYS_CNTV_CTL_EL02) & CTL_ISTATUS);
+	GUEST_ASSERT_EQ(read_sysreg_s(SYS_CNTV_CVAL_EL02), cval);
+	write_sysreg(0, cntvoff_el2);
+	isb();
+	GUEST_ASSERT_EQ(read_sysreg_s(SYS_CNTV_CTL_EL02) & CTL_ISTATUS, 0);
+	GUEST_ASSERT_EQ(read_sysreg_s(SYS_CNTV_CVAL_EL02), cval);
+
+	write_sysreg_s(0, SYS_CNTV_CTL_EL02);
+	write_sysreg(offset, cntvoff_el2);
+	isb();
+}
+
 static void guest_code(void)
 {
 	u64 mmfr0 = read_sysreg_s(SYS_ID_AA64MMFR0_EL1);
@@ -36,6 +157,13 @@ static void guest_code(void)
 	else
 		GUEST_ASSERT_EQ(e2h0, ID_AA64MMFR4_EL1_E2H0_NI_NV1);
 
+	/* Trapping the EL02 timer registers, so that reads are exact, needs ECV */
+	if (SYS_FIELD_GET(ID_AA64MMFR0_EL1, ECV, mmfr0))
+		test_timer_offset();
+
+	if (has_vgic)
+		enter_l2();
+
 	GUEST_DONE();
 }
 
@@ -45,7 +173,7 @@ int main(void)
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
 	struct ucall uc;
-	u64 hcr;
+	u64 hcr, stack, tcr, tcr_mask;
 
 	TEST_REQUIRE(kvm_check_cap(KVM_CAP_ARM_EL2));
 
@@ -54,6 +182,36 @@ int main(void)
 	kvm_get_default_vcpu_target(vm, &init);
 	init.features[0] |= BIT(KVM_ARM_VCPU_HAS_EL2);
 	vcpu = aarch64_vcpu_add(vm, 0, &init, guest_code);
+
+	has_vgic = vm->arch.has_gic;
+	if (has_vgic) {
+		vcpu_device_attr_get(vcpu, KVM_ARM_VCPU_TIMER_CTRL,
+				     KVM_ARM_VCPU_TIMER_IRQ_VTIMER, &l2_vtimer_irq);
+		vm_init_descriptor_tables(vm);
+		vm_install_exception_handler(vm, VECTOR_IRQ_CURRENT, l2_irq_handler);
+		vcpu_init_descriptor_tables(vcpu);
+		stack = vm_alloc(vm, 4 * vm->page_size, KVM_UTIL_MIN_VADDR);
+		vcpu_set_reg(vcpu, ARM64_CORE_REG(sp_el1), stack + 4 * vm->page_size);
+		vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_VBAR_EL1),
+			     vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_VBAR_EL2)));
+		vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TTBR0_EL1),
+			     vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TTBR0_EL2)));
+		tcr_mask = GENMASK_ULL(5, 0) | TCR_IRGN0_MASK | TCR_ORGN0_MASK |
+			   TCR_SH0_MASK | TCR_TG0_MASK | TCR_IPS_MASK | TCR_DS;
+		tcr = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TCR_EL1)) & ~tcr_mask;
+		tcr |= vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TCR_EL2)) & tcr_mask;
+		vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TCR_EL1), tcr);
+		vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_MAIR_EL1),
+			     vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_MAIR_EL2)));
+		vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_SCTLR_EL1),
+			     vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_SCTLR_EL1)) |
+			     SCTLR_ELx_M | SCTLR_ELx_C | SCTLR_ELx_I);
+		vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_CPACR_EL1), 3 << 20);
+	} else {
+		printf("SKIP: L2 timer test requires a vGICv3\n");
+	}
+	sync_global_to_guest(vm, has_vgic);
+	sync_global_to_guest(vm, l2_vtimer_irq);
 	kvm_arch_vm_finalize_vcpus(vm);
 
 	vcpu_run(vcpu);
-- 
2.43.0

