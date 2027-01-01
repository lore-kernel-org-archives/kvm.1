Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835408;
	b=iaqXDcX9g51XHNiVgU3M53UrYBPrQkcmJNZZqoBVUx+MCG0NYKKQNSeXWzFl/V/22C0u
	 efzYpNPPCODHi99q28iIRcQYVU3YyeQ72C9H72PxoDv3H16iDaGZ5A0x/c8cX5cZzPe/N
	 0+LId17DxmP78YyZ61/qYUNMrBG8giwWvaUtuWHSASFmeIaSyFz3TMZif9ZwpRgOismkX
	 6PFEM10tPJcDgyLGwasFWlGwP2s9Wv/9zjEKyT29v2QN0WHJTBD2MZOtqQmOlKVOtxwNM
	 f/gNskBy2MFvXJdETx7oaYfdFKh2X5BC+tRVcRu7Equgzy4UnFDEOLLT60uSwcvqw2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835408;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=G1GrFni4DjkO7D7Uu1SckhidtdZoXHvi5FA6diwSM1E=;
	b=O4Rd+iXSLZNjmbz1F07ztc+PWPvZ9/eZXoj79s9Ad28O73FXJYB2ciTUWxwstIoWNk7h
	 qixBwQSx85eC9omp4h3PknDa6wSykYRajWWrhCYsXsprl/sOrisAJhE8mnK9as0LTycxu
	 R9AiCLxl6XsMVEsOpppegSJiSE13/9tE5gr7BNE1x0fE4aQ3eEO8a+LoVZyfq/HLfPDkD
	 pZlOPjkBG8jDAebp/wnfnB6VfyQ1VQfDbvMWpTbwmjgi2WWwX2v+iR3Yx0z2K59TTOO5+
	 1+ve2mhbsWCgjtmyJpD0+rBDXWsRYKsEWtE266IxGd+EKwZRphAsRzEF/u3yLw783Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=f2r0xNz2;
	arc=none smtp.remote-ip=109.224.244.107
Received: from mail-244107.protonmail.ch (mail-244107.protonmail.ch [109.224.244.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58666606A686;
	Fri,  1 Jan 2027 20:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58666606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=f2r0xNz2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1798835405; x=1799094605;
	bh=G1GrFni4DjkO7D7Uu1SckhidtdZoXHvi5FA6diwSM1E=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=f2r0xNz2FCa34a+NmJN4jOdLVJu0r6EjWHUOMp9KbNbawSF7PJZ+lj6bhx3Wktecr
	 rgfc567rXaziRNVGGs1R4UHIJ10ruX7htLgxeBwXuhaNhcFE/h+9TmxiWjCGMoDHdL
	 xcxQP5aQ/Xpipw/W8okJOjLSvn0Lo4RtcZnEeJxSrOmGKgdJ7GvuOLMLWNc67bAZNu
	 qKkHGU6yDSa10Jt/yOeb7+Uu4av9LlpBD0v1fQkIvkx926SwmnPPt33bCts/6np8vS
	 0qeR6OHlM8bfdoUIJDcS8Ju+Mr8ZchELVBuqmmTxa44bhIfgk7N4QSBDdKVTfeHvIj
	 WwecH/60INroQ==
X-Pm-Submission-Id: 4k1FmV42vNz1DDLh
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 01 Jan 2027 21:29:04 +0100
Subject: [PATCH v3 05/12] KVM: VMX: Report shadow-stack accesses in EPT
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
Message-Id: <20270101-nested-sss-v3-5-ec62e7267cd1@reusswig.codes>
References: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
In-Reply-To: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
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
 Nathan Sawyer <nathan@nathan2.com>, 
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3105; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=jxN5txJ+5WHew7aPUU/Tzuz4GXWP4Q4Fr3CHu1RGtdM=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrOAy0FTFUP7HyceJnWS73SI4rzyeknf8qKNg1L
 4vGpznyy8GJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCazgMtAAKCRBgbnKEZUxr
 gsweD/944rCYdVxVeHUF4xkjN1buOf+to7FeTeamNdBXw8MF6E2OEaMrq7kcbgCqXJ9WO1ZycFe
 /3aNQubEXsVT5/G8xUtJOJFx0qrtSpZK/Z9Ow49QbetMLLlx4Zq5lELk0IsR7c9N7k9dREsD+us
 zESWr7MbAKbjNdppVN/4IsJwHOcRIk++xA3rB8qtzECWNyK47SI/8hv51lEAeiPBBatbvr13cCh
 irTZRuSvsVKWp0g8+088UVqsy3wYXTI3Pa1z4zIy+cpxnwn4AbYrQyUfooWd69gLX0KN9hMb2OL
 0GXXUS9oOpe4XuPy7fzg69uLtcoH9kCdd7RuJXqYoUsL5brPosppG0hSUP6vWFrfDQ+7UZlOFCN
 HoBDNG5deykhp5bsMQC5INFungq/wZE//4dHjkW0M+r/S7+/8Xew9hCECOREd5OSa2mvTwf3CMj
 5UQ+NvU9mCQ34XIXJYOV5de+2MU80yuB3AvPS3d3ihgJSQRzRZfgpkxjb3I9wRXpJMz339J0PWi
 dfcbkXV/aW0SUrlGzbe0rQuUWfabeheHcJb9YegPTEmNFBWQLcbTOw1bnjo6SFTGPK0qDV2cbp1
 LZJDMbEVn5K6k/Qkn2KHjNbJxtzqQdwQMkKoxZ1W+pGYGZxgv+AFMkCdfSIXkCud9njqac2PCyM
 7PVWlC9hqKzVSyw==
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
Tested-by: Panayotis Katsaloulis <panayotis@panayotis.com>
Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 arch/x86/include/asm/vmx.h | 1 +
 arch/x86/kvm/mmu.h         | 6 +++---
 arch/x86/kvm/vmx/common.h  | 3 +++
 3 files changed, 7 insertions(+), 3 deletions(-)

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
index 9575334c6b6d..0da0964b5fb4 100644
--- a/arch/x86/kvm/mmu.h
+++ b/arch/x86/kvm/mmu.h
@@ -294,9 +294,9 @@ static inline u8 permission_fault(struct kvm_vcpu *vcpu, struct kvm_pagewalk *w,
 {
 	/*
 	 * Of the error codes that do not contribute to the index in
-	 * fmt->permissions, PK and SS are not supported by shadow paging
-	 * and also not provided to EPT violations, but SS *is* included
-	 * in the NPT exit code.  RSVD faults are handled elsewhere.
+	 * fmt->permissions, PK and SS are not supported by shadow paging.
+	 * The NPT exit code and EPT violations can include SS, which is
+	 * ignored here.  RSVD faults are handled elsewhere.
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

