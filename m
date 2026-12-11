Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013394;
	b=g/DjES5hkkFVlUecArPPW6fRvyxZIY+9d7SL2jIUawd7jBlHGjVOtz0nvBRoBDslhDIO
	 BwfWw1vJvTNRzK1fsM5bjeOMovmH8evJ2GK3Ind6egefnLcbKLyOWZQ9RLSsrRRMyhrSq
	 4jwebjE9pcFYBtf4uQiA5DQRSSSI2g551AnTvIspE98oufHZjJgWgiV5ZlNgxW/dvBzKC
	 mVgDFVxufhDzp/tBAC+nzkLH35/z84Ubs9Oy+KoI4iOGC2Wvo+M3SLM0qfRtTvyEL/Dqq
	 repHXjOGQtLLeSSYHsYIvqp6pmbOjGsEBB1xwFSacrH6s4NOLLBEX/ekuLNh4e+K4jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=TMWi6M43mmHxaEj45n6Zzp/RaNirycQLOkkvzJefh64=;
	b=gp4MqBufvG+uF5XEGGzrk8bBEjp/duI1G2P+aA8jB+pz4K703ZH8hNlq2YATBcQnVYFC
	 rTNVxS1oqa+Cx00bgSMU1E16Trp+JCVw4U5pOCn8rcD9RnNNJxdVWfXTwDOqg+/L9Nzzt
	 RaXQxDXf/C0w71uXjFsWkJl1T64VmKJ9VtE1uFAOYJF4C3Y69e4nvds1L1PY1xYZ5f99u
	 hBzOlVupO4YX9z11+nHL9GhwIVg5lAoAuKUG7nvl5mTLN0Znydg9uBN+xswLux9tmOUwg
	 aEJBVEUDr7iKEpx0CTeKq6wOLHcoi1Wvqz9byS4qx0tyG+UubLU/0n955d0Xwx9UMEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YpeuGsDS;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A871760A5BD1
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 18:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A871760A5BD1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YpeuGsDS
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4dc57e2a3f2so1959304b6e.0
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 10:23:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013393; x=1797618193; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TMWi6M43mmHxaEj45n6Zzp/RaNirycQLOkkvzJefh64=;
        b=YpeuGsDSSnClVYgjZV6h8VeQWDAKQQrfxUr5QmXEwirwPilD6MvnBPy2ESEpXGYWqY
         vC6gC5jDyjP8SZUhwiyR0hDcFBfABgxTnn/17kjiMLBlUeO0gFPuYIAEfK5+zW94MJtq
         06s4dG4GeN+hqRGt3XhD5gjDvNDasrRUUX/1l4OlHV/lQZaLMukJQImgynhvU1EhVVTQ
         QdauA1vPWWQaHHVkupw6Gflusr8a1vHqryNsV6vlg6d4xpowVd7hlGFzq5u/xZUCkoY2
         g1Te2m3U+JaVkEvosCO9npAhnMU75ssRL9e3nfnpWBhLbp2KqeTpXuor0T1NW/SvPxJ1
         PLhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013393; x=1797618193;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMWi6M43mmHxaEj45n6Zzp/RaNirycQLOkkvzJefh64=;
        b=oDDvea0PbC5Vc5WTLXveedxoDPioJFVJ4EzN0QUsg/rTyz3DlSWcjy4G04z7Pmx7CJ
         A+lNjhDUkc80W3lsDYdco3X2tU4q+h+aNdx0Y2fzEiMaNKsWs8SD77XGMPdaerlpkQsO
         oie4AMfSd8UEFtSUv8PIUg6mh46N8UdsK5hO/B3vTuy6IeMsZJGuV216yAK9pmphiC+i
         qGV1I0cvdqk1CiDJESnNp+KN1kuKXRMJrCBIG3VIKcCno+iA/dg8TKXPfdys2QOHkLD9
         780oAlxb5cuFjW7rAU/UUL9+osBDtwiP8qaw5cyUH7vTGotL0y6VfEXYe9jJl9D0WcIm
         jbdQ==
X-Forwarded-Encrypted: i=1; AL+hErGacnyBUPA5/F2scGBUqFBqsNUVugtd3qvGON+KjEwQlQWAiqQ13Y2U9I9p5eC3zzZRPL8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wiopQASHqDqDMMd70jTLa9bNFVq7H0MUTsSl3aG0CDjQJVxBV
	lCnRh1rmjcCbQ6hdQDZDjXhk34nZY0UpcllWfpk8y6zCoVD1muoMnJmYdMcbEk9RrJouHGqBT+F
	sIz7q853zOrsjFO9KP6JBRFVQOw==
