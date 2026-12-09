Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777958;
	b=h+e7HpJuo4w8qxJo4xZafl1niAUl0Cqln2jRVIE7V+XJaOTF/9HEQv6BgkGiuUdC6Blt
	 i+VPjTglP0+5zx7IUICJQBEr8X5UNHYHDKdXQK9nG06J1oiqdU++tdCYqnyNo3t1K6fq6
	 9T2TIWi0TE+wd4q3v1+QvANrD4Ud0RVEd/eexthW/3Wto8R0vicGK9/qZuQcjUjc9+TkV
	 1V7YuZkyHKavjj2qsiVp7K8s+r5qVntun1C4W3gs/WlA982x8vJ9xBOHzjYSTE77Z3yKL
	 LUddGlqWazgRs6fENveuLpTPyV4aD6HGR1RiYYjenvJ0rFC0E+s+bwUmzLge7TsTQhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777958;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bSECEarMGyLkCBsq5kluoWSQ3y4FMrpdsLoQvCmvPCo=;
	b=tuDJs6Fz97MwmO6IW2yQAaQRwWz5t8ZD1u8Ryd5DXEYLZI+LcKZ54qpdXPf7dj+sQsKU
	 TY7/YsIUbP1qJFT6KsiBn1ZbE4+Jclkc732vSfVqjAAIBdLzWaI5/1kmInBdfldB6i98T
	 sMSPYi/FFpQSVNf6X1OzUkVuBbfsezxhA2XlW6+8BTGhsihV/qbu+LHRPosodvUyDJPyz
	 +aTsgANDpbM4Y1R0IZkm06Uv6amQ8ObmWBhdyivzvR7mK+PebrO1YZUHbjtQrwLvLOyA2
	 XofF2xIp9qbAhcIjJflYfjQp9q4i0j5CPEsRSM729PPprHOJU0uJBcLgjfnecRrlJ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JGx9/HO1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75EA606C360;
	Wed,  9 Dec 2026 00:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGx9/HO1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 513C11F00ACE;
	Wed,  9 Dec 2026 00:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777958;
	bh=bSECEarMGyLkCBsq5kluoWSQ3y4FMrpdsLoQvCmvPCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JGx9/HO1MTLiEcrAmE/GjvBBRIkldzltGQ6E+zsZLQES41WL1mFeCOMPLyuJPQQBr
	 iFmivPvvN+2f3Ggf1MMYvidaaAp8ChKUaPVDVG19r8Q6CQYZhi6ohonqrPBLNALqMT
	 Aq5rRALmLPf4TP6+lMK9wSr6NvjqabyL1I7XDRiSCE5geTeJwfpBVjCzTRVZFeM3+Y
	 FfibgIWBGrTMFepqkxACeXJm2caOBMB/b1vTnQcQ03r0OzBqjULSAQ2gjt+ybPdeq9
	 nixSqIP9RyONNT6B0aqdjwBF/voola343W/bsSK3/NAfau9EM+fFLAwoSOueIZRc3d
	 lezMzWtsS8+lA==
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
Subject: [PATCH v4 19/27] KVM: nSVM: Service local TLB flushes before nested transitions
Date: Wed,  9 Dec 2026 00:58:54 +0000
Message-ID: <20261209005902.2515312-20-yosry@kernel.org>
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

Service pending TLB flushes for a specific context (L1 vs. L2) before
entering/leaving guest mode, as KVM does not track TLB flush requests
for L1 vs. L2. This is not currently required as KVM always flushes the
TLB on nested transitions, but it is a requirement to drop the
unconditional flushes.

TLB flushes are performed through the VMCB's TLB_CONTROL field, so
service the flushes before every VMCB switch (except the precautionary
switch in svm_free_nested()). Servicing flushes may end up purging the
relevant HV TLB flush FIFO, which is based on guest_mode, so make sure
local TLB flushes are handled before calling {enter/leave}_guest_mode().

This is conceptually similar to how nVMX calls
kvm_service_local_tlb_flush_requests(), except that the VMX calls only
have ordering requirements on {enter/leave}_guest_mode(), and not
switching the VMCS, because VPID used for TLB flushes depends on
guest_mode, and flushes are not VMCS-based.

Note that nested_svm_{entry/exit}_tlb_flush() must be called after
kvm_service_local_tlb_flush_requests(), otherwise the TLB flushes will
be immediately applied on the outgoing VMCB rather than the incoming
one.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/nested.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 0100a9aa83b68..735b5851c8aff 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -1042,6 +1042,20 @@ static void nested_svm_copy_common_state(struct vmcb *from_vmcb, struct vmcb *to
 	to_vmcb->save.spec_ctrl = from_vmcb->save.spec_ctrl;
 }
 
+static void nested_svm_service_local_tlb_flushes(struct kvm_vcpu *vcpu)
+{
+	struct vcpu_svm *svm = to_svm(vcpu);
+
+	/*
+	 * TLB flushes are applied to the VMCB, so apply any pending TLB flushes
+	 * on the outgoing VMCB before switching to a new one. A TLB flush could
+	 * purge the relevant HV TLB flush FIFO depending on guest_mode, so make
+	 * sure the VMCB and guest_mode context is consistent.
+	 */
+	WARN_ON_ONCE(is_guest_mode(vcpu) != (svm->vmcb == svm->nested.vmcb02.ptr));
+	kvm_service_local_tlb_flush_requests(vcpu);
+}
+
 int enter_svm_guest_mode(struct kvm_vcpu *vcpu, u64 vmcb12_gpa, bool from_vmrun)
 {
 	struct vcpu_svm *svm = to_svm(vcpu);
@@ -1073,6 +1087,8 @@ int enter_svm_guest_mode(struct kvm_vcpu *vcpu, u64 vmcb12_gpa, bool from_vmrun)
 
 	nested_svm_copy_common_state(svm->vmcb01.ptr, svm->nested.vmcb02.ptr);
 
+	nested_svm_service_local_tlb_flushes(vcpu);
+
 	svm_switch_vmcb(svm, &svm->nested.vmcb02);
 	nested_vmcb02_prepare_control(svm);
 	nested_vmcb02_prepare_save(svm);
@@ -1335,6 +1351,8 @@ void nested_svm_vmexit(struct vcpu_svm *svm)
 	if (nested_svm_vmexit_update_vmcb12(vcpu))
 		kvm_make_request(KVM_REQ_TRIPLE_FAULT, vcpu);
 
+	nested_svm_service_local_tlb_flushes(vcpu);
+
 	svm_switch_vmcb(svm, &svm->vmcb01);
 	leave_guest_mode(vcpu);
 	svm_pmu_handle_nested_transition(svm);
@@ -1545,6 +1563,8 @@ void svm_leave_nested(struct kvm_vcpu *vcpu)
 		vcpu->arch.nested_run_pending = 0;
 		svm->nested.vmcb12_gpa = INVALID_GPA;
 
+		nested_svm_service_local_tlb_flushes(vcpu);
+
 		svm_switch_vmcb(svm, &svm->vmcb01);
 		leave_guest_mode(vcpu);
 		svm_pmu_handle_nested_transition(svm);
@@ -2089,6 +2109,8 @@ static int svm_set_nested_state(struct kvm_vcpu *vcpu,
 	vmcb_mark_all_dirty(svm->vmcb01.ptr);
 	nested_copy_vmcb_control_to_cache(svm, ctl);
 
+	nested_svm_service_local_tlb_flushes(vcpu);
+
 	svm_switch_vmcb(svm, &svm->nested.vmcb02);
 
 	if (use_separate_l2_pat)
-- 
2.56.1.987.g2ec0ab4260-goog

