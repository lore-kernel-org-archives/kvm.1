Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595719;
	b=r03hlkApTdDDzGz/onnrndjIMDDmQoMUP4y2wmVn+eut10yqcNIUZ962Jc4BeIGwh4U0
	 KmBpKmlaHxCrss2rnC1wWaBzAS2ZbSatzLgDYc3m+wb0vnhEkELOlo4jhw6aHB5dkc8IS
	 GzEyCctF87h/ya08QnlpP/sssKl6eAhNpccgHHWZ+6djNyv+uQqfQmNIxO4QZPyH2Ctl4
	 fgR43WhT82oBMWVv6Um2qy/LDdovz93kX3UeV++V3bwKHXEZyV44/ojjb5EoGrfuhdDz+
	 z7KgE388JHSny4rJfE9R74zI6gClRY/G/Gti+0eNIDD9DVuj8z0OqLTwpx0ZOBMLjVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595719;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=pAjoBMJsJtGUBHKdrTbNy+UbuRu7q0R4lTEqJ41lxi8=;
	b=kinFc3CpKOvb5+yemR/pdSW+8IZ0ycS/LvaBT0kNM67XQsGUIIUNVqqBvU1yE1ny3Ff2
	 sVbEpkhYjzNg6MpqtYOCjGmnmGOCNCGvN1TrrJJljz7veKAufd8AibGe7hDFYpwZP9ivK
	 dKD81GQMOcWbLMXk6sdGZGLuNFi/kCUKdQpwGWekuq2T9S5brr2w+OtSlDuCtyjMaM4wX
	 sKwk+4dz6TPoaHdaDB+Nkjf/KRDLBSxklWvyQMHf+UL9y8b0x3ctKhhF9aRdjatF4lJ+Y
	 +B7Deq+X+ralddNS/ZyhHI7ZuVnDlSqluQ8laqg013rq77b4ifaoLuVe1CN0hMS2SAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b="k89AM//L";
	arc=none smtp.remote-ip=79.135.106.113
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch [79.135.106.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42323606A689;
	Sun,  6 Dec 2026 22:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42323606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=k89AM//L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796595716; x=1796854916;
	bh=pAjoBMJsJtGUBHKdrTbNy+UbuRu7q0R4lTEqJ41lxi8=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=k89AM//L/tr1Ta04D7EmqA8RIQbC2cWB1yMXSA8dYSA/6dkmDGcTo61vtjZyZ9HQ5
	 LVQvurSnT2VIg+DuJwm1DeklD0id5Mvh1CpkTLuIKbgA0lpc69QXAtBlwfXsFitIkf
	 foBK+hfBtALosEEc2pBTODSey6ccRMvUthfDyb691qEuL2ZUrQc3Z9EYcWCLc8wxgv
	 XFIAkValeQ+Rg76cnpWlCs30Q1a0bblQPwHuGAmLjtz1ZRXzQxnnnXKSb2y/B1/fb0
	 1Z+WsQVJKg+eOdF6+juGUqJl8dxu+K/2TZ+79uiWkqrk5RvEuVsGBNumwZQwG/kD9u
	 vv5OqU5c4n+eQ==
X-Pm-Submission-Id: 4jjKTY4Zp9z2ScNl
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Sun, 06 Dec 2026 23:21:17 +0100
Subject: [PATCH v2 03/10] KVM: VMX: Report shadow-stack accesses in EPT
 violations as PFERR_SS
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261206-nested-sss-v2-3-851d1ce6f418@reusswig.codes>
References: <20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes>
In-Reply-To: <20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Jon Kohler <jon@nutanix.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Chao Gao <chao.gao@intel.com>, Maxim Levitsky <mlevitsk@redhat.com>, 
 Vitaly Kuznetsov <vkuznets@redhat.com>, 
 Panayotis Katsaloulis <panayotis@panayotis.com>, 
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3114; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=y8QIa2TL8+xW39F6qHsp9jeqqhdec45Ahzz45zVlxOY=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrFd/pERFwpQF02RIU2fsPUk8Vdm+a9UUMrYXAp
 EeKuo6zW02JAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxXf6QAKCRBgbnKEZUxr
 gvqBD/9WvcoJ5tDOKlJMNnACpTh7U1Z/ko3xg2umE1ZcEz3abW7vjWYXKTbNiraa/plMKDsJOKa
 0FK7Izw0qOhnUfkcBBeQ8nPfqNH2YIq2tIlZR2VdknSn5QOdKR16W6Nu7HdPNZ/zkDuBAwvy76E
 AtCuHKZcRD8tkodrwQcA65GAwiuAUBEHBoktHITF5aYs+b0kHagpr77CMOC2nRwNloc+V8+q3cK
 V59x716Nz7sabb8rEv4I9xZfjvowX19HqR64rInPVLXiBATZibMOYz/1EhSeNCg5OndbLe/qaMs
 jqIgmyyqNxpf3aqY/UNwxrSd9XW8YN7Ho0a/MJohxJ+LMYJhjyyx+NIlJull53xKcynAnuQbF6n
 v9a5I09FoJuQCJEPyLtwlHOZ85y1uWdsF6g6+Rd00u6wGopjaTz7fUb3xTzvFQcmLEOzuWeNXoS
 P3l9vAtj9jX62oG6zZZzuVwfbw/VKG//aMUmxhfkud0LA9qn5P3OF10OTwiVgbyfet36or2d4+8
 XaHyEwJAaFUfMtJwPhhXZmdLWG5T2+FJEHBLuATJL6sy1wWZXI0MaW3LvjDrmYYa5r1pn2bAlrG
 MFgGYaOkeLtoyEG5oBVZKohWrho2MXSknhxSjrZmWNs2Np+akNY8g00lcVvVRCC/rS3UZvQgO0M
 9R7OC2Whv5RZMqg==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

Bit 13 of the exit qualification of an EPT violation is set if the
access was a shadow-stack access.  __vt_handle_ept_violation() does not
pass it on, so the MMU cannot tell shadow-stack accesses from ordinary
ones.  Translate it to PFERR_SS_MASK.  This is the VMX counterpart of
commit e90ab3669181 ("KVM: x86/mmu: Cope with the SS bit being set
in #NPF exit codes").  Update the comment in permission_fault(), which
said that EPT violations do not provide the SS bit.

No functional change on its own: permission_fault() ignores
PFERR_SS_MASK.  Supervisor shadow-stack control for nested EPT uses the
bit in a later patch.

Suggested-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 arch/x86/include/asm/vmx.h | 1 +
 arch/x86/kvm/mmu.h         | 7 ++++---
 arch/x86/kvm/vmx/common.h  | 3 +++
 3 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/x86/include/asm/vmx.h b/arch/x86/include/asm/vmx.h
index e49b836c7313..20e2ad19d65b 100644
--- a/arch/x86/include/asm/vmx.h
+++ b/arch/x86/include/asm/vmx.h
@@ -630,6 +630,7 @@ enum vm_entry_failure_code {
 #define EPT_VIOLATION_GVA_USER		BIT(9)
 #define EPT_VIOLATION_GVA_WRITABLE	BIT(10)
 #define EPT_VIOLATION_GVA_NX		BIT(11)
+#define EPT_VIOLATION_SHADOW_STACK	BIT(13)
 
 #define EPT_VIOLATION_RWX_TO_PROT(__epte) (((__epte) & VMX_EPT_RWX_MASK) << 3)
 #define EPT_VIOLATION_USER_EXEC_TO_PROT(__epte) (((__epte) & VMX_EPT_USER_EXECUTABLE_MASK) >> 4)
diff --git a/arch/x86/kvm/mmu.h b/arch/x86/kvm/mmu.h
index 2f0a6f2f5021..dda237a1ebd9 100644
--- a/arch/x86/kvm/mmu.h
+++ b/arch/x86/kvm/mmu.h
@@ -277,9 +277,10 @@ static inline u8 permission_fault(struct kvm_vcpu *vcpu, struct kvm_pagewalk *w,
 {
 	/*
 	 * Of the error codes that do not contribute to the index in
-	 * fmt->permissions, PK and SS are not supported by shadow paging
-	 * and also not provided to EPT violations, but SS *is* included
-	 * in the NPT exit code.  RSVD faults are handled elsewhere.
+	 * fmt->permissions, PK and SS are not supported by shadow paging.
+	 * SS is included in the NPT exit code and in EPT violations, where
+	 * only the nested EPT walker uses it for supervisor shadow-stack
+	 * control.  RSVD faults are handled elsewhere.
 	 */
 	unsigned int pfec = access & ~PFERR_SS_MASK;
 	if (WARN_ON_ONCE(pfec & ~(PFERR_PRESENT_MASK | PFERR_WRITE_MASK |
diff --git a/arch/x86/kvm/vmx/common.h b/arch/x86/kvm/vmx/common.h
index b2905335a2d2..eb60ba97074c 100644
--- a/arch/x86/kvm/vmx/common.h
+++ b/arch/x86/kvm/vmx/common.h
@@ -144,6 +144,9 @@ static inline int __vt_handle_ept_violation(struct kvm_vcpu *vcpu, gpa_t gpa,
 	/* Is it a fetch fault? */
 	error_code |= (exit_qualification & EPT_VIOLATION_ACC_INSTR)
 		      ? PFERR_FETCH_MASK : 0;
+	/* Is it a shadow-stack access? */
+	error_code |= (exit_qualification & EPT_VIOLATION_SHADOW_STACK)
+		      ? PFERR_SS_MASK : 0;
 	/* ept page table entry is present?  */
 	error_code |= (exit_qualification &
 		       (EPT_VIOLATION_PROT_MASK & ~EPT_VIOLATION_PROT_USER_EXEC))

-- 
2.53.0

