Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013366;
	b=OS2y4zu29gmBdHsfXLZCm6aMlr4cbP5ibRPztU34TxvwOiS6mVVc6szVLVK8MnWMaNlw
	 V7CKJNht+Mtx6EZfW/HPUwZAM3YVp95JXIIbZoPTmMZjGb4ntdBjYJ82kekbaACTaFc0I
	 pftlum7QECWHapMn7QSO16XJmjXetqc1zG5MrfHPR+/RzQ1bzdx/RRWAD0jxa7fhwggQR
	 5uDCvyhVVgOT8HuQ7hkJl/fZqHbQkpqhCjbq2JYSXYik1rVGqaEZlemc1XGW+Bd5kILNz
	 JF6AxIgCJBraWpmCqBvT/KkTQMvSWVB3rV/ec96I+uvTJ4xshoB/ZyohiOsyCxzyyJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=mduSd/iac4PA4u1EdXq6aDOmsqxWnfZLoVKvOa5Hs34=;
	b=LyJvj1GUN7dX2Ov+n1WK8KRi97FxV7/BndTWTg/9tmp7i+WtCLiL+Jtj9Pq4rLb1Dq0A
	 piHTsR5FmsEEOuwjJNnG/tJJRWWzSID6jM2KmcRZaCbUW4x14HvS34zLJEDpiFTeEdtUe
	 Ofw27J8m6D7Sc2HoE3mhqy/N4Fw8EME+GAuP021KHo2EPWTeOIb8tAwVSkqM1xwj3jed6
	 yr1gayrmeJrOSCexVn5SNIR7NuN+3CnCbI3lY40Kx7jEePO+pXbP9t0btIKOegrlN0WVi
	 6AOzBw86epzYtPEjIXSLh7fa6GyAAHfh24iYaZrhNBUhVeMexhRGFU0LaSy0gkdgrKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y+JXx4ia;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEE6606A6A6
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 18:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BEE6606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y+JXx4ia
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4b597558c4cso1218765b6e.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 10:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013365; x=1797618165; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mduSd/iac4PA4u1EdXq6aDOmsqxWnfZLoVKvOa5Hs34=;
        b=Y+JXx4iapaGaZ3Oj1iaLfgtvVTwe+Gc1QTFmIs9ed0j/UMe7hOjObve5oRH0hzJqWu
         /ALn0xhj9tZnEhLMl3u85dqFyyQ3RHclQFHkBEPdZoldhV7QspjZF7fBC2CrclDtJHHj
         RV0EyUJ5+um3LMfZN8AZyZ8IK48ntSehSUxDPifEZ32dLyIj27IT+DjB2dG5QfOt8wPn
         VVBVcKVkNh2+PFb/d22cdwlFu0vdleIpY3bOfe6d/pPauRSUESR299nHqwbZEt8Cgwe4
         gpe5kOkiJEOcc/PJPxNzt0gc7QtGZSVL/1u+o0CfHT5hhxI1aobG2aGQ3gtBGs5FzWIc
         BXtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013365; x=1797618165;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mduSd/iac4PA4u1EdXq6aDOmsqxWnfZLoVKvOa5Hs34=;
        b=E30cxBzOvAyrrxBRumkGlQ/jUdU6jyowt7KATdDJgSWblkEpbDjRcJ1AfnqxqcVno7
         rQwxQcHfcpl0nsh5jMNm7DVT9zpHFsGWbJSgn2qJgFTnSuv5mR6Y8ZzaXGLmqqJ+GdkQ
         KYNz6BST5ZGaUsHciE8lk1yiiup9TXJhyFx8k7oz1AXaD575l4FCEMJiGSPrr/pZp9VE
         o5Rr1KmQkaEe2Gv3SUVGnSX5CfWMW7ODaCKYrrPczECnZ4NWhPDQGYzvkn9tpkkEghkY
         pMJwSm7PiibexyMV4+So9pmdVJw9yZQgEhPwXnlB7bbhDp9OIA+8bq42dYyR75wDLVpl
         O54w==
X-Forwarded-Encrypted: i=1; AL+hErEbqsUm3JRWImwASvHmoRGgvwVEB3UTewhqBXT50WHG2IIyqpVAMG60EbkMggMrnCwm01I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RqasZOa6OzlBKbvkKGV1VlFsCaEpeNoKo/GkbHU5Nrp6SDIzE
	78xf4o3oOGFD835O3qsd6cx4JpNzwQIEaVZoV8qeQ56H6W4HEcy6gKQCwDYETihf3dkwBHYX0zS
	PIRoaq2r12ZEHsqqEM//hdEl87g==
