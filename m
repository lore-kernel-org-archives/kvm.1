Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341792;
	b=QHvaJN6Q6OlK1DDIXZr27lbYAB5YRXAMozZwyq5r+pfHZenUUYnNlfvkeqCpzdFVkVNH
	 MxCec8UAnL/hKv1tM07DXAil8nIhdmV7cY8zqIwJYUhhUvl3YieMaR3TSZfXQcwKMKDcf
	 HWDZ83e/uEXSCvJmC6fPfWP/m7obxHcn/O7r3QWH9c5jA4oZpZ+v2YKO/bfEb1wVAc8zw
	 OWxHfwm9YHLeKHAkzlqX8rEE+UrSrJMV/CHoEREcXXH3+7OI0dddcnNKArLT0Fx45JDwd
	 8oBKiYtwI1l0EHSe7tAc/FQmWOboSaNhSEPY5vf/uYcTToVSYwRSV3xCp3RN7z6TXrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341792;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=K99ESXoaS7releSUQi9i7+FOnqtojWYiR75zsug/AJo=;
	b=jZBXjkJA9tp9O60ReE9+l1IsDLIWBzoOcHajqHZmNYsbr9ltQnR7FMOj5WttuFmcLVm+
	 VSu874ImyroNyqr2RwDj8udx5fQiShQqnv2Tuws1sFUZtNFU3o0udPLpK2OdOjWa+37ki
	 /uWKhre1CH1FQ6b8zH3rOUtbjC9nhuAvtAZQBwm0mCiOWbEQfWTrRQUpuKgfn7Iofqg2u
	 /mKnSChVxpiJNdKgH7Ei4ddas+4acvTWRt61F7qGO+gTBm+/a3JU98GfLJPzVw698pDet
	 WsyjBgNo/TmmYrpEMLinYuj+xEkY6QHoeHQO0cpOKbhAHCTqM/QNIHrFXX0Pdqa338A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=qO9SjIN8;
	arc=none smtp.remote-ip=109.224.244.108
