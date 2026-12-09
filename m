Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777961;
	b=A3oMgAWjO1uNLz7MYCB1eK9UcXbkM9XLGLfyDV4TwBw6Jv1MpYTKk2q8sHHiiY8WbnDF
	 1nOhf4HMKy0BaoQVVHR4K59VNNmAVfQzqVz5yJkU2Ztm7VSar/FXP+nKuld1GW7SJtizi
	 o7vxfM3wJDw1NQrQupCa/EXw6JsokH2nuipi7s/s5TaH8FQUJDkEfVv3aj3ayEcRAJY1U
	 hMV4iD0SJo+JrhVUe7AgTGFhojYmF4kVytk81drLWvFkO9NTVZPSB7JFxffpL+guJJlLC
	 FEnQFG8XUbMo1Lg0Skv5fMVNfk8NmCGrwzcdKtQgERE+nbVUPlzZbuABgTIwBi1zMEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UcZKyoHEuVAVQva++r2s/+BT3wRVF8844WkufITTUqg=;
	b=4e7hEwn8EsSW4CkKe4jdaZENbVKuv8XK8QXP6LPpvcLxQctXyMA2HJ76mgjYIww1Xs+k
	 H7RY4Zufs7jNxc/q/V6bIcJZ0Mc1HMSdS0eHO4Q9UQJWCb0JhjQaA594SFDsSPxhDPyic
	 n3g4te7N/0iMBQ1/Ves6Rh/c7wQ/ov7SQYhWYSEx3OTraSu+VXFK9VFMufoHGUdJ4gmlM
	 onLFjnM/5XxiqYeV7zlrMoTfcjRARkZe2VL5bljjlLJAnNoylUhJLzOz2/egGZkafqOxj
	 aS470g5maF8YCRqiQWXW4dfGcofEFXF4DymBuJZ0j5G6UJ5yU2OuH8cljfx0hbgMwMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcLpANwo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFC4606CD87;
	Wed,  9 Dec 2026 00:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcLpANwo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57CD71F00A11;
	Wed,  9 Dec 2026 00:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777961;
	bh=UcZKyoHEuVAVQva++r2s/+BT3wRVF8844WkufITTUqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TcLpANwoL/dSz2ra1jXDWRRsawDbGQCwHfGiVI5/EM/Yf25z77QcptRT48CK+7bFU
	 E6jv6jnLuXaVo5ga7yae3vwTQkvpKqfu+ywe9fWyK4tV8emfHH8Nz5RnElx7Jt9Qgn
	 prnUBywzzPB1rNz04jBhKzG1pPo5uGFxAit0Nwd8AA/bX22LbTkAEMqlPB8frpu4OC
	 XcoVMn2WJuL9+Q/FmK2GM2nopym1+mXp6GxzrinLpuRTH2zhL72iIAxLjlD1G4w9Sa
	 acq38O1jEUoU11RUjRAJM0cCi1kmvOpaQibfsL11evdULORBs4RuWZu37D79HQcQ0O
	 e87LUaVjMuhvQ==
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
Subject: [PATCH v4 25/27] KVM: nSVM: Flush the ASID on nested transitions if shared by L1 and L2
Date: Wed,  9 Dec 2026 00:59:00 +0000
Message-ID: <20261209005902.2515312-26-yosry@kernel.org>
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

If L1 and L2 use the same ASID in hardware, always flush it on nested
transitions to avoid using L1 TLB entries for L2 or vice versa, since
from L1's perspective they are two different TLB domains.

This is currently always the case, but KVM will start using separate
ASIDs for L1 and L2 in most cases soon.

Note that KVM_REQ_TLB_FLUSH_CURRENT is required here, not
KVM_REQ_TLB_FLUSH_GUEST (used for L1 TLB flush requests). This is
because KVM could be switching between different NPT roots on the same
ASID. While this generally requires an ASID flush in the VMCB, which is
done by both KVM_REQ_TLB_FLUSH_CURRENT and KVM_REQ_TLB_FLUSH_GUEST, it
also requires a hypercall to specifically flush NPT mappings when
running on Hyper-V, which is only done with KVM_REQ_TLB_FLUSH_CURRENT
(as KVM_REQ_TLB_FLUSH_GUEST is only meant to flush translations created
by the guest).

Note that this is currently a noop as KVM requests
KVM_REQ_TLB_FLUSH_CURRENT unconditionally on nested transitions, but
this will soon be removed in favor of conditional flushes.

Reviewed-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/nested.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 6225e8f4884d7..cbee3415dae69 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -740,6 +740,13 @@ static void nested_svm_entry_tlb_flush(struct kvm_vcpu *vcpu)
 		kvm_make_request(KVM_REQ_TLB_FLUSH_GUEST, vcpu);
 	}
 
+	/*
+	 * If L1 and L2 share the same ASID in hardware (when using the fallback
+	 * ASID for both, or for SEV guests), flush it on nested transitions.
+	 */
+	if (svm->asid == svm->nested.asid02)
+		kvm_make_request(KVM_REQ_TLB_FLUSH_CURRENT, vcpu);
+
 	/* TODO: optimize unconditional TLB flush/MMU sync */
 	kvm_make_request(KVM_REQ_MMU_SYNC, vcpu);
 	kvm_make_request(KVM_REQ_TLB_FLUSH_CURRENT, vcpu);
@@ -755,6 +762,9 @@ static void nested_svm_exit_tlb_flush(struct kvm_vcpu *vcpu)
 	if (svm->nested.ctl.tlb_ctl == TLB_CONTROL_FLUSH_ALL_ASID)
 		kvm_make_request(KVM_REQ_TLB_FLUSH_GUEST, vcpu);
 
+	if (svm->asid == svm->nested.asid02)
+		kvm_make_request(KVM_REQ_TLB_FLUSH_CURRENT, vcpu);
+
 	kvm_make_request(KVM_REQ_MMU_SYNC, vcpu);
 	kvm_make_request(KVM_REQ_TLB_FLUSH_CURRENT, vcpu);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

