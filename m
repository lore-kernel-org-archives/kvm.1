Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666798;
	b=iP9KJ3MeDIR71QndhCS91Q6sj/PeEqnZ2RzGW5xT+s8R4xfgc7vFporl9TdPrIf4yYOb
	 EIumjM0QMcFWpWRrNB6qrVrui8uCOGVA2R5gcoac2SL62+01M+2/cKuDPoGXAK81cBWY0
	 TDRBXCNlbtH3Bft2txqoAjSGgd/n/W53y7kThUPzleseGFbfs6ZrQHEe8tPqC68Vvl3c4
	 uPqp3rRTNxm5NhRZT40bA6fNjFZu6vh+EnZQ0RwAL1c1eo1Ml3aZxG4ZKfLa5r4VwKmJS
	 cqBKoetWcVA0wW82dnwbEe/QIDsdTfiChifq7oXPTdtJrZGdTJv3b1JvER3/9FE6pmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jpgz0LEEcwbX91SaM07ebOv6Gg6WkkIoDPMUaLRT61M=;
	b=KFTeyeHLAm2KsrkOmd6y3xMWyWepAvGVGTK2TzOd1+thXU9qy4lKEbv6FocE9L6kJtN0
	 YqejrKK4VYUEYDbnt8seqgduewfBdV+kBR9uH2Zr5/3FVsLHhveQmKPykYc1H94rWNxT9
	 oOa8FwxGLzqmmXPsUjF2pmiEilydMVYK3MmeUDxZfocztoZo+BszTsY+8p7F+RU+daXK3
	 ZmgjY1KKexgTykUqdkQZ5Yl8Wq7PbuFgAcFO0kxi9aD9eE/E1RH30J+kD7SyMY8Ne6LYs
	 zMmVCfl5xsqkeev1Ljqb4Dg8ubbTgKfbMInSFrupW3PgpUcWndc+BSun0Myl586JNlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hk/S4Q9W";
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46043606A336
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 07:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46043606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hk/S4Q9W
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso8830775ad.0
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 23:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797666796; x=1798271596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpgz0LEEcwbX91SaM07ebOv6Gg6WkkIoDPMUaLRT61M=;
        b=hk/S4Q9WFL4VqVRPaibp0j4WJBUJz4VPgPBp/UOzzxGOfQv6l9H5ZS0FmTgPq5SaOp
         6HeLKLYdo36QxEPL6AfLNdHWfxlfZDDZr2syX0QMBgfMlMSRWU047zwULBIRjcjWtm3R
         wdjT52OiLyWmsTkQ23buDgto/mkIX7610ZcyqyEp8Uo1199SC8NtnVYJz5FvaYT09BZq
         7gjTbfMmPjj09WvKPik1MtnmmWClJQe4TE7/FIYQQLpQbpMmJNecVSKGtYWSrtWzJ125
         YGkniKksg2Kuq0EykApwIHO1znPeHN2QY1reskbWy0vKSFF+C4lcYCHAcReYPH1vWBaX
         yp7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797666796; x=1798271596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpgz0LEEcwbX91SaM07ebOv6Gg6WkkIoDPMUaLRT61M=;
        b=uDR6PNcua3HCpj2FufJg7p0yu83IfWR7tlxn2d97fQZAdSCDYkO2D1jRRKKcRtQWZF
         pr1Cy4B721HjY8VPAgNih1+3ufqMMJxRR0C/hXCHQbHA0xWrFIfXY6hzOrdl1v2Yq7wF
         n8FlSn/vvuiaQ+TvMc2zRpztcrIF8AZu5hJZPrlXOctURLh9a/wnm/bb/Sj7ezs27V9G
         oqpWxQzkaNmKjgzWEvAc5mkxm6tOUKx4lsFr1IoYZaEenzyZ7G7yB0xZMERwWXdoW2XO
         9lZDu5pBa9cfHOzQ5qBdbVDSJbl8Hb7XA60DDCtWAnnt5jvDqUR7tgJJa0wmjqYlorBR
         3Nog==
