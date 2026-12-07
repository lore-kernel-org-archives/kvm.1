Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684089;
	b=1/mx7183tuQR45uk8kiM5w5p0/YbkBmj+rB6iD9KByOx1hvi9s6PLtGr0cwDT986duKk
	 vBah8WNLFAyj8OwU4A+2JhjKHUYUy9231/DgQPx5xKDvL7XmQU0GrFiaqrI/J28dEU2ZL
	 W24klEYV+BVM2E+xJhaZTl5bMFDmHFBXigvmdyhxw9rG2si5kXEaYtJUw5R0s/MxbTFyJ
	 1RTjJgj9sNKXylEFVDfq+QszSWZq4FKDivOIKtKTseKm/a8gEr5MbmZSmtVcl/MYdXqqL
	 ufGiO02QOwMCzwnQB5ciCkbPzVFe254jbRhx+q9GTJkvNrL0ExbofAXuGtIHYdJB/CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xN6oudfAcO2K1Wr6Ee2ESzDFkCsVF9tLfHN0tjiHa38=;
	b=1MhGu7YHV8gq35kN+bTO3LmoDVSkZZZ4V9zXKyjTyZv12ObjqlWFMCeTY8NvL3GO7usG
	 meOl1LEtQaAWPNJHELuGvNH9vbcKIxtmRh5r5yB9rV8uG/XClqB3ldsfcbdW1bHfEZzdA
	 GN8L1xaYwl7poaCB1U6o3il5OX9RWnAPlu2JEIY70Z6MLdsFxQptkxTGcf3KBu/yynstQ
	 XC7xspoAZuCzwAuinGcKtqv1M67TO8203zLf49/pvHKpy0PNm1Z+J0L07AP0Gus7B52Aq
	 Zd4goEBCOFlklAvLe//jo7KhBl+G+nB3mjmul3RTfR4MjPD0ZArex/BXwoqct+yfhug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axwQRLmb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21455606A330;
	Mon,  7 Dec 2026 22:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axwQRLmb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 944BB1F0093B;
	Mon,  7 Dec 2026 22:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684088;
	bh=xN6oudfAcO2K1Wr6Ee2ESzDFkCsVF9tLfHN0tjiHa38=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=axwQRLmbZn0v1b5RddGf6aLBNEzjallazzs9NwVmoy5aOT3Vgy0PASahG5EDcD4VE
	 8sisUJeEAU+iSuiDNLW/+i+HWME9DKsNkwRNpYZ3zy3hcEZmCjsWuRtRqH5Vn9oQTG
	 UqZ85I0etYmRTYBjWOv9+Vm6iZNWaVtQK8c6jLqy9JjkUZMDrQhajZQ/jQz+LMpxkK
	 Vl4wunhZZWYMd2V1/AnazFsnpdn8Bbo4rqsJ4hS9t4WYQoeRvGE9HHPeatimdI3eas
	 HVvzkAO7+gP8uWQAeu5Kr+UYrcbINaczD7HVgipsxG4oe9/y1KVFhfQPFfBDlYXWWG
	 wTfsmu3XY+hqA==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>,
	stable@vger.kernel.org,
	Sashiko Bot <sashiko-bot@kernel.org>
Subject: [PATCH v2 1/4] KVM: SVM: Always enable LBR virtualization for SEV-ES guests
Date: Mon,  7 Dec 2026 22:54:39 +0000
Message-ID: <20261207225442.1954184-2-yosry@kernel.org>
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

When updating LBR virtualization state, always enable it for SEV-ES
guests, regardless of the value of DEBUGCTLMSR or ENABLE_V_LBR in vmcb12
for nested.

Per the APM, LBR virtualization must be enabled for SEV-ES guests.
Commit b7e4be0a224f ("KVM: SEV-ES: Delegate LBR virtualization to the
processor") attempted to enforce this by explicitly calling
svm_enable_lbrv() on LAUNCH_UPDATE_VMSA and clearing the intercept for
DEBUGCTLMSR. It also added a KVM_BUG_ON() if LBR virtualization is ever
disabled for an SEV-ES guest.

However, the KVM_BUG_ON() is triggerable by userspace. Before
LAUNCH_UPDATE_VMSA sets guest_state_protected = true,
sev_es_prevent_msr_access() does not prevent userspace from updating
DEBUGCTLMSR. So userspace can set and clear DEBUGCTLMSR_LBR, triggering
a call to svm_update_lbrv() that disables LBR virtualization and
triggers the KVM_BUG_ON().

Have svm_need_lbr_virtualization() always return true for SEV-ES guests
since LBR virtualization should always be enabled. This covers userspace
updating DEBUGCTLMSR directly, as well as any future callers of
svm_update_lbrv() (e.g. adding the missing call in
svm_set_nested_state() provides another way of triggering KVM_BUG_ON()
from userspace, even after LAUNCH_UPDATE_VMSA).

Fixes: b7e4be0a224f ("KVM: SEV-ES: Delegate LBR virtualization to the processor")
Cc: stable@vger.kernel.org
Reported-by: Sashiko Bot <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/kvm/sashiko-outbox-250898@kernel.org/
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/svm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 3a1ddd762d58f..2f59e61918316 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -883,6 +883,9 @@ static bool svm_need_lbr_virtualization(struct kvm_vcpu *vcpu)
 {
 	struct vcpu_svm *svm = to_svm(vcpu);
 
+	if (is_sev_es_guest(vcpu))
+		return true;
+
 	if (svm->vmcb->save.dbgctl & (DEBUGCTLMSR_LBR | DEBUGCTLMSR_BUS_LOCK_DETECT))
 		return true;
 
-- 
2.56.1.987.g2ec0ab4260-goog

