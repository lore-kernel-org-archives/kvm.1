Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722177;
	b=yFJgxL6lS54sqSmf9gvLC0hQlYA/SJKjzWGeD0QACnOiB8xK1X2T5jwf9d9tNT/3j4DQ
	 g0w+H8oVp0riXFNPpdXMT1TDtz4eZwCWMa2GuuEeQQHJC9pJpGrShgdWE5YI92wYaRgYQ
	 qigEvCRpwwYfDCjMDgLElmBqGFxnt/MCHghu/S+tmBe25tp0rb7AKN549oNHcYZcb/LVo
	 /8PVi3IEwTSGU8OCd4gCcF/SqtfIhyrtIXdNShz8EwiMLwiChv5cxBTjaQNo/q9JPWGVw
	 gB7YcfO6AVGns0SITkPsowkVS1ZRWPAnSpSFZppmDRquPbYoyWrYZ7Wsrlav3CywUjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722177;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=9AUf+cR86KufH9sjmoNaxwQw7kN/lKtAHKUd1W1rdgo=;
	b=FnYHqcSBqB7RciXF0/NCmdXY67UShNkIGImmWnkhpr59c0eyA5Go4Gj46pKV0xqtyjZX
	 avPTm3JtAC9aUrqR2UVeYyUpyXUBOHBqCEwTRl9prunsJ/5A1VT2DRJrQEsEGGoSi1wOh
	 pdyTEmvWjBs6ZZ+Ct35c4ukNfAWscnB/HxEv46vmlJdCFVq2JOfp3Vkq7pBtc2e4jCqJ9
	 5dwPHEhMKu62gHFWkJY/qFpgRTuTG/MlyGhBgim7GhezPkdWStNS9/L26PNvBit6FRjeR
	 aWkBpuFw9w6ZGNxTgEkpSrS29v6rQehKtoewIV2F3KiKOxFHaF9IskbUUHes/pwusKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=nEQq7rfL;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A389606A32F;
	Sat, 19 Dec 2026 23:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A389606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=nEQq7rfL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=9AUf+cR86KufH9sjmoNaxwQw7kN/lKtAHKUd1W1rdgo=; b=nEQq7rfL7oIs+p6YwuM6ziDU+i
	rWB78OqhvqtAbSfXqmqM/0juYDp2PGx1+sEFW80sc3E4o5coI/PforvuWuplP49xzwdHTZ0MtrQtt
	VT5w7ngbILKzBE6KuUVt0UMd3sMusgeZNLK6K24L3GRP3rvE9IITje8uaJR/t2tX+WbjEF75gPdY3
	1IPu2A7j+CBZQ3vm+B505neYlZl/CcAALjnzjyKzxqDMrVq1gZOLEvK5BK74aSEWmegkq/2t3RSs6
	orfNTijeBKNyHaJ13GBDAauSaUGi6e0pkm/KvEKmPX945xbUbav21/+Ksrt/AetMrQrqGYy5AEwk2
	y1B0HDAQ==;
Received: from mailer.gwdg.de ([134.76.10.26]:32879)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xf3eu-007cz3-00;
	Sun, 20 Dec 2026 00:16:12 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xf3et-00000000MB0-42iB;
	Sun, 20 Dec 2026 00:16:11 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Sun, 20 Dec
 2026 00:16:05 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH v2 1/2] KVM: nVMX: Check SS.DPL and the injected event on nested VM-Entry into HLT
Date: Sun, 20 Dec 2026 00:15:53 +0100
Message-ID: <20261219231554.307810-2-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219231554.307810-1-amirmohammad.eftekhar@cispa.de>
References: <20261219231554.307810-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-GWD-04.um.gwdg.de (10.108.142.57) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

The SDM's checks on guest non-register state include two for the HLT
activity state that KVM doesn't do:

  "The activity-state field must not indicate the HLT state if the DPL
   (bits 6:5) in the access-rights field for SS is not 0."

  With a valid VM-entry interruption-information field, "HLT. The only
  events allowed are ... external interrupt or non-maskable interrupt
  (NMI) ... hardware exception and vector 1 (debug exception) or vector
  18 (machine-check exception) ... other event and vector 0 (pending MTF
  VM exit)."

