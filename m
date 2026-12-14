Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.207.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221312;
	b=coLYSEjvB+jaQX/lPEbKuAmm0gQz+x+UYNxkkGi0y8Q9P4tXMD86j6vLDkQHtcvB1pUF
	 ATeZ8dvKFhJuYn+qc+GuVw49sqW7cco4jGD6yErvP4Iv5bj1JwSaBfj+QdGL+2b62xVBJ
	 hkxCqlC4p7aamCZRC02xKQnjUbM8Rof9M8Lvt5LDgR7DY9BmrbIkkxK13d5yREz/ssWBr
	 n1IQyMDqoPMlHhgn7cxM5AzLndNjtvydLE0stawbytSmmQ+Kh6NkDSrjyN/ErgdbAuS0p
	 dfiD/Ac46lMYG4RUWxXLSlWj8JN+xKmOZcSY4NOarJInOk8fbomInX+t53wXK+xKBEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=wIlTd2WeFRiGouSElXTkmY9BGGC7dFmIL0I5zAbHIsc=;
	b=C/pKP8ts+tMD1uSGLbdoadWnLV92jJfCIxN/lE3WTqxBDbtJ86BRPUf+epFGKOnM8ABC
	 Nx4YNP6xW7X7rUtkFSr55/q8hhDw8eU4iXhMvQmyaWcEPvaAoSheGAmO6h1hmkwZV0o5r
	 bDbmMW7Qi0Pa+eY68mbYaLPt/87K8meEbpmS/QyikZaeaHHXqq0ia1cbu5rKELH7f0JqD
	 TQ3BlgtTt/xkaKgETqxe1Ps62LxmGe/H2l0c3RFLRnqzLgg3koTF5IGbf/op8W1V39sCY
	 oecbPuT6hEe4q23d1ShmnmAhm2jS3/MQMn/hovB+wWuKeHEDdWgWzkAQgVYNhE13VwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andreas-ziegler.de;
	spf=pass smtp.mailfrom=andreas-ziegler.de;
	dkim=pass header.d=andreas-ziegler.de header.i=@andreas-ziegler.de header.a=rsa-sha256 header.s=default header.b=Mfvp8OYT;
	arc=none smtp.remote-ip=213.95.207.39
