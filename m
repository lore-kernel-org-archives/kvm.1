Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805256;
	b=cAzJbm5KORZA+T1dV2QH/WOGnhNjypwUtxmDfrJQjX9B8vXSQw6ByMNlmsPbO6bi48qs
	 FgSgbJS/LszXhNN1/tFIFPQU+ZqJBcuSJ7irWiRABo3X0Foz1LgiKl+i8ekVC0eCUr28W
	 gJYRfEqs83xQ9VRbnmuF66wo96y1zWs79vCD85x0MYQR6W/czH1r4hZvL0azVUlTe3ySu
	 m/OP3NEplYbKfVi65uPH9PquEmNSSPs/juoJFll4Q2ItyV2QPdEFZH5hOJuWUlhj/InNt
	 8Qd/D95OkU846c3rANGNiRO4Idn4okktjqmJKBb6ST3GUMXfvXroPvW+zyfe61pOcFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805256;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=bQSByVTuMKoFuVtt4B/WdjjBX+OUwvJ+JVD3NAMr0C4=;
	b=loKkJ0ZGnzx6UApWHee4VpQ7hm/9NyELcYSI6YYz5PwDxPvuVW5+WLHfmmDWUW1O8dLn
	 eEAu18+xbcj62F7BOdZ5xKntb297h5SZe1QN8NqaLL1jkh3x6CMba5qgWHOD/49ErEvlU
	 V88kzXKrX2urSJyinF9KT0yM5w+5KiH52PedRw/DqZ4mpL+Xhesiqp4nx2zO522wP2Uul
	 7Uw+MkCpxp9OSjN5U4JU1rfHM11PMAUt6vuZkgGq8/gWhSeFpAl0uq+MTgbQTfAhAUrZu
	 kxWnqlAFG+Vak2Q4D9sboQbv1Ev5FT5TRCQ1bOCdI9zjzgx6pdpBphc6TfEzcRz/oSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E526606A32F;
	Wed,  9 Dec 2026 08:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E526606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jkpyy3L8jz4DrD;
	Wed, 09 Dec 2026 16:34:02 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haitao Shan <hshan@google.com>,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH] KVM: x86: Validate and fixup LAPIC state before mutating vCPU state
Date: Wed,  9 Dec 2026 16:34:02 +0800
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
X-SOURCE-IP: 221.226.109.28 unknown Wed, 09 Dec 2026 16:34:02 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B19127A.000 by FangMail milter!
X-FangMail-Envelope: 1796805242/4jkpyy3L8jz4DrD/6B19127A.000/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1796805242.6B19127A.000
X-FangMail-Outinfo: 1796805242/6B19127A.000/4jkpyy3L8jz4DrD/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1796805242.6B19127A.000.4jkpyy3L8jz4DrD@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B19127A.000/4jkpyy3L8jz4DrD

In kvm_apic_set_state(), kvm_x86_call(apicv_pre_state_restore)(vcpu) and
apic_set_spiv() are invoked before kvm_apic_state_fixup(vcpu, s, true).

When KVM_CAP_X2APIC_API is enabled and the vCPU is in x2APIC mode,
kvm_apic_state_fixup() rejects a mismatched APIC_ID with -EINVAL.
Because state mutations already happened before the check, a rejected
KVM_SET_LAPIC ioctl silently clears the posted interrupt descriptor
(pi_apicv_pre_state_restore() on VMX), overwrites APIC_SPIV, toggles
apic->sw_enabled (and the apic_sw_disabled static key), queues
KVM_REQ_APF_READY, and invokes kvm_xen_sw_enable_lapic().

Since kvm_apic_state_fixup() only inspects vCPU x2APIC configuration and
mutates the temporary buffer 's', move it to the beginning of
kvm_apic_set_state().  Doing so leaves the vCPU and LAPIC state
untouched on -EINVAL and eliminates the need to call
kvm_recalculate_apic_map() on the error path.

Fixes: 3713131345fb ("KVM: x86: add KVM_CAP_X2APIC_API")
Fixes: 9cfec6d097c6 ("KVM: x86: Fix lapic timer interrupt lost after loading a snapshot.")
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
 arch/x86/kvm/lapic.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index 6f30bbdddb5a..3d1625c21415 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -3308,16 +3308,14 @@ int kvm_apic_set_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s)
 	struct kvm_lapic *apic = vcpu->arch.apic;
 	int r;
 
+	r = kvm_apic_state_fixup(vcpu, s, true);
+	if (r)
+		return r;
+
 	kvm_x86_call(apicv_pre_state_restore)(vcpu);
 
 	/* set SPIV separately to get count of SW disabled APICs right */
 	apic_set_spiv(apic, *((u32 *)(s->regs + APIC_SPIV)));
-
-	r = kvm_apic_state_fixup(vcpu, s, true);
-	if (r) {
-		kvm_recalculate_apic_map(vcpu->kvm);
-		return r;
-	}
 	memcpy(vcpu->arch.apic->regs, s->regs, sizeof(*s));
 
 	atomic_set_release(&apic->vcpu->kvm->arch.apic_map_dirty, DIRTY);
-- 
2.48.1

