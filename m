Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192087;
	b=CEY93JN7pDFNlGsjxQgsbrwZcVXRR28ej796jJxxZsQEhtgjE6E4lBkC1BVPcyDkY61C
	 kcQrzommOCwm9EytxhpXfwggzsJM4aKCqJ/AgZAteUVUXd0HL2Knhn+mOKUFJ+cjY13LS
	 png1v/HWZcLOE76HsSoZ8ElSHz3VvUWbvjFn1uI2VaoNyiJKJEW0amek/uwEDoCR7Ut8f
	 18s8cGDxikJGapcamG9Ndx86fLdlB9dYtnSceLLiKEgZvV/OlVcAjFPbT5BVq0B754xvA
	 uvU2G4iI17AHZXPzFOf3WsZvVPU7+ac1BCfQANcOtrBEPcqfE3sy06I4orVsI+fLhAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192087;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=l+Or9FeGTP/q0wdbtZ3FILevrxFpFRb5Jnet1q8j+8w=;
	b=sVRmui/X47z2WMSRDCzwcasUPD6+MBCraeV5ILIsfNBVBHpl0P+4K3PezRD7fxuqs+KR
	 YJoqk2B5oSYs8cJJ7OUPlJt7MAHKRtv3TzzE9DvGAQR05OvmoD1A1X4kWB2V6xZoKAnvR
	 pjQ0d/B4ztT0GDvHBg6z8FgRDGrOpCzFhG48SgNwlB/sxJGTkqdRSVaYV0FBKBDl+CdnF
	 z93pyyp5J1sGP81Whe3Ud+kW6/IBkKhYnpm+E/otsr7lLpDs2KAumRWnj5tT7tCVtQWvz
	 mIIj8Kn6AanNmKMHsv0LkhQCS2xTRfcc15HtiLXMT1EUznFIeQQQxdJ8E2YNwHeYW/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=Aca6VzRX;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5005C606A31A;
	Fri, 25 Dec 2026 09:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5005C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=Aca6VzRX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=l+Or9FeGTP/q0wdbtZ3FILevrxFpFRb5Jnet1q8j+8w=; b=Aca6VzRX4jku4HA2shhm1jtTCq
	j5yKSeB26yxyOppJlz+FWOeEcd+sRwnlr7Ld0+csjZeLRydU9Vd9O2OO1CXSoWdaoeFMJNoui7L4M
	Ru7xh06tjTCr1wIh2NHi31vdfWugJT+rkNfeomZ4oRv4IcUlBEEF+CfO61BciONGqDFNcVsvKEcac
	Oc5Q7GTvdLw5k+pbISPRO1SS1J8BYvbqe9Tv7FWpLBzXFnHVB4lUX2WtKvmCc/laNgmRBN9eBRk9u
	Po3dM1UQ4nyvtMcg74w1LbOqPEEOcZGu1CSLHLLsWVvKX0UqscPheqbBrLduOUjsTakwTjraap3yT
	7UpLhYeQ==;
Received: from mailer.gwdg.de ([134.76.10.26]:38944)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1u7-009asc-1D;
	Fri, 25 Dec 2026 10:48:03 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1u7-00000000MML-1N5U;
	Fri, 25 Dec 2026 10:48:03 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 25 Dec
 2026 10:48:02 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <shuah@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 1/3] KVM: nVMX: Don't WARN if emulating a write for L2 fills L1's PML buffer
Date: Fri, 25 Dec 2026 10:47:49 +0100
Message-ID: <20261225094751.4022948-2-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225094751.4022948-1-amirmohammad.eftekhar@cispa.de>
References: <20261225094751.4022948-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-FMZ-05.um.gwdg.de (10.108.142.64) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Only sanity check that a nested PML-full exit stems from an EPT Violation
if the fault came from hardware.  KVM also walks L1's EPT when it emulates
an instruction for L2, and logs the page in L1's PML buffer just the same
if the write has to set the dirty bit.  If the buffer is full at that
point, the last VM-Exit wasn't an EPT Violation, but e.g. due to the INS
that KVM is emulating, and the WARN fires:

  WARNING: vmx/nested.c:447 at nested_ept_inject_page_fault+0x661/0x7e0 [kvm_intel]
  Call Trace:
   __kvm_inject_emulated_page_fault+0x141/0x1f0 [kvm]
   inject_emulated_exception+0x190/0x220 [kvm]
   x86_emulate_instruction+0x16ea/0x1c10 [kvm]
   complete_emulated_pio+0x110/0x1f0 [kvm]
   kvm_arch_vcpu_ioctl_run+0x1ae7/0x1f60 [kvm]

All it takes is an L1 that uses PML and lets L2 access an I/O port or a
device that KVM or userspace emulates.  Xen does the former while it live
migrates a guest, as it doesn't intercept port 0x80.

PML-full is the right thing to report to L1 in this case, too, but don't
take the "NMI unblocking due to IRET" bit from the exit qualification of
the unrelated VM-Exit.

Fixes: 23ffe4bbf807 ("KVM: nVMX: Add a sanity check that nested PML Full stems from EPT Violations")
Cc: stable@vger.kernel.org
---
 arch/x86/kvm/vmx/nested.c | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index d0e09d59c416f..05a2272ebc523 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -437,21 +437,26 @@ static void nested_ept_inject_page_fault(struct kvm_vcpu *vcpu,
 		vmx->nested.pml_full = false;
 
 		/*
-		 * It should be impossible to trigger a nested PML Full VM-Exit
-		 * for anything other than an EPT Violation from L2.  KVM *can*
-		 * trigger nEPT page fault injection in response to an EPT
-		 * Misconfig, e.g. if the MMIO SPTE was stale and L1's EPT
-		 * tables also changed, but KVM should not treat EPT Misconfig
-		 * VM-Exits as writes.
-		 */
-		WARN_ON_ONCE(vmx->vt.exit_reason.basic != EXIT_REASON_EPT_VIOLATION);
-
-		/*
+		 * If the fault came from hardware, the VM-Exit from L2 must
+		 * have been an EPT Violation.  KVM *can* trigger nEPT page
+		 * fault injection in response to an EPT Misconfig, e.g. if the
+		 * MMIO SPTE was stale and L1's EPT tables also changed, but KVM
+		 * should not treat EPT Misconfig VM-Exits as writes.
+		 *
 		 * PML Full and EPT Violation VM-Exits both use bit 12 to report
 		 * "NMI unblocking due to IRET", i.e. the bit can be propagated
 		 * as-is from the original EXIT_QUALIFICATION.
+		 *
+		 * If KVM hit the full log while emulating an instruction for
+		 * L2, e.g. INS, then L2 exited for some other reason and
+		 * EXIT_QUALIFICATION has nothing to do with the fault.
 		 */
-		exit_qualification = vt_get_exit_qual(vcpu) & INTR_INFO_UNBLOCK_NMI;
+		if (from_hardware) {
+			WARN_ON_ONCE(vmx->vt.exit_reason.basic != EXIT_REASON_EPT_VIOLATION);
+			exit_qualification = vt_get_exit_qual(vcpu) & INTR_INFO_UNBLOCK_NMI;
+		} else {
+			exit_qualification = 0;
+		}
 	} else {
 		if (fault->error_code & PFERR_RSVD_MASK) {
 			vm_exit_reason = EXIT_REASON_EPT_MISCONFIG;
-- 
2.34.1

