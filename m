Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475746;
	b=tI5w4rxqKACkLWw3SKZOUflpGaXpIIL7vZDYXTyTWgUdDU3PnXl3qhQ8N49phUYvTBZJ
	 l9MprufA2G7T6AOGSrYkpmJsX9Xwyvyob9q5ubPJXg5Rll2vFFZnyJZplB8wN8J3TvRBJ
	 uyz8uGA07HcT2YZev14MmVpOHVgNzp2lXopFV+K/LAsJlZ3MxHXh20SLn0ma2UJWsgWh3
	 BhSp68hZSMy/C41r8EwAnFJEkCHXpRH7d8QWLyNt/V/XDWLmgiOhu4y0rIqShNeWAYaqR
	 eTR9pd/joU0v6W9J754vLd/lyw46AGmzKcM5Z35NrIZex1p7h3nLYi2Sap3bEW/e98Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475746;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=/TTN6//o28TNFX+nYQfPlbhbn2rZxpgWsA4PaUd0oPw=;
	b=xi4/Dk+zZx+KogDv0scAHav9ne/bmqztcKDBpCY1kPhGQMwHqdY5TLgTkBb92HW+aBNj
	 hIb18XTNqyAj/wOWRu6MZBn0jYb7OAKKhDxmPuihwoX9f2QwckTf9qEWY3EUz6jHBpJ9X
	 A80vwQzCEE7iLnD7YUogPsBhFn254sYJccDsTll/PteD/sSjAMPSEeTo9DESzw6njoH72
	 yU2vqcPq3uie9cDGIJc+tsZM3jwHk+u9TjkeN3pfXjFj9KXmz55bqZFHldVDx2eKgnTOf
	 iGLBRSNDDPJq5aXJ55cEp0wkLfZtbV3hX3jwBTXEFA8AcfXyRuFhYeJI4RkfOe0mamA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Dj/MJeNx";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1EC6606A320
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 02:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1EC6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dj/MJeNx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797475744;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/TTN6//o28TNFX+nYQfPlbhbn2rZxpgWsA4PaUd0oPw=;
	b=Dj/MJeNxilpk56qM2v0FWZ3mPGHhJ8EFZT2MEu+aednJVe+tFDbGmHEmru/mFmx61moarI
	wMYejhi+8yh5U8nH3kRKSB4Kscq+ctVRwJRNv/ZKFBFCTO2cqj9u4mt3g+9k3/mDYF2U2u
	Ge2IZeGApcuZOU0YUEa5AkvDCii0IUk=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-376-kAlIUCLcMF2KjtlKUsFk1A-1; Thu,
 17 Dec 2026 02:48:59 +0000
X-MC-Unique: kAlIUCLcMF2KjtlKUsFk1A-1
X-Mimecast-MFC-AGG-ID: kAlIUCLcMF2KjtlKUsFk1A_1797475738
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 73F6219560AD;
	Thu, 17 Dec 2026 02:48:58 +0000 (UTC)
Received: from mlevitsk-thinkpadt14gen3.ibmmarkh.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 6D837180047A;
	Thu, 17 Dec 2026 02:48:57 +0000 (UTC)
From: Maxim Levitsky <mlevitsk@redhat.com>
To: kvm@vger.kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	x86@kernel.org,
	Sean Christopherson <seanjc@google.com>,
	Maxim Levitsky <mlevitsk@redhat.com>
Subject: [PATCH v6 2/5] KVM: x86: split vcpu->arch.hflags into nested_guest_state and smm_mode
Date: Wed, 16 Dec 2026 21:48:51 -0500
Message-ID: <20261217024854.400060-3-mlevitsk@redhat.com>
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

Split vcpu->arch.hflags into nested_guest_mode and smm_mode to prepare
for converting nested_guest_mode into an atomic variable that will contain
nested guest state that is exposed locklessly for other vCPUs.

No functional change expected.

Suggested-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Maxim Levitsky <mlevitsk@redhat.com>
---
 arch/x86/include/asm/kvm_host.h | 18 +++++++++++-------
 arch/x86/kvm/regs.h             |  6 +++---
 arch/x86/kvm/smm.c              |  8 ++++----
 arch/x86/kvm/smm.h              |  2 +-
 arch/x86/kvm/x86.c              | 13 ++++++++-----
 5 files changed, 27 insertions(+), 20 deletions(-)

diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_host.h
index 1459d278a2e4..45a37aec2ff4 100644
--- a/arch/x86/include/asm/kvm_host.h
+++ b/arch/x86/include/asm/kvm_host.h
@@ -741,7 +741,6 @@ struct kvm_vcpu_arch {
 	unsigned long cr8;
 	u32 host_pkru;
 	u32 pkru;
-	u32 hflags;
 	u64 efer;
 	u64 host_debugctl;
 	u64 apic_base;
@@ -761,6 +760,16 @@ struct kvm_vcpu_arch {
 	u64 arch_capabilities;
 	u64 perf_capabilities;
 
+#define KVM_NESTED_IN_GUEST	BIT(8)
+	/* Non zero when the guest is executing a nested guest */
+	u16 nested_guest_state;
+
+#ifdef CONFIG_KVM_SMM
+#define SMM_MASK		BIT(0)
+#define SMM_INSIDE_NMI_MASK	BIT(1)
+	/* Non zero when the guest is in SMM */
+	u16 smm_mode;
+#endif
 	/*
 	 * Paging state of the vcpu
 	 *
@@ -1898,16 +1907,11 @@ static inline unsigned long read_msr(unsigned long msr)
 }
 #endif
 
-#define HF_GUEST_MASK		(1 << 0) /* VCPU is in guest-mode */
-
 #ifdef CONFIG_KVM_SMM
-#define HF_SMM_MASK		(1 << 1)
-#define HF_SMM_INSIDE_NMI_MASK	(1 << 2)
-
 # define KVM_MAX_NR_ADDRESS_SPACES	2
 /* SMM is currently unsupported for guests with private memory. */
 # define kvm_arch_nr_memslot_as_ids(kvm) (kvm_arch_has_private_mem(kvm) ? 1 : 2)
-# define kvm_arch_vcpu_memslots_id(vcpu) ((vcpu)->arch.hflags & HF_SMM_MASK ? 1 : 0)
+# define kvm_arch_vcpu_memslots_id(vcpu) ((vcpu)->arch.smm_mode & SMM_MASK ?  1 : 0)
 # define kvm_memslots_for_spte_role(kvm, role) __kvm_memslots(kvm, (role).smm)
 #else
 # define kvm_memslots_for_spte_role(kvm, role) __kvm_memslots(kvm, 0)
diff --git a/arch/x86/kvm/regs.h b/arch/x86/kvm/regs.h
index 97c17b120a57..4ee06e21f96c 100644
--- a/arch/x86/kvm/regs.h
+++ b/arch/x86/kvm/regs.h
@@ -456,13 +456,13 @@ static inline unsigned long kvm_get_effective_dr7(struct kvm_vcpu *vcpu)
 
 static inline void enter_guest_mode(struct kvm_vcpu *vcpu)
 {
-	vcpu->arch.hflags |= HF_GUEST_MASK;
+	vcpu->arch.nested_guest_state = KVM_NESTED_IN_GUEST;
 	vcpu->stat.guest_mode = 1;
 }
 
 static inline void leave_guest_mode(struct kvm_vcpu *vcpu)
 {
-	vcpu->arch.hflags &= ~HF_GUEST_MASK;
+	vcpu->arch.nested_guest_state = 0;
 
 	if (vcpu->arch.load_eoi_exitmap_pending) {
 		vcpu->arch.load_eoi_exitmap_pending = false;
@@ -474,7 +474,7 @@ static inline void leave_guest_mode(struct kvm_vcpu *vcpu)
 
 static inline bool is_guest_mode(struct kvm_vcpu *vcpu)
 {
-	return vcpu->arch.hflags & HF_GUEST_MASK;
+	return vcpu->arch.nested_guest_state & KVM_NESTED_IN_GUEST;
 }
 
 static inline unsigned long kvm_get_segment_base(struct kvm_vcpu *vcpu, int seg)
diff --git a/arch/x86/kvm/smm.c b/arch/x86/kvm/smm.c
index 656a38dad7e7..60af64a6209f 100644
--- a/arch/x86/kvm/smm.c
+++ b/arch/x86/kvm/smm.c
@@ -114,9 +114,9 @@ void kvm_smm_changed(struct kvm_vcpu *vcpu, bool entering_smm)
 	trace_kvm_smm_transition(vcpu->vcpu_id, vcpu->arch.smbase, entering_smm);
 
 	if (entering_smm) {
-		vcpu->arch.hflags |= HF_SMM_MASK;
+		vcpu->arch.smm_mode |= SMM_MASK;
 	} else {
-		vcpu->arch.hflags &= ~(HF_SMM_MASK | HF_SMM_INSIDE_NMI_MASK);
+		vcpu->arch.smm_mode &= ~(SMM_MASK | SMM_INSIDE_NMI_MASK);
 
 		/* Process a latched INIT or SMI, if any.  */
 		kvm_make_request(KVM_REQ_EVENT, vcpu);
@@ -311,7 +311,7 @@ void enter_smm(struct kvm_vcpu *vcpu)
 		goto error;
 
 	if (kvm_x86_call(get_nmi_mask)(vcpu))
-		vcpu->arch.hflags |= HF_SMM_INSIDE_NMI_MASK;
+		vcpu->arch.smm_mode |= SMM_INSIDE_NMI_MASK;
 	else
 		kvm_x86_call(set_nmi_mask)(vcpu, true);
 
@@ -584,7 +584,7 @@ int emulator_leave_smm(struct x86_emulate_ctxt *ctxt)
 	if (ret < 0)
 		return X86EMUL_UNHANDLEABLE;
 
-	if ((vcpu->arch.hflags & HF_SMM_INSIDE_NMI_MASK) == 0)
+	if ((vcpu->arch.smm_mode & SMM_INSIDE_NMI_MASK) == 0)
 		kvm_x86_call(set_nmi_mask)(vcpu, false);
 
 	kvm_smm_changed(vcpu, false);
diff --git a/arch/x86/kvm/smm.h b/arch/x86/kvm/smm.h
index db3c88f16138..323c03827d28 100644
--- a/arch/x86/kvm/smm.h
+++ b/arch/x86/kvm/smm.h
@@ -151,7 +151,7 @@ static inline int kvm_inject_smi(struct kvm_vcpu *vcpu)
 
 static inline bool is_smm(struct kvm_vcpu *vcpu)
 {
-	return vcpu->arch.hflags & HF_SMM_MASK;
+	return vcpu->arch.smm_mode & SMM_MASK;
 }
 
 void kvm_smm_changed(struct kvm_vcpu *vcpu, bool in_smm);
diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 26e7beaff8a0..36272e6a41a8 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -3024,7 +3024,7 @@ static void kvm_vcpu_ioctl_x86_get_vcpu_events(struct kvm_vcpu *vcpu,
 	events->smi.smm = is_smm(vcpu);
 	events->smi.pending = vcpu->arch.smi_pending;
 	events->smi.smm_inside_nmi =
-		!!(vcpu->arch.hflags & HF_SMM_INSIDE_NMI_MASK);
+		!!(vcpu->arch.smm_mode & SMM_INSIDE_NMI_MASK);
 #endif
 	events->smi.latched_init = kvm_lapic_latched_init(vcpu);
 
@@ -3110,7 +3110,7 @@ static int kvm_vcpu_ioctl_x86_set_vcpu_events(struct kvm_vcpu *vcpu,
 
 	if (events->flags & KVM_VCPUEVENT_VALID_SMM) {
 #ifdef CONFIG_KVM_SMM
-		if (!!(vcpu->arch.hflags & HF_SMM_MASK) != events->smi.smm) {
+		if (!!(vcpu->arch.smm_mode & SMM_MASK) != events->smi.smm) {
 			kvm_leave_nested(vcpu);
 			kvm_smm_changed(vcpu, events->smi.smm);
 		}
@@ -3119,9 +3119,9 @@ static int kvm_vcpu_ioctl_x86_set_vcpu_events(struct kvm_vcpu *vcpu,
 
 		if (events->smi.smm) {
 			if (events->smi.smm_inside_nmi)
-				vcpu->arch.hflags |= HF_SMM_INSIDE_NMI_MASK;
+				vcpu->arch.smm_mode |= SMM_INSIDE_NMI_MASK;
 			else
-				vcpu->arch.hflags &= ~HF_SMM_INSIDE_NMI_MASK;
+				vcpu->arch.smm_mode &= ~SMM_INSIDE_NMI_MASK;
 		}
 
 #else
@@ -9649,7 +9649,10 @@ void kvm_vcpu_reset(struct kvm_vcpu *vcpu, bool init_event)
 	kvm_lapic_reset(vcpu, init_event);
 
 	WARN_ON_ONCE(is_guest_mode(vcpu) || is_smm(vcpu));
-	vcpu->arch.hflags = 0;
+#ifdef CONFIG_KVM_SMM
+	vcpu->arch.smm_mode = 0;
+#endif
+	vcpu->arch.nested_guest_state = 0;
 
 	vcpu->arch.smi_pending = 0;
 	vcpu->arch.smi_count = 0;
-- 
2.56.1

