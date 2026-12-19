Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668218;
	b=M5GFNDVHl3VOziByMh658HBTSiTuSbVDXllcNQr2/pQx1Ys+THzI+PIpDRluJ8iSurR5
	 L9119l1bfSBO/Nih/ontdaWDPsGT2Yr/L5kItE6pxv5kl68TLyQFtHCezjKbX2poCREkB
	 Kr9XptU8I5f/I2kORDbhZ+G81l2ASvIuYRHX1vn4i0TXn5izr/mvy0bzhVEz4271DAETi
	 NzDAOTYVbUuxc3LNBoVmFpru9/TB6uYM36HTwS4t7MBceKiU8i7DU11j3jjRvcLp10yvL
	 ABh5J/u95SpZuwdt0+WPdB7dk49FtzCiSvQE+BkU1+4EfSrpzmyY8VK41iYyjYAv37w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Osq49hJGD1q9EXwp7auOIkAFtJSkUTQqDhqgTORSg74=;
	b=M3s3n6pngo9Z0dmJvM8tuX4Z/FYyie3bN4oLucTkmWXyNokEu58qynhphi7Nrsu5pWzh
	 qL5oKKvDAoUWG8NC5DcJJuNvY98SYyi4ebkeqIUX3XGGNzlin8iX/Kr9vDY6kp04AukZG
	 UNgglI2nZioSMOzJXuOb2enlM77g0UybxQSGfhRu5P/uW0LsHGE/q6pAhRL28W+lJpRD6
	 lPNRjJ/NgsKrGnUzG2uknQ0q4zz3jbOSdGFsZikp7+bLTjzJy2rhbhs4O6eZa+xSvFmbI
	 OFaB30Y3/pmsuH++r5GF75nw1KNsDzl2M42lGtV92OC0NCfDgMBlSDzcnJOYKgmAx0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EI5CcseR;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFA9606A332
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 08:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FFA9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EI5CcseR
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f0f18feff0so9981415ad.1
        for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 00:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668217; x=1798273017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Osq49hJGD1q9EXwp7auOIkAFtJSkUTQqDhqgTORSg74=;
        b=EI5CcseRET4AcT02+b+LVjOR79nGsUywr2uZeehrlDquDCJXB56EZTxrOTcVBr5NRt
         wtMr5I7NkjVdwdR55faBHbfKHRY0crQ0ddnaBMOxucxOWF+jCV6IPsUR4iESEd60SzQh
         XiGUSErYfimUPrTGrYlbeexB5EIF/OdpEYgwCPmMy2fpt+IOfixhqp1A0tk3bQvstMI1
         zz5FVJC8gRTngC/leuPWFdZ0KKENTrOJ+zcKJ3saySpn00jgvn1iKziLl2iRZ1nD/DQZ
         kVMQY6H8O2Yd/YkzIHnGCSwAeUIhdIypsRRsEDqgrXFoUPmYVPsnRwI3j80GrLiigFT1
         usRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668217; x=1798273017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Osq49hJGD1q9EXwp7auOIkAFtJSkUTQqDhqgTORSg74=;
        b=VTMMogfHvUvvc99HcDp1XY7WV9IL39xwwhVzIYmT8lITphvDTa7JPSs0YqSaf9cTux
         ospi63sygg/0NcLfUmiWWZOwp2uGbKtf1g3/uPveCffDG7QSp46J8QpcXK00z1NTTboz
         xNQp7FMXcOr3HocUNTBZ3giFV3JbLukaauje9zI/qdiFk6u3J7os3KAar6HvrDgm+oMd
         YbyExc4gQmAbgZl9VgCRrayJ3CGp/U5JjYaVExRTDoUydP7GRp2XG7oeBy3IFt4HGxND
         Hsi/v9bi9llZaXpE+q7iywnvpZu8FuFAF+iGCMDR3xL0b9bI96K0gd0mg5ooPXGqlJln
         v3YQ==
X-Forwarded-Encrypted: i=1; AL+hErGk0UzFB4wAXotElAsfA1c0Qv6BKmxjRIOihQ/T/YCuEfgOyr2UbhReB7ORNeqV1oEtYEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEn+dL0zt+s2FUcj2FWloJf/1wCFyowfcnL4dR0uO7UqC826rB9
	mFbbgDLz8YwizDaA4QbwHbnuPsMs9JAJWC0Z2WfkHsxcF6JBISpXJfFr