X-Received: from ilb12-n1.prod.google.com ([2002:a05:6e02:530c:10b0:53c:4256:9ce1])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6809:229b:20b0:57e:b6f5:3ebb with SMTP id 5614622812f47-57fc5e86e24mr2562957b6e.6.1797013365330;
 Fri, 11 Dec 2026 10:22:45 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:12 +0000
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
Message-ID: <20261211182238.2460233-6-coltonlewis@google.com>
Subject: [PATCH v11 05/31] KVM: arm64: Ignore HPMN for userspace PMU register access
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

Userspace save and restore (KVM_GET_ONE_REG / KVM_SET_ONE_REG) must
observe and preserve all VM-implemented PMU counters
([0..nr_pmu_counters-1] plus PMCCNTR_EL0), independent of the vCPU's
current exception level or MDCR_EL2.HPMN.

Currently, two UAPI callbacks still depend on guest execution context
when a nested vCPU (KVM_ARM_VCPU_HAS_EL2) is paused below EL2
(!vcpu_is_el2(vcpu)) with MDCR_EL2.HPMN < nr_pmu_counters:

- set_pmreg() and get_pmreg() (backing PMINTEN{SET,CLR}_EL1,
  PMCNTEN{SET,CLR}_EL0, and PMOVS{SET,CLR}_EL0) mask register values
  with kvm_pmu_accessible_counter_mask(), which strips L1 hypervisor
  counter bits [HPMN..N-1]. Saving a vCPU paused in L2 hides those bits,
  and restoring them while paused in L2 permanently clears them.
- get_pmcr() calls kvm_vcpu_read_pmcr(), which substitutes
  MDCR_EL2.HPMN for PMCR_EL0.N below EL2, corrupting the saved
  PMCR_EL0.N value.

Switch set_pmreg() and get_pmreg() back to
kvm_pmu_implemented_counter_mask(), and have get_pmcr() populate
PMCR_EL0.N directly from vcpu->kvm->arch.nr_pmu_counters using
u64_replace_bits(). Keep kvm_vcpu_read_pmcr() and
kvm_pmu_accessible_counter_mask() for guest trap paths.

Fixes: 9a1c58cfefb0 ("KVM: arm64: nv: Adjust range of accessible PMCs according to HPMN")
Fixes: 600f6fa5c90c ("KVM: arm64: Let kvm_vcpu_read_pmcr() return an EL-dependent value for PMCR_EL0.N")
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/sys_regs.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index aeef98d97570a..6058641310715 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -1081,8 +1081,8 @@ static u64 reset_pmcr(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r)
 		pmcr |= ARMV8_PMU_PMCR_LC;
 
 	/*
-	 * The value of PMCR.N field is included when the
-	 * vCPU register is read via kvm_vcpu_read_pmcr().
+	 * The value of PMCR.N field is included when the vCPU register
+	 * is read via kvm_vcpu_read_pmcr() or get_pmcr().
 	 */
 	__vcpu_assign_sys_reg(vcpu, r->reg, pmcr);
 
@@ -1323,7 +1323,7 @@ static bool access_pmu_evtyper(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 
 static int set_pmreg(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r, u64 val)
 {
-	u64 mask = kvm_pmu_accessible_counter_mask(vcpu);
+	u64 mask = kvm_pmu_implemented_counter_mask(vcpu);
 
 	__vcpu_assign_sys_reg(vcpu, r->reg, val & mask);
 	kvm_make_request(KVM_REQ_RELOAD_PMU, vcpu);
@@ -1333,7 +1333,7 @@ static int set_pmreg(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r, u64 va
 
 static int get_pmreg(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r, u64 *val)
 {
-	u64 mask = kvm_pmu_accessible_counter_mask(vcpu);
+	u64 mask = kvm_pmu_implemented_counter_mask(vcpu);
 
 	*val = __vcpu_sys_reg(vcpu, r->reg) & mask;
 	return 0;
@@ -1505,7 +1505,9 @@ static bool access_pmuserenr(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 static int get_pmcr(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
 		    u64 *val)
 {
-	*val = kvm_vcpu_read_pmcr(vcpu);
+	*val = u64_replace_bits(__vcpu_sys_reg(vcpu, PMCR_EL0),
+				vcpu->kvm->arch.nr_pmu_counters,
+				ARMV8_PMU_PMCR_N);
 	return 0;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

