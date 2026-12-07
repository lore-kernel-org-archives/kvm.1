Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624060;
	b=t4pGWhbV6wMNkux+WfL8wkFVBJzj87jNxL34JNIpfR7YR6no0ftNsiFakcjXXXjMO/ho
	 GFj9r0UrOUPn09+Ru0duIogqmImE0orCDiG7XJ442wZworJOh7BMuRR85JD7IAOR6LgBD
	 kvgh2kVLQJATFj6s2CSPj+F+LMLvpBD4XXeho+xwO8sxF9K15ppP9PaYUm4QFYsL/mjna
	 WUesnj46Mk0KCfMfKI9m3c5070CaTXoyDLjMMYVyw+4FkOfCGtuqbcqT8sBDI3vkZwQwO
	 Rk8EJyK1l/1Ys3R8HBbhk4xibCut9AcInGRvEhk1+1Ee95sXeTLEj0u1GiZng7WEd7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624060;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=bO2mcvgG+ftXZLrYNBjyde2hI96knLFhhvJx23QgbDg=;
	b=FRxvKu970W7t1XV2RffcyC1uqW0uG8eLdjiPfiNa5GC5gvOXB53SocLSNO5mxEXtruQa
	 r0dRO67ZrC7ojwvBsk2Cv0M4VUPIDcr0GLMCasQLi/J+6gF27Dis2lhVH1h10Z1tlQMn7
	 J/pnyCSX4awWKW5Rz8bTs/ayiNHFQIb1e8n9pxRkSbpEek/HuuIecQewtQl71EzcUmPOE
	 0QTUFnHyrH0aC7oF5bYjB1x1otieEWAk66syCz+7B7E/QGCLK8hdp3/0kDpv8nA/ZI0qu
	 8td2fcAkRkyQ5DvVNTR3dgh9MBSOlM8cz/A0ymBp7i4eS5XIr25qNgOd/TMWGFZv/UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DC1606A31D;
	Mon,  7 Dec 2026 06:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jjWyQ5vCgz6KRR;
	Mon, 07 Dec 2026 14:14:06 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH] KVM: x86: Reject invalid DR7 values in KVM_SET_GUEST_DEBUG
Date: Mon,  7 Dec 2026 14:14:06 +0800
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
X-SOURCE-IP: 221.226.109.28 unknown Mon, 07 Dec 2026 14:14:07 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B164EAE.005 by FangMail milter!
X-FangMail-Envelope: 1796624047/4jjWyQ5vCgz6KRR/6B164EAE.005/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1796624047.6B164EAE.005
X-FangMail-Outinfo: 1796624047/6B164EAE.005/4jjWyQ5vCgz6KRR/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1796624047.6B164EAE.005.4jjWyQ5vCgz6KRR@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B164EAE.005/4jjWyQ5vCgz6KRR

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
load_vmcs12_host_state().

Validate dbg->arch.debugreg[7] with kvm_dr7_valid() before loading the
vCPU or queuing debug exceptions when both KVM_GUESTDBG_ENABLE and
KVM_GUESTDBG_USE_HW_BP are set.

Fixes: ae675ef01cd8 ("KVM: x86: Wire-up hardware breakpoints for guest debugging")
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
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

