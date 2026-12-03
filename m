Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341789;
	b=BZxl9Q02Hpu+4QRtJ3v/yA3OGus5+LCO5Z+d+t4HktQbidsUic2cqY5BVQ9XyoORGIF9
	 8AhAMi9homJV59PzkSvaaOT04As/86stgvt3aGyznngZYzWJgbLhTS02Ol56mJ24jJhnM
	 EzBrPHlO8QL39LiwgiqmvYgT9lpc5aM3J2F1rL9lo/846L1rlSd/EfQVRzOd8zCE7XEjD
	 fzNqbjjOcPPTjKmtsktjjdoCDtrLvX2cq+ef0QHFiDL488I0jg7fGghkAiYo/LqfFKCNy
	 EwV7AupB0LWSn4P3ifXv3GyGn6U7RwFIJqPhj72Xbk0dTu1gdaLYtcR+Ytwxg+hNJMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341789;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=gCBpH6bgkGV5pN0yDNpv0O8yreYUCmGTbo+a5PaYVr8=;
	b=JCohYj1GcIeTFLAht2U0bir/p9g9w9Yfn5TXE3ZBdcmWg38kA0Pu5Wrrt+m+BzNZXTcF
	 lbIsMNTexD1N7JzD1xf0CxxjWPI+ut1uOLGux1mf/3hO1Nyj/rp9iDDjmOfIknH2I85hG
	 ugfuTG9VV2bHUi6bzQHmIb28G12+Qw3SLdGe3emf/GeUHEnEhSPIxuC0gyq5C1Xj/LaXV
	 gI4+Xvp/H3S0a2APrRmjBOlNsS7QhZ4SUKuEUfAIm+3q/MVtVljpZMCA8wQJWnCVsnqOc
	 yzQeKHmWSFIjqtDeepzZ6MBJw9KFcPeGTaeU8HrA8OxpVPxyNK6CgDRnzEb1sJj6E1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=UW37pGcY;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1750C606A332;
	Thu,  3 Dec 2026 23:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1750C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=UW37pGcY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796341784; x=1796600984;
	bh=gCBpH6bgkGV5pN0yDNpv0O8yreYUCmGTbo+a5PaYVr8=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=UW37pGcY7pyPvi/ehBOqi0aedAG9LUBeylk5x3zVGNtoHmoLgou7oqzQj3XonVLDT
	 UuPt8R7FfP8N/bXfJ51/8hT75rZaYXio9wsOcBfFVKDLYcTB89hJFcuZHFwP+aLsEn
	 8azDhpRIz/D+efJyih60lbdVWSFN95lhdun/XKcUC3gbJjGNMXvi52cHdn2hm+lMU+
	 y+Pp/PyAMfElouQ3oAUpNAZd/2UNTWD7XRf+1IUVAO7x97gIZsEMsNEsof4s5KqPyQ
	 QIoZ/AE4fcwXCANixuQ6XiNlr3YfvSTY0vlMLlByWduTdeGUj/YxxATYSI+HL6OyzC
	 u34ydO43BRZYg==
X-Pm-Submission-Id: 4jgWZH3hc4z2ScP2
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 04 Dec 2026 00:49:16 +0100
Subject: [PATCH 03/10] KVM: VMX: Report shadow-stack accesses in EPT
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
Message-Id: <20261204-nested-sss-v1-3-57de06f58b2b@reusswig.codes>
References: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes>
In-Reply-To: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2045; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=DQdRhTuk/ebPcTLz8wdWsQFlbOuosIj88fo7w7ERBkI=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrEgAKNaXC8LB18z2KJk8M6HgNbSfOlg4vt6ilU
 gNYhuSBwA+JAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxIACgAKCRBgbnKEZUxr
 gmCiD/wPDicApWdUfbWKhK23kMfCwX4Ew29JLxy+N54uSiFSB/Wx7NjASvchAJPLKcVNt3/SpoC
 AoNlxRE5o53CJLuKog0ILZUd+a0K0DUq3nXWMpdHs3v8HG3ngqW409f5kCxmDNKR/oi6aM8iWej
 9UH77eFknXqN50wtN/fMhkt4EVodOBxWHhn9UcXrhsrIe1V4CRoIrMRWWOpij+n0dtrc/+bDngp
 bqI7SIA4el8zl/K+iR/w8Z1N/FW/ZTH6Saz3PWPZPP+hwUWd/T86XCpRgB2rQsLa4Sfp70f3Td7
 qgGWgG5VxF4F3Zc5UJwJJUzSjvTlQlflhcJMykQoR8AIy6T26hFBaeJ8GsLZYiAsMzqXcYjGiWF
 JGJ7/rvWHpR+znVr4poqKU7e7grAKbxbBY/6CBhvPds2j1PcajJ8p7mEDHZ2VXws0AxR4TYLYDS
 ajFVrmWTZUyQRXGG0xPa7Be8P+eqQSOQb1EDeNijZJnwb+VFRoljwhKJCyYeKBxRi5/hD590TwY
 nHh5gsky9/QK740jCB9YAHV8urAxf0sXRlOaXYZDV/QMCQ6KvE31G2imPwS9HtGIaWcTJ0Mfxs3
 8juKiJOK5mBiO0bcJdx3lcj7FZceanHsdtDKDOL7a+fZ+zeEWzLK0/OLFvq4U7OUgH2gdc6dmGx
 h6I1B616+ebA/BQ==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

Bit 13 of the exit qualification of an EPT violation is set if the
access was a shadow-stack access.  __vt_handle_ept_violation() does not
pass it on, so the MMU cannot tell shadow-stack accesses from ordinary
ones.  Translate it to PFERR_SS_MASK.  This is the VMX counterpart of
commit e90ab3669181 ("KVM: x86/mmu: Cope with the SS bit being set
in #NPF exit codes").

No functional change on its own: permission_fault() ignores
PFERR_SS_MASK.  Supervisor shadow-stack control for nested EPT uses the
bit in a later patch.

Suggested-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 arch/x86/include/asm/vmx.h | 1 +
 arch/x86/kvm/vmx/common.h  | 3 +++
 2 files changed, 4 insertions(+)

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

