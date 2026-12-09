Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777957;
	b=hlkf/akdHGCvICVscT+afqg5klT1sqNaKY4DrWHTAN3IXK76spS/vEL3GtRF32m6kz+i
	 sVBxCML/10l6HJHFKVB2Bme0FXwO20uGZjxYqBhdbMf02fCS+uCtwbDtUvF/F7+d8K1E7
	 kJ/ApWWCYT3pZwd6dliN5PIuo7RmrHbiPXLfm9FO6fvmBSSrtMungHw+H6kS4zGCMt954
	 SJsc8j2cLHhkwZTeUw3YFzvcyacUvxplTPhmoEwxUS2LQSkBmzb9DDstMLMMJNk/70mLy
	 D1wBfuYopp5zgyor7QUfy5E/s8J+kYSqrmeafGruljpSeIqa0GQ0FcWFD7qLYQPtIuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777957;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A52hoWHv9g7bB2C7Qd799PZf/HD9Iagp5FmUWwhveks=;
	b=T+1Gua6hp1s3fkM9bxSgDJ/OJJLHSxAvSTbzd4johPAyrLYZQYtJ4Y0f9jud8rE2b1Ed
	 gH4PtRWn/BVLKeiZ6ym+sp/eAK68YztHPPcxKLq30cOpzPCw5EsXqO28RkdMLzjrEu9dD
	 gcAsquXKSPEYO9LhvMUJHs40jdMGu/DpONyfrqDh/AIoRa2+vK11XzTI9lYAlIw628y+O
	 MRXv3zgQAqi9JhXmCiRg0SnPij9wpzWWyXBe6+i4bpJxGXsmTKxbMusQY8DZ6r6xmURIw
	 qRPfBr+6QBzNyWtzkdQQ4tGFdJ+02i3ZKY5CoftSvTHheoV4q+bSW8o2Sxev/gIAikQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jYOWrCRO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6384160A6F53;
	Wed,  9 Dec 2026 00:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jYOWrCRO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8621F00AD5;
	Wed,  9 Dec 2026 00:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777957;
	bh=A52hoWHv9g7bB2C7Qd799PZf/HD9Iagp5FmUWwhveks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jYOWrCROd3yOK8IIFVqNJiwCFDckNo/w215RVrpFkv7o/J233c2XHYKRVaHqk/ykL
	 l2aPcYHrYgThhW5b5MsAzt9TuAWLvhQNPB5kfuXg/2HM4tNWQL+OU2XFe2xpfo4kLZ
	 5tmyCkqzD0X9HVmvWTSVF7jSU8xN10oYZ8TVcKCcEZuYC0F4sAv8XR6F4K1DESNQEc
	 KqFxX5vIlrpdXhOocDFZE8+WbllvQ4yvVcXrQ2v4Mcl3F/S9nPTdUC9S/R/GHArvuQ
	 fmuz7QtfiPLXGHt9evEQrZ6xcmvLDY/6mb5RyXUl4R89VG1WQWY5vPHU79b5w9mhF3
	 HoW8ucxI+DQ0w==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Maxim Levitsky <mlevitsk@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH v4 16/27] KVM: nSVM: Flush both L1 and L2 ASIDs on KVM_REQ_TLB_FLUSH
Date: Wed,  9 Dec 2026 00:58:51 +0000
Message-ID: <20261209005902.2515312-17-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209005902.2515312-1-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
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

Flush both L1 and L2 ASIDs in svm_flush_tlb_all() to appropriately
handle KVM_REQ_TLB_FLUSH by flushing all TLB entries in all contexts
(e.g. for kvm_flush_remote_tlbs()). Since both L1 and L2 currently share
an ASID, this is effectively a noop, but it won't be once L2 has a
separate ASID.

Drop the comment in svm_flush_tlb_asid() about not flushing both L1 and
L2's ASIDs for flushes through kvm_flush_remote_tlbs(), as these are
handled by svm_flush_tlb_all(), which no longer calls
svm_flush_tlb_asid().

Purge all Hyper-V TLB FIFOs (for both L1 and L2), since both ASIDs are
flushed, and an ASID flush is a superset of Hyper-V's fine-grained
flushing (see comment in svm_flush_tlb_asid()).

Note that if one TLB flush FIFO is purged (e.g. as a result of
KVM_REQ_TLB_FLUSH_CURRENT), it will consume KVM_REQ_HV_TLB_FLUSH, and a
subsequent KVM_REQ_TLB_FLUSH will not flush the other FIFO. This is
alright as flushing both FIFOs is a (newly introduced) optimization
anyway. The other FIFO will be checked after a nested transition, as
KVM_REQ_HV_TLB_FLUSH is always set on nested transitions.

