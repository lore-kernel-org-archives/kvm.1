Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661580;
	b=MZrdnsfoSxdSKQNOj00hacQlpVkrDphTzpX9FkQwjW5EgLpiuI7H6QYTAtITPpOt8rJb
	 TX6pxGd1BViUqnduz/7RT4gKbp1Z5svkT69TjeDLsABitsNSWhDHfpJBVtMT3nYMUHFPo
	 Ve8o/bU8Xr1GhuVZg83+X8lU6T3CNW/l/scoYtNCx2zRZ6P9QYezLWC9WPUeo+2ENrhox
	 9by1jFbVSea0Keutcfqrgh+qN337q0uAY9NNv+UTBKBF/+qNZxbZ8BueiDdGrlzErLBmI
	 gHfX+cMh+jMbRFRuAzgnrXLEqJ604emsVOzYpOSszGghg+aD0Ox4An+CZrwsKh09Mow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sObXLXeGc1GwkKDqQnnUOnxQpElEPVhQqS2sMs70pP0=;
	b=TrJ7HUbdJ91+xpDa8K2TtEoGcBGePiAlUxz0XYaC6AMJOqJbroelI7zTQH1ni4G4oNR3
	 5X3hGzfj0/RVEDKi1iri01tJobE/9mbXHlbhgEhk7p27KyRwfGzao3clE5LEknlGMfFwu
	 w9oXQC1CInbcCn1iAPf4oc3pddMNaMA2AF5XOpu83oc+1rH53mH4xlcytjiGzsKsdfC2J
	 NmIgvJzLMgQWCu5EKFbP094atsDtIvK99OA53Yb87+m3RDJFFM3I3znbJjrqGho+fW3u4
	 M9kHrShAPs70znWDh9ZBm1CFfWpidpFh0v404QLcdeQgtAIZNbCTMgOo8ANZ3YvJ5Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eq+Jig5e;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BF2606A337
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 06:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0BF2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eq+Jig5e
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso1432724a91.1
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 22:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661579; x=1798266379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sObXLXeGc1GwkKDqQnnUOnxQpElEPVhQqS2sMs70pP0=;
        b=Eq+Jig5eGne9hUYTJAu3xrC6QojigjCvAPVD4RVJzHrIcmKj08oa2jvIrz13/4gFsz
         CyQKyGKGHRbjylEVn36In1FWiBNkerSf4okAIUMXgJoYIu4F0S74TtpKFUM0YCOBllgD
         lHBeaSBIagRR2gm/YaUfNQXnjGPrrzJ/BKc0lqcKKfP527w1Bq4QAc/MNHU56KskI+XD
         QAZEfR9R2Lgf6uSsnGE6BT88+8aF+ktHXkudk8bSX4LsZt74DnmslOrZNYGE03Z3+izo
         T+2DfDpEoAEKaq9GnXr9IdT6dmWBNSFWezgmsmMbTz+mXPB5JbA+2lPzkaesia62Tzi4
         xmjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661579; x=1798266379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sObXLXeGc1GwkKDqQnnUOnxQpElEPVhQqS2sMs70pP0=;
        b=TM/w/3K3TxaNUOz8tQiPwfZ/F/meSigIU3zozkm+Mbj/2lbrJDyBKgI7brZLMsLQmc
         NMMQf6LLdkMJohLWLuxwRESCoE5p3nD3sLlAbJ3kBcCYLh/L1oEAv8iacIM76r5yli3c
         LCQSxdYA+a6QgJiwlSFpM6ctEU10iuNyY20j3o+c7U54ZmJX3JruOA89hKAwMFP/i1LW
         C9KxVRbszGQEIVLhOLfbeRj8l5L0D8jMhlH86YQzA0EwQ+rr5e/CWK3GVdNrrS97N7XU
         JM6DietXVeMHKqXmxDgmWZK1K03SBUWB4B3rKhDDCdfvvgrt5OEJnqv/D04dGE7CZUgb
         uvwQ==
