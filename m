Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518768;
	b=d6SeMt4BwavZRUXBkstefqL/hWmnmGET+4/vaa+L2p3R3cb0DyOB5ao32CMAMlZmk0ao
	 5agi+cnZpkxPvD0v3GZ/fGnuiTp+9NFfGc/mTsv0+hI4C/JiOABug8hSqIlcL15Ptg5GP
	 9BSP/lrEm8I89yj7VkfNiNuuuTaSfgGPgn6/hUpV8NBuEooA5ctXkkuHbjT9wchnZocKG
	 n2sF5iTU+jmDtyLB459Y6SJ7Hlk5Ho4ev/5wkMtM3DqIVhMmfhmLJm+/OGXxboX4vdOka
	 g0MEB/IoqwzRD1I2uEnVXEEH0RIvBX2f+KMX5EReSpqTaxNSITXqvwjOCTMNyEuwJ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518768;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8BpOda6GTGqpoWKX9vx+KxzcSBiR6xIfnClsD/3zd48=;
	b=k+Ru4IW4C05GQLh3sil2r9+3ZbMbUaPE3aQ1+4RI4E5JGnBAZrOGutEE20r/EhV3BvxN
	 m8Ff2ZjEy8bt5ImkusOQQ3gdEJAeNkZNr2Eg312OE3DOHgTaPvtSH6kloQYcC7UhthjRe
	 zvVXNBzBbqSjZlqt6lFhhdQ8zQux83tQDGWZCUAc73NA7AE2w5LjXJUf8MgF3rHR+xDq/
	 /DaBPTOADSNuO0Z8tGC+t5N+fMWwIxfQ6UX63WG6i/aOSP/ecpktb62+s8jDbTfpYxQYo
	 t2NFgfts5ZzNrP1AQ8N4eB7pE+tWd81o6KpN0B1bvlAbnjYa0p8Fhkt6K5DTHSJrZPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hAVK+CC2;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA39B606A68C;
	Thu, 17 Dec 2026 14:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA39B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hAVK+CC2
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797518763; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=8BpOda6GTGqpoWKX9vx+KxzcSBiR6xIfnClsD/3zd48=;
	b=hAVK+CC29gqpelav9eRbJB2miY+bsm1jOUqGejLMXbfdkylkUzGph7xvd813B+5bhwYEe8Q/IaLcKw0rPV8daADS9+tB8pmiBlYZYQjhYzPqYeV7lOSQa6kWK3aaO5UXyI9VDbBKvf45imIzxHsKPmQOonmYq4BLKmjF+6ve3XM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R251e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XHbphxD_1797518749;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XHbphxD_1797518749 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 22:46:01 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: seanjc@google.com,
	pbonzini@redhat.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	joro@8bytes.org,
	vasant.hegde@amd.com,
	suravee.suthikulpanit@amd.com,
	will@kernel.org,
	robin.murphy@arm.com
Cc: x86@kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>
Subject: [PATCH 2/2] KVM: SVM: Wake vCPUs with pending IRQs when the GA log overflows
Date: Thu, 17 Dec 2026 22:43:44 +0800
Message-ID: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261217144344.508071-1-guanghuifeng@linux.alibaba.com>
References: <20261217144344.508071-1-guanghuifeng@linux.alibaba.com>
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

Register the GA log overflow notifier exported by the AMD IOMMU driver
to compensate for wakeup notifications discarded on overflow, a gap
left by commit af47b0a24058 ("iommu/amd: Handle GALog overflows").  A
single work item on system_dfl_long_wq coalesces overflow bursts
without blocking the IRQ thread; the long-running variant suits a scan
that may walk many VMs and vCPUs.  On teardown, unregister the notifier
before cancelling the work so no new work can be queued.

Walk vm_list under kvm_lock for the whole scan, with no allocation and
no VM references: vm_list additions and removals both happen under
kvm_lock, so a single hold keeps every VM alive, and kvm_vcpu_wake_up()
is an rcuwait wake-up that cannot invert against kvm_lock, mirroring
pvclock_gtod_update_fn().  kvm_vm_ioctl_create_vcpu() publishes each
vCPU with smp_wmb() before incrementing online_vcpus, so the iteration
only sees fully initialized vCPUs.  A long hold is acceptable because
GA log overflows are rare: the log is 512 entries deep and
commit b03500f03ea0 ("KVM: SVM: Generate GA log IRQs only if the
associated vCPUs is blocking") restricts GALogIntr to blocking vCPUs.
cond_resched() between VMs yields the CPU but not kvm_lock, so VM
creation and destruction are blocked during the scan; that is fine for
such a rare event.

The scan reads the IRR backing page directly, bypassing the irr_pending
software hint that hardware posting does not update, and wakes any
vCPU with IRR bits set.  No VM-level vendor filtering is needed: only
one vendor module can be loaded at a time, so vm_list contains only
AMD VMs.  Over-waking is harmless: kvm_vcpu_wake_up() is a no-op for a
non-blocking vCPU, and an over-woken vCPU re-evaluates with PPR masking
and re-blocks.

Fixes: af47b0a24058 ("iommu/amd: Handle GALog overflows")
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 arch/x86/kvm/lapic.c    | 42 +++++++++++++++++++++++++++++++++++++++++
 arch/x86/kvm/lapic.h    |  1 +
 arch/x86/kvm/svm/avic.c | 24 +++++++++++++++++++++--
 3 files changed, 65 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index 68baefabe0f5..f4656a4cf691 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -834,6 +834,48 @@ int kvm_lapic_find_highest_irr(struct kvm_vcpu *vcpu)
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_lapic_find_highest_irr);
 
