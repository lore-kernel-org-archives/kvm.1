Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625933;
	b=odrPq66zaA4lI95+39HxeW2liv0h+yF2nQ6lAGNDtqSh49nH3Z0HEwCNs7SIbhYAq0d8
	 VTFEYyG4CRgS7hpetzz24IJFItuUi6Ut7ef7Z/qDp7mSu6L/czbKbdixbmJ5bGSk9YbJM
	 Kk0CwIB68PMr7kvADGWIboqCtvMFkRpqsMjeo3CTtKat4dzxNjFayc1wdlj5PdynI+6fh
	 l1eFoJZqEYbWyzrA4jnJ8mIl+NrDdvBNJsIB8sJd3Rvan2OQPgPlVxiERPx5E0vTfbugo
	 F8ziK2+Ty360pGEnMDOtXNdRIzZEsZYSUoeqaUR/Dss6HcERlixPNctD0mwhZpgT9XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625933;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=l1rLxWLK09lgkKDuRCAZ5Zm2hw8IWO8H6l1kexseZO4=;
	b=QtOx4eVeqBEOUL+XbPi4T0Gc1ld40VbTECbSnPyVwGXViFy/ER4jo0M8gcALejvdUWLs
	 jM2vCjKopLbeDk6Jlhasgq9XZfKkazfqzvG5v6hWABuDW23ZQqo/EUTBZ7svX8Z9fd9T9
	 YqlxLm9quxmyLx3YuHV7UCu08ybxxuWTvAcLQIeS/ozcbFT64U4F90BtIlRi06COoAZGZ
	 pEMc77prYeuFvDiWTRIqkmEZPgAq+ZK+bmKcubtxO2txkO9Lk87lK5he+J9F0TIanNTCk
	 Z9AiCiEoQK1vqEC8rQjlf/ojLEGbC/PTHIn/Qo7c1xyp5npucUKbLyYtJxpjHw8zD1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1EF606A31F;
	Mon,  7 Dec 2026 06:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jjXff068Pzc68;
	Mon, 07 Dec 2026 14:45:29 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH v2] KVM: x86: Reject invalid DR7 values in KVM_SET_GUEST_DEBUG
Date: Mon,  7 Dec 2026 14:45:29 +0800
X-Mailer: git-send-email 2.48.1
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
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Mon, 07 Dec 2026 14:45:30 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B165609.001 by FangMail milter!
X-FangMail-Envelope: 1796625930/4jjXff068Pzc68/6B165609.001/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1796625930.6B165609.001
X-FangMail-Outinfo: 1796625930/6B165609.001/4jjXff068Pzc68/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1796625930.6B165609.001.4jjXff068Pzc68@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B165609.001/4jjXff068Pzc68

When KVM_SET_GUEST_DEBUG is called with KVM_GUESTDBG_ENABLE and
KVM_GUESTDBG_USE_HW_BP, kvm_arch_vcpu_ioctl_set_guest_debug() stores
dbg->arch.debugreg[7] directly into vcpu->arch.guest_debug_dr7 and loads
it into the VMCS/VMCB via kvm_update_dr7() without validating that the
reserved upper 32 bits are zero.

Unlike KVM_SET_DEBUGREGS, kvm_set_dr(), and nested VM-entry checks, all
of which use kvm_dr7_valid(), KVM_SET_GUEST_DEBUG silently accepts a DR7
value with bits 63:32 set.  On the next KVM_RUN, hardware rejects
VM-entry with EXIT_REASON_INVALID_STATE on VMX (also invoking
dump_vmcs()) or VMEXIT_INVALID on SVM, returning KVM_EXIT_FAIL_ENTRY to
userspace.  Under nested VMX, leaving an invalid DR7 in vmcs01.GUEST_DR7
can also trigger WARN_ON(kvm_set_dr(vcpu, 7, vmcs_readl(GUEST_DR7))) in
nested_vmx_restore_host_state().

Validate dbg->arch.debugreg[7] with kvm_dr7_valid() before loading the
vCPU or queuing debug exceptions when both KVM_GUESTDBG_ENABLE and
KVM_GUESTDBG_USE_HW_BP are set.

Fixes: ae675ef01cd8 ("KVM: x86: Wire-up hardware breakpoints for guest debugging")
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
v2:
- Fix function name in commit message: nested_vmx_restore_host_state()
  instead of load_vmcs12_host_state() (caught by Sashiko AI review).

 arch/x86/kvm/x86.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index afcac1042947..d57004f238a0 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -12562,6 +12562,11 @@ int kvm_arch_vcpu_ioctl_set_guest_debug(struct kvm_vcpu *vcpu,
 	if (vcpu->arch.guest_state_protected)
 		return -EINVAL;
 
+	if ((dbg->control & KVM_GUESTDBG_ENABLE) &&
+	    (dbg->control & KVM_GUESTDBG_USE_HW_BP) &&
+	    !kvm_dr7_valid(dbg->arch.debugreg[7]))
+		return -EINVAL;
+
 	vcpu_load(vcpu);
 
 	if (dbg->control & (KVM_GUESTDBG_INJECT_DB | KVM_GUESTDBG_INJECT_BP)) {
-- 
2.48.1

