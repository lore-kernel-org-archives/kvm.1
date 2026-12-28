Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441497;
	b=YSKLvxH9tBhnjgAGuCC2SSHSPXSD+/TZ4Qz4ccqFAF+zIkEOBc0B11CAKVJtqCQUFxel
	 gPhElqaAmPRLwufNyQonCIKj6iyQOxOc/qWTpCR5Ox+BlFNjAxksAMbkPkL9MrKfsw8R5
	 haaKBSGL5TroJaJTuhWuKhNZ32XCn/BW0pnp2cVWh4Eb9hht7WEXRfetwsAa7EnzV6H2O
	 2Ay6iH4kVESQVogJysMItCZI3HdUxBnhX+CL3lJkTlksFF+kHZV6dA8CBxlU1tig10JXB
	 VLyA5mf3PH5gVDGntEyWSK8tcHsGZH4OifljklEUP5jMxZVuIMdSa+UaocxNIuKZ5oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YQxbe8upDD/kf5Ub+o8QTr7/QvjKEVLv0iPODc4as6s=;
	b=WEzR8SVO9KqNxeYs5frZb9Nga+aYuFwszP3Itvu/UT4uSasxrgRAyqdIxm+GTV433e6S
	 ztJTc4Ap4NLjNLsCTq9BLX7aRwHsDepyyv57e7dInp0edmqJBFgkM0d9Enzu9l+5NCzeD
	 oUJGwjLUiK42mXhZTUKoMS2WT/Hn23xlqq2bkYrUW04y+bTDmbmE1DrrzjAP/yRZH3F06
	 Zm6NbKwmh+YHfYZgBcPfmqaP8Gpz9m5bDShce3/bUIDo4lPDPVZ+qVr7U0x325gCB73tQ
	 4dKxNfLC7mrZY6I/rDzq2TQrXwUI9WXKAinU9E6/4pf0jPVT44iPCQOFxXUo4nMPIOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRoH6wsy;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0AF606A686
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 07:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F0AF606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRoH6wsy
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so45433105e9.1
        for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 23:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441495; x=1799046295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQxbe8upDD/kf5Ub+o8QTr7/QvjKEVLv0iPODc4as6s=;
        b=LRoH6wsyn/WNYDyPVCBIlPFysvtmsDxsJccVM41Eh3+BpMx7FyT0emfav7pDRBY+Mm
         49HTCb55hct1RgvzuCtgRFjs8GXKTunkmn4RqWHcj3CS7BI5jwA9cM3/2rydENIiaAFy
         tf3/njCwOLPNm1ZOiH+2imDQLpHv3R8qobTtmFP9GC5DaAoI61cMNVopk6RtL54TH3b4
         E0cufxW0l5ePbipCuTRQQMApS+s65PdQQfZwnki8m81SCQ3nOsGTOpEapxN3rLMvnY0L
         GSX3FE3VhVUmSJsqn9lL28+e6uzf2XBwmVTU55IyU4H2bwfT1302EgspCJto0rLlMzOD
         Ec7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441495; x=1799046295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQxbe8upDD/kf5Ub+o8QTr7/QvjKEVLv0iPODc4as6s=;
        b=AD6/yJyh3MfAjdzv6A0Kd3xuS5ZWmg6weYKnUxkUhnapdlcJy+jSHuA0qJlXh9MaS3
         k8Q+dVKGLLv8U3m5C966miM/puWppS6hFpyK76OcZ75Ze4QZA9jwOfiqlg+w9inuEgv/
         GOOw3onLJv6UUobPuLclLuKlmO0WAm1Q6Q8q1qbIeAkgaGZ8guH3C/mIZgPEfqQVuEaC
         wZCcFIrg3mvWM1JrlWw1jU3f3b4afvzNsjBKTv6YqQJWtSCY+gaU5BjZtGu8nROV6BV3
         g4Jw8DA7oITEsymbK/mQxAuiMkDxqzWMdJCG+JQ4SNxLxgb1b14z+w4aInApf52qrCQO
         zhlw==
