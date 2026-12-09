Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777956;
	b=F7YBhuDBn3xLRiqQ9+xzFU+jZpHM86vvTJ44FUMAQRLaZ7HFByy0OKWtwunY+v363l3Y
	 /IT0QxmXmRmQwx8yf/BHP4dZdNYbw1scsv1gbsYODVsmS01f9xOp8plNL4imdHzAooGNt
	 9ywnro2dSlpHB9X3nDpbIUVKMYxR0mCcu27hdZUJM7xiC+ejK+u91nrkzRkwkyDEfWAfK
	 uUl1dp4OQiIGuKg7OKOZYnEDwomU7iC0ygPxGCLlBnl4S8CYGyogAGzJJr53YW1bqXFwk
	 E9svuUby2gAjf5e3UuozQqDn3wGhOEIgvBQonag0nI+pNcSV6pVVqxy80zKYyH2A6RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777956;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9j+CJgGRp8pmdoslHZSFC1VicFEDY9Dj5aaI03fE6b4=;
	b=MLMc5aGAbeZAsd7qFWFWn0cS9Ia1vL3sRygYdCHraFKQVcPFKG8rSi7lz57AcQCAaQYQ
	 yuot0+H+cWwCWpaFwx2QWR81OvRlX1Y1q4ZTafWngg8djPwQNXDy28wJVQpWzZejtMxQ7
	 1QS1/7tolt4t+ZOL0BnxelhcSEVoMTa0R+TryK22rD8LSDUkU9m8HLQE0Q94N2zoLi8az
	 gSHd2nkDOAUfYS+FnVO2MLGVU7b7XyCMJWBZEW7//956GuCx8lNL144VRNFh5WamNNgcm
	 MpRd3m/oOIrOBFqRGyoLbRCBug0LwF7dTRmRsMhq0+YRnjgN1vIkeIfGRrC2nFBU7JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrkZRUtJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B6A60A5BD1;
	Wed,  9 Dec 2026 00:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrkZRUtJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9783D1F00936;
	Wed,  9 Dec 2026 00:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777956;
	bh=9j+CJgGRp8pmdoslHZSFC1VicFEDY9Dj5aaI03fE6b4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HrkZRUtJCMJn6dQzMQm71PK7Flrp0imS/g8zI7JqsnGqn8Hv6xTTL+/A/S6mjfswn
	 tq3p7r+8uIqak7VkI51WQxBFx0fpfgRSkdueioFBAjzwnPDKq9ADpwJxIgOQQ3kbII
	 gt5bPRq6uP4vI+Tr9pA8F+Txa3bYnBw4c7REjuwADXBg4GO3c5ROYF0KwPZzV5Pf9B
	 MaixNsM25xEU2Wna0YlVpo+kC7Q6zMx77giv66rsMtqjchjraG98ft2k13N3wlZOnB
	 ZWC50X3Pq1MPenpHg/MDJswW+0eB9FwG78nZIXpEEmMp/hwieZOQot/XyEwIA1KHzg
	 EgOgXysmIqAuQ==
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
Subject: [PATCH v4 14/27] KVM: x86: hyper-v: Rename kvm_hv_vcpu_purge_flush_tlb()
Date: Wed,  9 Dec 2026 00:58:49 +0000
Message-ID: <20261209005902.2515312-15-yosry@kernel.org>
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

Rename kvm_hv_vcpu_purge_flush_tlb() to kvm_hv_purge_tlb_flush_fifo() to
clarify that it purges the TLB flush FIFO, not purge *and* flush the
TLB.

No functional change intended.

Suggested-by: Sean Christopherson <seanjc@google.com>
Reviewed-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/hyperv.h  | 4 ++--
 arch/x86/kvm/svm/svm.c | 2 +-
 arch/x86/kvm/x86.c     | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/hyperv.h b/arch/x86/kvm/hyperv.h
index 622a6553e9ac2..03cc65f8cc52d 100644
--- a/arch/x86/kvm/hyperv.h
+++ b/arch/x86/kvm/hyperv.h
@@ -312,7 +312,7 @@ static inline struct kvm_vcpu_hv_tlb_flush_fifo *kvm_hv_get_tlb_flush_fifo(struc
 	return &hv_vcpu->tlb_flush_fifo[i];
 }
 
-static inline void kvm_hv_vcpu_purge_flush_tlb(struct kvm_vcpu *vcpu)
+static inline void kvm_hv_purge_tlb_flush_fifo(struct kvm_vcpu *vcpu)
 {
 	struct kvm_vcpu_hv_tlb_flush_fifo *tlb_flush_fifo;
 
@@ -396,7 +396,7 @@ static inline int kvm_hv_hypercall(struct kvm_vcpu *vcpu)
 {
 	return HV_STATUS_ACCESS_DENIED;
 }
-static inline void kvm_hv_vcpu_purge_flush_tlb(struct kvm_vcpu *vcpu) {}
+static inline void kvm_hv_purge_tlb_flush_fifo(struct kvm_vcpu *vcpu) {}
 static inline bool kvm_hv_synic_has_vector(struct kvm_vcpu *vcpu, int vector)
 {
 	return false;
diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 90847188c1de9..228df8cd62260 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -4287,7 +4287,7 @@ static void svm_flush_tlb_asid(struct kvm_vcpu *vcpu)
 	 * A TLB flush for the current ASID flushes both "host" and "guest" TLB
 	 * entries, and thus is a superset of Hyper-V's fine grained flushing.
 	 */
-	kvm_hv_vcpu_purge_flush_tlb(vcpu);
+	kvm_hv_purge_tlb_flush_fifo(vcpu);
 
 	/*
 	 * Flush only the current ASID even if the TLB flush was invoked via
diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 8633f92d4d641..4f91364017d66 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -2044,7 +2044,7 @@ static void kvm_vcpu_flush_tlb_guest(struct kvm_vcpu *vcpu)
 	 * Flushing all "guest" TLB is always a superset of Hyper-V's fine
 	 * grained flushing.
 	 */
-	kvm_hv_vcpu_purge_flush_tlb(vcpu);
+	kvm_hv_purge_tlb_flush_fifo(vcpu);
 }
 
 
-- 
2.56.1.987.g2ec0ab4260-goog

