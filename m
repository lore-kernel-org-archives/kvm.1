Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475746;
	b=lj3auwI1KnlbFhm+PPNO+dyCKZrtnXH0Os0ncwfygldsOWkwb1kfoHcn/PDXTxIaTSya
	 d3oGGrVIznZAaMiG75jipoh5txPV2yu705IQdkQJl5DZd9Bj8Q9TX2YN2ueyDTD7mePHS
	 vxfzpIUyUdBySSLGgEzY10k4RHKEHsmKpAEg4eyG7ka/gkaOKSkYDy69LZ2vFHuYWztQz
	 hJk8LayASoANYR8l6ZwV0wIs8vVB86kqPQhWftucBp6sDuWXlURKmK8BpVMhXeOz1cRIc
	 i3bRsZE+sfr5O4gDVGh7JpWQbawQ2WWl/G1LWWKvFJ6bbE7Sh9F7DuQK6tdB9URIotw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475746;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=ge2lw6w+5DpBb5ywIsPBeqb6iGkhCKb9sAqa4Ap9ui0=;
	b=ffPUo9S0GUT0w8dtDknoO0FkBx26hHdS+rMfnyM7SPoLdLTj4sjxLtc4hN3gMk1VflSW
	 LajjSgkLXTsQsDnslrKlQAxx7cfcSH4PJ6lF5Lh2eBj6i7hpDL77CE3QTgxklyUzXRElY
	 gbhjBpapDophpJReqixH/nXGFZWf4R6++kE4noBXKoznW/le9ysjrGoL+GAz7eAWw5ety
	 JBFTcdOFcUWtup7Gy7WHoNcmtUEs0xSulSU/zmZEaz6mR5hQNGegnx0H0YYwsv5cq1Omt
	 17K6U+BHktHPpHgbGyvdCDpsLvc8oXDmVFsnapgkQubMQ8vR+Zp8CJzKp4Ki+006HYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iF7PoTQ+;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34651606A326
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 02:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34651606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iF7PoTQ+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797475745;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ge2lw6w+5DpBb5ywIsPBeqb6iGkhCKb9sAqa4Ap9ui0=;
	b=iF7PoTQ+//1nTFb5aHKG+JIjtDUXLp0lgRM44o1kXxuSTsYi6MauPQWvA+JQZRiwFcTOZt
	VrB+Z9OLLqIO0GWQ3HllwmrxOPpKf3OR6gaPxHFFQbOrVTng/HfWZ4j0jNBxlE9AAVY/cO
	0IpicEu4l5SefsrshfPJf/oN9NoK2i8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-393--lNVbLIWOISJhkGZvup4aw-1; Thu,
 17 Dec 2026 02:49:03 +0000
X-MC-Unique: -lNVbLIWOISJhkGZvup4aw-1
X-Mimecast-MFC-AGG-ID: -lNVbLIWOISJhkGZvup4aw_1797475742
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E5A661800359;
	Thu, 17 Dec 2026 02:49:01 +0000 (UTC)
Received: from mlevitsk-thinkpadt14gen3.ibmmarkh.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E4D2E180047A;
	Thu, 17 Dec 2026 02:49:00 +0000 (UTC)
From: Maxim Levitsky <mlevitsk@redhat.com>
To: kvm@vger.kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	x86@kernel.org,
	Sean Christopherson <seanjc@google.com>,
	Maxim Levitsky <mlevitsk@redhat.com>
Subject: [PATCH v6 5/5] KVM: x86: nVMX: fix races in delivery of nested posted interrupts
Date: Wed, 16 Dec 2026 21:48:54 -0500
Message-ID: <20261217024854.400060-6-mlevitsk@redhat.com>
In-Reply-To: <20261217024854.400060-1-mlevitsk@redhat.com>
References: <20261217024854.400060-1-mlevitsk@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

If a nested posted interrupt races with a L0 vm exit on a target vCPU,
that is reflected to L1, then this nestedf posted interrupt is currently
neither processed nor delivered to L1 as a regular interrupt.

Since it is not possible to know if APICv hardware has processed
the interrupt, opt to always process it a moment before nested VM exit.
(call vmx_complete_nested_posted_interrupt)

To ensure that vmx_deliver_nested_posted_interrupt and
vmx_complete_nested_posted_interrupt don't race do the following:

Have a cmpxchg based loop in vmx_deliver_nested_posted_interrupt that
atomically checks that target vCPU is in nested mode and has suitable
posted interrupt configuration, and then set KVM_NESTED_PI_PENDING.

