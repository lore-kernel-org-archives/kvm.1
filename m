Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777961;
	b=dO979LGqzdSBXk0g3DcuPUUd5j9PT4lMt6Ca6zWTVPNlgE6Ud66jLSTPJAxsE7avNPI3
	 yRFZouP7L/Zuzi3Gqa4Y3p6ZMn8XNFJwwOky5j/GgPVAXFGt4AJFMruqSDTH1gwNWfTb3
	 tWMYWmZ0D2WhjnReHIXbUDmTX7A3Wh1LnfXTww3g4t2y5a9fqRVnYzBfj8mhNi6x0wkK1
	 ccg1N1+EG5t4yH8Uphy/RE5IXhpF4LGlQl21RWksGGR7mw9SO2ULLuQ2jIgDeFK1jJv6f
	 T2Qbyaw17wJevLVpCwTT62zJt6MWWqYIABhQNQKYyWIS1H9qqqfwWrOWj344EKim/uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=B88ItSv9FIlx8EDoNtYuat2qI2RR1LM6LlVBCn3b9Xs=;
	b=qIq2rmQcQE8W4jj9U+nNGpzPnJnQoeL89D5Tlja2Rpu3uzIoRGQ8EKrCJ/B/Hk5GtAtE
	 dPk7o05ijll3SePzcuUp7ozX0/lpvoOYeHwouoKMh3LQKMOz8GSuq6jxRjNuk6Uxj8QBv
	 CFqFYicnKUATBYAhrUy69+bQhoJce5NmQp9NJ3fQ2Z4vhL9ai7c4p7iH/VwOhJUQhNF9R
	 EXrU5kO7mEEg+0XTG1yz/HWyVO78RfmJAh38yVVRuIOIwjZ1TJd0P4h8/w2+i2oXnQy0B
	 XetuG6U35NravXKm0+pvyHGA/f1Cya7uo4KnBTycVLjJm5q3lvb8DESrl+76v/BSnSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ou8sT2fJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C50606BA39;
	Wed,  9 Dec 2026 00:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ou8sT2fJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2C721F00A18;
	Wed,  9 Dec 2026 00:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777961;
	bh=B88ItSv9FIlx8EDoNtYuat2qI2RR1LM6LlVBCn3b9Xs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ou8sT2fJJ8aVK7KgHrHdWtp5oZRgkGlHiVQz2lSPKsiEkhcTc2Wfj1QERABfFVlPq
	 w2GhhvSOFmnYGiMGxXh+1p4ifSTglcCLlmciP8tewE+cenm5Yt1f4fptTqPJ4+zbNR
	 6XzGaLWDd3tWbaXX3YIihrHZkoS7HrQAchME8xYivQuUkS3d5xUDkOyYMxxnGMHqX9
	 02ziPOhCHfPMeJzO3PVwWe/tv1gDSv+Lu8Kc1ei5fbTQP0P2YFHE0ITeD7GLfcbnp/
	 I46ZsEKasSQZ6o0P61gD+5RNAJ1464xO7eeK0g2P12gYA/eWW7xlol2ByUPBeUbDH+
	 IXPUqlxaO7KcA==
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
Subject: [PATCH v4 24/27] KVM: nSVM: Flush L2's ASID when emulating INVLPGA
Date: Wed,  9 Dec 2026 00:58:59 +0000
Message-ID: <20261209005902.2515312-25-yosry@kernel.org>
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

KVM currently handles INVLPGA in the same way as INVLPG, flushing L1's
own ASID. This is currently correct because L1 and L2 share an ASID, but
it doesn't work once they have separate ASIDs.

If L1 is flushing an address in a different L2 ASID than the one KVM is
tracking, do nothing, as KVM will flush L2's ASID in hardware (and sync
the MMU if needed) when L1 switches to the target ASID.

If L1 is flushing an address in the tracked L2 ASID, flush the entire
ASID. Do not use INVLPGA to flush the target address only as INVLPGA has
an erratum when NPT is enabled.

If NPT is disabled, also free L2's roots, as they may have stale
translations for the flushed address. Do not try to sync the mappings
for the flushed address as it involves walking L2's shadow page tables
with L1's MMU context. This is similar to INVVPID handling with nVMX.

Note: If L1 is flushing its own ASID, it remains handled the same way as
INVLPG. Additionally, if INVLPGA is executed by L2 (and not intercepted
by L1), also handle it like INVLPG. Technically, L2 could be flushing an
untracked ASID, in which case KVM doesn't need to do anything. However,
kvm_mmu_free_guest_mode_roots() does not handle being invoked in guest
mode, so using kvm_mmu_invlpg() in guest mode side-steps this, and
should not happen with a well-behaved L1 anyway.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/svm.c | 44 ++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 42 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 287bcb1a1edd0..c1941e13788ac 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2473,6 +2473,7 @@ static int clgi_interception(struct kvm_vcpu *vcpu)
 
 static int invlpga_interception(struct kvm_vcpu *vcpu)
 {
+	struct vcpu_svm *svm = to_svm(vcpu);
 	/* FIXME: Handle an address size prefix. */
 	gva_t gva = kvm_rax_read(vcpu);
 	u32 asid = kvm_ecx_read(vcpu);
@@ -2482,8 +2483,47 @@ static int invlpga_interception(struct kvm_vcpu *vcpu)
 
 	trace_kvm_invlpga(to_svm(vcpu)->vmcb->save.rip, asid, gva);
 
-	/* Let's treat INVLPGA the same as INVLPG (can be optimized!) */
-	kvm_mmu_invlpg(vcpu, gva);
+	/*
+	 * INVLPG on a non-canonical address is a NOP according to the SDM,
+	 * assume the same behavior from INVLPGA since the APM doesn't specify.
+	 */
+	if (is_noncanonical_invlpg_address(gva, vcpu))
+		return kvm_skip_emulated_instruction(vcpu);
+
+	/*
+	 * If L1 is flushing its own ASID, handle it like INVLPG. Do the same if
+	 * this is an unintercepted INVLPGA from L2, as
+	 * kvm_mmu_free_guest_mode_roots() does not handle being in guest mode.
+	 */
+	if (!asid || is_guest_mode(vcpu)) {
+		kvm_mmu_invlpg(vcpu, gva);
+		return kvm_skip_emulated_instruction(vcpu);
+	}
+
+	/*
+	 * Do nothing if L1 is flushing a different L2 ASID than the one KVM is
+	 * currently tracking.  KVM tracks a single L2 ASID, and performs a TLB
+	 * flush (and MMU resync if needed) when L1 switches ASIDs anyway.
+	 */
+	if (asid != svm->nested.last_asid)
+		return kvm_skip_emulated_instruction(vcpu);
+
+	/*
+	 * Flush L2's entire ASID rather than using INVLPGA to flush only the
+	 * target address: INVLPGA has errata when NPT is enabled (see
+	 * svm_flush_tlb_gva()), and if NPT is disabled, freeing L2's roots
+	 * below forces a full ASID flush when the new root is loaded anyway.
+	 */
+	vmcb_set_flush_asid(svm->nested.vmcb02.ptr);
+
+	/*
+	 * If NPT is disabled, free L2's shadow roots as they may have stale
+	 * translations for the flushed address. Do not sync the mappings for
+	 * the flushed address, as it involves walking L2 shadow page tables
+	 * with L1's MMU context.
+	 */
+	if (!npt_enabled)
+		kvm_mmu_free_guest_mode_roots(vcpu->kvm, &vcpu->arch.root_mmu);
 
 	return kvm_skip_emulated_instruction(vcpu);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

