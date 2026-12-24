Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099694;
	b=QUbIhvgZA6XFPODziZxoM/gSnOAqTYKZok6lv6RM1G2/a9CqdvFCa6JgdfzCjb/d5cYA
	 u3zTSfr+BAuqyqzOdaVNcqXrqiwBzwltlrGmsbfRqoFQgLP5dOcAarVQDOkZ8jL9L6lRN
	 PT50c8TmF0aVQGpU/EOGPtEteU8x7NogtQjf/qFFqEHp3P3y9EfhDa/4QKzdRJCbwW9az
	 6aWhR7oi0A+fVN4SxlvLb5ItPI5P1ZPd8BOmGPJveg39sMWI6MKX+iAhPyUcl/BdbK+mD
	 oamQ3KcBRX4r8tRe62R6VvwY5CBL1noH/oKqhyzyBXNmHq3MP0rOawxO7hiZYfs6OyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099694;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1LTkgWLf40xR8oZirKqQsB6u5SHcgeu53KrxpBN0ibg=;
	b=1WiBAZhIaV0rvbPcUDB28QYGhF/RBSkIk2nPrAZYxUYnQ4Xl0o5klRU2crBEiifQb/Mu
	 /Ij1tMfjsXc2ava4wtPq+4YogZ6lD50nBD9BO7pLc7r3BC0Ttjt3yF4eUcz6hfOF9kp7v
	 K/5djBxBCX4LkkBZRjv7pCTFtF0mXpbi5Xigq/fHu+LIe9sefdAGrP7t4trSjTBhm4lmw
	 MNPUAiaXq+PKb23SAPOEwb+2P9V5zbePfqZtRCHluPf3VJtuMyTiEo5tNMmwv4QF7ShHK
	 3JQbF+uBat68Tkq0scvvlMep8H8vfhIPPBJNhrjVmislL7uqbpXLYSqxnfGeDgAPYlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Yhb35JqZ;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49026606A33D;
	Thu, 24 Dec 2026 08:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49026606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Yhb35JqZ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798099685; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=1LTkgWLf40xR8oZirKqQsB6u5SHcgeu53KrxpBN0ibg=;
	b=Yhb35JqZ0HZOoNnGG3JcfEdMfGDOPhMasSlphuMcVK8RLYGHJIsGo/n6M6qRdFnMMhxj8TAPOujBooPIlUdM5K8oOCvYjDDc+gxjzECvzLUJahYF8xObTFqd2TFjffv58F8FhxMhbr5apImlEwhomxFW/CC7PxYu1P/ztuG6yHs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R861e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XIQNJuP_1798099683;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XIQNJuP_1798099683 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 16:08:03 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: guanghuifeng@linux.alibaba.com
Cc: bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	pbonzini@redhat.com,
	robin.murphy@arm.com,
	seanjc@google.com,
	suravee.suthikulpanit@amd.com,
	tglx@kernel.org,
	vasant.hegde@amd.com,
	will@kernel.org,
	x86@kernel.org
Subject: [PATCH v2 2/2] KVM: SVM: Wake vCPUs with pending IRQs when the GA log overflows
Date: Thu, 24 Dec 2026 16:07:19 +0800
Message-ID: <20261224080719.180959-3-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261224080719.180959-1-guanghuifeng@linux.alibaba.com>
References: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
 <20261224080719.180959-1-guanghuifeng@linux.alibaba.com>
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
single delayed work item on system_dfl_long_wq coalesces overflow
bursts, and scans are rate-limited to a minimum interval of 100ms
between admissions under kvm_lock.  That interval separates the starts
of two granted scans, not an end-to-end bound on wakeup latency.

The scan walks vm_list under kvm_lock for its whole duration, with no
allocation and no VM references, and reads the IRR backing page
directly to wake vCPUs with pending interrupts.  It does not filter on
blocking state or APICv activation: both checks are racy and a hard
filter could skip the wakeup this scan exists to recover.  GA log
overflows are rare, so the long lock hold is acceptable; cond_resched()
between VMs yields the CPU but not kvm_lock.

On teardown, unregister the notifier and wait for synchronize_rcu()
before cancel_delayed_work_sync() so no new work can be queued.

Fixes: af47b0a24058 ("iommu/amd: Handle GALog overflows")
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
v2:
- Rate-limit scan admissions under kvm_lock with a worker-owned absolute
  monotonic deadline (100 ms minimum interval); an early arrival retries
  against the same deadline instead of being pushed back by each
  notification.