X-Forwarded-Encrypted: i=1; AL+hErE8rLZNkK5iAr5UonW5lE44yxGnKbCK9R+ds/Ob9BQZh5eobocaVM7B9lPSKEJ3iMWmzHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkBFsw99Bi6jCFX+b8qs3POMFoR6LbQR9+6WJ9k/16giZiaapO
	m+im70QZCjR0g1v6Rgh7S7ysf1B009aHhwFoUgeoOG5zj3jzKSZfOwzJ
X-Gm-Gg: AZFdTZcjQtGvdX2fJDRgHuVWAGO8mSDUA9Tpj/rRG8BtKtw3sSVOg1jea9HYi/KNDJi
	9Z2D0JIIbIRhwF4/e9lV5VllXFCUnrL0fQc3cWrZMmMlLgleBsSvNdSwHJBaZm0K0CAuemug4uN
	miijFBGk2unuEFbUgVbgsl+dIsLyAwafuNx16SH/Y4lA3OidCVCak5LasKHKQ7JpEWWpzt8n09Q
	K9DVCyDR9yUgnLGxDwwhsIy4UVfhpdHoWbdZGmt6KI6vtncrQMK6YyL4NF/pEWwY1j5FDilrtwW
	gENQNgRO9SGBqiH79TblXzwJpX2ex3z9W4HkNanh+zkvs05t7X6+Ri+Fljuekmy3oAp373/AL2v
	bO2U9ILLHLBnlhFE/SLKQJCG8gZEcZzmtifaKVtZvYCJmZixmTqE4nJkdNdJ1rHTvybe7sbCMMW
	qf6uiUw2+QbV2/EFMVQEuby2fZwwtWWpQeNbNH9tsM3v5R7SuonBjU+vYPgg1v1JNm7wOYyyWYS
	42wxz7osP/dH9nvL1puiVQrlnpoPLkS3EivZIgNkQDIiti9G7b//qMjKkmDm9FR7B3EcP1wpy5m
	RwkXqCKehTdMFrGwdx7yId2A7qfOseYsKafm0cxJRhTtgpsLMyDGMs+qXXKXqBkbFMEAM8z1oMn
	za5pYrLunnsluivxQNYA35TlK/m2bW5+2LSk=
X-Received: by 2002:a05:600c:a087:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bdcf895ad1mr306166535e9.8.1798441494704;
        Sun, 27 Dec 2026 23:04:54 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:04:54 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 3/5] KVM: arm64: pkvm: Handle the protected vtimer in EL2
Date: Mon, 28 Dec 2026 12:04:14 +0500
Message-ID: <ae4d37f2a5f479bcb71fd74b45c52216b4ca27d6.1798440271.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798440271.git.haseeb.ashraf@siemens.com>
References: <cover.1798440271.git.haseeb.ashraf@siemens.com>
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

Protected guests also use the hardware virtual timer. Their CVAL must
be constrained on affected CPUs, but protected timer state belongs to
EL2 and cannot be emulated by forwarding the accesses to the host.

Handle protected CNTV CVAL, TVAL and CTL accesses in EL2. Keep the
guest's CVAL in the protected vCPU, program its translated value on
writes and entry, and do not replace it with hardware CVAL on exit.
Protected vCPUs have no timer offset.

The host learns the virtual timer of a protected vCPU only from the
hardware registers when the vCPU is put, for its background timer and
the timer interrupt level. Keep reading the hardware CVAL there for
protected vCPUs: the translated value expires at the same time as the
guest's.

Use the ordered physical-counter accessor for timer emulation. As in
read_timer_ctl(), report the timer condition in ISTATUS even when
disabled, where its architectural value is UNKNOWN.

When AC04_CPU_14 is absent, the Oryon CNTVOFF workaround may still trap
CNTV accesses. pKVM does not support that path, so inject UNDEF and
preserve the behavior before these descriptors were added.

Enable the common workaround in protected mode now that both the
virtual timer traps and EL2-owned register handling are available.