X-Gm-Gg: AZFdTZf4Bf5KjS6f3v0B6gsmz5gWzZ58xmUEdxJLk4cEreU+87HShI/ltAkIg3IA72T
	BxY9FjFVnJ4ch92INL0q+89SI+ClhIVvXshS5VjFs7oSCxUSJtaiYBw+BUZS7A1RwlAUvY/sCXe
	tuyhKa5bBdOWW1rLBhTLQUggBBF9Lvf4iUN69iWY9qCyP2jyIO7YlLoAfDgm3GuGdY2V9vulf25
	6n0xtvXsNmM15PBxjke3VhPE+urE0ytLN3ligc0YeAzNzFMKX0J5ya078rkYcRpccNCb6v2tLH9
	y5W531E2mDdsXpFgWZWrIQifCa0AzpFVwEZj2gGeGtgkz2dVyQrxzcl5NKOTavwFH3g0p/hdA98
	cloZyPnoXUDaX+0nPKOcC4qUl5+S47JokC9gEfzSbReWZI6BZ8sOAt7jbrEwXTWQjT4q5fNOJJx
	as1YZsGr5+zCNR/mulej7JQVKUOaEdbwPdOjItvSfm1oxEF2jicPvhi0flp4Wb5vXY9xokM8x3N
	224McRLYHEYmrvnpZQ9DBfQbOcgcRdUERmk8ZGnHlu5ldk5HC3AG1tA0jjLwPq0qchqgavBNE5Y
	3Zl7l7iA1A34GGvHGILg98PQ5b0YNEWCPlO1gcAyuJwmKaSMPmLXzxoqq4dJydc+lSV0MYIqW5i
	fJqNp8tjiXuTPnAIrfBhYYtZKPtHeEEtACxLG2YtLIOQ=
X-Received: by 2002:a17:903:32c2:b0:2f5:335:9ccd with SMTP id d9443c01a7336-2f58cb3bac3mr7980085ad.5.1797668217177;
        Sat, 19 Dec 2026 00:16:57 -0800 (PST)
Received: from localhost.localdomain (ec2-18-162-207-142.ap-east-1.compute.amazonaws.com. [18.162.207.142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52ac57sm6780995ad.71.2026.12.19.00.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:16:56 -0800 (PST)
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
Subject: [PATCH v7] KVM: x86/mmu: Wait for lockless SPTE walkers before freeing shadow pages
Date: Sat, 19 Dec 2026 16:16:47 +0800
Message-ID: <20261219081647.35013-1-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-279217@kernel.org>
References: <sashiko-outbox-279217@kernel.org>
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
 arch/x86/kvm/mmu/mmu.c   | 17 ++++------
 include/linux/kvm_host.h |  1 +
 virt/kvm/kvm_main.c      | 72 ++++++++++++++++++++++++++++++++++++++--
 3 files changed, 77 insertions(+), 13 deletions(-)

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
index 88a131b..4900606 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -317,10 +317,20 @@ bool kvm_make_all_cpus_request(struct kvm *kvm, unsigned int req)
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_make_all_cpus_request);
 
-void kvm_flush_remote_tlbs(struct kvm *kvm)
+/* Return %true if the architecture performed the remote TLB flush. */
+static bool __kvm_flush_remote_tlbs(struct kvm *kvm)
 {
 	++kvm->stat.generic.remote_tlb_flush_requests;
 
+	if (!kvm_arch_flush_remote_tlbs(kvm)) {
+		++kvm->stat.generic.remote_tlb_flush;
+		return true;
+	}
+	return false;
+}
+
+void kvm_flush_remote_tlbs(struct kvm *kvm)
+{
 	/*
 	 * We want to publish modifications to the page tables before reading
 	 * mode. Pairs with a memory barrier in arch-specific code.
@@ -332,12 +342,68 @@ void kvm_flush_remote_tlbs(struct kvm *kvm)
 	 * kvm_make_all_cpus_request() reads vcpu->mode. We reuse that
 	 * barrier here.
 	 */
-	if (!kvm_arch_flush_remote_tlbs(kvm)
-	    || kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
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