+static bool lapic_has_pending_irr(struct kvm_lapic *apic)
+{
+	int vec;
+
+	for (vec = 0; vec < MAX_APIC_VECTOR; vec += APIC_VECTORS_PER_REG) {
+		u32 *reg = apic->regs + APIC_IRR + APIC_VECTOR_TO_REG_OFFSET(vec);
+
+		if (READ_ONCE(*reg))
+			return true;
+	}
+
+	return false;
+}
+
+static void kvm_wake_vcpus_with_pending_irr(struct kvm *kvm)
+{
+	struct kvm_vcpu *vcpu;
+	unsigned long i;
+
+	/*
+	 * Read the backing page directly: irr_pending is only a software hint
+	 * that hardware posting does not update.
+	 */
+	kvm_for_each_vcpu(i, vcpu, kvm) {
+		if (lapic_in_kernel(vcpu) &&
+		    lapic_has_pending_irr(vcpu->arch.apic))
+			kvm_vcpu_wake_up(vcpu);
+	}
+}
+
+void kvm_lapic_wake_vcpus_with_pending_irr(void)
+{
+	struct kvm *kvm;
+
+	guard(mutex)(&kvm_lock);
+	list_for_each_entry(kvm, &vm_list, vm_list) {
+		kvm_wake_vcpus_with_pending_irr(kvm);
+		cond_resched();	/* yields the CPU, not kvm_lock */
+	}
+}
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_lapic_wake_vcpus_with_pending_irr);
+
 static int __apic_accept_irq(struct kvm_lapic *apic, int delivery_mode,
 			     int vector, int level, int trig_mode,
 			     struct rtc_status *rtc_status);
diff --git a/arch/x86/kvm/lapic.h b/arch/x86/kvm/lapic.h
index db071d0b172d..6bf8c96d486e 100644
--- a/arch/x86/kvm/lapic.h
+++ b/arch/x86/kvm/lapic.h
@@ -172,6 +172,7 @@ int kvm_apic_set_base(struct kvm_vcpu *vcpu, u64 value, bool host_initiated);
 int kvm_apic_get_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s);
 int kvm_apic_set_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s);
 int kvm_lapic_find_highest_irr(struct kvm_vcpu *vcpu);
+void kvm_lapic_wake_vcpus_with_pending_irr(void);
 
 u64 kvm_get_lapic_tscdeadline_msr(struct kvm_vcpu *vcpu);
 void kvm_set_lapic_tscdeadline_msr(struct kvm_vcpu *vcpu, u64 data);
diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
index 96ca39c0045f..2427072d39a1 100644
--- a/arch/x86/kvm/svm/avic.c
+++ b/arch/x86/kvm/svm/avic.c
@@ -20,6 +20,7 @@
 #include <linux/kvm_host.h>
 #include <linux/kvm_irqfd.h>
 #include <linux/sysfs.h>
+#include <linux/workqueue.h>
 
 #include <asm/irq_remapping.h>
 #include <asm/msr.h>
@@ -279,6 +280,19 @@ static int avic_ga_log_notifier(u32 ga_tag)
 	return 0;
 }
 
+static void avic_ga_log_overflow_scan(struct work_struct *work)
+{
+	kvm_lapic_wake_vcpus_with_pending_irr();
+}
+
+static DECLARE_WORK(avic_ga_log_overflow_work, avic_ga_log_overflow_scan);
+
+static void avic_ga_log_overflow_notifier(void)
+{
+	/* One work item coalesces overflows without delaying the scan. */
+	queue_work(system_dfl_long_wq, &avic_ga_log_overflow_work);
+}
+
 static int avic_get_physical_id_table_order(struct kvm *kvm)
 {
 	/* Provision for the maximum physical ID supported in x2avic mode */
@@ -1342,12 +1356,18 @@ bool __init avic_hardware_setup(void)
 		enable_ipiv = false;
 
 	amd_iommu_register_ga_log_notifier(&avic_ga_log_notifier);
+	amd_iommu_register_ga_log_overflow_notifier(avic_ga_log_overflow_notifier);
 
 	return true;
 }
 
 void avic_hardware_unsetup(void)
 {
-	if (avic)
-		amd_iommu_register_ga_log_notifier(NULL);
+	if (!avic)
+		return;
+
+	/* Stop the IRQ thread from queuing any more work before cancelling it. */
+	amd_iommu_register_ga_log_overflow_notifier(NULL);
+	cancel_work_sync(&avic_ga_log_overflow_work);
+	amd_iommu_register_ga_log_notifier(NULL);
 }
-- 
2.43.7

