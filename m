Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665335;
	b=DhS1CUisL+ZUh3aeXWLOdKwjjVAr7eil+UARpQjyGOInPXmwRM/bl0b3gkLOsYif7GJX
	 bWtaJ+qMuilQvxznpSc1wO/CZgrWhShp55+Eg1lCxPN2vohtAaTLoWqfvLloZbaDt+2w7
	 fqF7MG92iJpz3W5VH6twwbRP0ixfQk0koV6c150adiFvU12y6+eTf8CR6mqklrFAZl+V5
	 lO0v1E7ReBdJGuI67XI8zGEf3weOIij4Q4dHBd32lzGBNpG47GwU2+lNz3V0TzAbDpx6H
	 fLGSG4zPuj4tXhbje5eYk5NsTo9WNSzS4WJ2ZgDkIQeK2oQDfNTMzGvyUn8t1Vtg1DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vrpo+pr4YaZODoweMiIa4msdPdzN3hjwmZh5ZuJ+Zrc=;
	b=4aYeIoaAZ4Zig961TSzzWNwl3wzFyGOyufcwko1Gjyjm9nWwKi5yQ+rUqBnUd71R8/2v
	 6vlO8NGBbHJB7QLQ4KJfrxzZHW7NlMBu8qAfuwyaX1wLa3gRmISXkTg1pbxhvdG8my872
	 pKOW1RJ+XIETuqbxGV02qhH9bJcUuQ9EPnT11jixwrRETEqNtE3HoRl6iJEgcd9d5KZT5
	 D4R6jKKv33gsB0jKJrVPrIwaJxwIhcq+xVMVO8usDsInMVITxphEUVVGruhjcEMu/aFmW
	 14gypcX56XvpmYKzHLYj+85eDZbeS0xmxR58CGRiC3n1hB9WoExDILPpJO4EMio0foQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HErU8Kcl;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0DB606A331
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 07:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0DB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HErU8Kcl
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso2196263c88.1
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 23:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665333; x=1798270133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vrpo+pr4YaZODoweMiIa4msdPdzN3hjwmZh5ZuJ+Zrc=;
        b=HErU8KclDGIkUDaGbXlsxjN1YTPiWkuoNF5XBgVno5+4GiN5u2zw9mM9wIvh47DF66
         69CBY9J24RxNo4dySLumRxPPgVlJCV5M7TobJooYtAJaLmt8LteDbSyQQnV6TGkeOrQB
         l9FMWWAe2Kdl2cHA3PY0OoW83UhIoF3jeM/gye3Sls/rOvtZzyS/3NiK3KCLNjzUjqFj
         17hoQ7TF83Nj3mbNI4HtrfdlfoJl87Pz0uY00Nlx6AbgNdd7jQRW23UFRbsJYwKCHVHq
         afTW0KMuI+X19uIhG5w/mFGWqkGVQb8/K/VAeahThCGZRMSmR6qga/nXCqlxoyG7w4my
         IJBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665333; x=1798270133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vrpo+pr4YaZODoweMiIa4msdPdzN3hjwmZh5ZuJ+Zrc=;
        b=gXdiZ962rwe1182rA4pBpw50SsEuB8MmqAe0XYZVxGKG8J0ZBUeFw4r3/rLvmNVdD8
         A00P37SO+PcsM2eCpbij10uLyad15zhqrGHil5g1E49rVlaWgybRqdQuKpAQXFC4ljyI
         ZumV+BpjU/O8ZtsW6v1mi57BY01UtOF51XDZFnjz+pvgYz/ZfWWUsVS8FUg4v1Bvb5Wv
         Den5NeKA0lEAMbNLms7dJibItkz7YhXTcbPwV/GYOQw5gZBFsMG0VzhKWNiy44CHCE7/
         tTmhJZ1VgKNNPCxVoZlRSgXnhlo/BjHMFe88QYEaRg+1GkVd3fdkqy7+hI5IotqROioL
         tD0w==
X-Forwarded-Encrypted: i=1; AL+hErFGD9kj5S6kdkEza68g060S1Jpx/cBJPNCB1RF5v3+0qAQlM1EstGDra3HqrA/bJTh7jWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIMvsHS6EO0h2rwYroFDSaLtlch8kLlyDb9IJjXjbHGqd72JP7
	1euCs3MVZ8s37QRL79djZ1gxUZVvMqpli6FVJwhmW5qMnGh1cyORH0tN