X-Forwarded-Encrypted: i=1; AL+hErGCT6+HLPv5o8P+L/GfQ4WDbj8fpSS3pSUqHppLl5dMhXDMH3vRp6bSjNaE151N1CfpITM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLboh1QuRhSdYNEFNhtVunwwu7m6FC93e4kEWdXPLiFnACcK4r
	luVABkPcOM9tEkQVm/rpts8uGsz+jP/6fAqtfxAGL2yqCX2FMWYlZcsz
X-Gm-Gg: AZFdTZcATvdU2iovmlTQ87wg8FvOMCuAgEmd6FVPaoxScZCntqqqcQn7JI4oc205O5H
	Eqakzu+EjsW2LH0uPmXWuF5bUK0CTUUD8BPqMXZCcZDwjfgj9TnufZmB4MbE4JjD8Qij357Zzm8
	tbuvHCt9wL9OJ6TQcS6AfCWC4gb2JaFENDae0tTOFacIpKzzutCMKXfJBEi1Wjf2Ro6gWQaMWxT
	gDAldQ7myCsJFLwXZvgFu/l8sKaR43VQ1Xmw/o4dZWO5KqKzstXuHBEvsyvAnJrQdj/6Dr5rwsA
	CdRrF8qlsk8CbsVE83JQra1a07Ph6RUbARK/7JmS5asb09fs7qzQmrAyZJUjf+bvRAWPYN2j8Hi
	WwUSOEOJ+7X+Y7vIais2LVOJNx/7d449KtIzLcj+Y/RmLpOm/ri5ZX7PWuquS+nk8FNddkDyTP9
	hbFfCD/8R+hoiHBszoKMbmOWqJN1pX8IgE/c3Z0Qc9EQimMCrjeQwJVurhRrq4DYWLFIsHHn0YX
	I7wnMutsY39DASpgnLnyEYDjKygNNptGHKK0GmVs/DWpirdHSkZJHKBLH3h2VBSvwxIWZvN6aSs
	2nNxbn0E4rao79qaR5D1dHwgJGk2SldA8hrSoiJyVffdJle1U+aDmRzrFkl/Apg=
X-Received: by 2002:a17:903:2b0f:b0:2f5:339f:951f with SMTP id d9443c01a7336-2f58cccc63emr9144605ad.45.1797666796375;
        Fri, 18 Dec 2026 23:53:16 -0800 (PST)
Received: from localhost.localdomain ([85.211.246.197])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm6665735ad.73.2026.12.18.23.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:53:15 -0800 (PST)
From: nanx95726@gmail.com
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	x86@kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vkuznets@redhat.com
Subject: [PATCH v6] KVM: x86/mmu: Wait for lockless SPTE walkers before freeing shadow pages
Date: Sat, 19 Dec 2026 15:53:07 +0800
Message-ID: <20261219075307.34161-1-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-279196@kernel.org>
References: <sashiko-outbox-279196@kernel.org>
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

From: Hang Nan <nanx95726@gmail.com>

Wait for vCPUs in READING_SHADOW_PAGE_TABLES before freeing zapped
shadow pages when an arch remote TLB flush handles the flush without
waiting for lockless shadow page table walkers.

kvm_mmu_commit_zap_page() relies on kvm_flush_remote_tlbs() to publish
its page table modifications and wait for all vCPUs that were walking
shadow page tables locklessly before it frees the zapped shadow pages.
On x86, kvm_flush_remote_tlbs() skips the KVM_REQ_TLB_FLUSH request and
its wait whenever kvm_arch_flush_remote_tlbs() returns success, i.e.
whenever kvm_x86_ops.flush_remote_tlbs() reports that it performed the
TLB invalidation.

The Hyper-V guest-mapping flush used by vmx when KVM runs as a Hyper-V
L1 guest with nested virtualization (HV_X64_NESTED_GUEST_MAPPING_FLUSH,
bit 18 of ms_hyperv.nested_features) is such a callback.  It invalidates
TLB entries via a hypercall, but it does not synchronize with vCPUs in
READING_SHADOW_PAGE_TABLES.  Consequently another vCPU can still be in
shadow_page_table_clear_flood() and dereference a kvm_mmu_page through
sptep_to_sp() after kvm_mmu_track_write() zapped and freed that shadow
page.  The lockless walker then writes to sp->write_flooding_count in
the freed kvm_mmu_page_header (a 4-byte write at offset 0x4c of a
184-byte slab object), i.e. a use-after-free.

