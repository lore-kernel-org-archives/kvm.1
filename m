Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777957;
	b=XBABSS49zrLVaEDHcb8+F/cbgMEopc9VPWO5HdjGx/WykPOl/+6Esma32Dmc0PYvnkUa
	 6RuFWHRZ0uyM9jG6VvPTlYkXq92NXaqbtnHolDhXBE9C8Wlb1evCtNdyaPceJe2fKVvBc
	 UnNqIrouAYdRTn++U6rO7OeCC+Qk/5TKpUMirA4Mcf8V/GoEU6jvA57KCWlk36PS1Iyir
	 fn/Ijgr+ZeTEW4wAxC9HPBApVavjqSUmI8kbwPOEYYyi/NvUf7Frk+sZ9IwEV/SqYyt2B
	 Mswa/srHzPPpEW+l2F16SAN0bkHB81PD8yGcJEqiB8F7T94dO4MQr1E2HiqTeVDBKJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777957;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hAJCLUFKPdwxlgMyhkzWNbh7BTSgokCRbxTLUzzHu5I=;
	b=MIW7m4MX0FVcOHOKZeyjUH6s5191XGK/EVz2LQW3Adtru5b7igepOXADPHui4GFrM3yI
	 ooMjxtCBK+BjkaDVxxNMyuZ9sbOpkTzhFLTOtg1bXR4teHk40B5OrWELONXStkvboAqdH
	 CbDVjUoPaQx8E583qyb3UXuKKcBhoPof2fLqaK+g8mz3sq+TXWoJTxLx77DGSw9L24Yvd
	 Yxoh2XOZngshEhVxIge/LDX03scyRH7p119IkDtgFWSEX7RhB8AqiDAGGm9YeWB8y1IAy
	 nNEkok+vr9NgLiv9ZEdEFHTxigoMRwp/RorBR5SFPtBGaSjmuAlcRTDrmqGfeUH7BxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y62hZbkU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6EC60A6F73;
	Wed,  9 Dec 2026 00:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y62hZbkU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 464F11F00A1A;
	Wed,  9 Dec 2026 00:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777957;
	bh=hAJCLUFKPdwxlgMyhkzWNbh7BTSgokCRbxTLUzzHu5I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y62hZbkUiBakxN67SWshX/qQy8hZcznX/v56ot3/m5krjYlody16FxVWWXiB1ys4G
	 9YG0kIsSho3OVvjDsfjpCqaRDj8xH5lpJEn6TXWSZKeY2QzhlExGKkP9ZHPMVCGHwj
	 L8imgmWsJuUidh/HYVgLxp1QIxrnn/ip1iWZZ2C1UKI15FgVsJZiZ1N8TyTp6hx7ip
	 BKPcaRFi92XnnuGph8r1p/QNXAQI0mvLXh/qT5VU1H+NSwLyNZTysVcYatDwibP+6g
	 RcyR0tzAwbCShosvO5gu+s1oElHIyzzTwPjQTrpjFj9U6JW7w4hPy5tkxLDRxhZvXk
	 oGZthBBuVrJsw==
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
Subject: [PATCH v4 17/27] KVM: nSVM: Always switch VMCB before leaving guest mode
Date: Wed,  9 Dec 2026 00:58:52 +0000
Message-ID: <20261209005902.2515312-18-yosry@kernel.org>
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

Move svm_switch_vmcb() calls ahead of leave_guest_mode(), as nothing
between the calls depends on svm->vmcb being set to vmcb01. This makes
the nested VM-Exit path consistent with the nested VM-Enter path, and
having the calls to svm_switch_vmcb() and leave_guest_mode() close makes
it easier to reason about incoming changes that depend on both VMCB and
guest_mode context.

No functional change intended.

Reviewed-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/nested.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 5df78be887ea6..1802222b7b5fe 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -1327,7 +1327,7 @@ void nested_svm_vmexit(struct vcpu_svm *svm)
 	if (nested_svm_vmexit_update_vmcb12(vcpu))
 		kvm_make_request(KVM_REQ_TRIPLE_FAULT, vcpu);
 
-	/* Exit Guest-Mode */
+	svm_switch_vmcb(svm, &svm->vmcb01);
 	leave_guest_mode(vcpu);
 	svm_pmu_handle_nested_transition(svm);
 
@@ -1354,8 +1354,6 @@ void nested_svm_vmexit(struct vcpu_svm *svm)
 	if (guest_cpu_cap_has(vcpu, X86_FEATURE_ERAPS))
 		vmcb01->control.erap_ctl |= ERAP_CONTROL_CLEAR_RAP;
 
-	svm_switch_vmcb(svm, &svm->vmcb01);
-
 	/*
 	 * Rules for synchronizing int_ctl bits from vmcb02 to vmcb01:
 	 *
@@ -1539,11 +1537,10 @@ void svm_leave_nested(struct kvm_vcpu *vcpu)
 		vcpu->arch.nested_run_pending = 0;
 		svm->nested.vmcb12_gpa = INVALID_GPA;
 
+		svm_switch_vmcb(svm, &svm->vmcb01);
 		leave_guest_mode(vcpu);
 		svm_pmu_handle_nested_transition(svm);
 
-		svm_switch_vmcb(svm, &svm->vmcb01);
-
 		nested_svm_transition_tlb_flush(vcpu);
 
 		vmcb_mark_all_dirty(svm->vmcb);
-- 
2.56.1.987.g2ec0ab4260-goog

