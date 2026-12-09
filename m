Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777958;
	b=Rw88oHvbXdGQgjjA78+1KAW8ji0EBXPocdo00Na++ZVeFNZiDeJwT0xmh/4EV39ACPNH
	 qC9Yga/E1yp+NV4V4nO4ILUR7Pb+iFDtLf5Snd7pnwqG/kzmTaB28b0GlUPBdi0Wxgu0J
	 MWJUgebKjm6ryCZhc4L7NXHku2opXb73r5jju5qyVlJ9yuryvrCLQ+WhBb8LZMhl8EEDw
	 yjzXo6IWjKUdbPc1xjl1XfbT3EtYgS87WzL9iB/aaTl49cmYK1dQ4zww/aTBRlxvmxXxA
	 bKpGeB6cMuItOSstM6z4I7qTB77ITH0xhuCmA+oGcnDFDg6bkyBx18m4Xm+C8VBxd3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777958;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8uUUV0c1UTX7ao0gOzwH3WUHNIGUuvWRrkApRE8GI7Q=;
	b=cjvDhuodhrQvJ8sXLmZHDVlEOz8ubSoyg2y1aflSb9Zm3a39YoGhfeuv6bXSOwdL94m1
	 hHVvXdZW2Bxqxs87uB/KSqHV8nacfijcnskRsJxQoHKRcT8EVkprLBtk19ogLfUpvYUey
	 UyAjFHhDFpjdPPYBWfBnYCbuH0vGvSbfz7x4nyJFoJqSGawFWGbJV9330k6tGfhLpxwNn
	 LoYFYmymvBMavNEWwMee+kL6ANIzSQ+PY5AZiv3MWMVyepy7mVXVa3MNfdDu6AIYqkVbo
	 E9gpZaJyA2gabcWp1yDJVEmrDRQao3vBNgl0bodz3HGMR9QcfXL57BiW9GBdaXA82LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4I4e0pP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6CB606C350;
	Wed,  9 Dec 2026 00:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4I4e0pP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBA8D1F00ACD;
	Wed,  9 Dec 2026 00:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777958;
	bh=8uUUV0c1UTX7ao0gOzwH3WUHNIGUuvWRrkApRE8GI7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V4I4e0pPrEVmdTrEtXERgkSkxiKkyuFgy4zzGkVkJRB+RD8Djb9WZDIbD+BXM0Zr/
	 tc/jAdu3fcQW3rgeiAhjoQ+NonsQ4DvrxPgYNf57zEGsDlesdMHbmxDHxi0LlpcSVq
	 AGpepIPg5nYvRihGr4eASK9nCxZi8xXUJukmdax0sRLHXXErrtmVj4pgpQU2iYO1jQ
	 kXJFDMdjTPLFLlfThOy+hl5BVan6xbIGzj0fS333WQU+3GLbHHSLQargRhMU2m7/bn
	 cjwIIwOtsyGq5nEyTI/T6BcyE1gVAgXjgjq+30086mn91ISOdRHh1zkZ0zoqaN+a9M
	 5Hpu/Nqyw2nmA==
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
Subject: [PATCH v4 18/27] KVM: nSVM: Split nested_svm_transition_tlb_flush() into entry/exit fns
Date: Wed,  9 Dec 2026 00:58:53 +0000
Message-ID: <20261209005902.2515312-19-yosry@kernel.org>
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

The handling for the entry and exit TLB flushes will diverge
significantly in the following changes. Instead of adding an 'is_vmenter'
argument like nested_vmx_transition_tlb_flush(), just split the function
into two variants for 'entry' and 'exit'.

No functional change intended.

Reviewed-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/nested.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 1802222b7b5fe..0100a9aa83b68 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -705,7 +705,7 @@ static void nested_save_pending_event_to_vmcb12(struct vcpu_svm *svm,
 	vmcb12->control.exit_int_info = exit_int_info;
 }
 
-static void nested_svm_transition_tlb_flush(struct kvm_vcpu *vcpu)
+static void nested_svm_entry_tlb_flush(struct kvm_vcpu *vcpu)
 {
 	/* Handle pending Hyper-V TLB flush requests */
 	kvm_hv_nested_transtion_tlb_flush(vcpu, npt_enabled);
@@ -725,6 +725,14 @@ static void nested_svm_transition_tlb_flush(struct kvm_vcpu *vcpu)
 	kvm_make_request(KVM_REQ_TLB_FLUSH_CURRENT, vcpu);
 }
 
+static void nested_svm_exit_tlb_flush(struct kvm_vcpu *vcpu)
+{
+	kvm_hv_nested_transtion_tlb_flush(vcpu, npt_enabled);
+
+	kvm_make_request(KVM_REQ_MMU_SYNC, vcpu);
+	kvm_make_request(KVM_REQ_TLB_FLUSH_CURRENT, vcpu);
+}
+
 static int nested_svm_load_cr3(struct kvm_vcpu *vcpu, unsigned long cr3,
 			       bool nested_npt, bool reload_pdptrs)
 {
@@ -856,7 +864,7 @@ static void nested_vmcb02_prepare_control(struct vcpu_svm *svm)
 	struct vmcb *vmcb01 = svm->vmcb01.ptr;
 	struct kvm_vcpu *vcpu = &svm->vcpu;
 
-	nested_svm_transition_tlb_flush(vcpu);
+	nested_svm_entry_tlb_flush(vcpu);
 
 	/* Enter Guest-Mode */
 	enter_guest_mode(vcpu);
@@ -1432,7 +1440,7 @@ void nested_svm_vmexit(struct vcpu_svm *svm)
 	svm->vcpu.arch.dr7 = DR7_FIXED_1;
 	kvm_update_dr7(&svm->vcpu);
 
-	nested_svm_transition_tlb_flush(vcpu);
+	nested_svm_exit_tlb_flush(vcpu);
 
 	if (nested_svm_load_cr3(vcpu, vmcb01->save.cr3, false, true))
 		kvm_make_request(KVM_REQ_TRIPLE_FAULT, vcpu);
@@ -1541,7 +1549,7 @@ void svm_leave_nested(struct kvm_vcpu *vcpu)
 		leave_guest_mode(vcpu);
 		svm_pmu_handle_nested_transition(svm);
 
-		nested_svm_transition_tlb_flush(vcpu);
+		nested_svm_exit_tlb_flush(vcpu);
 
 		vmcb_mark_all_dirty(svm->vmcb);
 
-- 
2.56.1.987.g2ec0ab4260-goog