If the above cmpxchg loop succeeds, this means that even if the target vCPU
is in process of exiting the nested guest, it will notice this
KVM_NESTED_PI_PENDING flag when it reaches its
vmx_complete_nested_posted_interrupt, and then it will process it.

If it fails, it means that the target vCPU is no longer in the guest
mode, and thus it is safe to deliver the interrupt as a normal interrupt.

Apply a similar logic on the receiving side:
Use xchg to snapshot the old value of guest state in leave_guest_mode,
and by using this snapshot, determine if we need to process
the posted interrupts.

Also delay publish of the nested posted interrupt state to
KVM_REQ_GET_NESTED_STATE_PAGES to avoid dealing with a situation where
vm exit causes a L2->L1 vm exit before nested APICv pages were mapped.

Fixes: 705699a13994 ("KVM: nVMX: Enable nested posted interrupt processing")

Suggested-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Maxim Levitsky <mlevitsk@redhat.com>
---
 arch/x86/kvm/regs.h       |  5 ++--
 arch/x86/kvm/vmx/nested.c | 63 ++++++++++++++++++++++++++-------------
 arch/x86/kvm/vmx/vmx.c    | 60 ++++++++++++++++++-------------------
 3 files changed, 76 insertions(+), 52 deletions(-)

diff --git a/arch/x86/kvm/regs.h b/arch/x86/kvm/regs.h
index c05faf038761..0b3118440b68 100644
--- a/arch/x86/kvm/regs.h
+++ b/arch/x86/kvm/regs.h
@@ -460,9 +460,9 @@ static inline void enter_guest_mode(struct kvm_vcpu *vcpu)
 	vcpu->stat.guest_mode = 1;
 }
 
-static inline void leave_guest_mode(struct kvm_vcpu *vcpu)
+static inline int leave_guest_mode(struct kvm_vcpu *vcpu)
 {
-	atomic_set(&vcpu->arch.nested_guest_state, 0);
+	int old_value = atomic_xchg(&vcpu->arch.nested_guest_state, 0);
 
 	if (vcpu->arch.load_eoi_exitmap_pending) {
 		vcpu->arch.load_eoi_exitmap_pending = false;
@@ -470,6 +470,7 @@ static inline void leave_guest_mode(struct kvm_vcpu *vcpu)
 	}
 
 	vcpu->stat.guest_mode = 0;
+	return old_value;
 }
 
 static inline bool is_guest_mode(struct kvm_vcpu *vcpu)
diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index 6cf3667b3f7d..6af6623ec2ed 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3440,7 +3440,18 @@ static bool nested_get_evmcs_page(struct kvm_vcpu *vcpu)
 }
 #endif
 
-static bool nested_get_vmcs12_pages(struct kvm_vcpu *vcpu)
+static void nested_vmx_enable_posted_interrupts(struct kvm_vcpu *vcpu)
+{
+	struct vmcs12 *vmcs12 = get_vmcs12(vcpu);
+
+	WARN_ON_ONCE(vmcs12->posted_intr_nv & ~KVM_NESTED_PI_VECTOR_MASK);
+
+	atomic_or(KVM_NESTED_PI_ACTIVE |
+		 (vmcs12->posted_intr_nv & KVM_NESTED_PI_VECTOR_MASK),
+		  &vcpu->arch.nested_guest_state);
+}
+
+static bool nested_get_vmcs12_pages(struct kvm_vcpu *vcpu, bool from_vmentry)
 {
 	struct vmcs12 *vmcs12 = get_vmcs12(vcpu);
 	struct vcpu_vmx *vmx = to_vmx(vcpu);
@@ -3515,6 +3526,9 @@ static bool nested_get_vmcs12_pages(struct kvm_vcpu *vcpu)
 			vmx->nested.pi_desc = NULL;
 			pin_controls_clearbit(vmx, PIN_BASED_POSTED_INTR);
 		}
+
+		if (!from_vmentry)
+			nested_vmx_enable_posted_interrupts(vcpu);
 	}
 	if (nested_vmx_prepare_msr_bitmap(vcpu, vmcs12))
 		exec_controls_setbit(vmx, CPU_BASED_USE_MSR_BITMAPS);
@@ -3540,7 +3554,7 @@ static bool vmx_get_nested_state_pages(struct kvm_vcpu *vcpu)
 	}
 #endif
 
-	if (is_guest_mode(vcpu) && !nested_get_vmcs12_pages(vcpu))
+	if (is_guest_mode(vcpu) && !nested_get_vmcs12_pages(vcpu, false))
 		return false;
 
 	return true;
