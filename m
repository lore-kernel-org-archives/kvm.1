Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777953;
	b=393jpriYfvu8ynYU94kkmDuENWaoe6gZ2xoGMC/K6L5i5s9R6QnUB4KJ8WRFxVnuxNmE
	 jzKj8W/DoG9grZaHyM81jb1Cknz8Hwserod0wyTFerKIgt+sdz8fEA+HCtiijipB12N5g
	 uIy6sXMxmFjfBtlEFL+j1B3Jpy6t9lZEzuB5p3cbgb/e8QE2GES+7AlhmpitfOO/mfYUq
	 lBXnXiZ10j1lLfoe5mauLN28fyyEfu2hkeKe5fQWoVR5L5ZVqg70alDP6T9lm87G2YrRb
	 +XiBYYYuW35B4ToprO8tmxTxBHVBqbUbqkorfX7SDyj8usdsPNRveus0JLS6DYLk/dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777953;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mMjTcre5sn3UPHKT59y6bvc8aNz98dG70x07Imxu2PQ=;
	b=Nxb2phdTVLSFJJg+kax17sD+mAlc7tJZiPxQcnyaatp1cM6qKUZSoSVsmaDzqovlMUr7
	 a6tQkk0jOKBF3ZlR6LP9/MPAwmISvW/1NWQcEMQsPh9wYtwx+XjMJunIz5nKqOdbVFVXK
	 y5g/096HamwDWobR3PRXX/R2ufmQTUsTfzEBJFvEhTIEpKGsFq/AC0LpRKHgS+5e74OkI
	 bpLMJ5YlHoine+A2ODl2bePzCr+Vh8iXBv0ZTAf1uUlfUnhJ96Af/w9vr7BNmKT07YkPk
	 tDTg4vmEfxVcfQ0IDl88Unw8HLYTJRvEZ52tBAiXPuA57v9M3haYvmOAYMQ0T0bZILQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0ylsd1K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F0F60A2631;
	Wed,  9 Dec 2026 00:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0ylsd1K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CE651F00A14;
	Wed,  9 Dec 2026 00:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777952;
	bh=mMjTcre5sn3UPHKT59y6bvc8aNz98dG70x07Imxu2PQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F0ylsd1KEMEGtKhbOUgNNxkp51Aga7t0Je+JU+YyYLC/dsfwBsriuWKSY2oy7esJL
	 XONg4YvxLC/crBINMT0cqja2ZpOHjEVBZJT/5jODEgvft7C8ohMa6C/CYmlt/0yqEa
	 vTTgiUOEk3BUz+H/ZNK4xsuJ8wbATSXt6PhOk6iuOpG5VbOsD+acUk8MRPGc3/Vciz
	 Jmfamkq5l+r2ZnMJcOYpkOJFu4a5CD2Yv2Hsf0bQ0SF4PbL1GrN9ti4tREFZ9REt9/
	 /3iIA8lzHAXfmjga6FZDwmZixSpPcgQAYFdRGrMsA41aIT1VVNmMFUA9JjHVWaZMBk
	 hxiJsrH1h9aXA==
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
Subject: [PATCH v4 08/27] KVM: SEV: Expose sev_get_asid() outside of sev.c
Date: Wed,  9 Dec 2026 00:58:43 +0000
Message-ID: <20261209005902.2515312-9-yosry@kernel.org>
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

Move the function definition to svm.h in preparation for using it in
more SVM code.

No functional change intended.

Reviewed-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/sev.c |  5 -----
 arch/x86/kvm/svm/svm.h | 10 ++++++++++
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index efc184f7d3b59..9650d7d583361 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -315,11 +315,6 @@ static int sev_asid_new(struct kvm_sev_info *sev, unsigned long vm_type)
 	return ret;
 }
 
-static unsigned int sev_get_asid(struct kvm *kvm)
-{
-	return to_kvm_sev_info(kvm)->asid;
-}
-
 static void sev_asid_free(struct kvm_sev_info *sev)
 {
 	struct svm_cpu_data *sd;
diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
index 4652b840fab3d..11acb478cdbb0 100644
--- a/arch/x86/kvm/svm/svm.h
+++ b/arch/x86/kvm/svm/svm.h
@@ -431,6 +431,11 @@ static __always_inline bool is_sev_snp_guest(struct kvm_vcpu *vcpu)
 {
 	return ____sev_snp_guest(vcpu->kvm);
 }
+
+static __always_inline unsigned int sev_get_asid(struct kvm *kvm)
+{
+	return to_kvm_sev_info(kvm)->asid;
+}
 #else
 static __always_inline bool is_sev_guest(struct kvm_vcpu *vcpu)
 {
@@ -445,6 +450,11 @@ static __always_inline bool is_sev_snp_guest(struct kvm_vcpu *vcpu)
 {
 	return false;
 }
+
+static __always_inline unsigned int sev_get_asid(struct kvm *kvm)
+{
+	return 0;
+}
 #endif
 
 static inline bool ghcb_gpa_is_registered(struct vcpu_svm *svm, u64 val)
-- 
2.56.1.987.g2ec0ab4260-goog

