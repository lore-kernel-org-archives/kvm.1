Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595729;
	b=dspL4+5oGp5IofumYMsq1+dxDPwV5SbMwEOsQA38W6audA1r/D/e3I3dhtF849bG9ZCt
	 aW8iZeyz9GwvUq1faLVw+Lj/TKGPudgWYLmZfms5pFV07f6i4Ksx0kwYXkTPAXlKbja09
	 sx57oXrKcAi6/RczThH1FbO/esXmrGbFTJInN2iPg617gWiPE+Z6QcM0TeP9SGGHANp9A
	 t3khsUz4+nKBKp6Sb8w526emYSx6I7d8G7Vzk9gvoW9QCWATnnJ2pCNZgNIMO3cGTq4GR
	 ac/qmjbb4+Y7uX+FSJawNODGc47PuEnKU07hp876DkZ/ISvD8/ycLABtKJOU6IqaW6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595729;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=K99ESXoaS7releSUQi9i7+FOnqtojWYiR75zsug/AJo=;
	b=tIxe436/z0GRcgYbFOKjemiRUMz4hmNw+pEydmY5hsSmX4oh563QNBRTNgW9slobDyVq
	 gwjqCVfTw0gJUYHxUeOOGDZ4TKzTtwk/sEcjYX0CH6+J0NLaKTvtofshXH0Q8GXxUfC+k
	 6tnwPcxpKidBEP/LqfnOA3g/eBaZjIe2LTtctVMwuSGFZ0dsf7HNw3WuBsgu7wsc4gFuy
	 4UpGEf+1xJJhvTBCtdGIZSlnGXyUs22ojsrmT5/u3Co/tkXBN+u5pB1p5XCUnqXWOCHFX
	 3z89rtTeU45zj0IOdBKx/Tj1CTU+y9jveERI4WnzoUC4e7oFav6m7UkE+ZOHUYcaIyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=rrX4Yd+R;
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14955606A681;
	Sun,  6 Dec 2026 22:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14955606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=rrX4Yd+R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796595726; x=1796854926;
	bh=K99ESXoaS7releSUQi9i7+FOnqtojWYiR75zsug/AJo=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=rrX4Yd+RPGNB4phIS1quMSD2UhUAg8eZKbAmuZZav6y9aUJ3XwmupVRKEefL4ShDV
	 X9HHCEGiIEA5wRw0HCulP6rCW7CBACLmAHpt/OU1h8XGlKjzVdz17wM677uVCw9Txh
	 5Xyldq0h+YV8cHYsFsMeQJm1O3QJ/MK8gDSHQRP7ZUMsqe6Au/infK7fiYmaWlIvSC
	 /2xGKQ/cDyILl9B1nV0jRn7lJE+kq1hSS/BFe+dqfw45bsixNqEydDAqAXkMOxByPC
	 jkQjOXzJX4o187T55U2ELHut2mR3GLT0vYbdHaRdH07NodFGPpdISM/dAaB+ioL1jM
	 8eoaax/PDSi0A==
X-Pm-Submission-Id: 4jjKTl711Sz2ScP3
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Sun, 06 Dec 2026 23:21:20 +0100
Subject: [PATCH v2 06/10] KVM: nVMX: Advertise supervisor shadow-stack
 control for nested EPT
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
Message-Id: <20261206-nested-sss-v2-6-851d1ce6f418@reusswig.codes>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3185; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=8JY45+0Z1yq9BTns95qA7JvlEYrJJMsE/ZqdFxMnPX4=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrFd/tGeqxs+Eq7Rl+HS6YuKEItmrjfW2/NeXAR
 g9waWpXMxGJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxXf7QAKCRBgbnKEZUxr
 gpQbD/4oOs0mFvrWlSCShN5BRosRTvbDD6qHJcTwNmRrIB4HhgSHiw8bHOFy9UbKfLKcg9aENP7
 gGPmLFbqiP1ut2693IBmtIsMz2xJ3h+9UfGcDwsmH5NiPD1v7qmrS74DzxbiPp3WvvaDd7awTNZ
 orDxJtYgpMDhRPaCvV2+egoflTcl4VN3EA/vnBdGgr0jwwM5DszBmxOgawlQ6AZqCEQpDEq98us
 KmwsJ6rC80QnZDkHUNM7xVhxVoIbHIOJDkbn7193yKwnfZbjWKaZKaZNiCnpo0fkBYAtTi8vZ01
 urvvJcHPhGscRGrfiGKcAttGmYpIIZ688Zp5GlBd5CSEa4AaQgQSg0VVhvSTsupJnE8OSVdUn6I
 6NopEpqAGI6n5f32Jbfuc+zHpbTcGDR+xHY8/HB4dfedz1ZFeKwMshx8ZV7Ib3QMJkrEoRtTtg0
 7t1T5T/Y29D4mS1oqsyet2BIFfK8PlKN4xPF0M7t5goE2G2olX+KCAiu1ceNUCvfZPvZk2O7xXG
 c6Wji/cDiVHf9fWHTeyIqwoLSknOoDig+3pwhFbjPQzL4qRKtFdXIUmaOVICl1m8e9ZHAPNTEcM
 G6bF+Q/UTOoI7Q8fB9XSueptX8XWvW+4RV9YdzUj6YpDwiHLfMoVYxqd9ko376kUDpbVbqV5TDu
 vJ2YItSYQ0EJldQ==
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

