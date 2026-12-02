Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189282;
	b=pvXj3xutrhu1AQd9M2kDaaZ5FVS4VhWVfHQlGlanHM5zVWbd+ECEBR2ueeo5Cewcaazl
	 cWMlBwKRhe2xPps4WKD59gaVa1pRJKItVrYCXwPSJnbGHexpl2OqSq/p4I1XEjIEEdIxP
	 aYUUUVYsiBsuwnuhEu3Fvy9VDYaC6zYHG9aamP56eY7ZYjlxumo4GSKUoXmO/qp44CGbo
	 ISrcqgAWrBGMC0NPtv3RQ527su5cFOPN42xphS3S+aPHafx5efYu94+ePe79+6WjLHAuA
	 QkjUHadUt/60PrN0u4dumdZJlL5tXx12JICB0UV2wAH1PDBEJCjzBPpIwfkU7ZpNcJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eAulL4JXHY2/pDqCpDRVruTqXECqGyyCoArNWtaPneY=;
	b=WUSBuXhrhBreM9nBFSdwP31NLSiosKjvkhSjp1HBUseoXvbEP3c69ueROLHxvSz+OGYZ
	 3FryAnCEpl0zKbYKAkZmP3kEgaPF9plehFPoYXVS1gLNt8ZE6DxY8kWz2OsK7uji+dwGJ
	 1Ow256d4ARRT/tN/6uS1CVu4tpHxmndcsz5THxsBgUOXQ/3KBIaEg6oUutW2QYCs4Up74
	 YI3G+HlJxki0BqhKog0eEXDoSzbkPqApOx+KvKDcJ4TdmbOCd7lii6Wv40bcIb8E/4YwJ
	 95ODQ6XfoKpbCfcRlgl7KF5sefGpw0nMXI4hKnaz2bXNayB2c4IpCtolWoIFtQukdgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8Fujs6l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A93D606A333;
	Wed,  2 Dec 2026 05:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8Fujs6l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0095F1F00897;
	Wed,  2 Dec 2026 05:28:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796189281;
	bh=eAulL4JXHY2/pDqCpDRVruTqXECqGyyCoArNWtaPneY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c8Fujs6lub+cmOFcoGM6OnaaYG6kJx6n+a75wpfdJrOPrh2Ipo1ZIBn2DP0u5thyd
	 PosR1v5aFckfDtHhILLoZvfi0s9WfZ8GfkwEiNlmL+OgU15L1gtP5QOwjD4utTuM+K
	 UhzBa6WfLqNxszF66sw9aQy2+MHKN3HFRGEodEpfB/jY5mQLxX4FaEU5WGN6takj4X
	 sEre8bpS771pDgwY9fWw8ANIz1tiF5PKZd6tq1lNGg0dCAJX5OPZxd4eQfGJcTzhuh
	 SAla4ES5H4EhGcTq/R/Yc/60Id7Tt/F44s06b9U5CyEzraoUoLvs4tJVoMDfiLHnsl
	 JkWOzoRaAVE7g==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH v2 1/4] KVM: x86: Acquire SRCU read lock in KVM_SET_SREGS[2]
Date: Wed,  2 Dec 2026 05:27:51 +0000
Message-ID: <20261202052754.3170526-2-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <20261202052754.3170526-1-yosry@kernel.org>
References: <20261202052754.3170526-1-yosry@kernel.org>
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

From: Sean Christopherson <seanjc@google.com>

Acquire kvm->srcu across __set_sregs_common(), as it could end up
accessing SRCU-protected kvm->arch.pmu_event_filter on AMD through
svm_set_efer() -> svm_pmu_handle_nested_transition() ->
kvm_pmu_handle_event() -> pmc_is_event_allowed().

This triggers the following splat (with CONFIG_PROVE_RCU), and risks a
UAF against a concurrent KVM_SET_PMU_EVENT_FILTER:

  WARNING: suspicious RCU usage
  arch/x86/kvm/pmu.c:539 suspicious rcu_dereference_check() usage!
  ...
  pmc_is_event_allowed+0x27c/0x2b0 [kvm]
  kvm_pmu_handle_event+0x365/0x880 [kvm]
  svm_set_efer+0x16b/0x1a0 [kvm_amd]
  __set_sregs_common+0x2fd/0x6a0 [kvm]
  __set_sregs+0x37/0xd0 [kvm]
  kvm_arch_vcpu_ioctl_set_sregs+0x3e/0x50 [kvm]
  kvm_vcpu_ioctl+0x53a/0x6b0 [kvm]

As a nice side effect, this also simplifies the existing load_pdptrs()
SRCU critical section by using guard(srcu).

Fixes: a02a25a65246 ("KVM: x86/pmu: Reprogram Host/Guest-Only counters on nested transitions")
Cc: stable@vger.kernel.org
Not-yet-signed-off-by: Sean Christopherson <seanjc@google.com>
[yosry: test and write a changelog]

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/regs.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/arch/x86/kvm/regs.c b/arch/x86/kvm/regs.c
index b1527d5bcccc5..82df3901bcfe4 100644
--- a/arch/x86/kvm/regs.c
+++ b/arch/x86/kvm/regs.c
@@ -571,7 +571,6 @@ static bool kvm_is_valid_sregs(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs)
 static int __set_sregs_common(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs,
 			      int *mmu_reset_needed, bool update_pdptrs)
 {
-	int idx;
 	struct desc_ptr dt;
 
 	if (!kvm_is_valid_sregs(vcpu, sregs))
@@ -583,6 +582,8 @@ static int __set_sregs_common(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs,
 	if (vcpu->arch.guest_state_protected)
 		return 0;
 
+	guard(srcu)(&vcpu->kvm->srcu);
+
 	dt.size = sregs->idt.limit;
 	dt.address = sregs->idt.base;
 	kvm_x86_call(set_idt)(vcpu, &dt);
@@ -605,13 +606,9 @@ static int __set_sregs_common(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs,
 	*mmu_reset_needed |= kvm_read_cr4(vcpu) != sregs->cr4;
 	kvm_x86_call(set_cr4)(vcpu, sregs->cr4);
 
-	if (update_pdptrs) {
-		idx = srcu_read_lock(&vcpu->kvm->srcu);
-		if (is_pae_paging(vcpu)) {
-			load_pdptrs(vcpu, kvm_read_cr3(vcpu));
-			*mmu_reset_needed = 1;
-		}
-		srcu_read_unlock(&vcpu->kvm->srcu, idx);
+	if (update_pdptrs && is_pae_paging(vcpu)) {
+		load_pdptrs(vcpu, kvm_read_cr3(vcpu));
+		*mmu_reset_needed = 1;
 	}
 
 	kvm_set_segment(vcpu, &sregs->cs, VCPU_SREG_CS);
-- 
2.56.1.911.g883d8bcb20-goog

