Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433077;
	b=Lkme29kFwISSymBFTFsqzT8hRCIkWQEniZylTJBak/egjPNI8+Vgv4qTD8R8puicYPih
	 PFf7BCSu17ifWA7PyWookYhtkmpU/Brp8mH/YbJ9GNMS8e8oHH2mi+C7E9roufrOH6BzH
	 1pT/MNjnrjNEbDsFK4BlCp7m/fLBN/nRW4JurovvLPJl4nGwE53ACtVO0paHCPCPtl/AC
	 XXUOHrVM0nG4usyfqRUZzBUqTRqFDoFECeTNUGuDiltP1Jb6L270ANWbCgFSc9i2St46L
	 6DFtvVAdcny3uwlCbtJQwMeW7JG7wyDOXqndgqYTnTuukirTaBcI4GMGbIOA4dKyrlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=amNG0JOWn1o+naSUo0SirSLDqpbCOmi+2poCPmZuZRc=;
	b=Kz6PW3Js3A8S32I8NcHhTY9xj4M4GHygu76hruORT4YDlMv2hFMZiyZ3iUIIaX5nBjvY
	 w+bswqxePtQP7pafQait/lO4FV2495CP+K+ecu/b89+Oe6bIhtXHcJWtxEqkZWTxpEi+U
	 BjONE8l/PMpJ2QdaaBkae2jSPxedHNJvrQZFCcCMCON7T3Gu0EUu1I0ibkSj61xN+qfig
	 V7mv19hGwh47A9btr14sht9wytdadRfFUbfXiT9N98WQqcjI8NZTYIxWOnFnKZwOpNRCj
	 458Og3pbzCjqgpFF4EPBsdeh+8jHXaqI3zShJm861ilOzqFzvOv5b15wNwt9Rq0dldg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWxcn0l4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B8A606A333;
	Sat,  5 Dec 2026 01:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWxcn0l4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A24F1F00A06;
	Sat,  5 Dec 2026 01:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796433076;
	bh=amNG0JOWn1o+naSUo0SirSLDqpbCOmi+2poCPmZuZRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XWxcn0l44PzQbbktWVXkigVr2FyKngkRQThgErjvzMu5ubAStIFD553nIgcYBInQu
	 5ymc9t18Uj6KcCNDezfHG+us2oz8WGOdnODZ9wgCmNQZnF0hs+jiaDygEqrarTs0XL
	 gJx8P/CIJw+d7qdnaTiSe7iiXsXz0xaleOsvZP8Ej0vjsWxnUGUZAwiiK8/LrrC7bu
	 rBYFQmjkEc/Rjg13Ek67slcn1RYpCHiG0uJQliHQw+kmz3xD89OBV2X6+SuihldQFe
	 ovSlTsKUApLQSjTECha8mAL/G8ky9LUEPQIXFvoQiefcS0FYhr0D1aY+A+AH4tJj/9
	 kCvm6EWYarL7w==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>,
	stable@vger.kernel.org,
	Ulfar Erlingsson <ulfar@google.com>
Subject: [PATCH 1/3] KVM: nSVM: Update virtual LBR state/intercepts on KVM_SET_NESTED_STATE
Date: Sat,  5 Dec 2026 01:11:05 +0000
Message-ID: <20261205011107.2050815-2-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261205011107.2050815-1-yosry@kernel.org>
References: <20261205011107.2050815-1-yosry@kernel.org>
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

KVM calls svm_update_lbrv() to check if virtual LBR (i.e.
SVM_MISC2_ENABLE_V_LBR) needs to be enabled in the VMCB and update the
intercepts accordingly on nested transitions, and when
MSR_IA32_DEBUGCTLMSR is updated.

During live migration, if MSR_IA32_DEBUGCTLMSR is restored before nested
state, and the vCPU is restored into guest mode, svm_update_lbrv() is
not called again to recompute virtual LBR state after vmcb02 is updated
(e.g. to account for L1 enabling/disabling virtual LBR).

Call svm_update_lbrv() after updating vmcb02 in the restore path to
set up virtual LBR accordingly.

Fixes: 8a4821412cf2 ("KVM: nSVM: Fix and simplify LBR virtualization handling with nested")
Cc: stable@vger.kernel.org
Reported-by: Ulfar Erlingsson <ulfar@google.com>
Reported-by: Sean Christopherson <seanjc@google.com>
Closes: https://lore.kernel.org/kvm/atpGGKVAL3bAnmnk@google.com/
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/nested.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 81d768ec82419..c5a572b58be07 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -2091,6 +2091,12 @@ static int svm_set_nested_state(struct kvm_vcpu *vcpu,
 
 	nested_vmcb02_prepare_control(svm);
 
+	/*
+	 * Update virtual LBR state after setting up vmcb02's control area in
+	 * case DEBUGCTLMSR was already restored.
+	 */
+	svm_update_lbrv(vcpu);
+
 	/*
 	 * Any previously restored state (e.g. KVM_SET_SREGS) would mark fields
 	 * dirty in vmcb01 instead of vmcb02, so mark all of vmcb02 dirty here.
-- 
2.56.1.987.g2ec0ab4260-goog