Reviewed-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/hyperv.h     |  6 ++++++
 arch/x86/kvm/svm/nested.c |  1 -
 arch/x86/kvm/svm/svm.c    | 15 +++++++--------
 3 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/arch/x86/kvm/hyperv.h b/arch/x86/kvm/hyperv.h
index 138f3f7331dfe..9c8088af3ed18 100644
--- a/arch/x86/kvm/hyperv.h
+++ b/arch/x86/kvm/hyperv.h
@@ -337,6 +337,11 @@ static inline void kvm_hv_purge_tlb_flush_fifo(struct kvm_vcpu *vcpu)
 	__kvm_hv_purge_tlb_flush_fifo(vcpu, fifo);
 }
 
+static inline void kvm_hv_purge_all_tlb_flush_fifos(struct kvm_vcpu *vcpu)
+{
+	__kvm_hv_purge_tlb_flush_fifo(vcpu, NULL);
+}
+
 static inline bool guest_hv_cpuid_has_l2_tlb_flush(struct kvm_vcpu *vcpu)
 {
 	struct kvm_vcpu_hv *hv_vcpu = to_hv_vcpu(vcpu);
@@ -408,6 +413,7 @@ static inline int kvm_hv_hypercall(struct kvm_vcpu *vcpu)
 	return HV_STATUS_ACCESS_DENIED;
 }
 static inline void kvm_hv_purge_tlb_flush_fifo(struct kvm_vcpu *vcpu) {}
+static inline void kvm_hv_purge_all_tlb_flush_fifos(struct kvm_vcpu *vcpu) {}
 static inline bool kvm_hv_synic_has_vector(struct kvm_vcpu *vcpu, int vector)
 {
 	return false;
diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index e08e210ddfaba..5df78be887ea6 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -714,7 +714,6 @@ static void nested_svm_transition_tlb_flush(struct kvm_vcpu *vcpu)
 	 * TODO: optimize unconditional TLB flush/MMU sync.  A partial list of
 	 * things to fix before this can be conditional:
 	 *
-	 *  - Flush TLBs for both L1 and L2 remote TLB flush
 	 *  - Honor L1's request to flush an ASID on nested VMRUN
 	 *  - Sync nested NPT MMU on VMRUN that flushes L2's ASID[*]
 	 *  - Don't crush a pending TLB flush in vmcb02 on nested VMRUN
diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 228df8cd62260..167a263d75215 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -4289,13 +4289,6 @@ static void svm_flush_tlb_asid(struct kvm_vcpu *vcpu)
 	 */
 	kvm_hv_purge_tlb_flush_fifo(vcpu);
 
-	/*
-	 * Flush only the current ASID even if the TLB flush was invoked via
-	 * kvm_flush_remote_tlbs().  Although flushing remote TLBs requires all
-	 * ASIDs to be flushed, KVM uses a single ASID for L1 and L2, and
-	 * unconditionally does a TLB flush on both nested VM-Enter and nested
-	 * VM-Exit (via kvm_mmu_reset_context()).
-	 */
 	vmcb_set_flush_asid(svm->vmcb);
 }
 
@@ -4317,6 +4310,8 @@ static void svm_flush_tlb_current(struct kvm_vcpu *vcpu)
 
 static void svm_flush_tlb_all(struct kvm_vcpu *vcpu)
 {
+	struct vcpu_svm *svm = to_svm(vcpu);
+
 	/*
 	 * When running on Hyper-V with EnlightenedNptTlb enabled, remote TLB
 	 * flushes should be routed to hv_flush_remote_tlbs() without requesting
@@ -4327,7 +4322,11 @@ static void svm_flush_tlb_all(struct kvm_vcpu *vcpu)
 	if (WARN_ON_ONCE(svm_hv_is_enlightened_tlb_enabled(vcpu)))
 		hv_flush_remote_tlbs(vcpu->kvm);
 
-	svm_flush_tlb_asid(vcpu);
+	kvm_hv_purge_all_tlb_flush_fifos(vcpu);
+
+	vmcb_set_flush_asid(svm->vmcb01.ptr);
+	if (svm->nested.vmcb02.ptr)
+		vmcb_set_flush_asid(svm->nested.vmcb02.ptr);
 }
 
 static void svm_flush_tlb_guest(struct kvm_vcpu *vcpu)
-- 
2.56.1.987.g2ec0ab4260-goog

