Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664023;
	b=Wojmhe08b5Ym8VVh08Yf/idR/nzlAbq1hp6yPf6FQdtS99HKmOuTV7UENEigYlaFXdxH
	 qUKDUSqu0n+HCX63qztldL0pXIJqw1TCJ+Tj3pdfwrvuzPFNP0Ya8oggnafnj28NKHnM/
	 67IDIAjAcTl0D5HEPrY17VleI/HPk/74cpAxugmSLOfJyztFyKjr0quBG1sAzUy2CARAf
	 BBJ0VqeRbcTLneePcfQ8Evgi4HGEJaeDHnvDEPFzloR+pXBquEtDoGx90RZfTmqT5g7ZN
	 ruV9hux52tWGvSfd5xR9kfg0s0Miul2AIAfbKMWpcZYlKAfXdMRO95Y0g5eUQ0UawDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lzKP9+8uhkbcWh7szzvAdL6BuX2f/v/PbeuZuSbluLo=;
	b=vZgjOa0x7If3memP2U8++Xf07OsPj6kkJ7jQQpHanrOotE/l6zd2JtMvYdrgAvmVtFhs
	 L2MBlmUHfq211fbkl8U+je5a15vzADTGA9EI6UZv3W7f1NZxZPoIbZPBHuCa07LH3CSpZ
	 RCJsACbM0FXV0tRQHUApEeH0lV+baclRo4h/kcllwSGXEWj+1CqVEfg9sjIs3N01dbc5z
	 QKoDjvSai0O2/NPLz6cex7Gxi7HOqJijjQ2fM5ni9/eqyBpff05q2rKWG7EjCKyWNDmC1
	 7NLYDcMQ3VviqCMzdqB0CAMDA7Uv00UXg42LnFbvJMN2OuSPxFnPL6IYPf1iDQL3oBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmOKnvYr;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49580606A32F
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 07:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49580606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmOKnvYr
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b997ce4123so753567a91.1
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664022; x=1798268822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lzKP9+8uhkbcWh7szzvAdL6BuX2f/v/PbeuZuSbluLo=;
        b=jmOKnvYryQQc8wzpqFpmYsUQF6tdaM3PUBZICQh41E29oCzND7yNSNrXtfX8Lz5fAk
         zPYHm4LZrAbpuYwNHnA9FUQ1DE4l6BlbpIAFQwybfmVxhaJ1LhzNXfmKFUyutOb+PZKQ
         py1+jM5r+eXHlLvVf8N/CoxJ1Yrvo61zlUTrTU+7Yb5VlZ5BpEuUFPYUJtFtQuqfEZI4
         cO8dJEGIsgJJA53ai7nO8NWVK5uIiqiSpyqUsuyzvWDsJSGVcR6wiQb60uwDLRp8Zsmd
         4aYrN2Z7JJ0rqWmB7fntCPysnqlVOz/NKc8HQqpFfztKYMrtpjMyj3jTqEY82TWyZM10
         642A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664022; x=1798268822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lzKP9+8uhkbcWh7szzvAdL6BuX2f/v/PbeuZuSbluLo=;
        b=o9uRiuGr8ABHmbeRA7tWlv+usBkpwxEOU8avrgnOUHz/D1qgaWCXt6cGpFxzGHbwyE
         NDZCE7kRSKgr2ytFiQShUUXzoePJyHdRlUbEP4/XmsJUGysyhbKv11eRHJCmpWyCPmoh
         HuzXa1BqXLR65KW47RoWjceZHtN6aYhIj1S0J8PSDHvjoLdefa3Abdwr3gJ1JYw7lEha
         wjYlAB7G+Vh48S08zTHnR8U9MYsXyPrBSsnZmOOxIRA+mL0gbk4PXsNd36L9dxayvg0C
         b4s9/LB8XdahtO1TUFxqdP2xiP7rhSu3YWZKHYyyWx4ifvZwwLm0JcM7o6GUL3ihhFb6
         VxjA==
