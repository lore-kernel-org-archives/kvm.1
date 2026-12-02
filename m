Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204136;
	b=pJfFaJ68m6vFiP3uYetzb1PffUahubMT3q1Gxi+pAE+sgHqG8985aNzhMq30x19DWLVZ
	 ODzUbGwIjB042cVcKVqArtqBn8IURyiSsb1CcAZA6AgHouBF7aqGqoQ/SRP6xmbYgapW1
	 xG1RjROHW6SNL+FjwMmjJhEJIitB714nT1JECdlln5IxMe6YtrIDYIPhnFqIn6HY0uhyl
	 Q7T3vH/lgz7vYPDz0MilfZf40fu/aanoabCYMuoXDfaB05+STxLIT9fZN7whuteGD/jQ9
	 VUMcc2PNi5kBTDpiyfQ1YTZCp3NCXIFsdyEVpyQiaO7xVLTAjDWIjox6UtKpTwHvZ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204136;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=8inOB5lbTYZHRGVfcS6kl50ZuF1athRBHup3knC32D8=;
	b=tVB3RJLfJcHKmJCS17ibLSpe5vz0QguGB8+rHb0oSCdo40ToyPG7JiDUADEa7nuGgxU9
	 K7KlL3GCtG+Rt4W/h0YJHUO4a9IepwHp1Prg0C2FL2e95cz1HvmxEl1/omlRPIhurK9CI
	 qMgePyS3Pn+3h8CfiQiEmUYVUmOkc9bElo8RgVQud2/TkIve8a3xa3UqLVKhlWPR/jw8t
	 i8qOoicPLN60UI3y7uLpMSc/DNIvdJw+PytZJHYDyCyw1ccUt63J3CEbidwph6Iq2pUKT
	 XPH7n2WcRIMPhR5RoNI7xyPGb8Un9RYIAZ4Dxqw9wwqSitnTebk/ezQwHSlnvLtDN4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4D6606A31A;
	Wed,  2 Dec 2026 09:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E4D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jfXg23kdKz5Z5R;
	Wed, 02 Dec 2026 17:35:26 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chenyi Qiang <chenyi.qiang@intel.com>,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH] KVM: x86: Validate all KVM_SET_VCPU_EVENTS inputs before mutating state
Date: Wed,  2 Dec 2026 17:35:26 +0800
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
X-SOURCE-IP: 221.226.109.28 unknown Wed, 02 Dec 2026 17:35:26 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B0FE65E.001 by FangMail milter!
X-FangMail-Envelope: 1796204126/4jfXg23kdKz5Z5R/6B0FE65E.001/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1796204126.6B0FE65E.001
X-FangMail-Outinfo: 1796204126/6B0FE65E.001/4jfXg23kdKz5Z5R/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1796204126.6B0FE65E.001.4jfXg23kdKz5Z5R@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B0FE65E.001/4jfXg23kdKz5Z5R

In kvm_vcpu_ioctl_x86_set_vcpu_events(), the validation checks for
KVM_VCPUEVENT_VALID_SMM (when !CONFIG_KVM_SMM) and
KVM_VCPUEVENT_VALID_TRIPLE_FAULT (when KVM_CAP_X86_TRIPLE_FAULT_EVENT is
not enabled) are performed after mutating vCPU state.

As a result, when KVM_SET_VCPU_EVENTS (or KVM_RUN with
KVM_SYNC_X86_EVENTS) fails with -EINVAL on either check, KVM has already
executed process_nmi(), overwritten exception/interrupt/NMI/SIPI state,
and, in the triple fault case, even left nested virtualization and
toggled SMM via kvm_smm_changed(), while returning early without queuing
KVM_REQ_EVENT.

Move both checks to the top of kvm_vcpu_ioctl_x86_set_vcpu_events()
before process_nmi() so that rejected calls leave the vCPU state
untouched.

Fixes: ed2351174e38 ("KVM: x86: Extend KVM_{G,S}ET_VCPU_EVENTS to support pending triple fault")
Fixes: 4b8e1b32013d ("KVM: allow compiling out SMM support")
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
 arch/x86/kvm/x86.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index afcac1042947..2f64415fec2e 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -5650,6 +5650,16 @@ static int kvm_vcpu_ioctl_x86_set_vcpu_events(struct kvm_vcpu *vcpu,
 	    (events->exception.nr > 31 || events->exception.nr == NMI_VECTOR))
 		return -EINVAL;
 
+	if (!IS_ENABLED(CONFIG_KVM_SMM) &&
+	    (events->flags & KVM_VCPUEVENT_VALID_SMM) &&
+	    (events->smi.smm || events->smi.pending ||
+	     events->smi.smm_inside_nmi))
+		return -EINVAL;
+
+	if ((events->flags & KVM_VCPUEVENT_VALID_TRIPLE_FAULT) &&
+	    !vcpu->kvm->arch.triple_fault_event)
+		return -EINVAL;
+
 	process_nmi(vcpu);
 
 	/*
@@ -5707,11 +5717,6 @@ static int kvm_vcpu_ioctl_x86_set_vcpu_events(struct kvm_vcpu *vcpu,
 			else
 				vcpu->arch.hflags &= ~HF_SMM_INSIDE_NMI_MASK;
 		}
-
-#else
-		if (events->smi.smm || events->smi.pending ||
-		    events->smi.smm_inside_nmi)
-			return -EINVAL;
 #endif
 
 		if (lapic_in_kernel(vcpu)) {
@@ -5723,8 +5728,6 @@ static int kvm_vcpu_ioctl_x86_set_vcpu_events(struct kvm_vcpu *vcpu,
 	}
 
 	if (events->flags & KVM_VCPUEVENT_VALID_TRIPLE_FAULT) {
-		if (!vcpu->kvm->arch.triple_fault_event)
-			return -EINVAL;
 		if (events->triple_fault.pending)
 			kvm_make_request(KVM_REQ_TRIPLE_FAULT, vcpu);
 		else
-- 
2.48.1

