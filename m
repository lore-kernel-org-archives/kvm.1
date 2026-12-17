Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475746;
	b=bWQMghn0dgR4dVBwqeFxViNoQFum9XhxY+lL1ziyc73OOgzDulYYN3wrPYRvQJaeiZ2t
	 gM9ARzOoM7hAVVznJr7wJ91ubBlP6WqO3A9KiiuTSW+wqBtB8fi071MgaoU6aA0WIAkMF
	 TD/kq6k5ZobEIQjgCoHETFVQ3RLWzV9dkoy42pMIQ9apVR4Vb2ate8lJspMJJmsFC6wb/
	 hRS2luRjTdRuubfrKa5fBZ7QdiRRJy/aTFJ+/Dh94J+lYKlXwLEg2959TOUqwzvgW8cqM
	 fPHiYWGMeTB5+d4tc9TrrAPkFEnJ4zltFRZbpfER5FhHT3xr7pNlnw7lzwWgW2iitjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475746;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=p1RKP0lbf5exnxiaMA7TfNYYeq2aBAA9q0eTq13dpmY=;
	b=vBc6gfH1KRZXa1NVqKv84suyHi62jh/PA/vKEZgT8xUgmT2tKuc3NzFb6RaUI0+0XsA+
	 RM9eStRTdOQQJevkofukCsX4hdl9ffymUZFdZOHUKebSpVS4YEt/2eOsnh/WMZZqoW3fR
	 wxRUtODaeo8eyfOc9TH5J0NIwtJfDQ8CRHHpA87kkaxZiWxx6q0M+OL+dp2Rcra2cgVZS
	 6eAmHfBtzo8g6l2qnMaU11kmTcqLLn+JCwAVGMTypJsV5GvHOurwytlmRyrgT0i9oglf/
	 SYgV0vg7BDhOl9rLWJNk07qPDLKkKepmRaVCLTSBc54l39lwy0Dd+cmQV1K1+HeGOoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=goneQwg9;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29841606A321
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 02:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29841606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=goneQwg9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797475745;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p1RKP0lbf5exnxiaMA7TfNYYeq2aBAA9q0eTq13dpmY=;
	b=goneQwg9uEtYSJ/dVNtO0RXgUm1FZFU5s9A48PNGR/79b6wpzhc6awnRa1ZZN9eGNSPBmo
	0a8U3aDMlVBwQoiIPlWj53XImp1LkUgknS2s1MdYKUGCi5TLfZB+Nj/AK4jcg3kek+y/KB
	XUMvV5xg2ItzVEo0SqxwbX4HdWgKCsA=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-77-IeD5FRnfPEGYfhVu7wSAgg-1; Thu,
 17 Dec 2026 02:49:01 +0000
X-MC-Unique: IeD5FRnfPEGYfhVu7wSAgg-1
X-Mimecast-MFC-AGG-ID: IeD5FRnfPEGYfhVu7wSAgg_1797475740
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id ADED21956088;
	Thu, 17 Dec 2026 02:49:00 +0000 (UTC)
Received: from mlevitsk-thinkpadt14gen3.ibmmarkh.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C2317180047A;
	Thu, 17 Dec 2026 02:48:59 +0000 (UTC)
From: Maxim Levitsky <mlevitsk@redhat.com>
To: kvm@vger.kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	x86@kernel.org,
	Sean Christopherson <seanjc@google.com>,
	Maxim Levitsky <mlevitsk@redhat.com>
Subject: [PATCH v6 4/5] KVM: x86: nVMX: move nested APICv state to nested_guest_state
Date: Wed, 16 Dec 2026 21:48:53 -0500
Message-ID: <20261217024854.400060-5-mlevitsk@redhat.com>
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

Replace vmx->nested.pi_pending,pi_active and posted_intr_nv with
KVM_NESTED_PI_VECTOR_MASK,KVM_NESTED_PI_ACTIVE,KVM_NESTED_PI_PENDING
flags of nested_guest_state.

Since the nested state is cleared as a whole to 0, on each nested VM exit,
explicit clearing of vmx->nested.posted_intr_nv and vmx->nested.pi_pending
was dropped.

Also, since nested entry sets nested_guest_state to KVM_NESTED_IN_GUEST,
the publishing of KVM_NESTED_PI_VECTOR_MASK,KVM_NESTED_PI_ACTIVE is delayed
to happen after enter_guest_mode().

Suggested-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Maxim Levitsky <mlevitsk@redhat.com>
---
 arch/x86/include/asm/kvm_host.h |  5 ++++-
 arch/x86/kvm/vmx/nested.c       | 39 ++++++++++++++++++---------------
 arch/x86/kvm/vmx/vmx.c          |  7 +++---
 arch/x86/kvm/vmx/vmx.h          |  2 --
 4 files changed, 28 insertions(+), 25 deletions(-)

diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_host.h
index 1443524358a7..d70c125d633f 100644
--- a/arch/x86/include/asm/kvm_host.h
+++ b/arch/x86/include/asm/kvm_host.h
@@ -760,7 +760,10 @@ struct kvm_vcpu_arch {
 	u64 arch_capabilities;
 	u64 perf_capabilities;
 
-#define KVM_NESTED_IN_GUEST	BIT(8)
+#define KVM_NESTED_PI_VECTOR_MASK	0xFF
+#define KVM_NESTED_IN_GUEST		BIT(8)
+#define KVM_NESTED_PI_ACTIVE		BIT(9)
+#define KVM_NESTED_PI_PENDING		BIT(10)
 	/* Non zero when the guest is executing a nested guest */
 	atomic_t nested_guest_state;
 
diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index 1e60a3be0f30..6cf3667b3f7d 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -351,7 +351,6 @@ static void free_nested(struct kvm_vcpu *vcpu)
 	vmx->nested.smm.vmxon = false;
 	vmx->nested.vmxon_ptr = INVALID_GPA;
 	free_vpid(vmx->nested.vpid02);
-	vmx->nested.posted_intr_nv = -1;
 	vmx->nested.current_vmptr = INVALID_GPA;
 	if (enable_shadow_vmcs) {
 		vmx_disable_shadow_vmcs(vmx);
@@ -2451,13 +2450,9 @@ static void prepare_vmcs02_early(struct vcpu_vmx *vmx, struct loaded_vmcs *vmcs0
 			 ~PIN_BASED_VMX_PREEMPTION_TIMER);
 
 	/* Posted interrupts setting is only taken from vmcs12.  */
-	vmx->nested.pi_pending = false;
-	if (nested_cpu_has_posted_intr(vmcs12)) {
-		vmx->nested.posted_intr_nv = vmcs12->posted_intr_nv;
-	} else {
-		vmx->nested.posted_intr_nv = -1;
+	if (!nested_cpu_has_posted_intr(vmcs12))
 		exec_control &= ~PIN_BASED_POSTED_INTR;
-	}
+
 	pin_controls_set(vmx, exec_control);
 
 	/*
@@ -3717,6 +3712,9 @@ enum nvmx_vmentry_status nested_vmx_enter_non_root_mode(struct kvm_vcpu *vcpu,
 		kvm_make_request(KVM_REQ_GET_NESTED_STATE_PAGES, vcpu);
 	}
 
+	if (nested_cpu_has_posted_intr(vmcs12))
+		atomic_or(KVM_NESTED_PI_ACTIVE | vmcs12->posted_intr_nv,
+			  &vcpu->arch.nested_guest_state);
 	/*
 	 * Re-evaluate pending events if L1 had a pending IRQ/NMI/INIT/SIPI
 	 * when it executed VMLAUNCH/VMRESUME, as entering non-root mode can
@@ -4034,13 +4032,15 @@ static int vmx_complete_nested_posted_interrupt(struct kvm_vcpu *vcpu)
 	void *vapic_page;
 	u16 status;
 
-	if (!vmx->nested.pi_pending)
+	int nested_state = atomic_read(&vcpu->arch.nested_guest_state);
+
+	if (!(nested_state & KVM_NESTED_PI_PENDING))
 		return 0;
 
 	if (!vmx->nested.pi_desc)
 		goto mmio_needed;
 
-	vmx->nested.pi_pending = false;
+	atomic_andnot(KVM_NESTED_PI_PENDING, &vcpu->arch.nested_guest_state);
 
 	/*
 	 * Don't test the value of PID.ON.
@@ -4192,6 +4192,8 @@ static bool vmx_has_nested_events(struct kvm_vcpu *vcpu, bool for_injection)
 	void *vapic = vmx->nested.virtual_apic_map.hva;
 	int max_irr, vppr;
 
+	int nested_state = atomic_read(&vcpu->arch.nested_guest_state);
+
 	if (nested_vmx_preemption_timer_pending(vcpu) ||
 	    vmx->nested.mtf_pending)
 		return true;
@@ -4218,7 +4220,7 @@ static bool vmx_has_nested_events(struct kvm_vcpu *vcpu, bool for_injection)
 	if ((max_irr & 0xf0) > (vppr & 0xf0))
 		return true;
 
-	if (vmx->nested.pi_pending && vmx->nested.pi_desc) {
+	if ((nested_state & KVM_NESTED_PI_PENDING) && vmx->nested.pi_desc) {
 		max_irr = pi_find_highest_vector(vmx->nested.pi_desc);
 		if (max_irr > 0 && (max_irr & 0xf0) > (vppr & 0xf0))
 			return true;
@@ -4314,6 +4316,7 @@ static int vmx_check_nested_events(struct kvm_vcpu *vcpu)
 {
 	struct kvm_lapic *apic = vcpu->arch.apic;
 	struct vcpu_vmx *vmx = to_vmx(vcpu);
+	struct vmcs12 *vmcs12 = get_vmcs12(vcpu);
 	/*
 	 * Only a pending nested run blocks a pending exception.  If there is a
 	 * previously injected event, the pending exception occurred while said
@@ -4449,7 +4452,7 @@ static int vmx_check_nested_events(struct kvm_vcpu *vcpu)
 	}
 
 	if (kvm_cpu_has_interrupt(vcpu) && !vmx_interrupt_blocked(vcpu)) {
-		int irq;
+		int irq, nested_state;
 
 		if (!nested_exit_on_intr(vcpu)) {
 			if (block_nested_events)
@@ -4490,16 +4493,17 @@ static int vmx_check_nested_events(struct kvm_vcpu *vcpu)
 		 * through the local APIC trigger posted interrupt processing,
 		 * and enabling posted interrupts requires ACK-on-exit.
 		 */
-		if (irq == vmx->nested.posted_intr_nv) {
+		if (nested_cpu_has_posted_intr(vmcs12) && irq == vmcs12->posted_intr_nv) {
 			/*
-			 * Nested posted interrupts are delivered via RVI, i.e.
-			 * aren't injected by KVM, and so can be queued even if
-			 * manual event injection is disallowed.
+			 * The PI page from vmcs12 is needed in order to sync its PIR to
+			 * L2's IRR.  If it is not yet available, delay until KVM processes
+			 * KVM_REQ_GET_NESTED_STATE_PAGES.
 			 */
-			if (block_non_injected_events)
+			if (block_non_injected_events ||
+			    kvm_test_request(KVM_REQ_GET_NESTED_STATE_PAGES, vcpu))
 				return -EBUSY;
 
-			vmx->nested.pi_pending = true;
+			atomic_or(KVM_NESTED_PI_PENDING, &vcpu->arch.nested_guest_state);
 			kvm_apic_clear_irr(vcpu, irq);
 			goto no_vmexit;
 		}
@@ -5589,7 +5593,6 @@ static inline void nested_release_vmcs12(struct kvm_vcpu *vcpu)
 		copy_shadow_to_vmcs12(vmx);
 		vmx_disable_shadow_vmcs(vmx);
 	}
-	vmx->nested.posted_intr_nv = -1;
 
 	/* Flush VMCS12 to guest memory */
 	kvm_vcpu_write_guest_page(vcpu,
diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index b341af4c6057..d22c5e072a9b 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -4380,7 +4380,7 @@ void vmx_recalc_intercepts(struct kvm_vcpu *vcpu)
 static int vmx_deliver_nested_posted_interrupt(struct kvm_vcpu *vcpu,
 						int vector)
 {
-	struct vcpu_vmx *vmx = to_vmx(vcpu);
+	int nested_state = atomic_read(&vcpu->arch.nested_guest_state);
 
 	/*
 	 * DO NOT query the vCPU's vmcs12, as vmcs12 is dynamically allocated
@@ -4390,12 +4390,12 @@ static int vmx_deliver_nested_posted_interrupt(struct kvm_vcpu *vcpu,
 	 * L1 has enabled posted interrupts for L2.
 	 */
 	if (is_guest_mode(vcpu) &&
-	    vector == vmx->nested.posted_intr_nv) {
+	    vector == (nested_state & KVM_NESTED_PI_VECTOR_MASK)) {
 		/*
 		 * If a posted intr is not recognized by hardware,
 		 * we will accomplish it in the next vmentry.
 		 */
-		vmx->nested.pi_pending = true;
+		atomic_or(KVM_NESTED_PI_PENDING, &vcpu->arch.nested_guest_state);
 		kvm_make_request(KVM_REQ_EVENT, vcpu);
 
 		/*
@@ -5030,7 +5030,6 @@ static void __vmx_vcpu_reset(struct kvm_vcpu *vcpu)
 
 	vcpu_setup_sgx_lepubkeyhash(vcpu);
 
-	vmx->nested.posted_intr_nv = -1;
 	vmx->nested.vmxon_ptr = INVALID_GPA;
 	vmx->nested.current_vmptr = INVALID_GPA;
 
diff --git a/arch/x86/kvm/vmx/vmx.h b/arch/x86/kvm/vmx/vmx.h
index 6c9dd5b2365d..3b4b75571b44 100644
--- a/arch/x86/kvm/vmx/vmx.h
+++ b/arch/x86/kvm/vmx/vmx.h
@@ -151,8 +151,6 @@ struct nested_vmx {
 	struct kvm_host_map pi_desc_map;
 
 	struct pi_desc *pi_desc;
-	bool pi_pending;
-	u16 posted_intr_nv;
 
 	struct hrtimer preemption_timer;
 	u64 preemption_timer_deadline;
-- 
2.56.1

