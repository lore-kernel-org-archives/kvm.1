Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529470;
	b=I9LLymKhUvMN3i/Waujc/x1wdE8dg/UCAWcbjLri03LLzT0pYxe7BKM+KXYXJKDLXODQ
	 t4Og3MGTldEF0coG5UP7V8THsQsdfk3zmNnsWt6OyGKokaITQkcOSscs081qbbGuYfWNw
	 9lNIn3Fmx1MvSkm6b4tXPg0d0kDFDxbb0HvCx5P9pYWv/YGrDKMHTk4Zg/IeAdRHQPvKZ
	 dEwnkYKqMhUsJ2bilO5QrE5RjO+ye3KNaNIMt1VOr1sjSYJhqfAriBBUFL2Bzkxcn//nJ
	 BB5UjDJiKYTzRDwbUL6dMYSLq5tEnUW05Df1+E7suSeX0E0A9mw4GzgqB+Uac43t8zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MEuXKf7ybxm+UXpBryxU4kU6KbdQTtg4xBaf0z2pjMo=;
	b=ha99uhEpPvd1Stud8zGA9un+EUXkijU7AGQYLq+DoeEF1hT++qeA5L/8wmU9FqP1Vfda
	 QS3Yy8iO1UMliUd2wqrzHCLepvCxXfZEp1J4pL/iBBUwxnlErRNpfFwNIVSKHUdimkYhf
	 eGmqH84hu1cb0uZPKMjnGoJrSInVMsz/j6jwwd2/k45YiGqfsVfurNLbxfKbR+HDRnDm3
	 ycEvlsfvIwnp9GJMt1NG6v3cExOn/8D/2hTriFdE1JjC5qNEO8EoupOMMeb2yK1CttOnZ
	 10WcyjiQDwH9P0mf48NqbHiu4WQ59sH/UkK/hbS79ECqAJJ5neIaRRhxMFH4EZR8OsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmattson.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GPNy44z6;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92622606A32D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 17:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92622606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmattson.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GPNy44z6
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4dc57e2a3f2so1380989b6e.0
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 09:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797529469; x=1798134269; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MEuXKf7ybxm+UXpBryxU4kU6KbdQTtg4xBaf0z2pjMo=;
        b=GPNy44z69XWdTNCbzy677mAddcgQaj8hL2H9vqSiTH+9TNRqJdNNK+KRRcoojv2VBA
         epO13/Gvk7XbMfjZDXqnynfojAvmoSAttVcQgeprSNvBr58DVWsGDq6cFI7VxqYAMlKr
         Xz8plXhm7UYXUu7kkiCh52z4VVRXWOzk0H2DVE2H87ls4chNc33dROvsF3VLWXDNlyji
         HsLL5cf9NZ4dgAHU6CC7TTwtkVtXD35Fx666JDvBqj4NO3HdOzIEHa7dY/ELpqAT6BS/
         306Ekx+OIFnNXLWEup7CaQae9q1UOnzn/qkmHGJaGr/K/PzAGybwudY6pKJ9CfWBB0oV
         wzEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529469; x=1798134269;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEuXKf7ybxm+UXpBryxU4kU6KbdQTtg4xBaf0z2pjMo=;
        b=slx4ovoz/WQ040BSbwMAbB0fSbtkSPyXrQ3/L2Yb/HoKBrKZSjHdG8O8Kz9bM7UGTZ
         yNaNgH2jYVCk0jtLUsPJwJXpY5e+BpWdSft90QhjSoa+HaTkAz8zj0pkZQTJcWSt5n+4
         Q/x5FbmYp8l/qbu6JMKXFUcr3MvzYklJrSJeTraggtSXmKLADpCFRkEQ1fChPjmIbeB+
         ofZUc/nxH6lums1wm8MDZcOorwUeOqERtg5dUswqHpBPwduxUHTM5UjXj8wLM7roYsb1
         Nt+a6j10dktX77m1SjTZvmoHdwT6kV2dYuFgi6DlEu3NKNqBp8VuTHOMw4D/37BJQLB2
         9r/w==
X-Forwarded-Encrypted: i=1; AL+hErGxNiIHy75CZQHa+v2hMPQZ1Mp8jRWOc39o15+V1SwAoLVKnw+dM/vAanqgclEN1AnvO9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM4DXBBrF5FVh8VRSOFzJvxCaAOdodMqr+X6041KPS9OXaBVHn
	FbxE83wy4mvsiBj7ib4u6SU+3RzVwXnM2bapxrVpRpCMD0M06tZMYlQYSsKHLkQ/Y8q39Dv9n0Z
	EMmDbjJKFz+EL9g==