@@ -3671,7 +3685,7 @@ enum nvmx_vmentry_status nested_vmx_enter_non_root_mode(struct kvm_vcpu *vcpu,
 	prepare_vmcs02_early(vmx, &vmx->vmcs01, vmcs12);
 
 	if (from_vmentry) {
-		if (unlikely(!nested_get_vmcs12_pages(vcpu))) {
+		if (unlikely(!nested_get_vmcs12_pages(vcpu, true))) {
 			vmx_switch_vmcs(vcpu, &vmx->vmcs01);
 			return NVMX_VMENTRY_KVM_INTERNAL_ERROR;
 		}
@@ -3701,6 +3715,9 @@ enum nvmx_vmentry_status nested_vmx_enter_non_root_mode(struct kvm_vcpu *vcpu,
 			vmcs12->exit_qualification = failed_index;
 			goto vmentry_fail_vmexit_guest_mode;
 		}
+
+		if (nested_cpu_has_posted_intr(vmcs12))
+			nested_vmx_enable_posted_interrupts(vcpu);
 	} else {
 		/*
 		 * The MMU is not initialized to point at the right entities yet and
@@ -3712,9 +3729,6 @@ enum nvmx_vmentry_status nested_vmx_enter_non_root_mode(struct kvm_vcpu *vcpu,
 		kvm_make_request(KVM_REQ_GET_NESTED_STATE_PAGES, vcpu);
 	}
 
-	if (nested_cpu_has_posted_intr(vmcs12))
-		atomic_or(KVM_NESTED_PI_ACTIVE | vmcs12->posted_intr_nv,
-			  &vcpu->arch.nested_guest_state);
 	/*
 	 * Re-evaluate pending events if L1 had a pending IRQ/NMI/INIT/SIPI
 	 * when it executed VMLAUNCH/VMRESUME, as entering non-root mode can
@@ -4025,22 +4039,15 @@ static void vmcs12_save_pending_event(struct kvm_vcpu *vcpu,
 	}
 }
 
-static int vmx_complete_nested_posted_interrupt(struct kvm_vcpu *vcpu)
+static int __vmx_complete_nested_posted_interrupt(struct kvm_vcpu *vcpu)
 {
 	struct vcpu_vmx *vmx = to_vmx(vcpu);
 	int max_irr;
 	void *vapic_page;
 	u16 status;
 
-	int nested_state = atomic_read(&vcpu->arch.nested_guest_state);
-
-	if (!(nested_state & KVM_NESTED_PI_PENDING))
-		return 0;
-
 	if (!vmx->nested.pi_desc)
-		goto mmio_needed;
-
-	atomic_andnot(KVM_NESTED_PI_PENDING, &vcpu->arch.nested_guest_state);
+		return -ENXIO;
 
 	/*
 	 * Don't test the value of PID.ON.
@@ -4057,7 +4064,7 @@ static int vmx_complete_nested_posted_interrupt(struct kvm_vcpu *vcpu)
 	if (max_irr > 0) {
 		vapic_page = vmx->nested.virtual_apic_map.hva;
 		if (!vapic_page)
-			goto mmio_needed;
+			return -ENXIO;
 
 		__kvm_apic_update_irr(vmx->nested.pi_desc->pir,
 			vapic_page, &max_irr);
@@ -4072,10 +4079,22 @@ static int vmx_complete_nested_posted_interrupt(struct kvm_vcpu *vcpu)
 	kvm_vcpu_map_mark_dirty(vcpu, &vmx->nested.virtual_apic_map);
 	kvm_vcpu_map_mark_dirty(vcpu, &vmx->nested.pi_desc_map);
 	return 0;
+}
+
+static int vmx_complete_nested_posted_interrupt(struct kvm_vcpu *vcpu)
+{
+	int nested_state = atomic_read(&vcpu->arch.nested_guest_state);
+	int ret;
 
-mmio_needed:
-	kvm_handle_memory_failure(vcpu, X86EMUL_IO_NEEDED, NULL);
-	return -ENXIO;
+	if (!(nested_state & KVM_NESTED_PI_PENDING))
+		return 0;
+
+	atomic_andnot(KVM_NESTED_PI_PENDING, &vcpu->arch.nested_guest_state);
+
+	ret = __vmx_complete_nested_posted_interrupt(vcpu);
+	if (ret == -ENXIO)
+		kvm_handle_memory_failure(vcpu, X86EMUL_IO_NEEDED, NULL);
+	return ret;
 }
 
 static void nested_vmx_inject_exception_vmexit(struct kvm_vcpu *vcpu)
@@ -5089,6 +5108,7 @@ void __nested_vmx_vmexit(struct kvm_vcpu *vcpu, u32 vm_exit_reason,
 {
 	struct vcpu_vmx *vmx = to_vmx(vcpu);
 	struct vmcs12 *vmcs12 = get_vmcs12(vcpu);
+	int old_nested_state;
 
 	/* Pending MTF traps are discarded on VM-Exit. */
 	vmx->nested.mtf_pending = false;
@@ -5120,7 +5140,10 @@ void __nested_vmx_vmexit(struct kvm_vcpu *vcpu, u32 vm_exit_reason,
 	if (enable_ept && is_pae_paging(vcpu))
 		vmx_ept_load_pdptrs(vcpu);
 
-	leave_guest_mode(vcpu);
+	old_nested_state = leave_guest_mode(vcpu);
+
+	if (old_nested_state & KVM_NESTED_PI_PENDING)
+		__vmx_complete_nested_posted_interrupt(vcpu);
 
 	if (nested_cpu_has_preemption_timer(vmcs12))
 		hrtimer_cancel(&to_vmx(vcpu)->nested.preemption_timer);
diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index d22c5e072a9b..c0c1b25bd19e 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -4380,41 +4380,41 @@ void vmx_recalc_intercepts(struct kvm_vcpu *vcpu)
 static int vmx_deliver_nested_posted_interrupt(struct kvm_vcpu *vcpu,
 						int vector)
 {
-	int nested_state = atomic_read(&vcpu->arch.nested_guest_state);
+	int old = atomic_read(&vcpu->arch.nested_guest_state);
+
+	while (true) {
+		if ((old & (KVM_NESTED_PI_ACTIVE | KVM_NESTED_PI_VECTOR_MASK)) !=
+		    (KVM_NESTED_PI_ACTIVE | vector))
+			return -1;
+
+		WARN_ON_ONCE(!(old & KVM_NESTED_IN_GUEST));
+
+		if (atomic_try_cmpxchg(&vcpu->arch.nested_guest_state,
+		    &old, old | KVM_NESTED_PI_PENDING))
+			break;
+	}
 
 	/*
-	 * DO NOT query the vCPU's vmcs12, as vmcs12 is dynamically allocated
-	 * and freed, and must not be accessed outside of vcpu->mutex.  The
-	 * vCPU's cached PI NV is valid if and only if posted interrupts
-	 * enabled in its vmcs12, i.e. checking the vector also checks that
-	 * L1 has enabled posted interrupts for L2.
+	 * If a posted intr is not recognized by hardware,
+	 * we will accomplish it in the next vmentry.
 	 */
-	if (is_guest_mode(vcpu) &&
-	    vector == (nested_state & KVM_NESTED_PI_VECTOR_MASK)) {
-		/*
-		 * If a posted intr is not recognized by hardware,
-		 * we will accomplish it in the next vmentry.
-		 */
-		atomic_or(KVM_NESTED_PI_PENDING, &vcpu->arch.nested_guest_state);
-		kvm_make_request(KVM_REQ_EVENT, vcpu);
+	kvm_make_request(KVM_REQ_EVENT, vcpu);
 
-		/*
-		 * This pairs with the smp_mb_*() after setting vcpu->mode in
-		 * vcpu_enter_guest() to guarantee the vCPU sees the event
-		 * request if triggering a posted interrupt "fails" because
-		 * vcpu->mode != IN_GUEST_MODE.  The extra barrier is needed as
-		 * the smb_wmb() in kvm_make_request() only ensures everything
-		 * done before making the request is visible when the request
-		 * is visible, it doesn't ensure ordering between the store to
-		 * vcpu->requests and the load from vcpu->mode.
-		 */
-		smp_mb__after_atomic();
+	/*
+	 * This pairs with the smp_mb_*() after setting vcpu->mode in
+	 * vcpu_enter_guest() to guarantee the vCPU sees the event
+	 * request if triggering a posted interrupt "fails" because
+	 * vcpu->mode != IN_GUEST_MODE.  The extra barrier is needed as
+	 * the smb_wmb() in kvm_make_request() only ensures everything
+	 * done before making the request is visible when the request
+	 * is visible, it doesn't ensure ordering between the store to
+	 * vcpu->requests and the load from vcpu->mode.
+	 */
+	smp_mb__after_atomic();
 
-		/* the PIR and ON have been set by L1. */
-		kvm_vcpu_trigger_posted_interrupt(vcpu, POSTED_INTR_NESTED_VECTOR);
-		return 0;
-	}
-	return -1;
+	/* the PIR and ON have been set by L1. */
+	kvm_vcpu_trigger_posted_interrupt(vcpu, POSTED_INTR_NESTED_VECTOR);
+	return 0;
 }
 /*
  * Send interrupt to vcpu via posted interrupt way.
-- 
2.56.1