Received: from l5m.de (l5m.de [213.95.207.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB5B606A32D;
	Mon, 14 Dec 2026 04:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB5B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=andreas-ziegler.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andreas-ziegler.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=andreas-ziegler.de header.i=@andreas-ziegler.de header.a=rsa-sha256 header.s=default header.b=Mfvp8OYT
Received: from localhost (localhost [127.0.0.1])
	by l5m.de (Postfix) with ESMTP id 1D1B810F94A;
	Mon, 14 Dec 2026 05:08:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=
	andreas-ziegler.de; h=content-transfer-encoding:mime-version
	:references:in-reply-to:x-mailer:message-id:date:date:subject
	:subject:from:from:received:received; s=default; t=1797221303;
	 bh=Kn0ec4SbFP3nirPke8tufQwKM1kGYllWCQyOZWr2Y/g=; b=Mfvp8OYTQA4R
	P3+C3x8SaukLvQX5tCi7Ffzq8TNObdTZWlhK62JgnDIKmrc5gTHLIccN8XS/H32m
	sJEP4aQ9dJ+KTUV4mHIgaDY/lE4jH/o7YWtBomC1Pz6vBJhHGGAQWr0qbLb7BPiI
	yh2l5IraRyIH+suNjBlgn46QMEzzGgg=
X-Virus-Scanned: Debian amavis at l5m.de
Received: from l5m.de ([127.0.0.1])
 by localhost (l5m.de [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x6ceTLJph7Zp; Mon, 14 Dec 2026 05:08:23 +0100 (CET)
Received: from andreas-6a (unknown [IPv6:2001:9e8:3347:a800:fcb:4bf1:dc6c:67eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by l5m.de (Postfix) with ESMTPSA id 0084610F865;
	Mon, 14 Dec 2026 05:08:22 +0100 (CET)
From: Andreas Ziegler <dev@andreas-ziegler.de>
To: stable@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Maxim Levitsky <mlevitsk@redhat.com>,
	Jeremi Piotrowski <jpiotrowski@linux.microsoft.com>
Subject: [PATCH 6.6 4/5] KVM: x86: Introduce helper to handle Hyper-V paravirt TLB flush requests
Date: Mon, 14 Dec 2026 05:08:04 +0100
Message-ID: <0201e9d087e415f7ccccca3e8716dc05f093e1c3.1797220776.git.dev@andreas-ziegler.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797220776.git.dev@andreas-ziegler.de>
References: <cover.1797220776.git.dev@andreas-ziegler.de>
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

From: Vitaly Kuznetsov <vkuznets@redhat.com>

commit af9d544a452114eb54638015544b884e1befd0fb upstream.

As a preparation to making Hyper-V emulation optional, introduce a helper
to handle pending KVM_REQ_HV_TLB_FLUSH requests.

No functional change intended.

Reviewed-by: Maxim Levitsky <mlevitsk@redhat.com>
Tested-by: Jeremi Piotrowski <jpiotrowski@linux.microsoft.com>
Signed-off-by: Vitaly Kuznetsov <vkuznets@redhat.com>
Link: https://lore.kernel.org/r/20231205103630.1391318-8-vkuznets@redhat.com
Signed-off-by: Sean Christopherson <seanjc@google.com>
[ Context adjustment in arch/x86/kvm/hyperv.h: commit 51383f32fe9e
  ("KVM: x86: Make Hyper-V emulation optional") is already applied in
  6.6.y, so the #else branch follows kvm_hv_vcpu_flush_tlb() and already
  provides the !CONFIG_KVM_HYPERV stub. ]
Signed-off-by: Andreas Ziegler <dev@andreas-ziegler.de>
---
 arch/x86/kvm/hyperv.h     | 13 +++++++++++++
 arch/x86/kvm/svm/nested.c | 10 ++--------
 arch/x86/kvm/vmx/nested.c | 10 ++--------
 3 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/arch/x86/kvm/hyperv.h b/arch/x86/kvm/hyperv.h
index d027b0f93..1dc0b6604 100644
--- a/arch/x86/kvm/hyperv.h
+++ b/arch/x86/kvm/hyperv.h
@@ -249,6 +249,19 @@ static inline int kvm_hv_verify_vp_assist(struct kvm_vcpu *vcpu)
 	return kvm_hv_get_assist_page(vcpu);
 }
 
+static inline void kvm_hv_nested_transtion_tlb_flush(struct kvm_vcpu *vcpu,
+						     bool tdp_enabled)
+{
+	/*
+	 * KVM_REQ_HV_TLB_FLUSH flushes entries from either L1's VP_ID or
+	 * L2's VP_ID upon request from the guest. Make sure we check for
+	 * pending entries in the right FIFO upon L1/L2 transition as these
+	 * requests are put by other vCPUs asynchronously.
+	 */
+	if (to_hv_vcpu(vcpu) && tdp_enabled)
+		kvm_make_request(KVM_REQ_HV_TLB_FLUSH, vcpu);
+}
+
 int kvm_hv_vcpu_flush_tlb(struct kvm_vcpu *vcpu);
 #else /* CONFIG_KVM_HYPERV */
 static inline void kvm_hv_setup_tsc_page(struct kvm *kvm,
diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 3838bd506..79c9bebb4 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -498,14 +498,8 @@ static void nested_save_pending_event_to_vmcb12(struct vcpu_svm *svm,
 
 static void nested_svm_transition_tlb_flush(struct kvm_vcpu *vcpu)
 {
-	/*
-	 * KVM_REQ_HV_TLB_FLUSH flushes entries from either L1's VP_ID or
-	 * L2's VP_ID upon request from the guest. Make sure we check for
-	 * pending entries in the right FIFO upon L1/L2 transition as these
-	 * requests are put by other vCPUs asynchronously.
-	 */
-	if (to_hv_vcpu(vcpu) && npt_enabled)
-		kvm_make_request(KVM_REQ_HV_TLB_FLUSH, vcpu);
+	/* Handle pending Hyper-V TLB flush requests */
+	kvm_hv_nested_transtion_tlb_flush(vcpu, npt_enabled);
 
 	/*
 	 * TODO: optimize unconditional TLB flush/MMU sync.  A partial list of
diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index afff667c8..a2109f486 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -1176,14 +1176,8 @@ static void nested_vmx_transition_tlb_flush(struct kvm_vcpu *vcpu,
 {
 	struct vcpu_vmx *vmx = to_vmx(vcpu);
 
-	/*
-	 * KVM_REQ_HV_TLB_FLUSH flushes entries from either L1's VP_ID or
-	 * L2's VP_ID upon request from the guest. Make sure we check for
-	 * pending entries in the right FIFO upon L1/L2 transition as these
-	 * requests are put by other vCPUs asynchronously.
-	 */
-	if (to_hv_vcpu(vcpu) && enable_ept)
-		kvm_make_request(KVM_REQ_HV_TLB_FLUSH, vcpu);
+	/* Handle pending Hyper-V TLB flush requests */
+	kvm_hv_nested_transtion_tlb_flush(vcpu, enable_ept);
 
 	/*
 	 * If VPID is disabled, then guest TLB accesses use VPID=0, i.e. the
-- 
2.56.1

