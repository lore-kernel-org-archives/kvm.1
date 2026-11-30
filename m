Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028530;
	b=GxgNoA9q2eBpvUKeRtItfIlgrKKeDOjk2G7W3c6hB6F8RSF11oOKIz4F5coBu4fAEUSw
	 QoOp7dwstqdcXacEEEVCc3zhbompFQ4zpSk/nP/5dDJtE/poOoym2u7o1FDAMZ1iZrVyu
	 nkddJGnn/muBlQCGgH6Gh0PH0MvO5HmFeMl6EHin8xd2wyIYpZdizG7b2NNIjvJqqqEXu
	 PU/a9ijE35IJtpFIRD0TlugVvmLugywginrDsjpX45pb4fuLKiCeNTkqKMSo9l0EcPtlu
	 FVArxdO9ZdRCnSQAoZlbTQK4597f4Kf5BMvStE/77I/sgSwOeg6jVibyjUYDeaI5wkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4UYRMeVA/SuddvITEJJcZWTuqpuhtNJOQ9XPzI5C480=;
	b=a/a3/N8cQ7LWKGWv7pgL41HOOgsPhkl5PCUlsdjGqkPUcYG3Oxk0qEdpanqP9ljDeo5D
	 XeDFx8Ij4XY/RuMWcB5288D93mLUC13oBTfM6FHPqRi/l3X7dt/rWYvsSiD7SYmmPlFYh
	 mhEKRbUf4oxdVfq7BB/t8RWCAVBpmwCePQwQ1P1/ykbDXiHqD/a73sOvPQGnLQscAtP3b
	 4UFfW19oCGQxRcze/5h6sICPTitiFU9pCiyn3Pi+uUKnqSeY0jF41RfBeNNYLiHJ1h+e0
	 vBVfoYQN2Ntlzn1s4aQ643KEAoUaWWQF6EbfEPzALLF5dbxwHXPd5bKIvrH9F6r3sMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=JcCVtRWq;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6862C606A69B
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 08:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6862C606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=JcCVtRWq
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so79595445e9.2
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 00:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028527; x=1796633327; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UYRMeVA/SuddvITEJJcZWTuqpuhtNJOQ9XPzI5C480=;
        b=JcCVtRWq/WgnMCHeuEC6ccJyTeUKgO1V8IRnocwMM8eVUJRWfzbLrmPkCiUxgAlaER
         cl3k7nTSQs/yMbYf9J57EgSbhstJxnqrslGGifGY3S855edamODx+1GAOqMEEQV/4ISM
         5XlsIkwXBdxmoFbn1L0yLjOOYeolZcKTINthLfUIF142KcTKxel3llO86U8HHXF8Rx9p
         xVxRvX6wbR5S90uzhFheQYSGOeme1M4MkoMGTqINDkvcKNPwiqWqhnNbiNdSTpKbcxTa
         nkuA8KcVmKGPm+uOzdTZt7mBtadyFYtVonxXgdVodn6x7Qz1JmyjhFo7pMZIGnlUFZpl
         YJ6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028527; x=1796633327;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UYRMeVA/SuddvITEJJcZWTuqpuhtNJOQ9XPzI5C480=;
        b=gmSxdSmrK/AFUZ1Mk7WdtlzJ60YIDT+6SkVH9aXZLDesOlDq7LDqR48R2pXvcM+Aou
         BepKNQDRiCQTaINSkGKnNZ/jUYTc36uO7wywmBecbIDn3n8ogRpOAPnhs0MMF/kL7/ct
         4Vj1SwUjSrHBPCvbT4jHFQwzE/b8Xj42+gxpw103xDaxmopbTYDqn3TRwRPSvv4SfQAx
         LlbgqJ5Iu1DDznp7xhcMlQK7SfOy8i37/ET2Z84cRcC+HKItHtlLC9arUoZT7tazdx46
         6pvPmWAuqzhHfeoA1SZkgTPkZ+7e/Ev8G96/dxkmMSmuqM0OcxMXKkGi0f4uEsy2YAKG
         uk6Q==