KVM accepts both.  With SS.DPL=3, L2 ends up in HLT at CPL3.  With e.g.
an injected #UD, KVM skips the halt because an event is being injected,
and delivers the #UD to an active L2.  Hardware fails both entries with
"VM-entry failure due to invalid guest state".

Do the checks only when a nested run is pending.  When userspace
restores a vCPU that already went through the VM-Entry, vmcs12 holds the
activity state the vCPU reached afterwards, while the valid bit of
vm_entry_intr_info_field is only cleared on VM-Exit.  E.g. if L1 injects
an exception into an active L2 that then executes HLT, which L1 doesn't
intercept, KVM_GET_NESTED_STATE reports HLT together with the delivered
exception, and rejecting that would break migration.  The EFER checks in
nested_vmx_check_guest_state() are skipped in that case for the same
reason.

These go along with the checks added by "KVM: nVMX: Reject nested
VM-entry in a non-active state blocked by STI/MOV-SS" and "KVM: nVMX:
Reject nested VM-entry in wait-for-SIPI with a pending event injection".

Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 arch/x86/kvm/vmx/nested.c | 35 +++++++++++++++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index ff677ff64108..2f66dc8484e4 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3253,7 +3253,8 @@ static int nested_vmx_check_vmcs_link_ptr(struct kvm_vcpu *vcpu,
 /*
  * Checks related to Guest Non-register State
  */
-static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
+static int nested_check_guest_non_reg_state(struct kvm_vcpu *vcpu,
+					    struct vmcs12 *vmcs12)
 {
 	if (CC(vmcs12->guest_activity_state != GUEST_ACTIVITY_ACTIVE &&
 	       vmcs12->guest_activity_state != GUEST_ACTIVITY_HLT &&
@@ -3269,6 +3270,36 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
 	    CC(vmcs12->vm_entry_intr_info_field & INTR_INFO_VALID_MASK))
 		return -EINVAL;
 
+	/*
+	 * The HLT checks are on the state loaded by VM-Entry.  Skip them when
+	 * restoring a vCPU that already completed the VM-Entry: vmcs12 then
+	 * holds the activity state the vCPU reached later, e.g. HLT executed by
+	 * L2 and handled by L0, next to the already delivered event, as the
+	 * valid bit in vm_entry_intr_info_field is cleared only on VM-Exit.
+	 */
+	if (vcpu->arch.nested_run_pending &&
+	    vmcs12->guest_activity_state == GUEST_ACTIVITY_HLT) {
+		u32 intr_info = vmcs12->vm_entry_intr_info_field;
+		u32 type = intr_info & INTR_INFO_INTR_TYPE_MASK;
+		u8 vector = intr_info & INTR_INFO_VECTOR_MASK;
+
+		/* HLT requires CPL0, i.e. SS.DPL must be 0. */
+		if (CC(VMX_AR_DPL(vmcs12->guest_ss_ar_bytes)))
+			return -EINVAL;
+
+		/*
+		 * The only events that can be injected into HLT are external
+		 * interrupts, NMIs, #DB, #MC and the pending MTF VM-Exit.
+		 */
+		if (CC((intr_info & INTR_INFO_VALID_MASK) &&
+		       type != INTR_TYPE_EXT_INTR &&
+		       type != INTR_TYPE_NMI_INTR &&
+		       !(type == INTR_TYPE_HARD_EXCEPTION &&
+			 (vector == DB_VECTOR || vector == MC_VECTOR)) &&
+		       !(type == INTR_TYPE_OTHER_EVENT && vector == 0)))
+			return -EINVAL;
+	}
+
 	return 0;
 }
 
@@ -3368,7 +3399,7 @@ static int nested_vmx_check_guest_state(struct kvm_vcpu *vcpu,
 			return -EINVAL;
 	}
 
-	if (nested_check_guest_non_reg_state(vmcs12))
+	if (nested_check_guest_non_reg_state(vcpu, vmcs12))
 		return -EINVAL;
 
 	return 0;
-- 
2.34.1