Cc: Will Deacon <will@kernel.org>
Cc: Quentin Perret <qperret@google.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c        | 11 ++++--
 arch/arm64/kvm/hyp/nvhe/hyp-main.c | 10 ++++-
 arch/arm64/kvm/hyp/nvhe/sys_regs.c | 62 ++++++++++++++++++++++++++++++
 include/kvm/arm_arch_timer.h       |  1 -
 4 files changed, 77 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index 032b6b3..315d112 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -552,8 +552,13 @@ static void timer_save_state(struct arch_timer_context *ctx)
 	case TIMER_VTIMER:
 	case TIMER_HVTIMER:
 		timer_set_ctl(ctx, read_sysreg_el0(SYS_CNTV_CTL));
-		/* With AC04_CPU_14 the HW CVAL is a translation: keep ours */
-		if (!has_broken_timer_cval() &&
+		/*
+		 * With AC04_CPU_14 the HW CVAL is a translation: keep ours. EL2
+		 * owns the CVAL of a protected vCPU, and the HW value, which
+		 * expires at the same time, is the host's only view of it.
+		 */
+		if ((!has_broken_timer_cval() ||
+		     vcpu_is_protected(timer_context_to_vcpu(ctx))) &&
 		    (!has_broken_cntvoff() || !timer_get_offset(ctx)))
 			timer_set_cval(ctx, read_sysreg_el0(SYS_CNTV_CVAL));
 
@@ -1488,8 +1493,6 @@ static void kvm_timer_handle_errata(void)
 	    cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14)) {
 		if (has_broken_timer_cval())
 			kvm_info("AmpereOne AC04_CPU_14, translating the guest timer CVAL\n");
-		else if (cpus_have_final_cap(ARM64_HAS_ECV))
-			kvm_err("AmpereOne AC04_CPU_14: workaround unavailable in this KVM mode\n");
 		else
 			kvm_err("AmpereOne AC04_CPU_14: FEAT_ECV missing, workaround not applied, guest timers remain affected\n");
 	}
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-main.c b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
index 0c023ee..00e30bd 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
@@ -12,6 +12,7 @@
 #include <linux/irqchip/arm-gic-v3.h>
 #include <uapi/linux/psci.h>
 
+#include <asm/arch_timer.h>
 #include <asm/pgtable-types.h>
 #include <asm/kvm_asm.h>
 #include <asm/kvm_emulate.h>
@@ -588,13 +589,17 @@ static void sync_hyp_vgic_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 static void flush_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 {
 	struct kvm_vcpu *vcpu = &hyp_vcpu->vcpu;
+	u64 cval;
 
 	if (!pkvm_hyp_vcpu_is_protected(hyp_vcpu))
 		return;
 
 	/* A hyp vcpu has no offset, and sees vtime == ptime. */
 	write_sysreg(0, cntvoff_el2);
-	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CVAL_EL0), SYS_CNTV_CVAL);
+	cval = __vcpu_sys_reg(vcpu, CNTV_CVAL_EL0);
+	if (has_broken_timer_cval())
+		cval = timer_hw_cval(cval, arch_timer_read_cntpct_el0());
+	write_sysreg_el0(cval, SYS_CNTV_CVAL);
 	isb();
 	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CTL_EL0), SYS_CNTV_CTL);
 }
@@ -610,7 +615,8 @@ static void sync_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 	 * Preserve the vtimer state so that it is always correct,
 	 * even if the host tries to make a mess.
 	 */
-	__vcpu_assign_sys_reg(vcpu, CNTV_CVAL_EL0, read_sysreg_el0(SYS_CNTV_CVAL));
+	if (!has_broken_timer_cval())
+		__vcpu_assign_sys_reg(vcpu, CNTV_CVAL_EL0, read_sysreg_el0(SYS_CNTV_CVAL));
 	__vcpu_assign_sys_reg(vcpu, CNTV_CTL_EL0, read_sysreg_el0(SYS_CNTV_CTL));
 }
 
diff --git a/arch/arm64/kvm/hyp/nvhe/sys_regs.c b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
index e5502d5..92ea8f7 100644
--- a/arch/arm64/kvm/hyp/nvhe/sys_regs.c
+++ b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
@@ -6,6 +6,8 @@
 
 #include <linux/irqchip/arm-gic-v3.h>
 