X-Gm-Gg: AZFdTZdYEaOR1MqqV4IjARnHNy2yhX+RJrilTxGulB5Ioa3TW4vGJ2SmI1QL1+LDLSG
	tHwy/pQZtJ/Z73t2Lht2ior3foCyDMz3jfUTtsu5lrFd3zAoOdVV/aRAf6JUvbw+u/NOQPSwbop
	nmFcBBZw9UMAsEQ+rf19D2d+Dcq9FL9DaLZlFhOOeD7QrB/6D9tRK5pVIdLUcQ7ednve9yfEmwd
	NWqLIxsjatPQe52DVxiLDi2/1j/j86U/WTENp+75nGIGJOe3XV0Y5VZhzB0DG6GNzjURz7jUltr
	jakZAzR4Y16v+S8a/rt7z9QUmAsABs27RPkQ+7Bj5v1THTea+3zedtohTl3caoefSoakj9R71/j
	YD83bKZnQBZ3AHWdqndwmYPxyr6lgJAkCvsmQzXUjQc/Qt2iYp5KbkdFp8Px3OexKaCKGJm4VDz
	AfPOAlDTJwfKHmFNtdgsWcr2WENcZLshrzi2YWb4+Kl6mfxnW0X5uCfZqC7X0BN3fo5BqHG4mMx
	u1/8cbCuzdLfSe8dIHJOsgU4BF/YKlyl+WQ1y6sFlR+SaxxMSinWbIcSYMvNimj5DWoyRIJM6P/
	F6O73PiVrINWvhAg36L5SeYYnGGMVeN7lS3nA8KHdwfyLIddbTkrrmmdvnqojxcIgT65mu5MHmw
	J47m1XYtJ/kLnriDkh3B3kKvLer3tkisWZHLcXzUuP/0T
X-Received: by 2002:a05:701a:cbcd:20b0:1b7:7f4e:7fd2 with SMTP id a92af1059eb24-1c1508a4aa1mr1347713c88.32.1797665333263;
        Fri, 18 Dec 2026 23:28:53 -0800 (PST)
Received: from localhost.localdomain (ec2-18-182-14-88.ap-northeast-1.compute.amazonaws.com. [18.182.14.88])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm3886155c88.0.2026.12.18.23.28.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:28:52 -0800 (PST)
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
Subject: [PATCH v5] KVM: x86/mmu: Wait for lockless SPTE walkers before freeing shadow pages
Date: Sat, 19 Dec 2026 15:28:45 +0800
Message-ID: <20261219072845.33122-1-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-279158@kernel.org>
References: <sashiko-outbox-279158@kernel.org>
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
kvm_mmu_commit_zap_page(), so full flushes and range/per-SPTE flushes
that do not free shadow pages do not pay this cost.  Do not kick vCPUs
in IN_GUEST_MODE: such vCPUs can only start a lockless walk after
exiting guest mode, and smp_store_mb() in
walk_shadow_page_lockless_begin() orders the walk against page table
modifications.

Fixes: b08660e59dbd ("KVM: x86: Add tlb remote flush callback in kvm_x86_ops.")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 arch/x86/kvm/mmu/mmu.c   | 13 +++-----
 include/linux/kvm_host.h |  1 +
 virt/kvm/kvm_main.c      | 71 ++++++++++++++++++++++++++++++++++++++--
 3 files changed, 74 insertions(+), 11 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 2571dae..5f2ec8f 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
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
index 88a131b..882beec 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -317,7 +317,7 @@ bool kvm_make_all_cpus_request(struct kvm *kvm, unsigned int req)
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_make_all_cpus_request);
 
-void kvm_flush_remote_tlbs(struct kvm *kvm)
+static bool __kvm_flush_remote_tlbs(struct kvm *kvm)
 {
 	++kvm->stat.generic.remote_tlb_flush_requests;
 
@@ -332,12 +332,77 @@ void kvm_flush_remote_tlbs(struct kvm *kvm)
 	 * kvm_make_all_cpus_request() reads vcpu->mode. We reuse that
 	 * barrier here.
 	 */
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

