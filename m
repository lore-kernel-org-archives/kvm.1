Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777955;
	b=etwNSi8Srs+HBcthlhsD1y1gQhxY2Af7WLJMz78R8yfPYPEo4/KQtYiJeNqhe/Ch4v48
	 0TbEde1ZOBQO/i7qPXm8RrUy+iAI7PfFRL3Rn5TCHoYZGI1WE53XJfzbmrocHdkLjb7Y7
	 CWPAmhajB/ZHzFBOUZq5x6RtBLajaASi6qqRny+qzp2vKLMZdFEoGlKcYaMthmn5neE/f
	 2HOAaXUlz1UgLvdnGVhM2TZXAp6lxHh8D6nhgClGqyD0kCkhIZ63MHSrl8lw7V4Tc/nm9
	 Hx/J0VXEBxbmg1P5J0mc+TT/gc01tI5QPo9P5HaPwYkd7qBXGdcl0mtdSDRgn1Nf/Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777955;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6/dUltOkQLH65ejJTTa8sP0cwhCCjGx12iwJeKeJS0k=;
	b=lDSgOts+QmjrTaq7FtootSuZTwl0mkxhD5xyEzjyHByQNfKc2cLkRiyxwEWd0SeE58QO
	 Z25oYDlCwA+7NM8VmqKyZfPgpUi26VaEuSKOx3vn17Jvsa64VomgnEb+eevrdOG2JB0JF
	 Lk3vFw4VlHySjsVslcg8Xn4xlsrNwvj8uXZaY1PwkGXg456WQCKyYIPi3apmM0T9yCW+3
	 pF330qqUa5cfTsrfxvIFqY0wolh69h5wYfw/QD7NB/O850ZDqWSB7Pwk2j1tHlQCvI0oB
	 rYHGg6x0zs0uaQoXLaAhz2ZH12hklXod3fUpGxYnoiN1tIarXhOhxPv0R7ePeRiETaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWv6YKMg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17AB560A382E;
	Wed,  9 Dec 2026 00:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWv6YKMg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96D9A1F00A1B;
	Wed,  9 Dec 2026 00:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777954;
	bh=6/dUltOkQLH65ejJTTa8sP0cwhCCjGx12iwJeKeJS0k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TWv6YKMgfUVXV6ZKB+WGD6Q0M/qSvn0yLDsClSv05j3QVozwBBivy/DAtwzEYmL4c
	 6x2dNpNMJFF7VT9FnGa9r+pt6cmo08LASNBAkQa0M0nyANEVedc5jftWJ2nQxrY0qc
	 6u4SkVMbVD709oc/hzSM4c1HEiLbmGDmqxcotwM5oumiTA3Jtm0KJ876LZ0WaOvWSC
	 h1++oj8gNqbrTtoJN+i5Iw/kT8RyXYE3zUDqD6jhziI3cXdGd3o1U7L4wEmVfId+g6
	 QnIR7j/gatA3AtAmkbhKV9QPqMzFV7/KdvpYD/RcUG5uJD8HJ2rUVtAch5DEHchkHm
	 5mm4XpnBcqBmA==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Maxim Levitsky <mlevitsk@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH v4 12/27] KVM: nSVM: Drop svm->nested.initialized
Date: Wed,  9 Dec 2026 00:58:47 +0000
Message-ID: <20261209005902.2515312-13-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209005902.2515312-1-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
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

Do NULL checks on svm->nested.vmcb02.ptr instead of using a dedicated
proxy 'initialized' field.  Make sure svm->nested.vmcb02.ptr is
correctly set to NULL on initialization failures, as it is currently
left as a dangling pointer.

This makes it possible to directly do a NULL check on
svm->nested.vmcb02.ptr before using it, instead of checking a different
field, which is less error-prone.

Reviewed-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/nested.c | 14 ++++++--------
 arch/x86/kvm/svm/svm.h    |  2 --
 2 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 764f40d22a38f..a06a56f51d541 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -1140,7 +1140,7 @@ int nested_svm_vmrun(struct kvm_vcpu *vcpu)
 		return ret;
 	}
 
-	if (WARN_ON_ONCE(!svm->nested.initialized))
+	if (WARN_ON_ONCE(!svm->nested.vmcb02.ptr))
 		return -EINVAL;
 
 	vmcb12_gpa = kvm_rax_read(vcpu);
@@ -1485,21 +1485,21 @@ int svm_allocate_nested(struct vcpu_svm *svm)
 {
 	struct page *vmcb02_page;
 
-	if (svm->nested.initialized)
+	if (svm->nested.vmcb02.ptr)
 		return 0;
 
 	vmcb02_page = snp_safe_alloc_page();
 	if (!vmcb02_page)
 		return -ENOMEM;
-	svm->nested.vmcb02.ptr = page_address(vmcb02_page);
-	svm->nested.vmcb02.pa = __sme_set(page_to_pfn(vmcb02_page) << PAGE_SHIFT);
 
 	svm->nested.msrpm = svm_vcpu_alloc_msrpm();
 	if (!svm->nested.msrpm)
 		goto err_free_vmcb02;
 
 	svm->nested.vmcb02.cpu = -1;
-	svm->nested.initialized = true;
+	svm->nested.vmcb02.ptr = page_address(vmcb02_page);
+	svm->nested.vmcb02.pa = __sme_set(page_to_pfn(vmcb02_page) << PAGE_SHIFT);
+
 	return 0;
 
 err_free_vmcb02:
@@ -1509,7 +1509,7 @@ int svm_allocate_nested(struct vcpu_svm *svm)
 
 void svm_free_nested(struct vcpu_svm *svm)
 {
-	if (!svm->nested.initialized)
+	if (!svm->nested.vmcb02.ptr)
 		return;
 
 	if (WARN_ON_ONCE(svm->vmcb != svm->vmcb01.ptr))
@@ -1529,8 +1529,6 @@ void svm_free_nested(struct vcpu_svm *svm)
 	 * When the vmcb02 is freed, this optimization becomes invalid.
 	 */
 	svm->nested.last_vmcb12_gpa = INVALID_GPA;
-
-	svm->nested.initialized = false;
 }
 
 void svm_leave_nested(struct kvm_vcpu *vcpu)
diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
index cee8c57834f0a..0791602f05fe1 100644
--- a/arch/x86/kvm/svm/svm.h
+++ b/arch/x86/kvm/svm/svm.h
@@ -233,8 +233,6 @@ struct svm_nested_state {
 	 */
 	struct vmcb_save_area_cached save;
 
-	bool initialized;
-
 	/*
 	 * Indicates whether MSR bitmap for L2 needs to be rebuilt due to
 	 * changes in MSR bitmap for L1 or switching to a different L2. Note,
-- 
2.56.1.987.g2ec0ab4260-goog