X-Forwarded-Encrypted: i=1; AL+hErHwjQe6woRfjapNJ6d8ngNKS6PVc2AJ9wy4+H0/2avXEkHzuFD/AXjjIFB9S4HSeKE2b0A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jQl56VV19CX6g1F0vB5o8HHrCsQe1jjK1UR9bug439iKRNTKp
	ZnUVO5PaPo+DcRzJ1PpnVI1+WlCnCUkjlN3Gf11+BgXx0+e+62kJFBPAY0T052bCh9Y=
X-Gm-Gg: AZFdTZeqFb0ZXDmWnoSp225XwPLhrhUaye2OWR6cdwrZ9wekFY7RAN4fFuXkuwMvIhP
	bV8GG/U1RLlskQhTzMDUfFwCp+LaCFKOD2+RTKn/fDLZGMFVvV/Pg9QqcQGx6BXX9DqEVSyxGC8
	mRL0WncEXaJdwWAziHWciJ4KSdXf4SH+w7z/38BamO+s/JcFFn8R2FNtq9e4GBJlP2lG/a5oZaV
	e7SGJhp16TUVziLWEJm/M/vGcSHcMY9mQjQPLgq+Q6ZBnN8bHkHfj93gwoTVKLb6U6Aiv7+bWfK
	F3ehD3XwtKUgnfwaSGw/wWyTiz96tTI3eF6RPbWP0ryUYtBIQ8Zhx7sTIL8c5qrHL2KP7Wxg5g3
	Me2mv/A3Om292cSkmK9VOwvDJfn79l6lPMiNbfLtqXHJNMnpF03pwDBimTT8K+M39l3St/hBlL0
	HGau2Da7jvtXpD4L+qkWFk+4KJdQ96wQSA0gYIO55QTYI0wJpvdbMK2PV8sKJxUrfyGsHtvlH38
	uOXnCZQUJkolAkyIna8xqfHQH11qd0/NynvPOcUrSdARgieuG5tLq0UzxhouWZvJw/9x68txhw+
	DalwXt7X7IwVQZphY/A=
X-Received: by 2002:a05:600c:674b:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bb8880f25cmr611914195e9.11.1796028526733;
        Mon, 30 Nov 2026 00:48:46 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc9f80c59sm1886015e9.1.2026.11.30.00.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:46 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:20 +0300
Subject: [PATCH v3 8/9] KVM: arm64: nv: Re-inject a stored SError after the
 exit is handled
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-double_exception_v3-v3-8-864856664b26@pereq.eu>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
In-Reply-To: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0

KVM only has room for one pending exception or PC increment per vcpu.
If something is already pending and we try to add another through
kvm_pend_exception() or kvm_incr_pc(), it triggers a WARN().  If we add
an exception on top of an exception, the first one is lost.  If we add a
PC increment on top of an exception, the PC increment is lost and the
trapped instruction runs again.

Normally an exit handler records an exception or a PC increment, and
__kvm_adjust_pc() commits it before the next guest entry.  However, with
nested virtualization kvm_nested_sync_hwstate() can add an exception
before the exit handler runs.  It re-injects a stored SError after the
guest exits but before handle_exit(), which can pend the SError as an
exception.  The exit handler then records its own on top, for example an
HVC forwarded to the guest hypervisor, the FPAC for a failed ERETAA, or
the PC increment for a trapped instruction it has emulated.  This
triggers the WARN().

In this situation where we have two exceptions, the correct order is to
handle the exit first and then the SError.  Change the
kvm_nested_sync_hwstate() function to only store the SError.  Then
kvm_nested_flush_hwstate() uses __kvm_adjust_pc() to commit the exit
handler's exception or PC increment, re-injects the SError, and the
guest is entered.  The early re-injection was there so that a pending
SError wakes the vcpu from WFI, so kvm_arch_vcpu_runnable() now treats
a deliverable stored SError as a wakeup.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Fixes: ce66109cec86 ("KVM: arm64: nv: Take "masked" aborts to EL2 when HCRX_EL2.TMEA is set")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: No change
v2: No change
---
 arch/arm64/include/asm/kvm_emulate.h |  1 +
 arch/arm64/kvm/arm.c                 |  1 +
 arch/arm64/kvm/inject_fault.c        |  6 ++++++
 arch/arm64/kvm/nested.c              | 16 ++++++----------
 4 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index a40f434b64f0..3ef257b3c2a3 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -48,6 +48,7 @@ void kvm_skip_instr32(struct kvm_vcpu *vcpu);
 void kvm_inject_undefined(struct kvm_vcpu *vcpu);
 void kvm_inject_sync(struct kvm_vcpu *vcpu, u64 esr);
 int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr);