Add kvm_flush_remote_tlbs_sync() for callers that need the arch remote
TLB flush path to synchronize with lockless shadow page table walkers.
When the architecture handles the flush, it waits for vCPUs in
READING_SHADOW_PAGE_TABLES using the existing per-CPU cpu_kick_mask and
a single smp_call_function_many() wait; otherwise the existing
KVM_REQ_TLB_FLUSH wait is used.  Use the new helper only in
kvm_mmu_commit_zap_page(), so other full flushes and range/per-SPTE
flushes that do not free shadow pages do not pay this cost; this also
covers large range flushes that fall back to a full flush, and any
future arch flush callback.  Do not kick vCPUs in IN_GUEST_MODE: such
vCPUs can only start a lockless walk after exiting guest mode, and
smp_store_mb() in walk_shadow_page_lockless_begin() orders the walk
against page table modifications.

Fixes: b08660e59dbd ("KVM: x86: Add tlb remote flush callback in kvm_x86_ops.")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 arch/x86/kvm/mmu/mmu.c   | 17 ++++----
 include/linux/kvm_host.h |  1 +
 virt/kvm/kvm_main.c      | 88 +++++++++++++++++++++++++++++++++-------
 3 files changed, 82 insertions(+), 24 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 2571dae..8db2041 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -575,8 +575,8 @@ static void walk_shadow_page_lockless_begin(struct kvm_vcpu *vcpu)
 		kvm_tdp_mmu_walk_lockless_begin();
 	} else {
 		/*
-		 * Prevent page table teardown by making any free-er wait during
-		 * kvm_flush_remote_tlbs() IPI to all active vcpus.
+		 * Prevent page table teardown by making the free-er wait via
+		 * kvm_flush_remote_tlbs_sync() for the lockless walk to end.
 		 */
 		local_irq_disable();
 
@@ -2881,15 +2881,12 @@ static void kvm_mmu_commit_zap_page(struct kvm *kvm,
 		return;
 
 	/*
-	 * We need to make sure everyone sees our modifications to
-	 * the page tables and see changes to vcpu->mode here. The barrier
-	 * in the kvm_flush_remote_tlbs() achieves this. This pairs
-	 * with vcpu_enter_guest and walk_shadow_page_lockless_begin/end.
-	 *
-	 * In addition, kvm_flush_remote_tlbs waits for all vcpus to exit
-	 * guest mode and/or lockless shadow page table walks.
+	 * Publish page table modifications and wait for vCPUs that were
+	 * reading shadow page tables locklessly before freeing the pages.
+	 * kvm_flush_remote_tlbs_sync() waits when it falls back to a request
+	 * and also waits for lockless walkers after an arch remote TLB flush.
 	 */
-	kvm_flush_remote_tlbs(kvm);
+	kvm_flush_remote_tlbs_sync(kvm);
 
 	list_for_each_entry_safe(sp, nsp, invalid_list, link) {
 		WARN_ON_ONCE(!sp->role.invalid || sp->root_count);
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index 0e1cf5c..1168584 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -1621,6 +1621,7 @@ int kvm_vcpu_yield_to(struct kvm_vcpu *target);
 void kvm_vcpu_on_spin(struct kvm_vcpu *vcpu, bool yield_to_kernel_mode);
 
 void kvm_flush_remote_tlbs(struct kvm *kvm);
+void kvm_flush_remote_tlbs_sync(struct kvm *kvm);
 void kvm_flush_remote_tlbs_range(struct kvm *kvm, gfn_t gfn, u64 nr_pages);
 void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
 				   const struct kvm_memory_slot *memslot);
diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 88a131b..d8393e7 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -317,27 +317,87 @@ bool kvm_make_all_cpus_request(struct kvm *kvm, unsigned int req)
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_make_all_cpus_request);
 
-void kvm_flush_remote_tlbs(struct kvm *kvm)
+/*
+ * Return %true if the architecture performed the remote TLB flush, %false if
+ * a KVM_REQ_TLB_FLUSH request is needed.  Callers that modified page tables
+ * rely on the request's barrier or on the explicit smp_mb() in
+ * kvm_wait_for_lockless_walkers() before reading vcpu->mode.
+ */
+static bool __kvm_flush_remote_tlbs(struct kvm *kvm)
 {
 	++kvm->stat.generic.remote_tlb_flush_requests;
 
-	/*
-	 * We want to publish modifications to the page tables before reading
-	 * mode. Pairs with a memory barrier in arch-specific code.
-	 * - x86: smp_mb__after_srcu_read_unlock in vcpu_enter_guest
-	 * and smp_mb in walk_shadow_page_lockless_begin/end.
-	 * - powerpc: smp_mb in kvmppc_prepare_to_enter.
-	 *
-	 * There is already an smp_mb__after_atomic() before
-	 * kvm_make_all_cpus_request() reads vcpu->mode. We reuse that
-	 * barrier here.
-	 */
-	if (!kvm_arch_flush_remote_tlbs(kvm)
-	    || kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
+	if (!kvm_arch_flush_remote_tlbs(kvm)) {
+		++kvm->stat.generic.remote_tlb_flush;
+		return true;
+	}
+	return false;
+}
+
+void kvm_flush_remote_tlbs(struct kvm *kvm)
+{
+	if (!__kvm_flush_remote_tlbs(kvm) &&
+	    kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
 		++kvm->stat.generic.remote_tlb_flush;
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_flush_remote_tlbs);
 
+/*
+ * Wait for vCPUs that are reading shadow page tables locklessly.  A vCPU
+ * keeps IRQs disabled until the walk ends, so waiting for an IPI on the
+ * vCPU's current CPU waits for the walk to finish.  vCPUs in IN_GUEST_MODE
+ * only start a walk after exiting guest mode, and smp_store_mb() in
+ * walk_shadow_page_lockless_begin() orders the walk against page table
+ * modifications.
+ */
+static void kvm_wait_for_lockless_walkers(struct kvm *kvm)
+{
+	struct kvm_vcpu *vcpu;
+	struct cpumask *cpus;
+	unsigned long i;
+	bool found = false;
+	int me;
+
+	me = get_cpu();
+	cpus = this_cpu_cpumask_var_ptr(cpu_kick_mask);
+
+	/* Publish page table modifications before reading vcpu->mode. */
+	smp_mb();
+
+	kvm_for_each_vcpu(i, vcpu, kvm) {
+		int cpu;
+
+		if (READ_ONCE(vcpu->mode) != READING_SHADOW_PAGE_TABLES)
+			continue;
+
+		if (!found) {
+			cpumask_clear(cpus);
+			found = true;
+		}
+
+		cpu = READ_ONCE(vcpu->cpu);
+		if (cpu >= 0 && cpu != me && cpu_online(cpu))
+			__cpumask_set_cpu(cpu, cpus);
+	}
+
+	if (found && !cpumask_empty(cpus))
+		smp_call_function_many(cpus, ack_kick, NULL, true);
+
+	put_cpu();
+}
+
+/*
+ * Flush remote TLBs and wait for vCPUs that were walking shadow page tables
+ * locklessly before returning.
+ */
+void kvm_flush_remote_tlbs_sync(struct kvm *kvm)
+{
+	if (__kvm_flush_remote_tlbs(kvm))
+		kvm_wait_for_lockless_walkers(kvm);
+	else if (kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
+		++kvm->stat.generic.remote_tlb_flush;
+}
+
 void kvm_flush_remote_tlbs_range(struct kvm *kvm, gfn_t gfn, u64 nr_pages)
 {
 	if (!kvm_arch_flush_remote_tlbs_range(kvm, gfn, nr_pages))
-- 
2.56.1