Received: from mail-244108.protonmail.ch (mail-244108.protonmail.ch [109.224.244.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D9360A2604;
	Thu,  3 Dec 2026 23:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D9360A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=qO9SjIN8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796341789; x=1796600989;
	bh=K99ESXoaS7releSUQi9i7+FOnqtojWYiR75zsug/AJo=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=qO9SjIN8yopKfv9uUcDPcq3AXx6bVYM8O3y0eEuc0iqP89B4j9PPFJpmD44Ni2W8M
	 ngxoNiQBzC8Jqb58OeDebO3l9cI5axRnP1CWbCcrJE8neO2FMu48WkJ68InyQ+vO3b
	 H59Tf24BtkvUIZBWNRnx5S7CYFSN1vMaA7W+Z80oP+Lz0Zi2vcYKDBRiXT02p3TkZ7
	 d8HXFQUdiBBRvV1TTwCzg+rX08o2d6Qssx2gCc0448fgz9mq9I5GuoHHlJz70qn5v+
	 Q18Nwt4T2CapTEz4O6zv8Q/Z2/+CxbQ2wu0Jcc5pTcfDjoF1DM7pg8JJMyn0fwMdfI
	 tSq9PH9R0Yc9Q==
X-Pm-Submission-Id: 4jgWZN41dzz2ScNv
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 04 Dec 2026 00:49:19 +0100
Subject: [PATCH 06/10] KVM: nVMX: Advertise supervisor shadow-stack control
 for nested EPT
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
Message-Id: <20261204-nested-sss-v1-6-57de06f58b2b@reusswig.codes>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3185; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=8JY45+0Z1yq9BTns95qA7JvlEYrJJMsE/ZqdFxMnPX4=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrEgAOJkPwz5SPlhS2LBP03FQfrtJRnqj2t1pDZ
 JxPUXlOn7SJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxIADgAKCRBgbnKEZUxr
 gjGQD/9S7tBC/h+mQVACvYUNW9j03pyN5JSNLlvY6R0bzs1jikPFPO5vDW0GcBEn9U+TVpgt+1y
 TUWr2H+Y/GMjeYEYPZrBOjrviXAKDdXe1O9LQxOhsmn4cH3AmbThl6rlM5QxECXYXzys6WgDZfg
 e/AWwVT9lxwIChoo2tVE4u9uoMH3OJvp3QozKTjRxYqj/7aqDD4uscBz1rBITHayMXcCJD36xn4
 +APYiEO1U5b4x0HNHq+rBotfLlJS6bDS6L6sfacFB29Ev1Q6Pe28P2yvogrw9RoTZH33VZpRUrp
 9RKNt2cKIIfV/bnGRZgh9LFzXp1kdTkGNHp8fakPgoTozXA25ZXVIwNzRCpnTL2IjqGMT9yTdBR
 5lglYw6RMARgKjg/EIBOLiHoivxMtRFMYkBv2kFF0EGdxyEGAphMvB6wHlUaGE/1xIXDG+m8emo
 rvNU0vxMMIZXUjQRkHemnUq2j745r6u+sPvF9a3yeYpyCgZW3Eejk2NCy410zLiwDDsR8DweBxv
 jojx2A8p8wgiHwztMDllA2pGyF+J78qumcWCdfLjKOhysHY8eDUIGRxZqITo+9lB1Yp3uuOJgIX
 VwuAol4Jsfmeeu4KTrs9f+R4Vcq3OsjcrD/NfPUjgVM6UkUzytyqNuIIv1Bcc6tTgElaJPsQO98
 1WZAjZnn04DHu2w==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

Since commit 606ddbfb4c02 ("KVM: nVMX: advertise MBEC to nested
guests"), Windows Hyper-V is offered MBEC and then enables CET for its
guests.  It requires supervisor shadow-stack control for EPT
(IA32_VMX_EPT_VPID_CAP bit 23), which KVM never advertised, and Windows
with virtualization-based security stops booting (Automatic Repair).

Advertise the capability if the CPU supports it, KVM supports shadow
stacks and advanced VM-exit information is offered, which is needed to
tell supervisor from user shadow-stack accesses.  Accept EPTP bit 7 in
nested_vmx_check_eptp() only if the capability is offered; bits 11:8
stay reserved.

The VMM must also expose bit 23 to L1; QEMU names it separately.

Fixes: 606ddbfb4c02 ("KVM: nVMX: advertise MBEC to nested guests")
Reported-by: Panayotis Katsaloulis <panayotis@panayotis.com>
Closes: https://lore.kernel.org/kvm/58dcd595e3187d335e103a042d196cb7@panayotis.com/
Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 arch/x86/include/asm/vmx.h |  1 +
 arch/x86/kvm/vmx/nested.c  | 20 ++++++++++++++++++--
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/arch/x86/include/asm/vmx.h b/arch/x86/include/asm/vmx.h
index df6feba112f7..22e890f35435 100644
--- a/arch/x86/include/asm/vmx.h
+++ b/arch/x86/include/asm/vmx.h
@@ -545,6 +545,7 @@ enum vmcs_field {
 #define VMX_EPT_INVEPT_BIT			(1ull << 20)
 #define VMX_EPT_AD_BIT				    (1ull << 21)
 #define VMX_EPT_ADVANCED_VMEXIT_INFO_BIT	(1ull << 22)
+#define VMX_EPT_SSS_BIT				(1ull << 23)
 #define VMX_EPT_EXTENT_CONTEXT_BIT		(1ull << 25)
 #define VMX_EPT_EXTENT_GLOBAL_BIT		(1ull << 26)
 
diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index dc7199855497..f7bcf1891716 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -2930,7 +2930,12 @@ static bool nested_vmx_check_eptp(struct kvm_vcpu *vcpu, u64 new_eptp)
 	}
 
 	/* Reserved bits should not be set */
-	if (CC(!kvm_vcpu_is_legal_gpa(vcpu, new_eptp) || ((new_eptp >> 7) & 0x1f)))
+	if (CC(!kvm_vcpu_is_legal_gpa(vcpu, new_eptp) || ((new_eptp >> 8) & 0xf)))
+		return false;
+
+	/* Supervisor shadow-stack control, if set, should be supported */
+	if (CC((new_eptp & VMX_EPTP_SSS_BIT) &&
+	       !(vmx->nested.msrs.ept_caps & VMX_EPT_SSS_BIT)))
 		return false;
 
 	/* AD, if set, should be supported */
@@ -7251,9 +7256,20 @@ static void nested_vmx_setup_secondary_ctls(u32 ept_caps,
 			VMX_EPTP_WB_BIT |
 			VMX_EPT_INVEPT_BIT |
 			VMX_EPT_EXECUTE_ONLY_BIT |
-			VMX_EPT_ADVANCED_VMEXIT_INFO_BIT;
+			VMX_EPT_ADVANCED_VMEXIT_INFO_BIT |
+			VMX_EPT_SSS_BIT;
 
 		msrs->ept_caps &= ept_caps;
+
+		/*
+		 * Supervisor shadow-stack control needs shadow stacks for the
+		 * guest, and advanced VM-exit information to tell supervisor
+		 * from user shadow-stack accesses in EPT violations.
+		 */
+		if (!kvm_cpu_cap_has(X86_FEATURE_SHSTK) ||
+		    !(msrs->ept_caps & VMX_EPT_ADVANCED_VMEXIT_INFO_BIT))
+			msrs->ept_caps &= ~VMX_EPT_SSS_BIT;
+
 		msrs->ept_caps |= VMX_EPT_EXTENT_GLOBAL_BIT |
 			VMX_EPT_EXTENT_CONTEXT_BIT | VMX_EPT_2MB_PAGE_BIT |
 			VMX_EPT_1GB_PAGE_BIT;

-- 
2.53.0

