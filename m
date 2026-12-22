Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937614;
	b=x9oNGhWTMONwNbgWC9HvKPTYP1A6JKBgw98vqgwh0ucz492VebkkXKNw4GXtydpec86s
	 4LYMsQWhYrYrNDUY7YeOPLX/lILXBPGgyzyQ+odNq2SqFm4J4PsAFu3ssH4t/HXTQw1FZ
	 Or1dbw3xCG0gJKzWvrH8eZ58bU+h6wD6c0mkqRrxdaiEubKs52rZCPpofrGphcKRDV+aP
	 kSWbZ9nfJGx1RbI/+6ccmZtNTHB1x+tBTS+RYO9CjplS3+RXwZ49yV3B0CcskCrtD4ZD6
	 TAAtxLaat5Dy3Yvz9YFfH3atobS1HhWyG/DlfxJdKoxmVBbD75UWgdUQCWzF9mYzSwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937614;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=V2cx8GAE/t2DU5eRqxEwD1Az5fCaUBbPzOXMYJLAThE=;
	b=MR7Y8z+QrV4+SXUa75XcV8SEMm+PDi4gRtCU8Fw4o+RTk7Wnl4IiayNAbu+/GtCe1n7T
	 H5Mri03Xx05skDJIxeatyqnOyWT/xy/rRCVVyYumqR84pCYs9F6g+aDDBhL4Z9prpPRum
	 y93XxNJ6eoXUTGX2t9gUxAQg320EhNHZyi8g/Iv04KRU6UtsnJtgr1HXsDAO83FCVQMoU
	 lgEfqwqAT7eeMp4ZkD5Sgd9zn+kEDKT0a7LZFBkQYtiewMusw9hWOJLYdVpdefyiK2y9n
	 t63MFhnkUBSBUyLfg5SrwKX7riSn+zfjCrvIktRaaizqAvt9zl85iQIJarunJ3M+srg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=d0ny8CI3;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002AE606A680;
	Tue, 22 Dec 2026 11:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 002AE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=d0ny8CI3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=V2cx8GAE/t2DU5eRqxEwD1Az5fCaUBbPzOXMYJLAThE=; b=d0ny8CI3mi4rbOSRH9zMCZumAi
	TabjNn8UjAcldjf+qxMvW4AsX/dXv8kUKj8dGxrqFDKBclqBKy+zjlw1p56ce8k3qYETa95KXBi0L
	vCuzsj7KuEyXbv1glLbaOnvdeZGfmXZSncZfq8KRJP0H079ec7VRaJ3G/0g3HdEENcH7w8n/qdbkS
	xjVACeL/BDcqWdp4Z20hPkhGl2dcRixs8rEroljpfadz0fqciZRGIUpcXqENs1hAFMYtAypdzKuwJ
	0vXwClkB6n5LJpzij3tJIV2XWV4V68nPeLLY/NeNNb5yDHNMVPjwh/WbUvDUw1DRUmUVihhOl1nYS
	XJWlhqKg==;
Received: from mailer.gwdg.de ([134.76.10.26]:46792)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xfxhi-008j0g-2V;
	Tue, 22 Dec 2026 12:06:50 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xfxhi-00000000B7H-2yBX;
	Tue, 22 Dec 2026 12:06:50 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 12:06:45 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <mlevitsk@redhat.com>,
	<santosh.shukla@amd.com>, <yosry@kernel.org>, <jmattson@google.com>,
	<amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>
Subject: [PATCH 1/2] KVM: x86: Re-evaluate pending NMIs when entering SMM
Date: Tue, 22 Dec 2026 12:06:32 +0100
Message-ID: <20261222110633.2410650-2-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222110633.2410650-1-amirmohammad.eftekhar@cispa.de>
References: <20261222110633.2410650-1-amirmohammad.eftekhar@cispa.de>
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
Content-Type: text/plain
X-ClientProxiedBy: mbx19-gwd-02.um.gwdg.de (10.108.142.51) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

KVM allows two NMIs to be pending while NMIs aren't blocked.  With vNMI,
one of them sits in V_NMI_PENDING and the other in
vcpu->arch.nmi_pending.  If an SMI is pending at the same time it gets
injected first, and enter_smm() blocks NMIs while both are still
pending.  On the next pass KVM can't move the software NMI into
V_NMI_PENDING, so it requests an NMI window with NMIs blocked and hits
the WARN in svm_enable_nmi_window().  After RSM the guest takes both
NMIs, even though only one can stay pending while NMIs are blocked.

A guest can get there with an SMI IPI and two NMI IPIs to a halted vCPU,
and userspace with KVM_NMI and KVM_SMI.

process_nmi() already limits pending NMIs to what the blocking state
allows, including a pending vNMI, but it only runs on KVM_REQ_NMI.  Make
that request after blocking NMIs on SMM entry.

Fixes: fa4c027a7956 ("KVM: x86: Add support for SVM's Virtual NMI")
Cc: stable@vger.kernel.org
Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 arch/x86/kvm/smm.c |   15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/smm.c b/arch/x86/kvm/smm.c
index 656a38d..ab8da0a 100644
--- a/arch/x86/kvm/smm.c
+++ b/arch/x86/kvm/smm.c
@@ -310,11 +310,22 @@ void enter_smm(struct kvm_vcpu *vcpu)
 	if (kvm_vcpu_write_guest(vcpu, vcpu->arch.smbase + 0xfe00, &smram, sizeof(smram)))
 		goto error;
 
-	if (kvm_x86_call(get_nmi_mask)(vcpu))
+	if (kvm_x86_call(get_nmi_mask)(vcpu)) {
 		vcpu->arch.hflags |= HF_SMM_INSIDE_NMI_MASK;
-	else
+	} else {
 		kvm_x86_call(set_nmi_mask)(vcpu, true);
 
+		/*
+		 * NMIs are now blocked, re-evaluate pending NMIs against the
+		 * new blocking state so that at most one NMI stays pending.
+		 * KVM allows two NMIs to be pending while NMIs are unblocked,
+		 * e.g. one in hardware via vNMI and one in software, and if the
+		 * SMI won the race, KVM would otherwise request an NMI window
+		 * with NMIs blocked.
+		 */
+		kvm_make_request(KVM_REQ_NMI, vcpu);
+	}
+
 	kvm_set_rflags(vcpu, X86_EFLAGS_FIXED);
 	kvm_rip_write(vcpu, 0x8000);
 
-- 
2.47.3