+#include <clocksource/arm_arch_timer.h>
+#include <asm/arch_timer.h>
 #include <asm/kvm_asm.h>
 #include <asm/kvm_mmu.h>
 
@@ -372,6 +374,63 @@ static bool pvm_idst_access(struct kvm_vcpu *vcpu,
 	return false;
 }
 
+static bool pvm_access_vtimer(struct kvm_vcpu *vcpu,
+			      struct sys_reg_params *p,
+			      const struct sys_reg_desc *r)
+{
+	u64 now, cval, ctl;
+
+	/*
+	 * Without AC04_CPU_14, the Oryon CNTVOFF workaround may trap these
+	 * accesses. pKVM does not support that path, so preserve the old UNDEF.
+	 */
+	if (!has_broken_timer_cval()) {
+		inject_undef64(vcpu);
+		return false;
+	}
+
+	/* Order the counter sample with respect to the trapped access. */
+	now = arch_timer_read_cntpct_el0();
+	cval = __vcpu_sys_reg(vcpu, CNTV_CVAL_EL0);
+	ctl = __vcpu_sys_reg(vcpu, CNTV_CTL_EL0);
+
+	switch (reg_to_encoding(r)) {
+	case SYS_CNTV_TVAL_EL0:
+		if (p->is_write)
+			cval = now + (s32)p->regval;
+		else
+			p->regval = (u32)(cval - now);
+		break;
+	case SYS_CNTV_CTL_EL0:
+		/* Match read_timer_ctl(): disabled ISTATUS is architecturally UNKNOWN. */
+		if (p->is_write)
+			ctl = p->regval & (ARCH_TIMER_CTRL_ENABLE | ARCH_TIMER_CTRL_IT_MASK);
+		else
+			p->regval = (ctl & ~ARCH_TIMER_CTRL_IT_STAT) |
+				    (cval <= now ? ARCH_TIMER_CTRL_IT_STAT : 0);
+		break;
+	case SYS_CNTV_CVAL_EL0:
+		if (p->is_write)
+			cval = p->regval;
+		else
+			p->regval = cval;
+		break;
+	default:
+		inject_undef64(vcpu);
+		return false;
+	}
+
+	if (p->is_write) {
+		__vcpu_assign_sys_reg(vcpu, CNTV_CVAL_EL0, cval);
+		__vcpu_assign_sys_reg(vcpu, CNTV_CTL_EL0, ctl);
+		write_sysreg_el0(timer_hw_cval(cval, now), SYS_CNTV_CVAL);
+		isb();
+		write_sysreg_el0(ctl, SYS_CNTV_CTL);
+	}
+
+	return true;
+}
+
 /* Mark the specified system register as an AArch32 feature id register. */
 #define AARCH32(REG) { SYS_DESC(REG), .access = pvm_access_id_aarch32 }
 
@@ -524,6 +583,9 @@ static const struct sys_reg_desc pvm_sys_reg_descs[] = {
 	HOST_HANDLED(SYS_CNTP_TVAL_EL0),
 	HOST_HANDLED(SYS_CNTP_CTL_EL0),
 	HOST_HANDLED(SYS_CNTP_CVAL_EL0),
+	{ SYS_DESC(SYS_CNTV_TVAL_EL0), .access = pvm_access_vtimer },
+	{ SYS_DESC(SYS_CNTV_CTL_EL0), .access = pvm_access_vtimer },
+	{ SYS_DESC(SYS_CNTV_CVAL_EL0), .access = pvm_access_vtimer },
 
 	/* Performance Monitoring Registers are restricted. */
 };
diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
index da2014f..32a150b 100644
--- a/include/kvm/arm_arch_timer.h
+++ b/include/kvm/arm_arch_timer.h
@@ -166,7 +166,6 @@ static inline bool has_broken_cntvoff(void)
 static inline bool has_broken_timer_cval(void)
 {
 	return IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
-	       !is_protected_kvm_enabled() &&
 	       cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14) &&
 	       cpus_have_final_cap(ARM64_HAS_ECV);
 }
-- 
2.43.0