X-Forwarded-Encrypted: i=1; AL+hErFLRA20R/Gpo8DQf2wRm2f4/d9aS32i2lW+4xD/nYhfFxdUuoq3Zl9RacFwRSRG9QXgh5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkuaILmGqVElPQVf9tdUIQCTCtGvw4RCdTrEx8MhHA4kzNmJDx
	QEhgce0WqOC7sR6lb7Sg+tAqtfma/8YJrGkwXh11Y2C6QfaO4w6H+Fp5
X-Gm-Gg: AZFdTZd3a+tW0zE1m4ynsPUIhTpQ+3VG4bF8jQwxH93Gjc8jPut6O3UUe5xA5Po3Quq
	fjsvgPbdgMPK+0OfJHUTXFOWK+uOKH2oyhXGdot2iVT2++7mjZjplzLP7/R1bjU+WosyYctCgU1
	dcH0Cz566dZZH6v0bHnk2SE5JZnWmYjkwvjZxwKi9rCa7qW3OmopcqThLHvoFDzWuAzZUB571+W
	b1ABisgSqJY+Q33vyfJQQHESJSHr8JyUhLq8VVA3O3MlwZGXW1VnEfDG5gwNtqUPgE9Mevcb1+K
	DMWBRIaSC5hMALrQVq8EiCFBzEUrijdZETD7DBNcrSo/TB73v/3wk3POTxcjj0qG4VfSFgpHLK9
	NZJm27/vHok6T6dJzGgOUBYcpWPLpY2fcaDDLYtzaeybqg48D0qk2Jb8fZvU1hlYmHpDg2XfuZO
	GAJVeLLc+1XdTnrhq6QLgsnW9B4psb5w3+cBvpRtfgv4Hdk4SGpL7XUu+tPYLHKXaSb+e+Bcvs/
	Ts1U8i4kSUYnhjGk9z5jzF1S9PmiWMb+DaYibPKT519rWBwIl476iw4fYzqPucOcTyo8kuC+Cw5
	TvvrqLsm9ETidE6CVKCw0EsfdT1L8fzPnaH0swuwmHGvIu2vu0PphFXJZopJX0Wg
X-Received: by 2002:a17:90b:1c04:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b9b3865d63mr962839a91.3.1797664021561;
        Fri, 18 Dec 2026 23:07:01 -0800 (PST)
Received: from localhost.localdomain ([172.197.201.174])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm3938375a91.0.2026.12.18.23.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:07:00 -0800 (PST)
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
Subject: [PATCH v4] KVM: x86/mmu: Wait for lockless SPTE walkers after Hyper-V TLB flush
Date: Sat, 19 Dec 2026 15:06:52 +0800
Message-ID: <20261219070652.30546-1-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-279127@kernel.org>
References: <sashiko-outbox-279127@kernel.org>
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

Wait for vCPUs in READING_SHADOW_PAGE_TABLES after a successful Hyper-V
full-range guest-mapping flush when the MMU may have shadow pages.

kvm_mmu_commit_zap_page() relies on kvm_flush_remote_tlbs() to publish
its page table modifications and wait for all vCPUs that were walking
shadow page tables locklessly in READING_SHADOW_PAGE_TABLES mode before
it frees the zapped shadow pages.  On x86, kvm_flush_remote_tlbs() skips
the KVM_REQ_TLB_FLUSH request and its wait whenever
kvm_arch_flush_remote_tlbs() returns success, i.e. whenever
kvm_x86_ops.flush_remote_tlbs() reports that it performed the TLB
invalidation.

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

Fix this in __hv_flush_remote_tlbs_range() by waiting for vCPUs in
READING_SHADOW_PAGE_TABLES after a successful full flush when
kvm_memslots_have_rmaps() is true.  Skip range flushes so per-SPTE
flushes and hugepage recovery do not pay this cost, and skip failed
flushes because the generic kvm_flush_remote_tlbs() fallback to
KVM_REQ_TLB_FLUSH already waits for lockless walkers.