X-Received: from jabis8.prod.google.com ([2002:a05:6638:8508:b0:622:d468:1da5])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:5189:b0:573:4714:5d7c with SMTP id 5614622812f47-57fc62a70f5mr3974969b6e.66.1797013392503;
 Fri, 11 Dec 2026 10:23:12 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:30 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-24-coltonlewis@google.com>
Subject: [PATCH v11 23/31] KVM: arm64: Detect overflows for the Partitioned PMU
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Evaluate whether any enabled and unmasked guest counter has overflowed
in kvm_pmu_part_overflow_status() so KVM updates the virtual PMU
interrupt level in the vGIC (or userspace IRQ state) across VM entries
and host PMU overflow interrupts:
- Outside interrupt context (including kvm_pmu_flush_hwstate() before
  guest entry), drain live hardware guest overflows and pmovs_pending
  into shadow PMOVSSET_EL0; in interrupt/pseudo-NMI context, accumulate
  any extra hardware overflows into pmovs_pending and read
  PMOVSSET_EL0 | pmovs_pending without modifying sys_regs[].
- Check (PMOVSSET_EL0 & PMINTENSET_EL1) against PMCR_EL0.E for guest
  counters 0..HPMN-1 and PMCCNTR_EL0, and against MDCR_EL2.HPME for
  nested hypervisor counters HPMN..N-1.
- In kvm_pmu_handle_guest_irq(), raise KVM_REQ_IRQ_PENDING and kick the
  vCPU (or queue overflow_work when running in NMI context) when an
  unmasked guest overflow occurs.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/pmu-direct.c | 99 +++++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pmu-emul.c   |  4 +-
 arch/arm64/kvm/pmu.c        |  8 +++
 include/kvm/arm_pmu.h       |  2 +
 4 files changed, 111 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
index d7d54dccb9cb5..c3d70fb477d4b 100644
--- a/arch/arm64/kvm/pmu-direct.c
+++ b/arch/arm64/kvm/pmu-direct.c
@@ -841,6 +841,105 @@ void kvm_pmu_handle_guest_irq(u64 pmovsr)
 	write_pmovsclr(govf);
 	isb();
 	atomic64_or(govf, &vcpu->arch.pmu.pmovs_pending);
+
+	if (kvm_pmu_part_overflow_status(vcpu)) {
+		kvm_make_request(KVM_REQ_IRQ_PENDING, vcpu);
+
+		if (!in_nmi())
+			kvm_vcpu_kick(vcpu);
+		else
+			irq_work_queue(&vcpu->arch.pmu.overflow_work);
+	}
+}
+
+/**
+ * kvm_pmu_part_overflow_status() - Determine if any guest counters have overflowed
+ * @vcpu: Pointer to struct kvm_vcpu
+ *
+ * Determine if any guest counters have overflowed and therefore an
+ * IRQ needs to be injected into the guest. Outside interrupt context,
+ * drain live hardware overflows and pmovs_pending into shadow
+ * PMOVSSET_EL0 so guest-visible state is architectural before entry.
+ * If an overflow is detected while access is VCPU_PMU_ACCESS_FREE
+ * (for example, after state restoration via KVM_SET_ONE_REG),
+ * transition the vCPU to VCPU_PMU_ACCESS_GUEST_OWNED.
+ *
+ * Return: True if there was an overflow, false otherwise
+ */
+bool kvm_pmu_part_overflow_status(struct kvm_vcpu *vcpu)
+{
+	u64 mask = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+	u64 hyp_mask = kvm_pmu_hyp_counter_mask(vcpu);
+	bool in_irq = in_hardirq() || in_nmi();
+	bool irqs_saved = false;
+	bool running = false;
+	unsigned long flags = 0;
+	u64 pmovs, pmint, pmcr, reg;
+	bool overflow;
+
+	if (!in_irq) {
+		preempt_disable();
+		running = vcpu == kvm_get_running_vcpu();
+		if (kvm_pmu_part_on_cpu(vcpu)) {
+			local_irq_save(flags);
+			irqs_saved = true;
+			kvm_pmu_drain_pending_ovf(vcpu);
+		} else if (running) {
+			kvm_pmu_drain_pending_ovf(vcpu);
+		}
+	} else if (kvm_pmu_part_on_cpu(vcpu)) {
+		u64 hw_ovf = read_sysreg(pmovsset_el0) & mask;
+
+		if (hw_ovf) {
+			write_sysreg(hw_ovf, pmovsclr_el0);
+			isb();
+			atomic64_or(hw_ovf, &vcpu->arch.pmu.pmovs_pending);
+		}
+	}
+
+	pmovs = atomic64_read(&vcpu->arch.pmu.pmovs_pending);
+	if (in_irq || !running) {
+		/* Pairs with smp_wmb() in kvm_pmu_drain_pending_ovf(). */
+		smp_rmb();
+	}
+	pmovs |= READ_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt, PMOVSSET_EL0));
+	if (!(pmovs & mask)) {
+		if (irqs_saved)
+			local_irq_restore(flags);
+		if (!in_irq)
+			preempt_enable();
+		return false;
+	}
+
+	if (kvm_pmu_part_on_cpu(vcpu)) {
+		pmint = read_pmintenset();
+		pmcr = read_pmcr();
+	} else {
+		pmint = READ_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt,
+					       PMINTENSET_EL1));
+		pmcr = READ_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt, PMCR_EL0));
+	}
+
+	if (irqs_saved)
+		local_irq_restore(flags);
+	if (!in_irq)
+		preempt_enable();
+
+	reg = pmovs & pmint & mask;
+	if (!(pmcr & ARMV8_PMU_PMCR_E))
+		reg &= hyp_mask;
+	if (hyp_mask && !(__vcpu_sys_reg(vcpu, MDCR_EL2) & MDCR_EL2_HPME))
+		reg &= ~hyp_mask;
+
+	overflow = !!reg;
+
+	if (overflow && !in_irq &&
+	    kvm_pmu_get_access(vcpu) == VCPU_PMU_ACCESS_FREE) {
+		scoped_guard(preempt)
+			kvm_pmu_set_guest_owned(vcpu);
+	}
+
+	return overflow;
 }
 
 /**
diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 653a89b3f11f9..aa30b1c597c54 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -254,7 +254,7 @@ void kvm_pmu_reprogram_counter_mask(struct kvm_vcpu *vcpu, u64 val)
  * counter where the values of the global enable control, PMOVSSET_EL0[n], and
  * PMINTENSET_EL1[n] are all 1.
  */