X-Received: from ilb14-n1.prod.google.com ([2002:a05:6e02:530e:10b0:555:310f:5580])
 (user=jmattson job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4f61:b0:580:34f2:7f6c with SMTP id 5614622812f47-58273fd6b09mr2150964b6e.61.1797529469226;
 Thu, 17 Dec 2026 09:44:29 -0800 (PST)
Date: Thu, 17 Dec 2026 09:44:23 -0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217174423.3588836-1-jmattson@google.com>
Subject: [PATCH v2] KVM: SVM: Clear stale V_IRQ when deactivating AVIC
From: Jim Mattson <jmattson@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Suravee Suthikulpanit <Suravee.Suthikulpanit@amd.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jim Mattson <jmattson@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Per APM Vol. 2 (Rev. 3.45, July 2026), section 15.6 ("#VMEXIT") and
section 15.21.4 ("Injecting Virtual (INTR) Interrupts"), hardware writes
V_IRQ back to the VMCB on #VMEXIT.  While section 15.29.8.3 ("Additional
VMRUN Handling") states that V_IRQ, V_INTR_PRIO, V_INTR_VECTOR, and
V_IGN_TPR in the VMCB are ignored on VMRUN when AVIC is enabled, it does
not suppress V_IRQ writeback on #VMEXIT.  On AMD Zen 4 (Genoa) and Zen 5
(Turin), hardware writes V_IRQ=1 back to vmcb01->control.int_ctl
on #VMEXIT while AVIC is enabled when an AVIC backing-page IRR interrupt
is pending and masked.

Leaving V_IRQ=1 in vmcb01 across AVIC deactivation violates KVM's
invariant that V_IRQ on vmcb01 is only set when KVM has armed
INTERCEPT_VINTR.  Although V_INTR_PRIO=0 and V_IGN_TPR=0 prevent
architectural virtual interrupt injection (since V_INTR_PRIO=0 is never
greater than V_TPR), stale V_IRQ=1 still pollutes vmcb01->control.int_ctl
and would cause spurious interrupt delivery or misbehavior if any
software or hardware path relies on V_IRQ being clear when no virtual
interrupt is pending.

Clear V_IRQ_INJECTION_BITS_MASK in avic_deactivate_vmcb() whenever
INTERCEPT_VINTR is not set on vmcb01, preserving any interrupt window
armed by svm_set_vintr() prior to handling KVM_REQ_APICV_UPDATE.

Also clear V_IRQ_INJECTION_BITS_MASK and INTERCEPT_VINTR in
avic_activate_vmcb() so stale VINTR state cannot survive into AVIC mode
and defeat the INTERCEPT_VINTR check on a later deactivation--for
example, after nested_svm_vmexit() with vGIF enabled (where
svm_set_gif(svm, false) skips svm_clear_vintr()), after svm_inject_irq()
drops svm->avic_irq_window without an intervening SVM_EXIT_VINTR (e.g.,
STI followed by an emulated instruction), or across an INIT reset.

Fixes: 44a95dae1d22 ("KVM: x86: Detect and Initialize AVIC support")
Reported-by: Yosry Ahmed <yosry@kernel.org>
Signed-off-by: Jim Mattson <jmattson@google.com>
---
v1 -> v2:
- Clear V_IRQ_INJECTION_BITS_MASK and INTERCEPT_VINTR in
  avic_activate_vmcb() so stale VINTR state (e.g., from
  nested_svm_vmexit() with vGIF, svm_inject_irq() without
  SVM_EXIT_VINTR, or INIT resets) cannot survive into AVIC mode and
  bypass the INTERCEPT_VINTR guard in avic_deactivate_vmcb().
- Clear V_IRQ_INJECTION_BITS_MASK (instead of only V_IRQ_MASK) in
  avic_deactivate_vmcb() for symmetry with avic_activate_vmcb().
- Drop the INTERCEPT_VINTR clear in init_vmcb(), as avic_activate_vmcb()
  now handles stale VINTR state on AVIC activation.

v1: https://lore.kernel.org/kvm/20261217140916.2942925-1-jmattson@google.com/

 arch/x86/kvm/svm/avic.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
index 1a184d167fb5..6024dc1f5c29 100644
--- a/arch/x86/kvm/svm/avic.c
+++ b/arch/x86/kvm/svm/avic.c
@@ -176,12 +176,19 @@ static void avic_activate_vmcb(struct vcpu_svm *svm)
 	struct vmcb *vmcb = svm->vmcb01.ptr;
 	struct kvm_vcpu *vcpu = &svm->vcpu;
 
-	vmcb->control.int_ctl &= ~(AVIC_ENABLE_MASK | X2APIC_MODE_MASK);
+	/*
+	 * Clear any stale VINTR state before enabling AVIC; hardware ignores
+	 * V_IRQ et al. while AVIC is active, and avic_deactivate_vmcb() relies
+	 * on INTERCEPT_VINTR being clear when no IRQ window is armed.
+	 */
+	vmcb->control.int_ctl &= ~(AVIC_ENABLE_MASK | X2APIC_MODE_MASK |
+				   V_IRQ_INJECTION_BITS_MASK);
 	vmcb->control.avic_physical_id &= ~AVIC_PHYSICAL_MAX_INDEX_MASK;
 	vmcb->control.avic_physical_id |= avic_get_max_physical_id(vcpu);
 	vmcb->control.int_ctl |= AVIC_ENABLE_MASK;
 
 	svm_clr_intercept(svm, INTERCEPT_CR8_WRITE);
+	svm_clr_intercept(svm, INTERCEPT_VINTR);
 
 	/*
 	 * Flush the TLB when enabling (x2)AVIC and when transitioning between
@@ -235,6 +242,15 @@ static void avic_deactivate_vmcb(struct vcpu_svm *svm)
 	struct vmcb *vmcb = svm->vmcb01.ptr;
 
 	vmcb->control.int_ctl &= ~(AVIC_ENABLE_MASK | X2APIC_MODE_MASK);
+
+	/*
+	 * AMD hardware may write V_IRQ=1 back to vmcb01 on #VMEXIT while AVIC
+	 * is enabled.  Clear any stale VINTR state when no KVM interrupt window
+	 * is armed on vmcb01.
+	 */
+	if (!vmcb_is_intercept(&vmcb->control, INTERCEPT_VINTR))
+		vmcb->control.int_ctl &= ~V_IRQ_INJECTION_BITS_MASK;
+
 	vmcb->control.avic_physical_id &= ~AVIC_PHYSICAL_MAX_INDEX_MASK;
 
 	if (!is_sev_es_guest(&svm->vcpu))

base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
-- 
2.98.0.rc1.299.g237ac43ce3-goog

