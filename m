Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932992;
	b=jUVsAx5LzK3RzLWmkeOlCZmK3Xg5R0LgHs1xbf3IFP7WuG8wPpRLIhYstm7kqevGv69I
	 P8oMYKiTCOB2BHy8Yu0wCbXpc3oV+DAnnKhICGTMB2KpFvA7qqTyyq8UqY1Lzuef6PNwM
	 6YjXANKuaiL29d6lQ2hSaIjLHvUXwTgtKs2pgYJFW9eT3ELuGnc3O1J32ehEyOs8QFS9F
	 HmNTdOAFaxBmdWJi2vGiH9CiiggsJfmPI+0OcNr/BfoYWbU9cJOJVziSkf35vvzq/k0wb
	 ZKGzO8202AxDLxlQqAM4kpawSZNlH/ulMvXe7K243mBav22UCR7u2JFNx1mLyscHphA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932992;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ImeK+FHbC8YXsQaTCINhSoveZ0KE4iiHB6grPvrb9Po=;
	b=LrQ90hz5k5HVb0y/Xr6OQuoyhbN9feOGiXfZT1m45ENF64v9chDWRoUGiBJT0gL1bbPI
	 w/GnuYqAddGCYyz/Myt/1JcGWWbi4o6BcqniUBGSNsApnBVJiSdlL0pcP/viMFstxVhbJ
	 QIfuwA5dBvvSmyW8bFFNj7LcvSMTRTL/HP5ISH+rVmwriTSAdQwyiiFBOF8MrBX5meGFL
	 YFQeMZDOucdkLx3MnHdOtgigla/By42ea4syJOPiXNGDujMg8odXq/9KeEpEOrt7Fjk0c
	 1o7zjBy95NrfY8aSJwqyuoi89zaw/HDveBBdQ/wEZnSYmZoqdmwA6kRdyPTh/NfUWVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4uRJVWR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95621606A6B4;
	Thu, 10 Dec 2026 20:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4uRJVWR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 246C01F00936;
	Thu, 10 Dec 2026 20:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932992;
	bh=ImeK+FHbC8YXsQaTCINhSoveZ0KE4iiHB6grPvrb9Po=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K4uRJVWRR1GFqAdPc8++R5+LBQ8Fh2Crf6JWRhT44lrdooc27IJvvox9roD+5D2ig
	 GTSHTNDB6lBt9XIn8v5bpYOaz+VHba1m1tIbkbxXS+TaIPkSSKcTq+trp1XCo48CHP
	 w/wFsfkn6L3mcW4gGbgmmG1dfX24MDeVC4GwRS+9eDDKo2mou6GNs3L7Gv+UCTgR1I
	 ljZdkxIpLAlJJeRXG4frsPCzoESScyzhcEdZ4mlyhcL6hru3l0JrU6CyFBBfGgmm72
	 I1QLML0pMl6eGX+ocdSArSqRVFw/5RqffVIt4JsA0KMa7mWLeM+KpH92INPYHYUu2j
	 U6TnR2eptqgDQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Nathan Tempelman <natet@google.com>,
	Peter Gonda <pgonda@google.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] KVM: SVM: Always register a vm_pre_destroy hook
Date: Thu, 10 Dec 2026 20:03:01 +0000
Message-ID: <20261210200303.769043-4-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210200303.769043-1-yosry@kernel.org>
References: <20261210200303.769043-1-yosry@kernel.org>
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

SVM's vm_pre_destroy hook is currently only used by
avic_vm_pre_destroy(), and registering it is conditional on
enable_apicv. Add svm_vm_pre_destroy() as an always registered hook, in
preparation for adding an SEV callback.

Drop the WARN if avic_vm_pre_destroy() is called with !enable_apicv and
simply let it do the early return, instead of adding another check of
enable_apicv in svm_vm_pre_destroy().

Cc: stable@vger.kernel.org
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/avic.c | 2 +-
 arch/x86/kvm/svm/svm.c  | 8 ++++++--
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
index 1a184d167fb58..1b54d48ad6033 100644
--- a/arch/x86/kvm/svm/avic.c
+++ b/arch/x86/kvm/svm/avic.c
@@ -370,7 +370,7 @@ void avic_vm_pre_destroy(struct kvm *kvm)
 {
 	struct kvm_svm *kvm_svm = to_kvm_svm(kvm);
 
-	if (WARN_ON_ONCE(!enable_apicv) || !kvm_svm->avic_vm_id)
+	if (!enable_apicv || !kvm_svm->avic_vm_id)
 		return;
 
 	guard(spinlock_irqsave)(&svm_vm_data_hash_lock);
diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 3a1ddd762d58f..4d87260105554 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5424,6 +5424,11 @@ static void svm_vcpu_deliver_sipi_vector(struct kvm_vcpu *vcpu, u8 vector)
 	sev_vcpu_deliver_sipi_vector(vcpu, vector);
 }
 
+static void svm_vm_pre_destroy(struct kvm *kvm)
+{
+	avic_vm_pre_destroy(kvm);
+}
+
 static void svm_vm_destroy(struct kvm *kvm)
 {
 	avic_vm_destroy(kvm);
@@ -5474,7 +5479,7 @@ struct kvm_x86_ops svm_x86_ops __initdata = {
 
 	.vm_size = sizeof(struct kvm_svm),
 	.vm_init = svm_vm_init,
-	.vm_pre_destroy = avic_vm_pre_destroy,
+	.vm_pre_destroy = svm_vm_pre_destroy,
 	.vm_destroy = svm_vm_destroy,
 
 	.prepare_switch_to_guest = svm_prepare_switch_to_guest,
@@ -5870,7 +5875,6 @@ static __init int svm_hardware_setup(void)
 	if (!enable_apicv) {
 		enable_ipiv = false;
 		svm_x86_ops.vcpu_precreate = NULL;
-		svm_x86_ops.vm_pre_destroy = NULL;
 		svm_x86_ops.vcpu_blocking = NULL;
 		svm_x86_ops.vcpu_unblocking = NULL;
 		svm_x86_ops.vcpu_get_apicv_inhibit_reasons = NULL;
-- 
2.56.1.987.g2ec0ab4260-goog

