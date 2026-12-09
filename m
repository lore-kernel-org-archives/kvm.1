Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777960;
	b=f1aK+ewIgz13C5H6eFmhCtFXLUHKK4A/N9BshedBJleyyrkzAUdCKbzAt4pwtvQRQ/pd
	 ZDSNMIz5/qYidXR7br87pkQzvEu8LWA30GFODcjkR55poz6j5iRd6goSbl06ZKZqxgdcj
	 f5Ri4sEnoKfrQvVqjAMjdLXQcuK7TOpG9CLm/Q//9jJWEIDEvbvvdRPgKc9OmAL+yGd1B
	 M8727VgBRgx96mLCPrXvpVhH7lGLMexRXhtg7i/eIjMoZUlL0oZzKeEg7nTti6GD4cNOH
	 4nrTiZAZsIAA7ZhaEDG4Qec2neFg/eIVfbqOK08uF7+vm8Gfz6SA/VtCl7haoY2CJbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777960;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ORuzUiUEWGFlPYY1s4BcBpZKSV2a+bkX7QU/BldT+6E=;
	b=LsfHy99OMVTZvtl0ZPV6NSF20Ms9bgMQKsPczV7wWzew7ccPrV0luEzkLDz1K5NOnMEj
	 21xSC2tHdH1o7hWRtsSbPoxF2N7a3mQTRNLUad8JbtbMrPG03xjipiYy/8GrPmmPeT2cu
	 ekWrNceZ4HYrC2BXLe/X/G8A8BeD88igymPOFEFxD/473VnzsZWTrCf5wToXUCl3FJKJU
	 K1HiJi+n7PENsVTb0WUl3QRxN0jPWJR14p7O2ANIFqjUCH8EOq0VRnIqkLg4sbhGB1yQk
	 tvvd2jfEuFTKr4OiGzmEOhlp2vcSAzE/gPrAg6zEVMcCuy0EP4OVYQ4PaKHAFSnPw0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIbryXwg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD828606BA1D;
	Wed,  9 Dec 2026 00:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIbryXwg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A49E1F00AD5;
	Wed,  9 Dec 2026 00:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777960;
	bh=ORuzUiUEWGFlPYY1s4BcBpZKSV2a+bkX7QU/BldT+6E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZIbryXwgMFYfNu1/P4RN3e2rfGBfRGxVsM90kKkvE4tx2HzRG4Mbvw1qe/Y2NeQhx
	 pFtEN6N4jSzNd17z8MHwKSV5lhP7rSK116if4ZxoerzmBi6EqSN0XFLU8QTfN+K0qA
	 eN2DzmRGl2Zq2SIsuvlWsiRMfZPp6tcnk4i/bfKbtKBTh664S3qJmrutNtRvefeO2R
	 VhlgE/jtGvJEvsS2pXSOaoPWQ08nBIkhfne97mbdhB4lSPI/eF28+9ms7a0wUARf1C
	 UM1bcHKx3OBzropIonAyEEqYOprOf+AjQ1YlA5/HN9dAlv0rbjI55b9K8NW5OUtXIW
	 bgvNhtdnJTHlQ==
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
Subject: [PATCH v4 23/27] KVM: nSVM: Do not reset TLB_CONTROL in vmcb02 on nested VM-Enter
Date: Wed,  9 Dec 2026 00:58:58 +0000
Message-ID: <20261209005902.2515312-24-yosry@kernel.org>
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

Stop clearing TLB_CONTROL when preparing the control area of vmcb02, as
this potentially undoes pending TLB flushes for L2 (e.g. through
KVM_REQ_TLB_FLUSH while L1 is running), and remove the associated TODO
comment.

This is currently harmless, because nested_svm_entry_tlb_flush() always
requests KVM_REQ_TLB_FLUSH_CURRENT on nested VM-Enter, which sets
TLB_CONTROL again before L2 is actually run. However, always flushing
will soon go away with proper TLB handling for L2, at which point always
clearing TLB_CONTROL would be a bug.

Clearing TLB_CONTROL on nested VM-Enter was probably done because
TLB_CONTROL is not cleared by the CPU on VM-Exit. However, KVM always
clears TLB_CONTROL in the active VMCB after a successful VMRUN. Hence,
at nested VM-Enter, TLB_CONTROL in vmcb02 can only be non-zero if a TLB
flush is queued for L2 while L1 is running (e.g. KVM_REQ_TLB_FLUSH), and
that should never be ignored.

Reviewed-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/nested.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 6b0dffa25e14d..6225e8f4884d7 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -740,12 +740,7 @@ static void nested_svm_entry_tlb_flush(struct kvm_vcpu *vcpu)
 		kvm_make_request(KVM_REQ_TLB_FLUSH_GUEST, vcpu);
 	}
 
-	/*
-	 * TODO: optimize unconditional TLB flush/MMU sync.  A partial list of
-	 * things to fix before this can be conditional:
-	 *
-	 *  - Don't crush a pending TLB flush in vmcb02 on nested VMRUN
-	 */
+	/* TODO: optimize unconditional TLB flush/MMU sync */
 	kvm_make_request(KVM_REQ_MMU_SYNC, vcpu);
 	kvm_make_request(KVM_REQ_TLB_FLUSH_CURRENT, vcpu);
 }
@@ -973,9 +968,6 @@ static void nested_vmcb02_prepare_control(struct vcpu_svm *svm)
 
 	vmcb02->control.asid = svm->nested.asid02;
 
-	/* Overwritten later if necessary.  */
-	vmcb_set_no_flush(vmcb02);
-
 	/* Use vmcb01 MMU and format if guest does not use nNPT */
 	if (nested_npt_enabled(svm)) {
 		vmcb02->control.misc_ctl &= ~SVM_MISC_ENABLE_GMET;
-- 
2.56.1.987.g2ec0ab4260-goog

