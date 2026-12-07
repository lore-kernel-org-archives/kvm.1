Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684089;
	b=rrjKNnojFa+KVO62qByunOLKV02mpr/dp+hjCH8mcDXJ/ptpY3sJAA5pTkL4ouYwSvNl
	 GQr3oUNvADcZJjlIvfue2ANHiVteyKw9Z303pg2M/z8D2zcB+lGQ+1nmr5w3szpFf5ItN
	 AEK0ZD+PRvEyfhmCs8w/1tTkeTOzrJ7D3FlJuiPatXem2OjFDFYOqFdtZ+DP05o+5dNzF
	 GnIa4vi+1IW97vqScyz5LUIlaFWHtiiBDclsOqYcxPpOmzPDV+fuk9klaM6JxcU9MTXIR
	 In8oGzG3ryRRMQg+vXkyQYSEh0l/p23rEjUWZQyYN+ctgN9GDqkQPt9YYaIDMJZ/LoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=amNG0JOWn1o+naSUo0SirSLDqpbCOmi+2poCPmZuZRc=;
	b=H2kuY/wXi91Mzll64v8CR4dsS4u1ofxJZrVvQglTotvrJYGaPB7xMdPs7aeNP4rCWkPV
	 hH2TpKuc+5obLHqEcJlUgGYFrO2nOme9OJhFoBYA+XCh2HCKQbLMNfkvUAIOGp2pmnWBs
	 Fzg1VbhIDG9XiopX5XNn83we5231jQlRRmIbR40QkTjaf304vDhJacv+MqkmAp7D7oCSL
	 QFYVgjet1je0MqKH6pMacnAkhgbFdEOzyVUqD7Ka1CP3rvTOqvYmDwEzm32QWwXEwbKGO
	 S10czRFc5nktTFnRBTDkp6Tp7870PbU+6yH5EHb2ucrqiP3bkzhD4cPClJHHIhrziDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Se0tPe94;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E91606A33E;
	Mon,  7 Dec 2026 22:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Se0tPe94
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10A711F00936;
	Mon,  7 Dec 2026 22:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684089;
	bh=amNG0JOWn1o+naSUo0SirSLDqpbCOmi+2poCPmZuZRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Se0tPe94G6LtVz4jXFPx0fA6IOPe1BRKJAul5S34xEGsvta/qzJCfIwrO6HqQEmiS
	 9CjBAvryTtTmcA6g/3LMnJNmngvx3EgveQE/hAFGUdBhJWwbyr18dWg2tFXSmEQ+Ij
	 f+XWKBsSTNlXiKBj9r7kRTpUy0S2AMQ+ThQjI1o1HtjcKkcmNmHGyihhZxielJG+DL
	 GBOCKDfmVO4yFD5zwLTaQFKOySgNDDX3FT1SR2EMvtQZWnHp/hHVNMps8qmQr0d8Dj
	 ltzUtoAXF8xIWm3bsmuFR6wDarhys7a1Z1hFRlbujDa/VIpRMvQoaq/AR0bivtlsM/
	 SjPXsXcPFNc+Q==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>,
	stable@vger.kernel.org,
	Ulfar Erlingsson <ulfar@google.com>
Subject: [PATCH v2 2/4] KVM: nSVM: Update virtual LBR state/intercepts on KVM_SET_NESTED_STATE
Date: Mon,  7 Dec 2026 22:54:40 +0000
Message-ID: <20261207225442.1954184-3-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207225442.1954184-1-yosry@kernel.org>
References: <20261207225442.1954184-1-yosry@kernel.org>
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

