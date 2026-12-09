Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777952;
	b=vMOZEtLC3D7Jd2z6EnjRoDAFADxjysod8kUp1qg5A1LO9cAmh0XPZuqKOuIoVJxR7GBn
	 RcREqSqwzm3VMI+dCpxDnjx5SZzh56MxA2KBrinrtvGy1KXPaI0sVNe5QH9M+FBlDj9x6
	 xNWNsxoemAlXcEZjYj2RsMeLdHAbSVTGvTnF+jju+a6tYV8cA9hJaIJ4tXUIskzIFWr3n
	 vxx4N/EiiKxEQO4QJ66IHOBKwxswNerONfG/jKBvJIi5npKKpoYabDIaONjV+XPMBtUPg
	 XPvmgLxqT5l6fA9UYc/jWJkMkQiKzZC+ySyJ4cXPe7V48vB/RbvTmgmNQ7ycdkjT/Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777952;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=35BP4t2bWMrMNols9fDXvWs3HJhx6m6fs3uMzgFEH0o=;
	b=SUHcdqXDXA3twiq8Y2Xzs82lumoxjRdaQtG6iYukpen17uo793vtWSgkMtAraJ/xzrVu
	 DbJaDxaB/tgVpSHBm9wGcx61vnCiQEzmUxpnC1xJoJJbSOZbW6mdMY0QutuPQt7HjYamP
	 Sfyvn4oLdgAwf116O4IClxPhHoHlwtg7EP6dXwaJsBZNQmJVpzGApwj4THXIEUA66AMhP
	 WnqczHo3aVLtUWWUwjOmiFziskqssTa410kvJPr7LxvIpUQpHTG1TtcPvrKQtvCHkBUMe
	 DDNauW2tdajUl9DaDjvZ9vnNcfe4ft6e6YBQi8JZX8gvl9m+TY8zePZ0y2RmwFywBQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RytUDMi6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324D260A2610;
	Wed,  9 Dec 2026 00:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RytUDMi6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 880261F00A17;
	Wed,  9 Dec 2026 00:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777951;
	bh=35BP4t2bWMrMNols9fDXvWs3HJhx6m6fs3uMzgFEH0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RytUDMi6MLJPDW5FPBqH3snRjFRqd5xyVqv4acvAZmcjtFwx6VTtutw0DtJ+6aMsy
	 33II6CGaatw8Vh7t1fR3t5uY4eSJR9levPOIUi/Z+ajNezd4I2AEsLaGYdpRQKJNFk
	 TPNOyqZ08+SdpYIZ+/iEXlgJIfUiYuDlRDCKUAXI9hDgt55eHx3qmJiLid5zDIINVL
	 x4gnIVp75AEvzThMZ32WQPFn8aceYnKccrOUXCXo5OJM0CVHH/3mlFZLOfUhY7VhKx
	 fr5RMmN9zuWXB/LbE0mWjjnITvhGoA7Nvu80kz00EZt2c+++uONBnG0XxjxhMvPT4j
	 TQJyWiP4nwOrA==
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
Subject: [PATCH v4 06/27] KVM: SVM: Fallback to flush everything if FLUSHBYASID is not available
Date: Wed,  9 Dec 2026 00:58:41 +0000
Message-ID: <20261209005902.2515312-7-yosry@kernel.org>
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

Currently, if FLUSHBYASID is not available when performing a TLB flush,
the fallback is decrementing the ASID generation to trigger allocating a
new ASID. In preparation for using a static ASID per vCPU (like VMX),
just fallback to flushing everything if FLUSHBYASID is not available.
This is probably worse from a performance perspective, but FLUSHBYASID
has been around for ~15 years and it's not worth carrying the
complexity.

Move the fallback logic into vmcb_set_flush_asid(), as more callers will
be added and will need the fallback as well. The only other current
caller is from SEV code, and KVM requires FLUSHBYASID for SEV in
sev_hardware_setup().

Suggested-by: Sean Christopherson <seanjc@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/svm.c | 5 +----
 arch/x86/kvm/svm/svm.h | 5 ++++-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 95435ded0fd7b..15a8de2d1d076 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -4311,10 +4311,7 @@ static void svm_flush_tlb_asid(struct kvm_vcpu *vcpu)
 	 * unconditionally does a TLB flush on both nested VM-Enter and nested
 	 * VM-Exit (via kvm_mmu_reset_context()).
 	 */
-	if (cpu_feature_enabled(X86_FEATURE_FLUSHBYASID))
-		vmcb_set_flush_asid(svm->vmcb);
-	else
-		svm->current_vmcb->asid_generation--;
+	vmcb_set_flush_asid(svm->vmcb);
 }
 
 static void svm_flush_tlb_current(struct kvm_vcpu *vcpu)
diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
index a27ea88188ca6..4652b840fab3d 100644
--- a/arch/x86/kvm/svm/svm.h
+++ b/arch/x86/kvm/svm/svm.h
@@ -481,7 +481,10 @@ static inline void vmcb_set_gpat(struct vmcb *vmcb, u64 data)
 
 static inline void vmcb_set_flush_asid(struct vmcb *vmcb)
 {
-	vmcb->control.tlb_ctl = TLB_CONTROL_FLUSH_ASID;
+	if (cpu_feature_enabled(X86_FEATURE_FLUSHBYASID))
+		vmcb->control.tlb_ctl = TLB_CONTROL_FLUSH_ASID;
+	else
+		vmcb->control.tlb_ctl = TLB_CONTROL_FLUSH_ALL_ASID;
 }
 
 static inline void vmcb_set_no_flush(struct vmcb *vmcb)
-- 
2.56.1.987.g2ec0ab4260-goog