X-Forwarded-Encrypted: i=1; AL+hErHUWYHqiyle+XmYz6NdfE2RG3H4ng700eomLWZEz/0MbaIqJ/wE9i06eXnmf8IkEfLPPXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcefDHHhps874Z5H4z1Q3txMV2eGJA0PG6BII8qrcNp4yyaBak
	DZUbHsuc74Gqy+KaM0EGhEsardh/Pkv2mF8JOgwxqXEr89+t+Kc9SQoz
X-Gm-Gg: AZFdTZeOTNN7Ixse3A6fN3/GEw0MV1VvBMnx/LfS9TlpbqHvw2EFVIxSnGJ3x0eUmKf
	jYvHsUPFaiTw+H1+m8kBRFCaWE6lB7MOzhJyoaOIPgNcIrWMil2GVKS+FQDgtmf/hBTFvb0MYeB
	7BIXS+FYNqAiG0w/eYPkYdLDQE2tGkHop5KTx5h6DhfEsqZdsfLPniLvjBRpukMvhFLBeS0PG30
	8HlFGV1zKnafdjBRQ0qXcgdmyHFcrtN+dVQHNBGt3Ccqs9/bjnP+3v4oJvF2EROo22J75eNPWNE
	EnzDHM9a6PoqIre3MA2UsrVpKoZYChbFnHTsloDYGzAn6OtgPbL4DwNJD5fQ8kY/UaNxhjlGTtG
	05hgL7bwY1zikmxQZig5OiuifTguWAqsX+auO4COPshRgt3yG5l6fYBXAXSoPlmz/ayDTCsToLB
	sQ8tP4YiufsDI8HHuRrAMTRtz1zNoONk41YgeRmWF7FNOmOTjnsG+TMtkfC8zY6gzKVOHHJrkVx
	tITQT1DaHGVWLk6/jkSYqJPs6W/I+L1/jJF9dY26oC4N7yng9G4ShOv9tLhXCN3u/caShgF6Zl/
	V+GFjmioovnZoEG+bs7YrpY8knMN73k5XaaYBOM3XwfUzUsoEnxgqyf3B3v0TZ8=
X-Received: by 2002:a17:90b:4485:b0:3b4:fcba:8f7d with SMTP id 98e67ed59e1d1-3b9b3af6ceamr762203a91.29.1797661579042;
        Fri, 18 Dec 2026 22:26:19 -0800 (PST)
Received: from localhost.localdomain ([172.197.201.174])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm2451870a91.12.2026.12.18.22.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:26:18 -0800 (PST)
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
Subject: [PATCH v3] KVM: x86/mmu: Wait for lockless SPTE walkers before freeing shadow pages
Date: Sat, 19 Dec 2026 14:26:10 +0800
Message-ID: <20261219062610.11094-1-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-279098@kernel.org>
References: <sashiko-outbox-279098@kernel.org>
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

Return whether the architecture handled the TLB flush from
kvm_flush_remote_tlbs() and, when it did, wait for vCPUs that were in
READING_SHADOW_PAGE_TABLES before kvm_mmu_commit_zap_page() frees the
shadow pages.  Wait only at the shadow page freeing site, not on every
arch remote TLB flush, so range and per-SPTE flushes and TDP MMU flushes
do not pay for lockless shadow page table walkers.  Batch the IPIs for
all target vCPUs into one smp_call_function_many() wait via
kvm_make_vcpus_request_mask().

Do not wait for vCPUs in IN_GUEST_MODE; they can only start a lockless
walk after exiting guest mode, and smp_store_mb() in
walk_shadow_page_lockless_begin() orders the walk against page table
modifications.  When kvm_flush_remote_tlbs() falls back to
KVM_REQ_TLB_FLUSH, its existing wait already provides the required
synchronization, so skip the extra wait.

Fixes: b08660e59dbd ("KVM: x86: Add tlb remote flush callback in kvm_x86_ops.")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 arch/x86/kvm/mmu/mmu.c   | 47 +++++++++++++++++++++++++++++++++-------
 include/linux/kvm_host.h |  2 +-
 virt/kvm/kvm_main.c      | 15 ++++++++++---
 3 files changed, 52 insertions(+), 12 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 2571dae..9dc3f7b 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -603,6 +603,38 @@ static void walk_shadow_page_lockless_end(struct kvm_vcpu *vcpu)
 	}
 }
 