-bool kvm_pmu_overflow_status(struct kvm_vcpu *vcpu)
+bool kvm_pmu_emul_overflow_status(struct kvm_vcpu *vcpu)
 {
 	u64 reg = __vcpu_sys_reg(vcpu, PMOVSSET_EL0);
 
@@ -386,7 +386,7 @@ static void kvm_pmu_perf_overflow(struct perf_event *perf_event,
 		kvm_pmu_counter_increment(vcpu, BIT(idx + 1),
 					  ARMV8_PMUV3_PERFCTR_CHAIN);
 
-	if (kvm_pmu_overflow_status(vcpu)) {
+	if (kvm_pmu_emul_overflow_status(vcpu)) {
 		kvm_make_request(KVM_REQ_IRQ_PENDING, vcpu);
 
 		if (!in_nmi())
diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
index 2fa91264649e9..150bbeaa97013 100644
--- a/arch/arm64/kvm/pmu.c
+++ b/arch/arm64/kvm/pmu.c
@@ -409,6 +409,14 @@ u64 kvm_pmu_evtyper_mask(struct kvm *kvm)
 	return mask;
 }
 
+bool kvm_pmu_overflow_status(struct kvm_vcpu *vcpu)
+{
+	if (kvm_pmu_is_partitioned(vcpu->kvm))
+		return kvm_pmu_part_overflow_status(vcpu);
+
+	return kvm_pmu_emul_overflow_status(vcpu);
+}
+
 static void kvm_pmu_update_state(struct kvm_vcpu *vcpu)
 {
 	struct kvm_pmu *pmu = &vcpu->arch.pmu;
diff --git a/include/kvm/arm_pmu.h b/include/kvm/arm_pmu.h
index 67c6452bb6953..9be7905080574 100644
--- a/include/kvm/arm_pmu.h
+++ b/include/kvm/arm_pmu.h
@@ -93,6 +93,8 @@ bool kvm_set_pmuserenr(u64 val);
 void kvm_vcpu_pmu_restore_guest(struct kvm_vcpu *vcpu);
 void kvm_vcpu_pmu_restore_host(struct kvm_vcpu *vcpu);
 void kvm_vcpu_pmu_resync_el0(void);
+bool kvm_pmu_emul_overflow_status(struct kvm_vcpu *vcpu);
+bool kvm_pmu_part_overflow_status(struct kvm_vcpu *vcpu);
 
 #define kvm_vcpu_has_pmu(vcpu)					\
 	(vcpu_has_feature(vcpu, KVM_ARM_VCPU_PMU_V3))
-- 
2.56.1.987.g2ec0ab4260-goog

