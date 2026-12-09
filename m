Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777956;
	b=vsK6b3CfGMCuHqNKZRgfvxB+SFjRtB8SI+iBeQZUAPkVav17YQy1D9JAU5D7sQaQL7sG
	 BzZ1tK2UkYKfL1VuPsFW+iR1nIiBPCUU+lJWi1uxEQc/kl2o+TmrvRwlzmT/V8rwt9/MK
	 nSb6zvOtJpdGasZaP3fKathSkaqFSdt2MP6LUo0yQNOnMKomu077BKDYaXpUojhAfkhPA
	 BsFfsbwR/aX9v3SjfKFRRkHAvh2TLbfxs/2Tp93re5hunBvXOSOHMnAduAw2xXItF3vd3
	 U0uV5/5q0cJJMJM5/FicW49cf+9+RE4jAy+7Im8zDMrZt7KFUZtHOnIqIGvNjmgeavQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777956;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SOnkoGRk6BHouP7F26Ixe9+O8m9AtrOsXPIo1FZgxHU=;
	b=pre4+xskk2pX4qhu1jVRSj2wm0eph3sW5xTtFeCMeq5C741ftrRO/pWOT3Q+5EdhpY7n
	 mMwrQY42sRCOx5UbxtDRXDODv7F03YiMw+Lh4JBER3rHsRS6T/NI3nRYEZIaFRqqGgb/p
	 ZeucY0CQYX8/n2l56tSTlp6WBWSsBMnxHQsV0QwhvOO2UF1Qa2s8NLg8u0DVB7dpP7Q2Y
	 tM/lYzvahrzIy++VQ3RyQOOx6uw0DOrYYE6YacUHGWD5/RjQzPnGsD/JUWwIbEAgrB6ny
	 dfbfK2TEy1wILOYIMfBEdvScLJW1T2PQ3CkWE0sZONzHCFP68e/6/Pm7MzUJTrXXFbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHSRs7XY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5BD60A5BE6;
	Wed,  9 Dec 2026 00:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHSRs7XY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 232251F00A2E;
	Wed,  9 Dec 2026 00:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777956;
	bh=SOnkoGRk6BHouP7F26Ixe9+O8m9AtrOsXPIo1FZgxHU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NHSRs7XYkEpd58JtuzPQg6loQg1ygsWtp7FOGs5hsVLi65SZhzU0OMsne5JW2fUr2
	 8TeTKvqT63SKv8tqGHQ91V6O/tyj7SAasTtlg3Z0lRdXZUg/VHmU4/sT4VsleCe0eC
	 yqGIbHURdj7sO0KelvOhSRGHECydqUL+oWIq+d3D8mp0eFh2LysoJfTkbAqch/ovRi
	 /O5q8nP1fdwNDSBA2E0Lyyz0QWjn7pc1/vX7rErmVH/zi5XtGc3g7BW1S6Z/eYt2F8
	 tEir5i4bCtMyJ4Pe6cWH/4DbEj2CVeIJv/nvsPqcvjiU/n15cRGx/zWMBofo8CCwRi
	 Fk5d0Ac6aqwbw==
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
Subject: [PATCH v4 15/27] KVM: x86: hyper-v: Allow purging all TLB flush FIFOs
Date: Wed,  9 Dec 2026 00:58:50 +0000
Message-ID: <20261209005902.2515312-16-yosry@kernel.org>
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

Refactor kvm_hv_purge_tlb_flush_fifo() to introduce an inner helper,
__kvm_hv_purge_tlb_flush_fifo(), parameterized by an optional FIFO. If a
FIFO is not passed in, all FIFOs are purged.

Deliberately check and clear KVM_REQ_HV_TLB_FLUSH before the NULL check
on to_hv_vcpu(), so that the request is always cleared even if the vCPU
has no initialized Hyper-V state, to maintain the current behavior.
Otherwise, vcpu_enter_guest() would see the request and call
kvm_vcpu_flush_tlb_guest() unnecessarily.

Note that KVM_REQ_HV_TLB_FLUSH is consumed by
__kvm_hv_purge_tlb_flush_fifo(), so a selective purge on one FIFO will
render any subsequent non-selective purge useless. This is not a problem
because purging TLB flush FIFOs is an optimization (and there are
currently no users of the non-selective purges).

No functional change intended as a FIFO is always being passed in now.

Reviewed-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/hyperv.h | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/arch/x86/kvm/hyperv.h b/arch/x86/kvm/hyperv.h
index 03cc65f8cc52d..138f3f7331dfe 100644
--- a/arch/x86/kvm/hyperv.h
+++ b/arch/x86/kvm/hyperv.h
@@ -312,18 +312,29 @@ static inline struct kvm_vcpu_hv_tlb_flush_fifo *kvm_hv_get_tlb_flush_fifo(struc
 	return &hv_vcpu->tlb_flush_fifo[i];
 }
 
-static inline void kvm_hv_purge_tlb_flush_fifo(struct kvm_vcpu *vcpu)
+/* Purge pending TLB flushes in @fifo, or in all FIFOs if @fifo is NULL */
+static inline void __kvm_hv_purge_tlb_flush_fifo(struct kvm_vcpu *vcpu,
+						 struct kvm_vcpu_hv_tlb_flush_fifo *fifo)
 {
-	struct kvm_vcpu_hv_tlb_flush_fifo *tlb_flush_fifo;
+	struct kvm_vcpu_hv *hv_vcpu = to_hv_vcpu(vcpu);
+	int i;
 
-	if (!kvm_check_request(KVM_REQ_HV_TLB_FLUSH, vcpu))
+	/* Always clear the request, even if hv_vcpu is NULL */
+	if (!kvm_check_request(KVM_REQ_HV_TLB_FLUSH, vcpu) || !hv_vcpu)
 		return;
 
-	tlb_flush_fifo = kvm_hv_get_tlb_flush_fifo(vcpu, is_guest_mode(vcpu));
-	if (!tlb_flush_fifo)
-		return;
+	for (i = 0; i < ARRAY_SIZE(hv_vcpu->tlb_flush_fifo); i++) {
+		if (!fifo || fifo == &hv_vcpu->tlb_flush_fifo[i])
+			kfifo_reset_out(&hv_vcpu->tlb_flush_fifo[i].entries);
+	}
+}
+
+static inline void kvm_hv_purge_tlb_flush_fifo(struct kvm_vcpu *vcpu)
+{
+	struct kvm_vcpu_hv_tlb_flush_fifo *fifo;
 
-	kfifo_reset_out(&tlb_flush_fifo->entries);
+	fifo = kvm_hv_get_tlb_flush_fifo(vcpu, is_guest_mode(vcpu));
+	__kvm_hv_purge_tlb_flush_fifo(vcpu, fifo);
 }
 
 static inline bool guest_hv_cpuid_has_l2_tlb_flush(struct kvm_vcpu *vcpu)
-- 
2.56.1.987.g2ec0ab4260-goog