- Document why blocking state and APICv activation are not hard filters.
- Simplify commit message.

 arch/x86/kvm/lapic.c    | 61 +++++++++++++++++++++++++++++++++++++++++
 arch/x86/kvm/lapic.h    |  2 ++
 arch/x86/kvm/svm/avic.c | 48 ++++++++++++++++++++++++++++++--
 3 files changed, 109 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index 884568923044..d89d2fcdc578 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -840,6 +840,67 @@ int kvm_lapic_find_highest_irr(struct kvm_vcpu *vcpu)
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
+	 *
+	 * Do not filter on blocking state or APICv activation: both checks
+	 * are racy.  A vCPU can block right after the check and hardware can
+	 * set IRR right after the read; the atomic IRR update and the
+	 * IsRunning decision that discards the GA log entry have no
+	 * software-visible ordering barrier, so a hard filter could skip
+	 * exactly the wakeup this scan exists to recover.  Waking a
+	 * non-blocking vCPU is a harmless no-op, so scan broadly.
+	 */
+	kvm_for_each_vcpu(i, vcpu, kvm) {
+		if (lapic_in_kernel(vcpu) &&
+		    lapic_has_pending_irr(vcpu->arch.apic))
+			kvm_vcpu_wake_up(vcpu);
+	}
+}
+
+bool kvm_lapic_wake_vcpus_with_pending_irr(ktime_t *next_scan,
+					   unsigned int min_interval_ms)
+{
+	struct kvm *kvm;
+	ktime_t now;
+
+	guard(mutex)(&kvm_lock);
+
+	/* Time scan admissions under the lock, not the worker starts. */
+	now = ktime_get();
+	if (ktime_before(now, *next_scan))
+		return false;
+
+	*next_scan = ktime_add_ms(now, min_interval_ms);
+	list_for_each_entry(kvm, &vm_list, vm_list) {
+		kvm_wake_vcpus_with_pending_irr(kvm);
+		cond_resched();	/* yields the CPU, not kvm_lock */
+	}
+
+	return true;
+}
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_lapic_wake_vcpus_with_pending_irr);
+
 static int __apic_accept_irq(struct kvm_lapic *apic, int delivery_mode,
 			     int vector, int level, int trig_mode,
 			     struct rtc_status *rtc_status);
diff --git a/arch/x86/kvm/lapic.h b/arch/x86/kvm/lapic.h
index c44764aa207f..a7026e273b32 100644
--- a/arch/x86/kvm/lapic.h
+++ b/arch/x86/kvm/lapic.h
@@ -171,6 +171,8 @@ int kvm_apic_set_base(struct kvm_vcpu *vcpu, u64 value, bool host_initiated);
 int kvm_apic_get_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s);
 int kvm_apic_set_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s);
 int kvm_lapic_find_highest_irr(struct kvm_vcpu *vcpu);
+bool kvm_lapic_wake_vcpus_with_pending_irr(ktime_t *next_scan,
+					   unsigned int min_interval_ms);
 
 u64 kvm_get_lapic_tscdeadline_msr(struct kvm_vcpu *vcpu);
 void kvm_set_lapic_tscdeadline_msr(struct kvm_vcpu *vcpu, u64 data);
diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
index 96ca39c0045f..4358c9c2c276 100644
--- a/arch/x86/kvm/svm/avic.c
+++ b/arch/x86/kvm/svm/avic.c
@@ -17,9 +17,12 @@
 #include <linux/kvm_types.h>
 #include <linux/hashtable.h>
 #include <linux/amd-iommu.h>
+#include <linux/jiffies.h>
+#include <linux/ktime.h>
 #include <linux/kvm_host.h>
 #include <linux/kvm_irqfd.h>
 #include <linux/sysfs.h>
+#include <linux/workqueue.h>
 
 #include <asm/irq_remapping.h>
 #include <asm/msr.h>
@@ -279,6 +282,41 @@ static int avic_ga_log_notifier(u32 ga_tag)
 	return 0;
 }
 
+/*
+ * Minimum interval between scan admissions under kvm_lock. GA log overflows
+ * can burst, and each scan walks every VM while holding the lock.
+ */
+#define AVIC_GA_LOG_SCAN_INTERVAL_MS 100
+
+static void avic_ga_log_overflow_scan(struct work_struct *work)
+{
+	/* Only this non-reentrant work item accesses the deadline. */
+	static ktime_t next_scan;
+	unsigned long delay = 0;
+	s64 remaining_ns;
+
+	if (kvm_lapic_wake_vcpus_with_pending_irr(&next_scan,
+						  AVIC_GA_LOG_SCAN_INTERVAL_MS))
+		return;
+
+	/*
+	 * Retry at the existing deadline, even if the notifier already
+	 * queued another run while this one was in progress.
+	 */
+	remaining_ns = ktime_to_ns(ktime_sub(next_scan, ktime_get()));
+	if (remaining_ns > 0)
+		delay = max(1UL, nsecs_to_jiffies(remaining_ns));
+	mod_delayed_work(system_dfl_long_wq, to_delayed_work(work), delay);
+}
+
+static DECLARE_DELAYED_WORK(avic_ga_log_overflow_work,
+			    avic_ga_log_overflow_scan);
+
+static void avic_ga_log_overflow_notifier(void)
+{
+	queue_delayed_work(system_dfl_long_wq, &avic_ga_log_overflow_work, 0);
+}
+
 static int avic_get_physical_id_table_order(struct kvm *kvm)
 {
 	/* Provision for the maximum physical ID supported in x2avic mode */
@@ -1342,12 +1380,18 @@ bool __init avic_hardware_setup(void)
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
+	cancel_delayed_work_sync(&avic_ga_log_overflow_work);
+	amd_iommu_register_ga_log_notifier(NULL);
 }
-- 
2.43.7