+bool kvm_nested_serror_deliverable(struct kvm_vcpu *vcpu);
 int kvm_inject_sea(struct kvm_vcpu *vcpu, bool iabt, u64 addr);
 int kvm_inject_dabt_excl_atomic(struct kvm_vcpu *vcpu, u64 addr);
 void kvm_inject_size_fault(struct kvm_vcpu *vcpu);
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index fe5e4e47b935..8923d28185c7 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -966,6 +966,7 @@ int kvm_arch_vcpu_runnable(struct kvm_vcpu *v)
 {
 	bool irq_lines = *vcpu_hcr(v) & (HCR_EL2_VI | HCR_EL2_VF | HCR_EL2_VSE);
 
+	irq_lines |= kvm_nested_serror_deliverable(v);
 	irq_lines |= (!irqchip_in_kernel(v->kvm) &&
 		      (kvm_timer_should_notify_user(v) ||
 		       kvm_pmu_should_notify_user(v)));
diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
index 0f6a89b65074..1d5dfd4b9e00 100644
--- a/arch/arm64/kvm/inject_fault.c
+++ b/arch/arm64/kvm/inject_fault.c
@@ -357,6 +357,12 @@ static bool kvm_serror_undeliverable_at_el2(struct kvm_vcpu *vcpu)
 	return !(vcpu_el2_tge_is_set(vcpu) || vcpu_el2_amo_is_set(vcpu));
 }
 
+bool kvm_nested_serror_deliverable(struct kvm_vcpu *vcpu)
+{
+	return vcpu_get_flag(vcpu, NESTED_SERROR_PENDING) &&
+	       !(vcpu_is_el2(vcpu) && kvm_serror_undeliverable_at_el2(vcpu));
+}
+
 int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
 {
 	lockdep_assert_held(&vcpu->mutex);
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 78d5b18dbd2d..f063c01c565a 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -2213,8 +2213,11 @@ void kvm_nested_flush_hwstate(struct kvm_vcpu *vcpu)
 	if (!vcpu_has_nv(vcpu))
 		return;
 
-	if (unlikely(vcpu_test_and_clear_flag(vcpu, NESTED_SERROR_PENDING)))
+	if (unlikely(vcpu_test_and_clear_flag(vcpu, NESTED_SERROR_PENDING))) {
+		/* Commit the exit handler's exception first */
+		__kvm_adjust_pc(vcpu);
 		kvm_inject_serror_esr(vcpu, vcpu_get_vsesr(vcpu));
+	}
 
 	vgic_v3_nested_update_mi(vcpu);
 
@@ -2231,18 +2234,11 @@ void kvm_nested_sync_hwstate(struct kvm_vcpu *vcpu)
 
 	/*
 	 * We previously decided that an SError was deliverable to the guest.
-	 * Reap the pending state from HCR_EL2 and...
+	 * Reap the pending state from HCR_EL2, and re-inject it from
+	 * kvm_nested_flush_hwstate() once the exit has been handled.
 	 */
 	if (unlikely(__test_and_clear_bit(__ffs(HCR_EL2_VSE), hcr)))
 		vcpu_set_flag(vcpu, NESTED_SERROR_PENDING);
-
-	/*
-	 * Re-attempt SError injection in case the deliverability has changed,
-	 * which is necessary to faithfully emulate WFI the case of a pending
-	 * SError being a wakeup condition.
-	 */
-	if (unlikely(vcpu_test_and_clear_flag(vcpu, NESTED_SERROR_PENDING)))
-		kvm_inject_serror_esr(vcpu, vcpu_get_vsesr(vcpu));
 }
 
 /*

-- 
2.53.0

