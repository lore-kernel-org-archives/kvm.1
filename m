Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763804;
	b=0qSQS/2vUtdwhPsn3itiM/6tJrGXLEWuzqZW+4V6ADbzHC0s0aOapia0ITTiCXBrS3VM
	 itZ+HRsz6VgExft6X+7dwhm3Af9v88683ncmAtnMQcumJ2H60k77ul+XPt3MUMGu8/uWE
	 eWBbGoRAIguE5zgJ1f98Ad53XuDKnPYPkPafFACXTzJmyr4GWoFFJVEMfWWnXcfByRahq
	 pcnCQChBJdFolyhCArw/NaG59jUBMBn2AAUd573hfoZGO410TDPbW4sYRxDcELEY1NbBW
	 hHJi3JlbnpXRT4bOOuJPfjzWySjxLmHHwzooskLpoYHe08BKD1Tr6ryEZU7NsoCQxwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l+AL9GF72RwRFpd/0lbydX6ly067yaWiaWw7VOQKj6I=;
	b=Vwf47AaAOa+Yvcq86/hofs2fTG0FhvUjP6B1nQugsljm4z3X+IZNXKO0L4w5p8EMJryw
	 imhxPYTf2FrbCFlOsc+3bn91F0Qm4wTcNx9eWCZIw80Gx2jXU+rnDc5CWbePFfRsbhvFb
	 vJHOwt9Z/ops3eQrVswDPxYV9fyy4tznEyKE07w7qwrFHckoo6HBkyrvr1opRVcMQ6WAf
	 mFbvsPKh6VwxDc2T3MO9OWUPR6yMYJ643RQNc7osjg7HxVHTn7fcCrY79z2HrYrK0fiC2
	 BLyICAkN5adI/kbAv3XI+/Ah1FDKVFmK8wo0ZX00zxfSLoRxXmYtSjm1BPVEkbUlPqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSAVysUH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5130606A31D;
	Tue,  8 Dec 2026 21:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSAVysUH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5887D1F0092B;
	Tue,  8 Dec 2026 21:03:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796763804;
	bh=l+AL9GF72RwRFpd/0lbydX6ly067yaWiaWw7VOQKj6I=;
	h=From:To:Cc:Subject:Date;
	b=WSAVysUH/HFCJL3yw3B2Kg5qeglyIEm/PRlmQSO+lJaHhZY0rY/w+P1DZw8/G1L7w
	 pj/LIO2fy7Clp1dxQokBUaM0fiOzm6R5bcoCI7ezgipub+hKa69YwyPTm79LLEQcwm
	 erFeNlPHzQ3I7Oj1X8HmUyVEWxXqG54521AKRDoiRyLH3u/s8/MfEh0SfGIgl/klbh
	 oD6fP257URpmiuiFOYJBHdylz5nFKUk3xNOgmLBzFY8QRCH2DLN8LCZdBgis9BdtRO
	 1T5wVWvW3OKe5xXa/hUUXHJVX6i45MrvhngDx4BickTfl6cN1u0JGFw+iBBsVTdNhG
	 OI0azTzDv70Bg==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Andrei Vagin <avagin@google.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH] KVM: nSVM: Drop redundant clears of nmi_l1_to_l2 and soft_int_injected
Date: Tue,  8 Dec 2026 21:03:18 +0000
Message-ID: <20261208210318.1017053-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

Commit 8998e1d012f3 ("KVM: nSVM: Clear tracking of L1->L2 NMI and soft
IRQ on nested #VMEXIT") moved clearing svm->nmi_l1_to_l2 and
svm->soft_int_injected from nested_svm_vmrun()'s failure path into
nested_svm_vmexit().  However, commit b709087e9e54 ("KVM: nSVM: Restrict
mapping vmcb12 on nested VMRUN") in the same series accidentally
re-introduced them in nested_svm_vmrun().

Drop the redundant clears in nested_svm_vmrun(), as nested_svm_vmexit()
unconditionally clears both flags before returning to L1 and nothing
inspects them during nested_svm_vmexit().

Reported-by: Andrei Vagin <avagin@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/nested.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 81d768ec82419..7a89665136074 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -1185,8 +1185,6 @@ int nested_svm_vmrun(struct kvm_vcpu *vcpu)
 	if (enter_svm_guest_mode(vcpu, vmcb12_gpa, true) ||
 	    !nested_svm_merge_msrpm(vcpu)) {
 		vcpu->arch.nested_run_pending = 0;
-		svm->nmi_l1_to_l2 = false;
-		svm->soft_int_injected = false;
 
 		svm->vmcb->control.exit_code    = SVM_EXIT_ERR;
 		svm->vmcb->control.exit_info_1  = 0;

base-commit: c1b9315f601c33327f94f1bd104b88265432421d
-- 
2.56.1.987.g2ec0ab4260-goog

