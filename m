Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777955;
	b=Ov13CYkbOaAO9w9r1k6Po3CYvG6EpCVmW2eNXcQ20rI7w0FSJvK/IqqxC59M+tPsoXQT
	 8j9JOt5eobJPfmBmDvkO4NXbofxqdHPgDOL7whKqHXOlIt1M04/+EhhWKwhkjwOhu6arR
	 ZtrdZO54t3Pi8bagywXfQ2m0/NGy0wOQammGV3INz3YsHVENGQR98YWubdBTmy5+hupa8
	 WE17agyX1jFK2sMwmDQpWdKOXERPQ+cpl3U0Lpjdycpq3+Plh6KQp9K94+fDQTGbcYrfG
	 miBJ49tqz0JdZ8wgV0Y78iuOkk/zLJQMxXMjxoxkMZ3Mh2oJ2vpEzv5WmSWJa3OrMhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777955;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WxLH4TbIWhrg4smaW2UNIHktCsoxhWt2FcE3X40DzaQ=;
	b=S/x9MGgof7UvpGTBZnNaeoWxg0iQrC7f5kltWQTF+8bL/BBJbgbajF3Xw2U5S/jiayhG
	 iFJ33IkonzJDL38FtyGiKfEOSPNkl6mubjq13ihDpBoC/xVExTaN1IP2mYhf7lDJqSxEJ
	 Qy7RNKE5eidc30NfmmJ9Vmn4dWgWFuWM0mPr47bSlBGWPDNjjVRugNUOc+X9hZ8GQI0P6
	 OoRms6q4YFiTYMJ5wnUu0tklyMNxoex5mvzoVaG+12NhF1d4o7rFREZC9FVcPn4GvvR6H
	 QEn1Ln2wWRzx2JMiFx3GTlth1aISVlwcXGg/jPNkZwDNDDsHleLXYkYyzV+zpaKr04A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtdhyUWR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926C6606A334;
	Wed,  9 Dec 2026 00:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtdhyUWR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6791F00A14;
	Wed,  9 Dec 2026 00:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777955;
	bh=WxLH4TbIWhrg4smaW2UNIHktCsoxhWt2FcE3X40DzaQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XtdhyUWRe96OTWpc7WkzwQd0U+hXB4S7pzDbEoGfy9YVR78bcPMsJYqYOpS8Sri0f
	 pGNVQzq6+qnkRIgym2wvQwyat8bjxVeTkuR3eG3Gd0siBSCHfBwZERU/gc6ufYifaQ
	 nT5AH0wf1XCHb2pb3ApFjJYYo5VgvPJ37r946Wtws9fuEnO9cKIJg4+PH7hWCvizcZ
	 hvEDc6Yg7MtkbaB/Uqi6BK8as2URuX08DAAos8LE5ZZge3FULSeQa5FfWopOReCu8j
	 sbH17Fpq0YOlCvYJJxqnWaF/J9z+tW9WHCWu9Nj9prEkGa6iyQh4tmRPuwbY4BupMg
	 +KMDLs0agctTQ==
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
Subject: [PATCH v4 13/27] KVM: nSVM: Add a placeholder ASID for L2
Date: Wed,  9 Dec 2026 00:58:48 +0000
Message-ID: <20261209005902.2515312-14-yosry@kernel.org>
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

In preparation for introducing a separate ASID for L2, introduce a
'placeholder' ASID that is still the same as L1's ASID. This will
facilitate future changes that need to distinguish L1 and L2's ASIDs,
before actually using a different ASID for L1 and L2.

On SEV VM migration, copy the new SEV ASID into asid02 and vmcb02, in
case nested was already initialized on the destination vCPU before
migration.

Drop the TODO about flushing L1's ASID on KVM_REQ_TLB_FLUSH_GUEST in
nested_svm_transition_tlb_flush(). The TODO was already kinda moot
because KVM_REQ_TLB_FLUSH_GUEST has been flushing L1's ASID, and
probably even wrong because KVM_REQ_TLB_FLUSH_GUEST should flush the
current ASID, not necessarily L1's.

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/nested.c |  5 +++--
 arch/x86/kvm/svm/sev.c    | 10 ++++++++++
 arch/x86/kvm/svm/svm.h    |  2 ++
 3 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index a06a56f51d541..e08e210ddfaba 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -718,7 +718,6 @@ static void nested_svm_transition_tlb_flush(struct kvm_vcpu *vcpu)
 	 *  - Honor L1's request to flush an ASID on nested VMRUN
 	 *  - Sync nested NPT MMU on VMRUN that flushes L2's ASID[*]
 	 *  - Don't crush a pending TLB flush in vmcb02 on nested VMRUN
-	 *  - Flush L1's ASID on KVM_REQ_TLB_FLUSH_GUEST
 	 *
 	 * [*] Unlike nested EPT, SVM's ASID management can invalidate nested
 	 *     NPT guest-physical mappings on VMRUN.
@@ -934,7 +933,7 @@ static void nested_vmcb02_prepare_control(struct vcpu_svm *svm)
 	else
 		vmcb02->control.bus_lock_counter = 0;
 
-	vmcb02->control.asid = vmcb01->control.asid;
+	vmcb02->control.asid = svm->nested.asid02;
 
 	/* Overwritten later if necessary.  */
 	vmcb_set_no_flush(vmcb02);
@@ -1500,6 +1499,8 @@ int svm_allocate_nested(struct vcpu_svm *svm)
 	svm->nested.vmcb02.ptr = page_address(vmcb02_page);
 	svm->nested.vmcb02.pa = __sme_set(page_to_pfn(vmcb02_page) << PAGE_SHIFT);
 
+	svm->nested.asid02 = svm->asid;
+
 	return 0;
 
 err_free_vmcb02:
diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index 730da91665d30..5b63541f8bb98 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -2041,6 +2041,16 @@ static void sev_vcpu_migrate_asid(struct vcpu_svm *dst_svm,
 	 */
 	free_asid(dst_svm->asid);
 	dst_svm->asid = asid;
+
+	/*
+	 * If nested is already initialized on the destination vCPU, also update
+	 * the nested ASID to match the new SEV ASID.
+	 */
+	if (dst_svm->nested.vmcb02.ptr) {
+		dst_svm->nested.asid02 = asid;
+		dst_svm->nested.vmcb02.ptr->control.asid = asid;
+		vmcb_mark_dirty(dst_svm->nested.vmcb02.ptr, VMCB_ASID);
+	}
 }
 
 static void sev_migrate_from(struct kvm *dst_kvm, struct kvm *src_kvm)
diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
index 0791602f05fe1..d4ddb803018e7 100644
--- a/arch/x86/kvm/svm/svm.h
+++ b/arch/x86/kvm/svm/svm.h
@@ -233,6 +233,8 @@ struct svm_nested_state {
 	 */
 	struct vmcb_save_area_cached save;
 
+	kvm_tlb_tag_t asid02;
+
 	/*
 	 * Indicates whether MSR bitmap for L2 needs to be rebuilt due to
 	 * changes in MSR bitmap for L1 or switching to a different L2. Note,
-- 
2.56.1.987.g2ec0ab4260-goog