+/*
+ * Wait for vCPUs that are reading shadow page tables locklessly.  A vCPU
+ * keeps IRQs disabled until the walk ends, so waiting for an IPI on the
+ * vCPU's current CPU waits for the walk to finish.  vCPUs in IN_GUEST_MODE
+ * only start a walk after exiting guest mode, and smp_store_mb() in
+ * walk_shadow_page_lockless_begin() orders the walk against page table
+ * modifications.
+ */
+static void kvm_mmu_wait_for_lockless_walkers(struct kvm *kvm)
+{
+	DECLARE_BITMAP(vcpu_bitmap, KVM_MAX_VCPUS);
+	struct kvm_vcpu *vcpu;
+	unsigned long i;
+
+	bitmap_zero(vcpu_bitmap, KVM_MAX_VCPUS);
+
+	/* Publish page table modifications before reading vcpu->mode. */
+	smp_mb();
+
+	kvm_for_each_vcpu(i, vcpu, kvm) {
+		if (READ_ONCE(vcpu->mode) == READING_SHADOW_PAGE_TABLES)
+			__set_bit(i, vcpu_bitmap);
+	}
+
+	/*
+	 * Batch the IPIs for all target vCPUs into a single SMP function call,
+	 * and wait for the walks to finish in parallel.
+	 */
+	kvm_make_vcpus_request_mask(kvm, KVM_REQ_OUTSIDE_GUEST_MODE,
+				    vcpu_bitmap);
+}
+
 static int mmu_topup_memory_caches(struct kvm_vcpu *vcpu, bool maybe_indirect)
 {
 	int r;
@@ -2881,15 +2913,14 @@ static void kvm_mmu_commit_zap_page(struct kvm *kvm,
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
+	 * kvm_flush_remote_tlbs() waits when it falls back to a request, but
+	 * an arch remote TLB flush only invalidates TLB entries and does not
+	 * wait for lockless walkers.
 	 */
-	kvm_flush_remote_tlbs(kvm);
+	if (kvm_flush_remote_tlbs(kvm))
+		kvm_mmu_wait_for_lockless_walkers(kvm);
 
 	list_for_each_entry_safe(sp, nsp, invalid_list, link) {
 		WARN_ON_ONCE(!sp->role.invalid || sp->root_count);
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index 0e1cf5c..ecc340e 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -1620,7 +1620,7 @@ static inline void kvm_vcpu_kick(struct kvm_vcpu *vcpu)
 int kvm_vcpu_yield_to(struct kvm_vcpu *target);
 void kvm_vcpu_on_spin(struct kvm_vcpu *vcpu, bool yield_to_kernel_mode);
 
-void kvm_flush_remote_tlbs(struct kvm *kvm);
+bool kvm_flush_remote_tlbs(struct kvm *kvm);
 void kvm_flush_remote_tlbs_range(struct kvm *kvm, gfn_t gfn, u64 nr_pages);
 void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
 				   const struct kvm_memory_slot *memslot);
diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 88a131b..40f424b 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -317,7 +317,11 @@ bool kvm_make_all_cpus_request(struct kvm *kvm, unsigned int req)
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_make_all_cpus_request);
 
-void kvm_flush_remote_tlbs(struct kvm *kvm)
+/*
+ * Return %true if the architecture handled the remote TLB flush, %false if a
+ * KVM_REQ_TLB_FLUSH request was sent to vCPUs.
+ */
+bool kvm_flush_remote_tlbs(struct kvm *kvm)
 {
 	++kvm->stat.generic.remote_tlb_flush_requests;
 
@@ -332,9 +336,14 @@ void kvm_flush_remote_tlbs(struct kvm *kvm)
 	 * kvm_make_all_cpus_request() reads vcpu->mode. We reuse that
 	 * barrier here.
 	 */
-	if (!kvm_arch_flush_remote_tlbs(kvm)
-	    || kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
+	if (!kvm_arch_flush_remote_tlbs(kvm)) {
 		++kvm->stat.generic.remote_tlb_flush;
+		return true;
+	}
+
+	if (kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
+		++kvm->stat.generic.remote_tlb_flush;
+	return false;
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_flush_remote_tlbs);
 
-- 
2.56.1

