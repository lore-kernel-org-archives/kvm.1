Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777951;
	b=2C0OQai6Rlh01CayfuSDEYUNt9guB5fvN0ubG1vcx4VVHTFhQ089OpJ1I4Ue3opvK6n0
	 d+kjcLNnmjGG3Z4jDOKvVFeTvRU7LKhM8dz2RffWrAQ+qW8mzCsuF6CwnS9TY6Jzjdv4w
	 PrZ8BADYNhE4DQ1JslPWbrW+BsKIBGijV8kY5EYnEdhlQCIMWSOPuvgNnMux3KpljPY3O
	 z2Ph/rGZl2L6ZK3CBN8NonCE5QSoY0ug9pYU5fhAnoKyQm7GaSl6/FW6RZAT3FdxQtshb
	 XQhiX4fa76aYJ6MHXqSJzeJJbPBggXHfJn3/FR6jlUORsDZ1nUaWHkn+U4oGk0QY77A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FD/QzPN6ijJtvTe9kug6TlZpsxSFs2ExDKJ36Tvj2L8=;
	b=ekzSZZsqRCHWQJ+YC8MiBlciiD7GHc6Z9rnvKy2I0H/r1paFa8/olNv0W595mIu27uM/
	 ba/0oWAiCLhgZnOk7O+CbYshPkZKg/1l83NP082fKP1BcooCjzmiaMFFqDchz2fz9T2q8
	 amx1TtGkoZoEwchtekyh9UTzNRPiqQLZ2SLo7S8w204p/aMobNL9qvVd1N2RlcfbIvkb3
	 gJw9bj/0rzqY6INo0RtZcvhXX8UVuImtpjZlFHwjNh05XtH0ARdGv8QFKXS8V7NQd8Ywo
	 iWphXg8O9J7ewRIdRju5oIkt5XqSNEafCzuS2B65NHa+0PKiIKmKHDo5ux6xWNjW4hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6SpJH4X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECA9606A6B4;
	Wed,  9 Dec 2026 00:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6SpJH4X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AE0B1F00A14;
	Wed,  9 Dec 2026 00:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777951;
	bh=FD/QzPN6ijJtvTe9kug6TlZpsxSFs2ExDKJ36Tvj2L8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q6SpJH4XAfDwOy00CNzNC+tlqGM4C4twcgbikR31wGlKjz1JaNJkB25t+X1jsKWEO
	 V49RZjWrIcjqtDkr5KA+NlIIXjTAcx2Ahqnbm3LrAt2fgyG5k4DiZ5k8dzgHRghNqz
	 5h5fctBtriCg6LlBQVKLy37TANWTzCgpa40F4Ts7ARmNPRBrRrzjoiN18ynlc2ZTki
	 Te83576ScJtCp1EcbDKUQz0736zXGfwgNwDCQluyQLyTYmj9UbrlGwBuGkppWXc7SS
	 fuIza3z7pDaVwfJ0Uuh3xgfZiYY7IvZSPsZH14b+RFKZR5QkmWndWpSWujJArY2pK2
	 X2VqPnO890VaA==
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
Subject: [PATCH v4 05/27] KVM: SVM: Add helpers to set/clear ASID flush in VMCB
Date: Wed,  9 Dec 2026 00:58:40 +0000
Message-ID: <20261209005902.2515312-6-yosry@kernel.org>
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

Introduce helpers to set tlb_ctl to TLB_CONTROL_FLUSH_ASID or
TLB_CONTROL_DO_NOTHING. Incoming changes will eliminate the use of
TLB_CONTROL_FLUSH_ALL_ASID except as a fallback when FLUSHBYASID is not
available, so the helpers will create a common path for this.

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/nested.c |  2 +-
 arch/x86/kvm/svm/sev.c    |  2 +-
 arch/x86/kvm/svm/svm.c    |  4 ++--
 arch/x86/kvm/svm/svm.h    | 10 ++++++++++
 4 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 210c7da3a2da1..d0b33ad0861e1 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -937,7 +937,7 @@ static void nested_vmcb02_prepare_control(struct vcpu_svm *svm)
 	/* Done at vmrun: asid.  */
 
 	/* Also overwritten later if necessary.  */
-	vmcb02->control.tlb_ctl = TLB_CONTROL_DO_NOTHING;
+	vmcb_set_no_flush(vmcb02);
 
 	/* Use vmcb01 MMU and format if guest does not use nNPT */
 	if (nested_npt_enabled(svm)) {
diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index f91a477fbbbbb..64ba32d8cb577 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -3639,7 +3639,7 @@ int pre_sev_run(struct vcpu_svm *svm, int cpu)
 		return 0;
 
 	sd->sev_vmcbs[asid] = svm->vmcb;
-	svm->vmcb->control.tlb_ctl = TLB_CONTROL_FLUSH_ASID;
+	vmcb_set_flush_asid(svm->vmcb);
 	return 0;
 }
 
diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 3a1ddd762d58f..95435ded0fd7b 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -4312,7 +4312,7 @@ static void svm_flush_tlb_asid(struct kvm_vcpu *vcpu)
 	 * VM-Exit (via kvm_mmu_reset_context()).
 	 */
 	if (cpu_feature_enabled(X86_FEATURE_FLUSHBYASID))
-		svm->vmcb->control.tlb_ctl = TLB_CONTROL_FLUSH_ASID;
+		vmcb_set_flush_asid(svm->vmcb);
 	else
 		svm->current_vmcb->asid_generation--;
 }
@@ -4729,7 +4729,7 @@ static __no_kcsan fastpath_t svm_vcpu_run(struct kvm_vcpu *vcpu, u64 run_flags)
 
 	if (!svm_is_vmrun_failure(svm->vmcb->control.exit_code)) {
 		this_cpu_ptr(&svm_data)->flush_all_asids = false;
-		svm->vmcb->control.tlb_ctl = TLB_CONTROL_DO_NOTHING;
+		vmcb_set_no_flush(svm->vmcb);
 
 		/*
 		 * Unconditionally mask off the CLEAR_RAP bit, the AND is just
diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
index 1c7727d47125c..a27ea88188ca6 100644
--- a/arch/x86/kvm/svm/svm.h
+++ b/arch/x86/kvm/svm/svm.h
@@ -479,6 +479,16 @@ static inline void vmcb_set_gpat(struct vmcb *vmcb, u64 data)
 	vmcb_mark_dirty(vmcb, VMCB_NPT);
 }
 
+static inline void vmcb_set_flush_asid(struct vmcb *vmcb)
+{
+	vmcb->control.tlb_ctl = TLB_CONTROL_FLUSH_ASID;
+}
+
+static inline void vmcb_set_no_flush(struct vmcb *vmcb)
+{
+	vmcb->control.tlb_ctl = TLB_CONTROL_DO_NOTHING;
+}
+
 static __always_inline struct vcpu_svm *to_svm(struct kvm_vcpu *vcpu)
 {
 	return container_of(vcpu, struct vcpu_svm, vcpu);
-- 
2.56.1.987.g2ec0ab4260-goog