Add a dedicated kvm_wait_for_lockless_walkers() helper in common KVM
that batches the target CPUs in the existing per-CPU cpu_kick_mask and
waits with one smp_call_function_many().  The helper does not kick vCPUs
in IN_GUEST_MODE: such vCPUs can only start a lockless walk after
exiting guest mode, and smp_store_mb() in
walk_shadow_page_lockless_begin() orders the walk against page table
modifications.

Fixes: b08660e59dbd ("KVM: x86: Add tlb remote flush callback in kvm_x86_ops.")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 arch/x86/kvm/kvm_onhyperv.c |  5 +++++
 include/linux/kvm_host.h    |  1 +
 virt/kvm/kvm_main.c         | 40 +++++++++++++++++++++++++++++++++++++
 3 files changed, 46 insertions(+)

diff --git a/arch/x86/kvm/kvm_onhyperv.c b/arch/x86/kvm/kvm_onhyperv.c
index ee53e75..f77a3e1 100644
--- a/arch/x86/kvm/kvm_onhyperv.c
+++ b/arch/x86/kvm/kvm_onhyperv.c
@@ -9,6 +9,7 @@
 
 #include "hyperv.h"
 #include "kvm_onhyperv.h"
+#include "mmu.h"
 
 struct kvm_hv_tlb_range {
 	u64 start_gfn;
@@ -89,6 +90,10 @@ static int __hv_flush_remote_tlbs_range(struct kvm *kvm,
 	}
 
 	spin_unlock(&kvm_arch->hv_root_tdp_lock);
+
+	if (!ret && !range && kvm_memslots_have_rmaps(kvm))
+		kvm_wait_for_lockless_walkers(kvm);
+
 	return ret;
 }
 
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index 0e1cf5c..1bd38be 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -1622,6 +1622,7 @@ void kvm_vcpu_on_spin(struct kvm_vcpu *vcpu, bool yield_to_kernel_mode);
 
 void kvm_flush_remote_tlbs(struct kvm *kvm);
 void kvm_flush_remote_tlbs_range(struct kvm *kvm, gfn_t gfn, u64 nr_pages);
+void kvm_wait_for_lockless_walkers(struct kvm *kvm);
 void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
 				   const struct kvm_memory_slot *memslot);
 
diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 88a131b..722cc2f 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -317,6 +317,46 @@ bool kvm_make_all_cpus_request(struct kvm *kvm, unsigned int req)
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_make_all_cpus_request);
 
+/*
+ * Wait for vCPUs that are reading shadow page tables locklessly.  A vCPU
+ * keeps IRQs disabled until the walk ends, so waiting for an IPI on the
+ * vCPU's current CPU waits for the walk to finish.  vCPUs in IN_GUEST_MODE
+ * only start a walk after exiting guest mode, and smp_store_mb() in
+ * walk_shadow_page_lockless_begin() orders the walk against page table
+ * modifications.
+ */
+void kvm_wait_for_lockless_walkers(struct kvm *kvm)
+{
+	struct kvm_vcpu *vcpu;
+	struct cpumask *cpus;
+	unsigned long i;
+	int me;
+
+	me = get_cpu();
+	cpus = this_cpu_cpumask_var_ptr(cpu_kick_mask);
+	cpumask_clear(cpus);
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
+		cpu = READ_ONCE(vcpu->cpu);
+		if (cpu >= 0 && cpu != me && cpu_online(cpu))
+			__cpumask_set_cpu(cpu, cpus);
+	}
+
+	if (!cpumask_empty(cpus))
+		smp_call_function_many(cpus, ack_kick, NULL, true);
+
+	put_cpu();
+}
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_wait_for_lockless_walkers);
+
 void kvm_flush_remote_tlbs(struct kvm *kvm)
 {
 	++kvm->stat.generic.remote_tlb_flush_requests;
-- 
2.56.1

